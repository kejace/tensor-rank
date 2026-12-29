#!/usr/bin/env python3
"""Exact rational verifier for the external (non-Lean) witnesses of Paper 1.

Verifies from the compact rational centers stored under certificates/q3/ and
certificates/q4/ (plus the n = 2 Kronecker-square example):
  1. All four cubic RDZ certificates for n = 11, 12, 13, 14 (Proposition 4.4 / Table 4).
  2. All seven cyclically symmetric RDZ certificates for n = 4..10 (Proposition 4.5),
     including both restricted root existence and full ambient Jacobian surjectivity.
  3. The n = 2 RDZ (tangent rank 8) and its n = 4 Kronecker square (tangent rank 40 < 64).

Floating-point linear algebra (NumPy) is used ONLY to compute an untrusted
integer-rounded candidate right/left inverse matrix.  Every residual, operator
norm, Jacobian product, and Krawczyk contraction inequality is verified in
100% exact arbitrary-precision integer/rational arithmetic (using python-flint
fmpz_mat when available, or pure-Python exact integer arithmetic otherwise).
"""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import json
import sys
import time
import numpy as np

try:
    from flint import fmpz_mat, ctx as flint_ctx
    flint_ctx.threads = 4
    HAS_FLINT = True
except ImportError:
    HAS_FLINT = False

ROOT = Path(__file__).resolve().parent


def exact_matmul(A_rows, B_rows):
    if HAS_FLINT:
        return fmpz_mat(A_rows) * fmpz_mat(B_rows)
    n_rows = len(A_rows)
    n_cols = len(B_rows[0])
    n_mid = len(B_rows)
    B_cols = [[B_rows[k][j] for k in range(n_mid)] for j in range(n_cols)]
    out = []
    for row in A_rows:
        nz = [(k, v) for k, v in enumerate(row) if v]
        out.append([sum(v * B_cols[j][k] for k, v in nz) for j in range(n_cols)])
    return out


def infnorm_err_minus_diag(E, diag_val):
    if HAS_FLINT:
        n = E.nrows()
        m = E.ncols()
        mx = 0
        for i in range(n):
            s = 0
            for j in range(m):
                v = int(E[i, j]) - (diag_val if i == j else 0)
                s += -v if v < 0 else v
            if s > mx:
                mx = s
        return mx
    mx = 0
    for i, row in enumerate(E):
        s = 0
        for j, v in enumerate(row):
            if i == j:
                v -= diag_val
            s += -v if v < 0 else v
        if s > mx:
            mx = s
    return mx


def infnorm_rows(rows):
    return max((sum(abs(int(v)) for v in row) for row in rows), default=0)


def build_jacobian_int(X, n, r):
    U, V, W = X
    rows = []
    F = []
    M = 3 * n * r
    for i, j, k in product(range(n), repeat=3):
        row = [0] * M
        f = 0
        for t in range(r):
            u, v, w = int(U[t][i]), int(V[t][j]), int(W[t][k])
            row[t * n + i] = v * w
            row[r * n + t * n + j] = u * w
            row[2 * r * n + t * n + k] = u * v
            f += u * v * w
        rows.append(row)
        F.append(f)
    return rows, F


