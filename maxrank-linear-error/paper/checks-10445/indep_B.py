#!/usr/bin/env python3
"""Independent rank check of the six b=45 boundary certificates (attack21), written from the
REPORT text and the JSON field layout only.  Solver = the recursive blocked LU of indep_GD.py
(loaded from that file).  Usage: indep_B.py indep_GD.py cert.json [prime]
Boundary model G(h,45,45) etc., axis = short mode (0=A, 1=B, 2=C):
  T = a (x) b (x) e_c, X = e_i (x) b' (x) z, Y = a' (x) e_j (x) y
  large A factor U_q alpha, large B factor V_p beta (edge (p,q)); short factors unrestricted;
  large third factor of X/Y is the shared z_q / y_p; short third factor is per edge."""
import json, sys, time, numpy as np
from concurrent.futures import ThreadPoolExecutor
src = open(sys.argv[1]).read()
a = src.index("def inv(x)"); a2 = src.index("def rref_nullspace_left")
ch = src.index("def chunks"); b = src.index("import sys as _sys"); c = src.index("# sanity test")
PR = int(sys.argv[3]) if len(sys.argv) > 3 else 65521
ns = {'np': np, 'PR': PR, 'NT': 16, 'pool': ThreadPoolExecutor(16), 't0': time.time(),
      'log': lambda *x: None, 'time': time}
exec(src[a:a2] + src[ch:b] + src[b:c], ns)
d = json.load(open(sys.argv[2]))
ax = d['axis']; dims = d['dimensions']; h = dims[ax]
U = np.array(d['U'], dtype=object); V = np.array(d['V'], dtype=object)
y = np.array(d['y'], dtype=np.int64); z = np.array(d['z'], dtype=np.int64)
E = [(p, q) for p in range(26) for q in range(26) if (p, q) != (25, 24)]
S = [tuple(e) for e in d['short']]
assert len(S) == 15 * h and set(S) <= set(E)
lists = {'targets': E if ax == 2 else S, 'X': E if ax == 0 else S, 'Y': E if ax == 1 else S}
for k, L in lists.items():
    assert [tuple(e[:2]) for e in d[k]] == L, k
def fr(F, idx, co):   # frame combination
    F = np.array(d[F][idx], dtype=np.int64); return np.array(co, dtype=np.int64) @ F
nA, nB, nC = dims
cols = []
def add(av, bv, cv):
    cols.append(np.einsum('i,j,k->ijk', av % PR, bv % PR, cv % PR).ravel() % PR)
I = lambda n: np.eye(n, dtype=np.int64)
for (p, q, u, v) in d['targets']:
    av = np.array(u, dtype=np.int64) if ax == 0 else fr('U', q, u)
    bv = np.array(v, dtype=np.int64) if ax == 1 else fr('V', p, v)
    for cc in range(nC): add(av, bv, I(nC)[cc])
for (p, q, u, w) in d['X']:
    bv = np.array(u, dtype=np.int64) if ax == 1 else fr('V', p, u)
    zv = np.array(w, dtype=np.int64) if ax == 2 else z[q]
    assert (w is None) == (ax != 2)
    for i in range(nA): add(I(nA)[i], bv, zv)
for (p, q, u, w) in d['Y']:
    av = np.array(u, dtype=np.int64) if ax == 0 else fr('U', q, u)
    yv = np.array(w, dtype=np.int64) if ax == 2 else y[p]
    for j in range(nB): add(av, I(nB)[j], yv)
M = np.array(cols, dtype=np.float64)   # columns stored as rows; rank is the same
assert M.shape[0] == M.shape[1] == nA * nB * nC, M.shape
r = ns['rank_mod'](M)
print(json.dumps({"cert": sys.argv[2].split('/')[-1], "axis": ax, "h": h, "order": M.shape[0],
                  "prime": PR, "rank": r, "full": r == M.shape[0]}))
