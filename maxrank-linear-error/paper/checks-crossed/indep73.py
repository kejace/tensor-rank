"""Independent check of the c = 7/3 construction (sharp-on-attack4, REPORT §1-4, §9).
Written from the report text; does not import the run's code.
Checks: exact zero sum (over Z), term count, and surjectivity of the differential
cell by cell (mod a large prime), using only columns supported in each cell.
"""
import sys, random
import numpy as np
from flint import nmod_mat

PR = 2147483629  # prime

def build(m, bnd, seed):
    R = random.Random(seed)
    d, g = 12, 7
    pairs = [(p, (p + k) % g) for k in range(g) for p in range(g)]
    pairs = pairs[:48]  # drops (6,5)
    assert (6, 5) not in pairs and len(set(pairs)) == 48
    dims = list(bnd) + [d] * m
    nb = len(bnd)
    n = sum(dims)
    off = [sum(dims[:i]) for i in range(len(dims))]
    def rv(k): return [R.randint(-50, 50) for _ in range(k)]
    def emb(i, loc):
        v = [0] * n
        for x, c in enumerate(loc): v[off[i] + x] = c
        return v
    # group bases: large block: 7 groups, each 2 random vectors in the block
    # boundary block of dim h: 4h groups ("one per label"), basis = standard basis of the block
    GA, GB, Y, Z = [], [], [], []
    for i, di in enumerate(dims):
        if i < nb:
            ng = 4 * di
            std = [emb(i, [1 if x == y else 0 for y in range(di)]) for x in range(di)]
            GA.append([std] * ng); GB.append([std] * ng)
        else:
            ng = g
            GA.append([[emb(i, rv(di)) for _ in range(2)] for _ in range(ng)])
            GB.append([[emb(i, rv(di)) for _ in range(2)] for _ in range(ng)])
        Y.append([rv(n) for _ in range(ng)])
        Z.append([rv(n) for _ in range(ng)])
    pts = []  # (a, b, c, kind, blockA, blockB)
    accY = {}  # (j,p) -> list over basis l of accumulated first factors
    accZ = {}
    for i, di in enumerate(dims):
        for j, dj in enumerate(dims):
            if i < nb and j < nb: continue
            for s in range(di * dj // 3):
                p, q = pairs[s % 48]
                if j < nb: p = s
                if i < nb: q = s
                ca = rv(len(GA[i][q])); cb = rv(len(GB[j][p]))
                a = [sum(c * e[x] for c, e in zip(ca, GA[i][q])) for x in range(n)]
                b = [sum(c * f[x] for c, f in zip(cb, GB[j][p])) for x in range(n)]
                c = [Y[j][p][x] + Z[i][q][x] for x in range(n)]
                pts.append((a, b, c, 'o', i, j))
                ay = accY.setdefault((j, p), [[0] * n for _ in cb])
                for l, cf in enumerate(cb):
                    for x in range(n): ay[l][x] += cf * a[x]
                az = accZ.setdefault((i, q), [[0] * n for _ in ca])
                for l, cf in enumerate(ca):
                    for x in range(n): az[l][x] += cf * b[x]
    for (j, p), ay in sorted(accY.items()):
        for l, f in enumerate(GB[j][p]):
            pts.append(([-x for x in ay[l]], f, Y[j][p], 'y', None, j))
    for (i, q), az in sorted(accZ.items()):
        for l, e in enumerate(GA[i][q]):
            pts.append((e, [-x for x in az[l]], Z[i][q], 'z', i, None))
    H = sum(bnd); Q = sum(h * h for h in bnd)
    if H:
        blk = lambda x: next(k for k in range(nb) if off[k] <= x < off[k] + dims[k])
        W = [rv(n) for _ in range(H + d)]
        unit = lambda x: [1 if y == x else 0 for y in range(n)]
        diag = [[0] * n for _ in range(H)]
        for x in range(H):
            for w in W:
                pts.append((unit(x), unit(x), w, 'u', blk(x), blk(x)))
                for k in range(n): diag[x][k] += w[k]
        for x in range(H):
            for y in range(H):
                c = diag[x] if x == y else [0] * n
                pts.append(([-v for v in unit(x)], unit(y), c, 'r', blk(x), blk(y)))
    L = 48 * m * m + 8 * H * m + 28 * m + 8 * Q + 2 * H * H + 12 * H
    assert len(pts) == L, (len(pts), L)
    return n, dims, off, pts

def zero_sum(n, pts):
    T = np.zeros((n, n, n), dtype=object)
    for a, b, c, *_ in pts:
        A = np.array(a, dtype=object); B = np.array(b, dtype=object); C = np.array(c, dtype=object)
        T += A[:, None, None] * B[None, :, None] * C[None, None, :]
    return not np.any(T)

def cell_rank(n, dims, off, pts, i, j):
    di, dj = dims[i], dims[j]
    rows = di * dj * n
    def idx(x, y, z): return (x * dj + y) * n + z
    cols = []
    for a, b, c, kind, bi, bj in pts:
        aa = a[off[i]:off[i] + di]; bb = b[off[j]:off[j] + dj]
        # A-direction derivatives (A_i component) when b lies in B_j only
        if bj == j and kind in ('o', 'y', 'u'):
            for x in range(di):
                col = [0] * rows
                for y in range(dj):
                    if bb[y]:
                        for z in range(n): col[idx(x, y, z)] = bb[y] * c[z]
                cols.append(col)
        if bi == i and kind in ('o', 'z', 'u'):
            for y in range(dj):
                col = [0] * rows
                for x in range(di):
                    if aa[x]:
                        for z in range(n): col[idx(x, y, z)] = aa[x] * c[z]
                cols.append(col)
        if bi == i and bj == j and kind in ('o', 'r'):
            for z in range(n):
                col = [0] * rows
                for x in range(di):
                    for y in range(dj):
                        if aa[x] and bb[y]: col[idx(x, y, z)] = aa[x] * bb[y]
                cols.append(col)
    M = nmod_mat([[v % PR for v in col] for col in cols], PR)
    return M.rank(), rows, len(cols)

if __name__ == '__main__':
    m = int(sys.argv[1]); bnd = [int(x) for x in sys.argv[2].split(',')] if len(sys.argv) > 2 and sys.argv[2] else []
    seed = int(sys.argv[3]) if len(sys.argv) > 3 else 4242
    n, dims, off, pts = build(m, bnd, seed)
    zs = zero_sum(n, pts)
    print(f"n={n} m={m} bnd={bnd} length={len(pts)} zero_sum={zs}", flush=True)
    ok = zs
    nb = len(bnd)
    # cells up to symmetry of indices among equal-type blocks: check all cells
    for i in range(len(dims)):
        for j in range(len(dims)):
            r, rows, nc = cell_rank(n, dims, off, pts, i, j)
            ok &= (r == rows)
            print(f"  cell ({i},{j}) dims {dims[i]}x{dims[j]}: rank {r}/{rows} (cols {nc})", flush=True)
    print("ALL OK" if ok else "FAIL", flush=True)
