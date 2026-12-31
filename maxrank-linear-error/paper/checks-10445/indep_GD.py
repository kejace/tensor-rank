#!/usr/bin/env python3
"""Independent rank check of the b=45 square interior G (attack21), written from the
REPORT text only (no code of theirs imported).  Uses only the integer seed JSON.

G columns (interior, eq. (1)):
  T_{e,c} = a_e (x) b_e (x) e_c,  X_{e,i} = e_i (x) b'_e (x) z_q,  Y_{e,j} = a'_e (x) e_j (x) y_p
with e=(p,q), a=U_q alpha, b=V_p beta, a'=U_q alpha', b'=V_p beta'.
rank G = 45*rank K + rank((L (x) I_C)[X Y]),  K = [a_e (x) b_e], L = left kernel basis of K.
Rank is computed modulo PRIME (default 65521, different from their 1009) by blocked LU in
float64 (exact: all partial sums < 2^53).  Usage: indep_G.py seed.json [orient] [prime]
orient 'pq' (edges[k]=(p,q)) or 'qp'.
"""
import json, sys, time, numpy as np
from concurrent.futures import ThreadPoolExecutor

seed = json.load(open(sys.argv[1]))
orient = sys.argv[2] if len(sys.argv) > 2 else 'pq'
PR = int(sys.argv[3]) if len(sys.argv) > 3 else 65521
NT = 16
pool = ThreadPoolExecutor(NT)
t0 = time.time()
def log(*a):
    print(f"[{time.time()-t0:7.1f}s]", *a, flush=True)

n = 45
E = [tuple(e) for e in seed['edges']]
if orient == 'qp':
    E = [(q, p) for (p, q) in E]
U = np.array(seed['U'], dtype=np.int64)   # [q][2][45]
V = np.array(seed['V'], dtype=np.int64)
y = np.array(seed['y'], dtype=np.int64)
z = np.array(seed['z'], dtype=np.int64)
al = np.array(seed['alpha'], dtype=np.int64); be = np.array(seed['beta'], dtype=np.int64)
alp = np.array(seed['alpha_prime'], dtype=np.int64); bep = np.array(seed['beta_prime'], dtype=np.int64)
assert U.shape == (26, 2, n) and V.shape == (26, 2, n) and len(E) == 675 and len(set(E)) == 675
log("edges", E[:3], "missing", set((p, q) for p in range(26) for q in range(26)) - set(E))
P_ = np.array([e[0] for e in E]); Q_ = np.array([e[1] for e in E])
A  = np.einsum('ek,ekx->ex', al,  U[Q_]) % PR   # a_e
B  = np.einsum('ek,ekx->ex', be,  V[P_]) % PR   # b_e
Ap = np.einsum('ek,ekx->ex', alp, U[Q_]) % PR
Bp = np.einsum('ek,ekx->ex', bep, V[P_]) % PR
Y3 = y[P_] % PR; Z3 = z[Q_] % PR

def inv(x): return pow(int(x) % PR, PR - 2, PR)

def rref_nullspace_left(K):
    """Basis (rows) of {l : l K = 0} mod PR, K is m x k (python ints via int64)."""
    M = (K.T % PR).astype(np.int64).copy()   # k x m ; nullspace of M (right) = left kernel of K
    k, m = M.shape
    piv = []; r = 0
    for c in range(m):
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0: continue
        i = r + nz[0]
        if i != r: M[[r, i]] = M[[i, r]]
        M[r] = M[r] * inv(M[r, c]) % PR
        col = M[:, c].copy(); col[r] = 0
        M = (M - np.outer(col, M[r])) % PR
        piv.append(c); r += 1
        if r == k: break
    free = [c for c in range(m) if c not in set(piv)]
    N = np.zeros((len(free), m), dtype=np.int64)
    for t, f in enumerate(free):
        N[t, f] = 1
        for i, c in enumerate(piv):
            N[t, c] = (-M[i, f]) % PR
    return r, N

K = np.einsum('ex,ey->xye', A, B).reshape(n * n, 675) % PR       # columns a(x)b, index x*45+y
rK, L = rref_nullspace_left(K)
log("rank K", rK, "L shape", L.shape)
assert not ((L @ K) % PR).any()
Lr = L.reshape(-1, n, n)  # [r, x(A), y(B)]
nq = Lr.shape[0]
MODE = sys.argv[4] if len(sys.argv) > 4 else 'G'
N = nq * n
cols = []   # list of (vec in quotient (nq,), third vec (45,)) blocks: arrays [k, nq], [k, 45]
if MODE == 'G':
    LX = np.einsum('riy,ey->eri', Lr, Bp) % PR
    LY = np.einsum('rxj,ex->erj', Lr, Ap) % PR
    blocks = [(LX[e].T, np.broadcast_to(Z3[e], (n, n))) for e in range(675)] + \
             [(LY[e].T, np.broadcast_to(Y3[e], (n, n))) for e in range(675)]
else:
    C3 = (Y3 + Z3) % PR
    LX = np.einsum('riy,ey->eri', Lr, B) % PR     # A (x) b_e
    LY = np.einsum('rxj,ex->erj', Lr, A) % PR     # a_e (x) B
    blocks = [(LX[e].T, np.broadcast_to(C3[e], (n, n))) for e in range(675)] + \
             [(LY[e].T, np.broadcast_to(C3[e], (n, n))) for e in range(675)]
    for p in range(26):
        for l in range(2):
            v = np.einsum('riy,y->ri', Lr, V[p, l] % PR) % PR
            blocks.append((v.T, np.broadcast_to(y[p] % PR, (n, n))))
    for q in range(26):
        for l in range(2):
            v = np.einsum('rxj,x->rj', Lr, U[q, l] % PR) % PR
            blocks.append((v.T, np.broadcast_to(z[q] % PR, (n, n))))