def verify_q3():
    print("=== Verifying Q3 certificates (n = 11, 12, 13, 14) ===")
    for n, r in [(11, 57), (12, 66), (13, 76), (14, 86)]:
        t0 = time.monotonic()
        d = json.loads((ROOT / "q3" / f"cert_{n}_{n}_{n}_r{r}.json").read_text())
        D = int(d["D_x"])
        S = int(d["D_R"])
        rho = Q(int(d["rho_num"]), int(d["rho_den"]))
        X = np.array(d["X_int"], dtype=object).reshape(3, r, n)
        rows, F = build_jacobian_int(X, n, r)

        # Untrusted floating-point candidate right inverse rounded to 1/S
        J_flt = np.array(rows, dtype=np.float64) / float(D * D)
        R_flt = np.linalg.pinv(J_flt)
        R_int = np.rint(R_flt * S).astype(np.int64).tolist()

        # 100% exact arbitrary-precision verification
        eps = Q(max(abs(v) for v in F), D ** 3)
        nu = Q(infnorm_rows(R_int), S)
        C1 = Q(
            2 * sum(max(sum(abs(int(X[m, t, i])) for t in range(r)) for i in range(n)) for m in range(3)),
            D,
        )
        E = exact_matmul(rows, R_int)
        alpha = Q(infnorm_err_minus_diag(E, D * D * S), D * D * S)
        theta = alpha + C1 * (nu ** 2) * rho + 3 * r * (nu ** 3) * (rho ** 2)

        assert eps == Q(int(d["eps_num"]), int(d["eps_den"])), f"eps mismatch at n={n}"
        assert C1 == Q(int(d["C1_num"]), int(d["C1_den"])), f"C1 mismatch at n={n}"
        assert theta < 1, f"theta >= 1 at n={n}: {float(theta)}"
        assert eps <= (1 - theta) * rho, f"self-map failed at n={n}"
        dt = time.monotonic() - t0
        print(
            f"  [PASS] n={n}, r={r}: eps={float(eps):.3e}, alpha={float(alpha):.5f}, "
            f"nu={float(nu):.2f}, C1={float(C1):.2f}, theta={float(theta):.6f} < 1 ({dt:.1f}s)"
        )


def verify_q4():
    print("=== Verifying Q4 cyclic certificates (n = 4..10) ===")
    for n, r in [(4, 16), (5, 21), (6, 26), (7, 29), (8, 35), (9, 42), (10, 50)]:
        t0 = time.monotonic()
        d = json.loads((ROOT / "q4" / f"n{n}_r{r}.json").read_text())
        D = int(d["parameter_denominator"])
        z = [int(v) for v in d["parameter_numerator"]]
        rho = Q(d["radius_linf"])
        q, f = divmod(r, 3)
        assert len(z) == 3 * n * q + n * f

        ids = []
        for mode in range(3):
            for t in range(r):
                if t < 3 * q:
                    block, rotation = divmod(t, 3)
                    off = 3 * n * block + n * ((mode + rotation) % 3)
                else:
                    off = 3 * n * q + n * (t - 3 * q)
                ids.extend(range(off, off + n))
        X = np.array([z[j] for j in ids], dtype=object).reshape(3, r, n)
        rows, F = build_jacobian_int(X, n, r)

        reps = [
            i * n * n + j * n + k
            for i, j, k in product(range(n), repeat=3)
            if (i, j, k) == min((i, j, k), (j, k, i), (k, i, j))
        ]
        assert reps == d["invariant_representatives"] and len(reps) == (n ** 3 + 2 * n) // 3

        JR = []
        for k in reps:
            row = [0] * len(z)
            for j, v in enumerate(rows[k]):
                row[ids[j]] += v
            JR.append(row)

        M_bound = Q(max(abs(int(v)) for v in X.flat), D)
        delta = 3 * r * (2 * M_bound * rho + rho ** 2)

        # 1. Restricted root certificate (left inverse of square pivot submatrix)
        piv_r = d["root_pivots"]
        S_r = int(d["root_inverse_denominator"])
        A_r = [[row[j] for j in piv_r] for row in JR]
        B_r = np.rint(np.linalg.inv(np.array(A_r, dtype=np.float64) / float(D * D)) * S_r).astype(np.int64).tolist()
        E_r = exact_matmul(B_r, A_r)
        eta_r = Q(infnorm_err_minus_diag(E_r, D * D * S_r), D * D * S_r)
        Bnorm_r = Q(infnorm_rows(B_r), S_r)
        bound_r = eta_r + Bnorm_r * delta
        F_vec = [[F[k]] for k in reps]
        BF = exact_matmul(B_r, F_vec)
        if HAS_FLINT:
            beta_num = max(abs(int(BF[i, 0])) for i in range(len(piv_r)))
        else:
            beta_num = max(abs(BF[i][0]) for i in range(len(piv_r)))
        beta_r = Q(beta_num, D ** 3 * S_r)
        assert bound_r < 1 and beta_r + bound_r * rho < rho, f"Q4 root failed at n={n}"

        # 2. Full ambient Jacobian surjectivity certificate
        piv_a = d["ambient_pivots"]
        S_a = int(d["ambient_inverse_denominator"])
        A_a = [[row[j] for j in piv_a] for row in rows]
        B_a = np.rint(np.linalg.inv(np.array(A_a, dtype=np.float64) / float(D * D)) * S_a).astype(np.int64).tolist()
        E_a = exact_matmul(A_a, B_a)
        eta_a = Q(infnorm_err_minus_diag(E_a, D * D * S_a), D * D * S_a)
        Bnorm_a = Q(infnorm_rows(B_a), S_a)
        bound_a = eta_a + Bnorm_a * delta
        assert bound_a < 1, f"Q4 ambient failed at n={n}"

        # 3. Nonzero factors across certified box
        assert all(Q(max(abs(int(v)) for v in X[m, t]), D) > rho for m in range(3) for t in range(r))
        dt = time.monotonic() - t0
        print(
            f"  [PASS] n={n}, r={r}: inv_dim={len(reps)}, root_bound={float(bound_r):.6f} < 1, "
            f"ambient_bound={float(bound_a):.6f} < 1 ({dt:.1f}s)"
        )


