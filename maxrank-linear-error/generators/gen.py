"""Generate Lean elimination lemmas for the 10m cells (special groups D, B, D+, B+ and the pair group)."""
import sys, json, numpy as np, flint
sys.argv = ['check10.py', __import__('os').path.join(__import__('os').path.dirname(__file__),'seeds10b.json'), '1']
import importlib.util
spec_ = importlib.util.spec_from_file_location('c10', __import__('os').path.join(__import__('os').path.dirname(__file__),'check10.py'))
c10 = importlib.util.module_from_spec(spec_); spec_.loader.exec_module(c10)
E3 = c10.E3; k3 = c10.k3

SIMP = ("pointRow, pointCol, localU, localV, localW_bilin10, bilin10, Pv, Qv, exB, exC, Matrix.cons_val, "
        "Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Fin.sum_univ_two, Fin.reduceEq, "
        "eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, "
        "add_zero, zero_add, I3, Fp, Gp")

def vecstr(v):
    return '![' + ', '.join(str(int(x)) for x in v) + ']'

def hyp_vec(theta_name, field, blk, names, vecs):
    """θ (.field blk k) = Σ extendBlock name v k"""
    terms = [f"extendBlock {n} {vecstr(v)} k" for n, v in zip(names, vecs) if any(int(x) for x in v)]
    rhs = ' + '.join(terms) if terms else '0'
    return f"(∀ k, θ (.{field} {blk} k) = {rhs})"

def lean_atom(name, c, a, b):
    return f"X (blockCoordEquiv m ({name}, {c}), {a}, {b})"

def lin_form(coeffs, atoms):
    parts = []
    for cf, at in zip(coeffs, atoms):
        cf = int(cf)
        if cf == 0: continue
        parts.append(at if cf == 1 else f"({cf}) * {at}")
    return ' + '.join(parts) if parts else '0'

def eqs_from_cols(cols, rowblocks_pos, rowblock_names, m):
    """cols: list of (tensor[3,3,3m], lean_col, lemma). Returns E (eq x atom) and atom strings."""
    atoms = []; idx = []
    for p, nm in zip(rowblocks_pos, rowblock_names):
        for c in range(3):
            for a in range(3):
                for b in range(3):
                    atoms.append(lean_atom(nm, c, a, b)); idx.append((a, b, 3 * p + c))
    E = [[T[a, b, k] for (a, b, k) in idx] for T, _, _ in cols]
    return E, atoms

def solve(E, atoms, eqnames):
    n = len(atoms); assert len(E) == n, (len(E), n)
    M = flint.fmpq_mat([[int(x) for x in row] for row in E]).transpose()  # atoms x eqs
    out = []
    det = flint.fmpz_mat([[int(x) for x in row] for row in E]).det()
    assert det != 0
    for u in range(n):
        rhs = flint.fmpq_mat(n, 1, [1 if i == u else 0 for i in range(n)])
        c = M.solve(rhs)
        den = 1
        for i in range(n): den = int(flint.fmpz(c[i, 0].q).lcm(den)) if hasattr(flint.fmpz(1), 'lcm') else np.lcm(den, int(c[i, 0].q))
        k = int(den).bit_length() - 1; assert 2 ** k == den, den
        terms = []
        for i in range(n):
            v = c[i, 0] * den
            assert v.q == 1
            v = int(v.p)
            if v: terms.append(f"({v}) * {eqnames[i]}")
        out.append((k, ' + '.join(terms)))
    return out, int(det)

def emit_eqs(cols, E, atoms, extra_simp):
    lines = []
    for N, ((T, col, lem), row) in enumerate(zip(cols, E)):
        hx = 'hXE' if lem == 'colE_eq' else 'hXB'
        lines.append(f"  have e{N} : {lin_form(row, atoms)} = 0 := by")
        lines.append(f"    have h' := {hx} {col}")
        lines.append(f"    rw [{lem}] at h'")
        lines.append(f"    simp only [{SIMP}{extra_simp}] at h'")
        lines.append(f"    linear_combination h'")
    return lines

def emit_solutions(sol, atoms, tname='t'):
    lines = []
    for u, (k, comb) in enumerate(sol):
        lines.append(f"  have {tname}{u} : {atoms[u]} = 0 := by")
        lines.append(f"    have hD : (2 : K) ^ {k} * {atoms[u]} = 0 := by")
        lines.append(f"      linear_combination {comb}")
        lines.append(f"    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)")
    return lines