ncols = n * len(blocks)
log("mode", MODE, "reduced shape", N, ncols)
M = np.empty((N, ncols), dtype=np.float64)
Mv = M.reshape(nq, n, ncols)
col = 0
for (lv, tv) in blocks:
    # lv: [k=45, nq], tv: [k, 45] -> column k: lv[k] (x) tv[k]; Mv[r, c, col+k]
    Mv[:, :, col:col + n] = (lv.T[:, None, :] * tv.T[None, :, :]) % PR
    col += n
del blocks, LX, LY
log("matrix built", M.shape)

def chunks(lo, hi, k=NT):
    s = np.linspace(lo, hi, k + 1).astype(int)
    return [(s[i], s[i + 1]) for i in range(k) if s[i + 1] > s[i]]

import sys as _sys
_sys.setrecursionlimit(10000)
BASE = 32

def trisolve(Lm, T, invs, a, b, par):
    """Rows a:b of T: T[s] = inv_s * (T[s] - sum_{a<=j<s} Lm[s,j] T[j]), recursively."""
    if b - a <= 48:
        for s in range(a, b):
            if s > a:
                T[s] = np.mod(T[s] - Lm[s, a:s] @ T[a:s], PR)
            T[s] = np.mod(T[s] * invs[s], PR)
        return
    h = (a + b) // 2
    trisolve(Lm, T, invs, a, h, par)
    W = Lm[h:b, a:h]
    def upd(rng):
        c0, c1 = rng
        blk = T[h:b, c0:c1]
        blk -= W @ T[a:h, c0:c1]
        np.mod(blk, PR, out=blk)
    w = T.shape[1]
    if par and (b - h) * w > 4_000_000:
        list(pool.map(upd, chunks(0, w)))
    else:
        upd((0, w))
    trisolve(Lm, T, invs, h, b, par)

def factor(P, r0, c_lo, c_hi, par=False):
    """Recursive LU (row echelon) mod PR on columns c_lo:c_hi of P, rows r0:.
    Swaps whole rows of P; stores multipliers below pivots; returns [(col, inv)]."""
    R = P.shape[0]
    if r0 >= R or c_lo >= c_hi:
        return []
    if c_hi - c_lo <= BASE:
        piv = []; t = r0
        for j in range(c_lo, c_hi):
            if t == R: break
            nz = np.flatnonzero(P[t:, j])
            if len(nz) == 0: continue
            i = t + nz[0]
            if i != t:
                tmp = P[t].copy(); P[t] = P[i]; P[i] = tmp
            iv = inv(P[t, j])
            P[t, j:c_hi] = np.mod(P[t, j:c_hi] * iv, PR)
            m = P[t + 1:, j].copy()
            if j + 1 < c_hi and t + 1 < R:
                P[t + 1:, j + 1:c_hi] = np.mod(P[t + 1:, j + 1:c_hi] - np.outer(m, P[t, j + 1:c_hi]), PR)
            P[t + 1:, j] = m
            piv.append((j, iv)); t += 1
        return piv
    mid = (c_lo + c_hi) // 2
    p1 = factor(P, r0, c_lo, mid, par)
    k = len(p1)
    if k:
        cols = [j for j, _ in p1]
        Lm = P[r0:, cols].copy()
        for s in range(k):
            Lm[s, s:] = 0
        T = P[r0:r0 + k, mid:c_hi]
        trisolve(Lm[:k], T, [iv for _, iv in p1], 0, k, par)
        L21 = Lm[k:]
        nrest = R - r0 - k
        if nrest > 0:
            def upd(rng):
                a_, b_ = rng
                blk = P[r0 + k + a_:r0 + k + b_, mid:c_hi]
                blk -= L21[a_:b_] @ T
                np.mod(blk, PR, out=blk)
            if par and nrest * (c_hi - mid) > 4_000_000:
                list(pool.map(upd, chunks(0, nrest)))
            else:
                upd((0, nrest))
    p2 = factor(P, r0 + k, mid, c_hi, par)
    if par and (c_hi - c_lo) >= 2048:
        log(f"cols {c_lo}:{c_hi} done, pivots so far at this node {k + len(p2)}")
    return p1 + p2

def rank_mod(M, bw=None):
    return len(factor(M, 0, 0, M.shape[1], par=True))

# sanity test of the solver on a random matrix with planted rank
rng = np.random.default_rng(1)
Tm = np.mod(rng.integers(0, PR, (700, 300)) @ rng.integers(0, PR, (300, 900)) % PR, PR).astype(np.float64)
Tm = np.mod(Tm, PR)
assert rank_mod(Tm.copy()) == 300, "solver self-test failed"
log("solver self-test ok")
rr = rank_mod(M)
full = n * rK + rr
target = 91125
log(f"RESULT mode={MODE} orient={orient} prime={PR} rankK={rK} reduced_rank={rr}/{N} full_rank={full}/91125")
print(json.dumps({"orient": orient, "prime": PR, "rankK": rK, "reduced_rank": rr,
                  "reduced_rows": N, "full_rank": full, "mode": MODE, "target": 91125, "seconds": time.time() - t0}))
