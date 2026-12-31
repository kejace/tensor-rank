#!/usr/bin/env python3
"""Check the d = 12 certificates of the paper (Appendix B).

Usage:  python3 verify_d12.py [folder with the json files, default ./d12]

Every file stores integer parameters. The script rebuilds each matrix from its
definition, takes the stored square selection of columns, and computes its rank
modulo the prime 65521. Full rank modulo a prime implies a nonzero integer
determinant. It also checks that factors declared to lie in the
two-dimensional subspaces do so, and that third vectors are shared by the
labels of one group. Needs only numpy.
"""
import json, os, sys
import numpy as np

P = 65521
D12 = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "d12")
LABELS = [(p, (p + k) % 7) for k in range(7) for p in range(7)][:48]


def rank(M):
    M = np.array(M, dtype=np.int64) % P
    r = 0
    for c in range(M.shape[1]):
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0:
            continue
        i = r + nz[0]
        if i != r:
            M[[r, i]] = M[[i, r]]
        M[r, c:] = M[r, c:] * pow(int(M[r, c]), P - 2, P) % P
        rows = r + 1 + np.nonzero(M[r + 1:, c])[0]
        M[rows, c:] = (M[rows, c:] - np.outer(M[rows, c], M[r, c:])) % P
        r += 1
        if r == M.shape[0]:
            break
    return r


def member(v, basis):
    return rank(list(basis) + [v]) == rank(basis)


def tensors(x, y, z):
    """Rows x_i (x) y_i (x) z_i for three equally long lists of vectors."""
    x, y, z = (np.array(t, dtype=np.int64) for t in (x, y, z))
    return np.einsum("ia,ib,ic->iabc", x, y, z).reshape(len(x), -1)


def eye(n):
    return np.eye(n, dtype=np.int64)


def columns(kind, p):
    """G: interior and boundary slices; Hd, Ho: cores. Order as in the index lists."""
    a, b, D = p["a_dim"], p["b_dim"], p["D"]
    lab = p["lab"]
    assert [tuple(l) for l in lab[:48]] == LABELS
    boundary = D not in (12, 24)
    t = 48
    nt = t if a == b == 12 else a * b // 3
    nb = t if D == 12 and b == 12 else D * b // 3
    na = t if a == 12 and D == 12 else a * D // 3
    out = [tensors([p["a"][s]] * D, [p["b"][s]] * D, eye(D)) for s in range(nt)]
    for s in range(nt):
        assert a != 12 or member(p["a"][s], p["A"][lab[s][1]])
        assert b != 12 or member(p["b"][s], p["B"][lab[s][0]])
    if kind == "G":
        for s in range(nb):
            assert b != 12 or member(p["bb"][s], p["B"][lab[s][0]])
            out.append(tensors(eye(a), [p["bb"][s]] * a, [p["q"][s if boundary else lab[s][1]]] * a))
        for s in range(na):
            assert a != 12 or member(p["aa"][s], p["A"][lab[s][1]])
            out.append(tensors([p["aa"][s]] * b, eye(b), [p["p"][s if boundary else lab[s][0]]] * b))
        return np.concatenate(out)
    y, z, r, w = (np.array(p[k]) for k in "pqrw")
    for s in range(t):
        c = y[lab[s][0]] + z[lab[s][1]]
        out.append(tensors(eye(a), [p["b"][s]] * a, [c] * a))
        out.append(tensors([p["a"][s]] * b, eye(b), [c] * b))
    if kind == "Ho":
        for s in range(t):
            assert member(p["bb"][s], p["B"][lab[s][0]]) and member(p["aa"][s], p["A"][lab[s][1]])
            out.append(tensors(eye(a), [p["bb"][s]] * a, [y[lab[s][0]] + r[lab[s][1]]] * a))
            out.append(tensors([p["aa"][s]] * b, eye(b), [w[lab[s][0]] + z[lab[s][1]]] * b))
    for g, basis in enumerate(p["B"]):
        for v in basis:
            out.append(tensors(eye(a), [v] * a, [y[g]] * a))
    for g, basis in enumerate(p["A"]):
        for v in basis:
            out.append(tensors([v] * b, eye(b), [z[g]] * b))
    return np.concatenate(out)


def boundary7(d):
    """The three matrices for boundary blocks of dimension 7 (kind = short mode)."""
    a, b, c = d["dims"]
    kind = d["kind"]
    small = [tuple(l) for l in d.get("small_labels", LABELS[:28])]
    target = LABELS if kind == "C" else small
    first = LABELS if kind == "A" else small
    second = LABELS if kind == "B" else small
    assert (len(d["target"]), len(d["first"]), len(d["second"])) == (len(target), len(first), len(second))
    y, z = {}, {}
    for (u, v), (p, q) in zip(d["target"], target):
        assert kind == "A" or member(u, d["AB"][q])
        assert kind == "B" or member(v, d["BB"][p])
    for (v, t), (p, q) in zip(d["first"], first):
        assert kind == "B" or member(v, d["BB"][p])
        assert kind == "C" or z.setdefault(q, t) == t
    for (u, t), (p, q) in zip(d["second"], second):
        assert kind == "A" or member(u, d["AB"][q])
        assert kind == "C" or y.setdefault(p, t) == t
    return np.concatenate(
        [tensors([u] * c, [v] * c, eye(c)) for u, v in d["target"]]
        + [tensors(eye(a), [v] * a, [t] * a) for v, t in d["first"]]
        + [tensors([u] * b, eye(b), [t] * b) for u, t in d["second"]])


ok = True
names = sorted(f for f in os.listdir(D12) if f.endswith(".json"))
assert len(names) == 12, names
for name in names:
    d = json.load(open(os.path.join(D12, name)))
    if "parameters" in d:
        M = columns(d["kind"], d["parameters"])
        shape = M.shape
        M = M[d["indices"]]
    else:
        M = boundary7(d)
        shape = M.shape
    r = rank(M)
    good = M.shape[0] == M.shape[1] == r
    ok &= good
    print(f"{name}: columns x rows {shape[0]} x {shape[1]}, selected order {M.shape[0]}, "
          f"rank mod {P} = {r}: {'OK' if good else 'NOT FULL'}", flush=True)
print("ALL OK" if ok else "FAILED")
sys.exit(not ok)