def verify_kronecker_n2():
    print("=== Verifying n = 2 RDZ and its n = 4 Kronecker square ===")
    e0, e1 = [1, 0], [0, 1]
    base = [
        (e0, e0, e0),
        (e0, e0, [-1, 0]),
        (e1, e1, e1),
        (e1, e1, [0, -1]),
    ]
    def tangent_rank_exact(terms, n):
        # Compute exact rank over Q via Gaussian elimination with Fraction
        cols = []
        total = [0] * (n ** 3)
        for u, v, w in terms:
            for i in range(n):
                for j in range(n):
                    for k in range(n):
                        total[i * n * n + j * n + k] += u[i] * v[j] * w[k]
            for d in range(n):
                c1 = [0] * (n ** 3)
                c2 = [0] * (n ** 3)
                c3 = [0] * (n ** 3)
                for a in range(n):
                    for b in range(n):
                        c1[d * n * n + a * n + b] = v[a] * w[b]
                        c2[a * n * n + d * n + b] = u[a] * w[b]
                        c3[a * n * n + b * n + d] = u[a] * v[b]
                cols.extend([c1, c2, c3])
        assert all(x == 0 for x in total), "Sum is not zero!"
        # Exact rank over Q via Fraction row reduction
        mat = [[Q(x) for x in col] for col in cols]
        rank = 0
        m_cols = n ** 3
        for col_idx in range(m_cols):
            piv = next((r_i for r_i in range(rank, len(mat)) if mat[r_i][col_idx] != 0), None)
            if piv is None:
                continue
            mat[rank], mat[piv] = mat[piv], mat[rank]
            pv = mat[rank][col_idx]
            mat[rank] = [x / pv for x in mat[rank]]
            for r_i in range(rank + 1, len(mat)):
                f = mat[r_i][col_idx]
                if f != 0:
                    mat[r_i] = [a - f * b for a, b in zip(mat[r_i], mat[rank])]
            rank += 1
        return rank

    rk2 = tangent_rank_exact(base, 2)
    assert rk2 == 8
    kron = [
        (
            [a * b for a in u1 for b in u2],
            [a * b for a in v1 for b in v2],
            [a * b for a in w1 for b in w2],
        )
        for (u1, v1, w1) in base
        for (u2, v2, w2) in base
    ]
    rk4 = tangent_rank_exact(kron, 4)
    assert rk4 == 40
    print(f"  [PASS] n=2 RDZ length 4: tangent rank = {rk2}/8; n=4 Kronecker square length 16: tangent rank = {rk4}/64")


if __name__ == "__main__":
    t_all = time.monotonic()
    verify_kronecker_n2()
    verify_q4()
    verify_q3()
    print(f"ALL EXTERNAL CERTIFICATES VERIFIED IN EXACT RATIONAL ARITHMETIC ({time.monotonic() - t_all:.1f}s).")