def special(case):
    m_, i0, j0 = {'D': (1, 0, 0), 'B': (2, 0, 1), 'Dp': (2, 0, 0), 'Bp': (3, 0, 1)}[case]
    C, Sp, pairs, key = c10.spec(m_, i0, j0)
    assert not pairs
    diag = (i0 == j0)
    names = {0: 'i0'}
    if not diag: names[1] = 'j0'
    if case in ('Dp', 'Bp'): names[Sp[-1]] = 'ks'
    J0 = 'i0' if diag else 'j0'
    cols = []
    for t in range(3):
        for k in Sp:
            for e in range(3):
                T = k3(C.a(i0, j0, t)[3*i0:3*i0+3], C.b(i0, j0, t)[3*j0:3*j0+3], np.eye(3*m_, dtype=int)[3*k+e].astype(object))
                cols.append((T, f"(Sum.inl ((i0, {J0}), {t}), Sum.inr (Sum.inr (blockCoordEquiv m ({names[k]}, {e}))))", 'colC_eq'))
    for k in Sp:
        for t in range(3):
            for e in range(3):
                if not (k == i0 and e == t):
                    T = k3(E3[e], C.b(k, j0, t)[3*j0:3*j0+3], C.c(k, j0, t))
                    cols.append((T, f"(Sum.inl (({names[k]}, {J0}), {t}), Sum.inl {e})", 'colA_eq'))
    for k in Sp:
        for t in range(3):
            for e in range(3):
                if not (k == j0 and e == t):
                    T = k3(C.a(i0, k, t)[3*i0:3*i0+3], E3[e], C.c(i0, k, t))
                    cols.append((T, f"(Sum.inl ((i0, {names[k]}), {t}), Sum.inr (Sum.inl {e}))", 'colB_eq'))
    for w in c10.SD['special'][key]['cancel']:
        if w[0] == 'xp0':
            T = k3(E3[w[1]], E3[w[2]], C.p[0][j0]); col = f"({w[1]}, Sum.inl {w[2]})"
        elif w[0] == 'xp2g':
            T = k3(E3[w[1]], C.g[j0][2], C.p[2][j0]); col = f"({w[1]}, Sum.inr 0)"
        else:
            T = k3(E3[w[1]], C.gp[j0][2], C.p[2][j0]); col = f"({w[1]}, Sum.inr 1)"
        cols.append((T, col, 'colE_eq'))
    E, atoms = eqs_from_cols(cols, Sp, [names[k] for k in Sp], m_)
    sol, det = solve(E, atoms, [f"e{N}" for N in range(len(cols))])
    # hypotheses
    blk = [names[k] for k in Sp]
    hyps = []
    hyps.append(f"(hl_{J0} : θ (.lam {J0}) = 0) (hm_i0 : θ (.mu i0) = 0)")
    if not diag: hyps.append("(hl_i0 : θ (.lam i0) = 1) (hm_j0 : θ (.mu j0) = 1)")
    if case in ('Dp', 'Bp'):
        hyps.append(f"(hl_ks : θ (.lam ks) = {int(C.la[Sp[-1]])}) (hm_ks : θ (.mu ks) = {int(C.mu[Sp[-1]])})")
    hyps.append("(hf : ∀ s a, θ (.f i0 s a) = I3 s a) (hf' : ∀ s a, θ (.f' i0 s a) = Fp s a)")
    hyps.append(f"(hg : ∀ s b, θ (.g {J0} s b) = I3 s b) (hg' : ∀ s b, θ (.g' {J0} s b) = Gp s b)")
    hnames = ['hl_'+J0, 'hm_i0', 'hf', "hf'", 'hg', "hg'"] + ([] if diag else ['hl_i0', 'hm_j0']) + (['hl_ks', 'hm_ks'] if case in ('Dp', 'Bp') else [])
    for fld, arr in (('p0', C.p[0]), ('p2', C.p[2]), ('q0', C.q[0]), ('q1', C.q[1])):
        for k in Sp:
            hn = f"h{fld}_{names[k]}"
            hyps.append(f"({hn} : " + hyp_vec('θ', fld, names[k], blk, [arr[k][3*p:3*p+3] for p in Sp])[1:])
            hnames.append(hn)
    return dict(cols=cols, E=E, atoms=atoms, sol=sol, det=det, hyps=hyps, hnames=hnames, blk=blk, J0=J0)

def pair():
    C, Sp, pairs, key = c10.spec(4, 0, 0)
    i0 = j0 = 0
    U = pairs[0]; names = {U[0]: 'κ1', U[1]: 'κ2'}
    I = np.eye(12, dtype=int)
    cols = []
    for t in range(3):
        for k in U:
            for e in range(3):
                T = k3(C.a(i0, j0, t)[0:3], C.b(i0, j0, t)[0:3], I[3*k+e].astype(object))
                cols.append((T, f"(Sum.inl ((i0, j0), {t}), Sum.inr (Sum.inr (blockCoordEquiv m ({names[k]}, {e}))))", 'colC_eq'))
    for k in U:
        for t in range(3):
            for e in range(3):
                T = k3(E3[e], C.b(k, j0, t)[0:3], C.c(k, j0, t))
                cols.append((T, f"(Sum.inl (({names[k]}, j0), {t}), Sum.inl {e})", 'colA_eq'))
    for k in U:
        for t in range(3):
            for e in range(3):
                T = k3(C.a(i0, k, t)[0:3], E3[e], C.c(i0, k, t))
                cols.append((T, f"(Sum.inl ((i0, {names[k]}), {t}), Sum.inr (Sum.inl {e}))", 'colB_eq'))
    E, atoms = eqs_from_cols(cols, U, [names[k] for k in U], 4)
    sol, det = solve(E, atoms, [f"e{N}" for N in range(len(cols))])
    hyps = ["(hl_j0 : θ (.lam j0) = 0) (hm_i0 : θ (.mu i0) = 0)",
            "(hf : ∀ s a, θ (.f i0 s a) = I3 s a) (hf' : ∀ s a, θ (.f' i0 s a) = Fp s a)",
            "(hg : ∀ s b, θ (.g j0 s b) = I3 s b) (hg' : ∀ s b, θ (.g' j0 s b) = Gp s b)",
            "(hl1 : θ (.lam κ1) = 1) (hm1 : θ (.mu κ1) = 1) (hl2 : θ (.lam κ2) = 2) (hm2 : θ (.mu κ2) = 2)",
            "(hP0 : ∀ a b, Xc X (fun k => θ (.p0 j0 k)) a b = 0) (hP2 : ∀ a b, Xc X (fun k => θ (.p2 j0 k)) a b = 0)",
            "(hQ0 : ∀ a b, Xc X (fun k => θ (.q0 i0 k)) a b = 0) (hQ1 : ∀ a b, Xc X (fun k => θ (.q1 i0 k)) a b = 0)"]
    hnames = ['hl_j0', 'hm_i0', 'hf', "hf'", 'hg', "hg'", 'hl1', 'hm1', 'hl2', 'hm2', 'hP0', 'hP2', 'hQ0', 'hQ1']
    for fld, arr in (('p0', C.p[0]), ('p2', C.p[2]), ('q0', C.q[0]), ('q1', C.q[1])):
        for k in U:
            hn = f"h{fld}_{names[k]}"
            hyps.append(f"({hn} : " + hyp_vec('θ', fld, names[k], ['κ1', 'κ2'], [arr[k][3*p:3*p+3] for p in U])[1:])
            hnames.append(hn)
    return dict(cols=cols, E=E, atoms=atoms, sol=sol, det=det, hyps=hyps, hnames=hnames, blk=['κ1', 'κ2'])

def lemma(name, data, vars_, concl, final):
    L = ["set_option maxHeartbeats 16000000 in",
         f"theorem {name} (h2 : (2 : K) ≠ 0) {vars_} (θ : P10 m → K) (X : BlockRow m → K)",
         f"    (hXB : ∀ c, ∑ r, X r * blockJac i0 {data.get('J0','j0')} (bilin10 θ) r c = 0)"]
    if any(l == 'colE_eq' for _, _, l in data['cols']):
        L.append(f"    (hXE : ∀ c, ∑ r, X r * exM {data.get('J0','j0')} θ r c = 0)")
    for h in data['hyps']: L.append("    " + h)
    L.append(f"    : {concl} := by")
    L += emit_eqs(data['cols'], data['E'], data['atoms'], ', ' + ', '.join(data['hnames']))
    L += emit_solutions(data['sol'], data['atoms'])
    L += final
    return '\n'.join(L)

if __name__ == '__main__':
    which = sys.argv_w = __import__('os').environ.get('WHICH', 'D,B,Dp,Bp,P').split(',')
    out = []
    for w in which:
        if w == 'P':
            d = pair()
            concl = "∀ c a b, X (blockCoordEquiv m (κ1, c), a, b) = 0 ∧ X (blockCoordEquiv m (κ2, c), a, b) = 0"
            out.append(lemma('cellPair', d, '(i0 j0 κ1 κ2 : Fin m)', concl,
                             ["  intro c a b", "  fin_cases c <;> fin_cases a <;> fin_cases b <;> exact ⟨by assumption, by assumption⟩"]))
        else:
            d = special(w)
            vs = {'D': '(i0 : Fin m)', 'B': '(i0 j0 : Fin m)', 'Dp': '(i0 ks : Fin m)', 'Bp': '(i0 j0 ks : Fin m)'}[w]
            concl = "∀ c a b, " + ' ∧ '.join(f"X (blockCoordEquiv m ({n}, c), a, b) = 0" for n in d['blk'])
            fin = ["  intro c a b", "  fin_cases c <;> fin_cases a <;> fin_cases b <;> " +
                   ("assumption" if len(d['blk']) == 1 else "exact ⟨" + ', '.join(['by assumption'] * len(d['blk'])) + "⟩")]
            out.append(lemma('cellS_' + w, d, vs, concl, fin))
        print(f"-- {w}: det {d['det']}", file=sys.stderr)
    print('\n\n'.join(out))
