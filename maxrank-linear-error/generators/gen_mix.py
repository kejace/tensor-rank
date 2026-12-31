"""Generate the Lean eliminations (MixCells*.lean) and specializations (MixSpec*.lean)
for the mixed-block family from seeds_mixed.json, using mixproof.py for the cell columns."""
import os, sys, json, numpy as np, flint
from fractions import Fraction
from math import lcm
here = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, here)
from mixproof import Cfg, blocks_mats, rel, rows_of, splus

D = json.load(open(os.path.join(here, 'seeds_mixed.json')))

def tup(x):
    return tuple(tup(y) for y in x) if isinstance(x, list) else x

def conv_TD(TD):
    return {k: {int(s): np.array(v, dtype=np.int64) for s, v in TD[k].items()} for k in TD}

def conv_D(XD):
    out = dict(la=list(XD['la']), mu=list(XD['mu']))
    out['p'] = [[np.array(v, dtype=np.int64) for v in r] for r in XD['p']]
    out['q'] = [[np.array(v, dtype=np.int64) for v in r] for r in XD['q']]
    return out

def uty_of(ty):
    return ty if ty[:2] == 'xx' else ty[:2] + 'o'

def setup(ty, t, par, extra):
    ti, tj, dg = ty[0], ty[1], ty[2] == 'd'
    nstd = (1 if dg else 2) if (ti == 's' and tj == 's') else ((ti == 's') + (tj == 's'))
    cfg = Cfg(nstd + par + 2 * extra, t)
    i0 = 0 if ti == 's' else cfg.m
    j0 = i0 if dg else ((1 if ti == 's' else 0) if tj == 's' else (cfg.m if ti == 's' else cfg.m + 1))
    return cfg, i0, j0

# ---------------------------------------------------------------- naming
def kind(cfg, k): return 's' if k < cfg.m else 'x'
def BL(nm, kd): return f"(.inl {nm})" if kd == 's' else f"(.inr {nm})"
def COORD(nm, kd, x): return f".inl ({nm}, {x})" if kd == 's' else f".inr ({nm}, {x})"
def ORD(I, ki, J, kj, s):
    if ki == 's' and kj == 's': return f".inl (({I}, {J}), {s})"
    tau = {0: 0, 2: 1}[s]
    if ki == 's': return f".inr (.inl ({I}, {J}), {tau})"
    if kj == 's': return f".inr (.inr (.inl ({I}, {J})), {tau})"
    return f".inr (.inr (.inr ({I}, {J})), {tau})"

def vs(v): return '![' + ', '.join(str(int(x)) for x in v) + ']'
def pad3(v): v = [int(x) for x in v]; return v + [0] * (3 - len(v))

def lin_form(coeffs, atoms):
    parts = []
    for cf, at in zip(coeffs, atoms):
        cf = int(cf)
        if cf == 0: continue
        parts.append(at if cf == 1 else f"({cf}) * {at}")
    return ' + '.join(parts) if parts else '0'

def solve(E, eqnames):
    n = len(E); assert all(len(r) == n for r in E)
    M = flint.fmpq_mat([[int(x) for x in row] for row in E]).transpose()
    det = int(flint.fmpz_mat([[int(x) for x in row] for row in E]).det()); assert det != 0
    Minv = M.inv()  # atoms x eqs inverse: x = M^{-1} 0 ... we need rows of inverse of M^T
    out = []
    for u in range(n):
        # coefficients c with sum_i c_i E_i = e_u  <=>  M c = e_u
        c = [Minv[u2, u] for u2 in range(n)] if False else None
        rhs = flint.fmpq_mat(n, 1, [1 if i == u else 0 for i in range(n)])
        sol = M.solve(rhs)
        den = 1
        for i in range(n): den = lcm(den, int(sol[i, 0].q))
        terms = []
        for i in range(n):
            v = sol[i, 0] * den; assert v.q == 1; v = int(v.p)
            if v: terms.append(f"({v}) * {eqnames[i]}")
        out.append((den, ' + '.join(terms)))
    return out, det

SIMP = ("orow, ocol, olab, pxRow, pxCol, qA, qB, qC_eq, exC_l, exC_r, exD_l, exD_r, oA, oB, Pv, Qv, exB, exC, exA, exD, dl, "
        "Matrix.cons_val, Xc_add, Xc_ebl, Xc_ebr, Xc_zero, Fin.sum_univ_three, Fin.sum_univ_two, "
        "Fin.castSucc_zero, Fin.castSucc_one, Fin.reduceEq, eq_self_iff_true, ite_true, ite_false, "
        "true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add")

def colexpr(lab, roles, I0, J0):
    """lab: relative label tuple; roles: dict role -> (name, kind); I0, J0: (name, kind)."""
    if lab[0] == '3':
        _, s, role, x = lab; nm, kd = roles[role]
        return f"(.inl ({ORD(I0[0], I0[1], J0[0], J0[1], s)}, .inr (.inr ({COORD(nm, kd, x)}))))", 'colC_eq'
    if lab[0] == '1':
        _, role, s, a = lab; nm, kd = roles[role]
        return f"(.inl ({ORD(nm, kd, J0[0], J0[1], s)}, .inl {a}))", 'colA_eq'
    if lab[0] == '2':
        _, role, s, b = lab; nm, kd = roles[role]
        return f"(.inl ({ORD(I0[0], I0[1], nm, kd, s)}, .inr (.inl {b})))", 'colB_eq'
    if lab[0] == 'xp':
        _, G, a, kk, w = lab
        if G == 0: assert kk == 'e'; E = f".inl {w}"
        else: E = {'e': f".inr {w}", 'g': ".inr 0", 'gp': ".inr 1"}[kk]
        return f"(.inr (.inl (.inl ({a}, {E}))))", 'colP_eq'
    if lab[0] == 'xq':
        _, H, b, kk, v = lab
        if H == 0: E = {'e': f".inl {v}", 'f': ".inl 0", 'fp': ".inl 1"}[kk]
        else: assert kk == 'e'; E = f".inr {v}"
        return f"(.inr (.inl (.inr ({b}, {E}))))", 'colQ_eq'
    raise ValueError(lab)

def atoms_of(cfg, i0, j0, blocks, roles_of_block):
    """atoms in rows_of order: (a, b, block coords)."""
    atoms = []
    for a in range(cfg.bs[i0]):
        for b in range(cfg.bs[j0]):
            for k in blocks:
                nm, kd = roles_of_block[k]
                for x in range(cfg.bs[k]):
                    atoms.append(f"X ({COORD(nm, kd, x)}, {a}, {b})")
    return atoms

def emit_body(cols, E, atoms, hypnames, sol):
    L = []
    simp = SIMP + ', ' + ', '.join(hypnames)
    for N, ((ce, lem), row) in enumerate(zip(cols, E)):
        L.append(f"  have e{N} : {lin_form(row, atoms)} = 0 := by")
        L.append(f"    have h' := hX {ce}")
        L.append(f"    rw [{lem}] at h'")
        L.append(f"    simp only [{simp}] at h'")
        L.append(f"    linear_combination h'")
    for u, (den, comb) in enumerate(sol):
        L.append(f"  have t{u} : {atoms[u]} = 0 := by")
        if den == 1:
            L.append(f"    linear_combination {comb}")
        else:
            L.append(f"    have hD : ({den} : K) * {atoms[u]} = 0 := by")
            L.append(f"      linear_combination {comb}")
            L.append(f"    exact (mul_eq_zero.mp hD).resolve_left (by norm_num)")
    return L

def concl(members, I0, J0):
    parts = []
    for nm, kd in members:
        cty = 'Fin 3' if kd == 's' else 'Fin 2'
        parts.append(f"(∀ (c : {cty}) (a b : Fin 3), X ({COORD(nm, kd, 'c')}, a, b) = 0)")
    return ' ∧ '.join(parts)

def final(members, I0, J0):
    tail = ("fin_cases c <;> fin_cases a <;> fin_cases b <;> "
            f"first | assumption | exact dum_zero X {BL(*I0)} {BL(*J0)} θ hX _ (by simp [dum])")
    if len(members) == 1:
        return ["  intro c a b", "  " + tail]
    return ["  refine ⟨" + ', '.join(['?_'] * len(members)) + "⟩ <;> intro c a b <;> " + tail]

# ---------------------------------------------------------------- matrices for TD
def td_defs(uty):
    TD = D['units'][uty]['TD']
    out = []
    for key, nm in (('f', 'TF'), ('fp', "TF'"), ('g', 'TG'), ('gp', "TG'")):
        rows = [pad3(TD[key][str(s)]) for s in range(3)]
        lname = f"{nm}_{uty}".replace("'", "p")
        out.append((key, lname, f"def {lname} : Fin 3 → Fin 3 → K := ![" + ', '.join(vs(r) for r in rows) + "]"))
    return out

def td_names(uty):
    return {k: n for k, n, _ in td_defs(uty)}

# ---------------------------------------------------------------- special lemmas
SNAMES = {
    # role order in S as in mixproof.splus: [i0, j0?, smalls not yet in S (in order), leftover]
}

def special_info(key):
    ty, tt, par = key.split('_'); t = int(tt[1]); par = 1 if par == 'odd' else 0
    cfg, i0, j0 = setup(ty, t, par, 0)
    S, units = splus(cfg, i0, j0); assert not units
    names = {}; xs = 1
    for k in S:
        if k == i0: names[k] = ('i0', kind(cfg, k))
        elif k == j0: names[k] = ('j0', kind(cfg, k))
        elif kind(cfg, k) == 'x': names[k] = (f"x{xs}", 'x'); xs += 1
        else: names[k] = ('ks', 's')
    return ty, t, par, cfg, i0, j0, S, names

def special(key):
    ty, t, par, cfg, i0, j0, S, names = special_info(key)
    uty = uty_of(ty); sp = D['specials'][key]
    assert sorted(sp['blocks']) == sorted(cfg.bs[k] for k in S), (key, sp['blocks'])
    TD = conv_TD(D['units'][uty]['TD']); UD = conv_D(D['units'][uty]['UD']); SD = conv_D(sp['SD'])
    P, S2, units, cols, rl, vec, spec_c, srows, ucols = blocks_mats(cfg, i0, j0, TD, UD, SD)
    assert S2 == S
    sel = [tup(c) for c in sp['columns']]
    roles = {('S', r): names[k] for r, k in enumerate(S)}
    I0 = names[i0]; J0 = names[j0]
    lcols = [colexpr(l, roles, I0, J0) for l in sel]
    E = [[int(vec[l][r]) for r in srows] for l in sel]
    atoms = atoms_of(cfg, i0, j0, S, names)
    sol, det = solve(E, [f"e{N}" for N in range(len(sel))])
    assert abs(det) == abs(sp['det']), (det, sp['det'])
    # hypotheses
    tdn = td_names(uty)
    hyps = []; hnames = []
    for k in S:
        nm, kd = names[k]
        la = 0 if k == j0 else int(P['la'][k]); mu = 0 if k == i0 else int(P['mu'][k])
        assert la == int(P['la'][k]) and mu == int(P['mu'][k])
        hyps.append(f"(hl_{nm} : θ (.lam {BL(nm, kd)}) = {la}) (hm_{nm} : θ (.mu {BL(nm, kd)}) = {mu})")
        hnames += [f"hl_{nm}", f"hm_{nm}"]
    hyps.append(f"(hf : ∀ s a, θ (.f {BL(*I0)} s a) = {tdn['f']} s a) (hf' : ∀ s a, θ (.f' {BL(*I0)} s a) = {tdn['fp']} s a)")
    hyps.append(f"(hg : ∀ s b, θ (.g {BL(*J0)} s b) = {tdn['g']} s b) (hg' : ∀ s b, θ (.g' {BL(*J0)} s b) = {tdn['gp']} s b)")
    hnames += ['hf', "hf'", 'hg', "hg'", tdn['f'], tdn['fp'], tdn['g'], tdn['gp']]
    vecs = {}
    for k in S:
        nm, kd = names[k]
        for fld, arr in (('p0', P['p'][0, k]), ('p2', P['p'][1, k]), ('q0', P['q'][0, k]), ('q1', P['q'][1, k])):
            parts = []
            for k2 in S:
                v = arr[cfg.off[k2]:cfg.off[k2] + cfg.bs[k2]]
                if any(int(x) for x in v): parts.append(f"eb {BL(*names[k2])} {vs(pad3(v))} k")
            # nothing outside S
            assert not any(int(arr[x]) for x in range(cfg.n) if not any(cfg.off[k2] <= x < cfg.off[k2] + cfg.bs[k2] for k2 in S))
            rhs = ' + '.join(parts) if parts else '0'
            vecs[(nm, fld)] = rhs
            hyps.append(f"(h{fld}_{nm} : ∀ k, θ (.{fld} {BL(nm, kd)} k) = {rhs})")
            hnames.append(f"h{fld}_{nm}")
    return dict(key=key, ty=ty, t=t, par=par, uty=uty, cfg=cfg, i0=i0, j0=j0, S=S, names=names, I0=I0, J0=J0,
                lcols=lcols, E=E, atoms=atoms, sol=sol, det=det, hyps=hyps, hnames=hnames, P=P, vecs=vecs)

def lean_name(key): return 'cS_' + key

def special_lemma(d):
    members = [d['names'][k] for k in d['S']]
    stdv = [nm for nm, kd in members if kd == 's']; smv = [nm for nm, kd in members if kd == 'x']
    vars_ = ''
    if stdv: vars_ += '(' + ' '.join(stdv) + ' : Fin m) '
    if smv: vars_ += '(' + ' '.join(smv) + ' : Fin t) '
    L = ["set_option maxHeartbeats 64000000 in",
         f"theorem {lean_name(d['key'])} {vars_}(θ : PM m t → K) (X : Row m t → K)",
         f"    (hX : ∀ c, ∑ r, X r * JM {BL(*d['I0'])} {BL(*d['J0'])} θ r c = 0)"]
    for h in d['hyps']: L.append("    " + h)
    L.append(f"    : {concl(members, d['I0'], d['J0'])} := by")
    pre, body = emit_split(lean_name(d['key']), d['lcols'], d['E'], d['atoms'], d['hnames'], d['sol'])
    L += body
    L += final(members, d['I0'], d['J0'])
    return '\n\n'.join(pre + ['\n'.join(L)])

CHUNK = 12

def emit_split(base, cols, E, atoms, hypnames, sol):
    """Main proof derives the equations e_N; the solve is done in separate
    algebraic lemmas `base_lin_p` over plain variables, CHUNK atoms each."""
    n = len(atoms)
    xs = [f"x{u}" for u in range(n)]
    L = []
    simp = SIMP + ', ' + ', '.join(hypnames)
    for N, ((ce, lem), row) in enumerate(zip(cols, E)):
        L.append(f"  have e{N} : {lin_form(row, atoms)} = 0 := by")
        L.append(f"    have h' := hX {ce}")
        L.append(f"    rw [{lem}] at h'")
        L.append(f"    simp only [{simp}] at h'")
        L.append(f"    linear_combination h'")
    pre = []
    eargs = ' '.join(f"e{N}" for N in range(len(E)))
    for p, lo in enumerate(range(0, n, CHUNK)):
        us = list(range(lo, min(n, lo + CHUNK)))
        H = ["set_option maxHeartbeats 64000000 in",
             f"theorem {base}_lin{p} ({' '.join(xs)} : K)"]
        for N, row in enumerate(E):
            H.append(f"    (e{N} : {lin_form(row, xs)} = 0)")
        H.append(f"    : {' ∧ '.join(xs[u] + ' = 0' for u in us)} := by")
        if len(us) > 1:
            H.append("  refine ⟨" + ', '.join(['?_'] * len(us)) + "⟩")
        for u in us:
            den, comb = sol[u]
            if den == 1:
                H.append(f"  · linear_combination {comb}")
            else:
                H.append(f"  · have hD : ({den} : K) * {xs[u]} = 0 := by")
                H.append(f"      linear_combination {comb}")
                H.append(f"    exact (mul_eq_zero.mp hD).resolve_left (by norm_num)")
        pre.append('\n'.join(H))
        pat = '⟨' + ', '.join(f"t{u}" for u in us) + '⟩' if len(us) > 1 else f"t{us[0]}"
        L.append(f"  obtain {pat} := {base}_lin{p} {' '.join('(' + a + ')' for a in atoms)} {eargs}")
    return pre, L

# ---------------------------------------------------------------- unit lemmas
UNIT_KEY = {'sso': 'sso_t1_even', 'sxo': 'sxo_t1_even', 'xso': 'xso_t1_even', 'xxd': 'xxd_t1_even', 'xxo': 'xxo_t2_even'}

def unit(uty):
    key = UNIT_KEY[uty]
    ty, tt, par = key.split('_'); t = int(tt[1]); par = 0
    cfg, i0, j0 = setup(ty, t, par, 1)
    sp = D['specials'][key]; un = D['units'][uty]
    TD = conv_TD(un['TD']); UD = conv_D(un['UD']); SD = conv_D(sp['SD'])
    P, S, units, cols, rl, vec, spec_c, srows, ucols = blocks_mats(cfg, i0, j0, TD, UD, SD)
    assert len(units) == 1; U = units[0]
    I0 = ('i0', kind(cfg, i0)); J0 = ('j0', kind(cfg, j0))
    names = {U[0]: ('κ1', 's'), U[1]: ('κ2', 's')}
    roles = {('U', 0): names[U[0]], ('U', 1): names[U[1]]}
    selU = set(tup(c) for c in un['columns'])
    cd = dict(cols)
    sel_l = [l for l in ucols[0] if rel(l, cfg, S, units) in selU]
    sel_r = [rel(l, cfg, S, units) for l in sel_l]
    urows = rows_of(cfg, i0, j0, U)
    E = [[int(cd[l][r]) for r in urows] for l in sel_l]
    atoms = atoms_of(cfg, i0, j0, U, names)
    lcols = [colexpr(r, roles, I0, J0) for r in sel_r]
    sol, det = solve(E, [f"e{N}" for N in range(len(sel_l))])
    assert abs(det) == abs(un['det']), (det, un['det'])
    tdn = td_names(uty)
    hyps = [f"(hl_j0 : θ (.lam {BL(*J0)}) = 0) (hm_i0 : θ (.mu {BL(*I0)}) = 0)",
            f"(hf : ∀ s a, θ (.f {BL(*I0)} s a) = {tdn['f']} s a) (hf' : ∀ s a, θ (.f' {BL(*I0)} s a) = {tdn['fp']} s a)",
            f"(hg : ∀ s b, θ (.g {BL(*J0)} s b) = {tdn['g']} s b) (hg' : ∀ s b, θ (.g' {BL(*J0)} s b) = {tdn['gp']} s b)",
            f"(hl1 : θ (.lam (.inl κ1)) = {int(P['la'][U[0]])}) (hm1 : θ (.mu (.inl κ1)) = {int(P['mu'][U[0]])})",
            f"(hl2 : θ (.lam (.inl κ2)) = {int(P['la'][U[1]])}) (hm2 : θ (.mu (.inl κ2)) = {int(P['mu'][U[1]])})",
            f"(hP0 : ∀ a b, Xc X (fun k => θ (.p0 {BL(*J0)} k)) a b = 0) (hP2 : ∀ a b, Xc X (fun k => θ (.p2 {BL(*J0)} k)) a b = 0)",
            f"(hQ0 : ∀ a b, Xc X (fun k => θ (.q0 {BL(*I0)} k)) a b = 0) (hQ1 : ∀ a b, Xc X (fun k => θ (.q1 {BL(*I0)} k)) a b = 0)"]
    hnames = ['hl_j0', 'hm_i0', 'hf', "hf'", 'hg', "hg'", tdn['f'], tdn['fp'], tdn['g'], tdn['gp'],
              'hl1', 'hm1', 'hl2', 'hm2', 'hP0', 'hP2', 'hQ0', 'hQ1']
    PO = {}; PP = {}
    for fi, (fld, arr) in enumerate((('p0', lambda k: P['p'][0, k]), ('p2', lambda k: P['p'][1, k]),
                                     ('q0', lambda k: P['q'][0, k]), ('q1', lambda k: P['q'][1, k]))):
        for r, k in enumerate(U):
            v = arr(k); oth = U[1 - r]
            own = v[cfg.off[k]:cfg.off[k] + 3]; par_ = v[cfg.off[oth]:cfg.off[oth] + 3]
            assert not any(int(v[x]) for x in range(cfg.n) if not (cfg.off[k] <= x < cfg.off[k] + 3 or cfg.off[oth] <= x < cfg.off[oth] + 3))
            PO[fi, r] = own; PP[fi, r] = par_
            nm = names[k][0]; onm = names[oth][0]
            parts = [f"eb (.inl {nm}) {vs(own)} k"] if any(int(x) for x in own) else []
            if any(int(x) for x in par_): parts.append(f"eb (.inl {onm}) {vs(par_)} k")
            hn = f"h{fld}_{nm}"
            hyps.append(f"({hn} : ∀ k, θ (.{fld} (.inl {nm}) k) = {' + '.join(parts) if parts else '0'})")
            hnames.append(hn)
    return dict(uty=uty, I0=I0, J0=J0, lcols=lcols, E=E, atoms=atoms, sol=sol, det=det, hyps=hyps, hnames=hnames,
                PO=PO, PP=PP, la=[int(P['la'][U[0]]), int(P['la'][U[1]])], mu=[int(P['mu'][U[0]]), int(P['mu'][U[1]])])

def unit_lemma(d):
    I0, J0 = d['I0'], d['J0']
    def tyof(kd): return 'Fin m' if kd == 's' else 'Fin t'
    L = ["set_option maxHeartbeats 64000000 in",
         f"theorem cU_{d['uty']} (i0 : {tyof(I0[1])}) (j0 : {tyof(J0[1])}) (κ1 κ2 : Fin m) (θ : PM m t → K) (X : Row m t → K)",
         f"    (hX : ∀ c, ∑ r, X r * JM {BL(*I0)} {BL(*J0)} θ r c = 0)"]
    for h in d['hyps']: L.append("    " + h)
    members = [('κ1', 's'), ('κ2', 's')]
    L.append(f"    : {concl(members, I0, J0)} := by")
    L += emit_body(d['lcols'], d['E'], d['atoms'], d['hnames'], d['sol'])
    L += final(members, I0, J0)
    return '\n'.join(L)

HEADER = """module

public import MaxrankLinearErrorFull.{imp}

/-!
# Eliminations for the cells of the mixed family{part}

Generated by `gen_mix.py` from `seeds_mixed.json`. A special lemma `cS_*` kills
the annihilator on the blocks of `S⁺`; a unit lemma `cU_*` kills it on a pair of
other size-3 blocks once it vanishes on `S⁺`. Each lemma only assumes the values
of the parameters that enter its equations.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Mix
open TensorRankCore BMAsymptotics

variable {{m t : ℕ}} {{K : Type*}} [Field K] [CharZero K]
"""
FOOTER = "\nend Mix\nend MaxrankLinearErrorFull\n"

BASE = """
theorem dum_zero (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K)
    (hX : ∀ c, ∑ r, X r * JM i j θ r c = 0) (r : Row m t)
    (h : (dum i r.2.1 || dum j r.2.2) = true) : X r = 0 := by
  have := hX (.inr (.inr r))
  rwa [colD_eq, if_pos h] at this

theorem qC_eq (θ : PM m t → K) (q : Ord m t) :
    qC θ q = fun k => Pv θ (olab q) (ocol q) k + Qv θ (olab q) (orow q) k := rfl
theorem exC_l (θ : PM m t → K) (j : Blk m t) (w : Fin 3) :
    exC θ j (.inl w) = fun k => θ (.p0 j k) := rfl
theorem exC_r (θ : PM m t → K) (j : Blk m t) (τ : Fin 2) :
    exC θ j (.inr τ) = fun k => θ (.p2 j k) := rfl
theorem exD_l (θ : PM m t → K) (i : Blk m t) (τ : Fin 2) :
    exD θ i (.inl τ) = fun k => θ (.q0 i k) := rfl
theorem exD_r (θ : PM m t → K) (i : Blk m t) (w : Fin 3) :
    exD θ i (.inr w) = fun k => θ (.q1 i k) := rfl
"""

# ================================================================ specializations
FLD = ['p0', 'p2', 'q0', 'q1']

def pair_defs(uty):
    d = unit(uty)
    PO = '![' + ', '.join('![' + ', '.join(vs(d['PO'][f, r]) for r in range(2)) + ']' for f in range(4)) + ']'
    PP = '![' + ', '.join('![' + ', '.join(vs(d['PP'][f, r]) for r in range(2)) + ']' for f in range(4)) + ']'
    assert d['la'] == [1, 2] and d['mu'] == [1, 2]
    return [f"def pairPO_{uty} : Fin 4 → Fin 2 → Fin 3 → K := {PO}",
            f"def pairPP_{uty} : Fin 4 → Fin 2 → Fin 3 → K := {PP}",
            f"""def pairV_{uty} (fld : Fin 4) (r : Fin m → Fin 2) (pt : Fin m → Fin m) : Blk m t → Om m t → K
  | .inl j, k => eb (.inl j) (pairPO_{uty} fld (r j)) k + eb (.inl (pt j)) (pairPP_{uty} fld (r j)) k
  | .inr _, _ => 0"""]

SPEC_BASE = """
/-- `λ` and `μ` on the paired blocks. -/
def pairLam (r : Fin m → Fin 2) : Blk m t → K
  | .inl j => ![1, 2] (r j)
  | .inr _ => 0

@[simp] theorem eb_zero3 (b : Blk m t) (k : Om m t) : eb b ![(0 : K), 0, 0] k = 0 := by
  rcases b with i | u <;> rcases k with ⟨i', c⟩ | ⟨u', c⟩ <;> simp only [eb] <;>
    (try split_ifs) <;> (try fin_cases c) <;> rfl

theorem Xc_ebl_zero (X : Row m t → K) (i : Fin m) (v : Fin 3 → K)
    (h : ∀ c a b, X (.inl (i, c), a, b) = 0) (a b : Fin 3) : Xc X (eb (.inl i) v) a b = 0 := by
  rw [Xc_ebl]; simp [h]

theorem Xc_ebr_zero (X : Row m t → K) (u : Fin t) (v : Fin 3 → K)
    (h : ∀ c a b, X (.inr (u, c), a, b) = 0) (a b : Fin 3) : Xc X (eb (.inr u) v) a b = 0 := by
  rw [Xc_ebr]; simp [h]
"""

def spec_lemma(key):
    d = special(key)
    names = d['names']; S = d['S']; I0 = d['I0']; J0 = d['J0']; P = d['P']; uty = d['uty']; i0 = d['i0']; j0 = d['j0']
    members = [names[k] for k in S]
    stdv = [nm for nm, kd in members if kd == 's']; smv = [nm for nm, kd in members if kd == 'x']
    vars_ = ''
    if stdv: vars_ += '(' + ' '.join(stdv) + ' : Fin m) '
    if smv: vars_ += '(' + ' '.join(smv) + ' : Fin t) '
    args = ' '.join(stdv + smv)
    tdn = td_names(uty)
    SP = f"sp_{key}"
    # definition
    L = [f"def {SP} {vars_}(r : Fin m → Fin 2) (pt : Fin m → Fin m) : PM m t → K"]
    def chain(var, zero_blk, vals):
        conds = [f"if {var} = {BL(*zero_blk)} then 0"]
        for k in S:
            if names[k] == zero_blk: continue
            conds.append(f"if {var} = {BL(*names[k])} then {vals[k]}")
        return ' else '.join(conds) + f" else pairLam r {var}"
    L.append("  | .lam j => " + chain('j', J0, {k: int(P['la'][k]) for k in S}))
    L.append("  | .mu i => " + chain('i', I0, {k: int(P['mu'][k]) for k in S}))
    L.append(f"  | .f i s a => if i = {BL(*I0)} then {tdn['f']} s a else 0")
    L.append(f"  | .f' i s a => if i = {BL(*I0)} then {tdn['fp']} s a else 0")
    L.append(f"  | .g j s b => if j = {BL(*J0)} then {tdn['g']} s b else 0")
    L.append(f"  | .g' j s b => if j = {BL(*J0)} then {tdn['gp']} s b else 0")
    for fi, fld in enumerate(FLD):
        var = 'j' if fld[0] == 'p' else 'i'
        conds = [f"if {var} = {BL(*names[k])} then {d['vecs'][(names[k][0], fld)]}" for k in S]
        L.append(f"  | .{fld} {var} k => " + ' else '.join(conds) + f" else pairV_{uty} {fi} r pt {var} k")
    # distinctness hypotheses
    hne = []; ne = []
    for grp in (stdv, smv):
        for x in range(len(grp)):
            for y in range(x + 1, len(grp)):
                h = f"h_{grp[x]}_{grp[y]}"; hne.append(f"({h} : {grp[x]} ≠ {grp[y]})"); ne += [h, f"Ne.symm {h}"]
    NE = (', ' + ', '.join(ne)) if ne else ''
    Sstd = '{' + ', '.join(stdv) + '}' if stdv else '∅'
    SST = f"({Sstd} : Finset (Fin m))"
    allsm = smv
    hsm = f"(hsm : ∀ u : Fin t, {' ∨ '.join(f'u = {x}' for x in allsm)})" if allsm else ''
    L += ["", "set_option maxHeartbeats 64000000 in",
          f"theorem cs_{key} {vars_}{' '.join(hne)} (r : Fin m → Fin 2) (pt : Fin m → Fin m)",
          f"    (hpair : ∀ κ ∉ {SST}, pt κ ∉ {SST} ∧ pt (pt κ) = κ ∧ r (pt κ) ≠ r κ)",
          f"    {hsm} :" if hsm else "    :",
          f"    Function.Surjective (JM {BL(*I0)} {BL(*J0)} ({SP} (K := K) {args} r pt)).mulVec := by",
          "  classical",
          "  apply matrix_surjective_of_annihilator",
          "  intro X hX",
          f"  set θ := {SP} (K := K) {args} r pt with hθ"]
    base = f"hθ, {SP}{NE}"
    named = []
    for hn in d['hnames']:
        if hn.startswith('TF') or hn.startswith('TG'): continue
        if hn in ('hf', "hf'", 'hg', "hg'"): named.append(f"({hn} := fun _ _ => by simp [{base}])")
        elif hn.startswith('hp') or hn.startswith('hq'): named.append(f"({hn} := fun _ => by simp [{base}])")
        else: named.append(f"({hn} := by simp [{base}])")
    pat = ('⟨' + ', '.join('hZ_' + nm for nm, _ in members) + '⟩') if len(members) > 1 else 'hZ_' + members[0][0]
    L.append(f"  obtain {pat} := {lean_name(key)} {args} θ X hX")
    for x in named: L.append("    " + x)
    zl = ', '.join((f"Xc_ebl_zero X _ _ hZ_{nm}" if kd == 's' else f"Xc_ebr_zero X _ _ hZ_{nm}") for nm, kd in members)
    for fld, blk in (('p0', J0), ('p2', J0), ('q0', I0), ('q1', I0)):
        L.append(f"  have h{fld.upper()} : ∀ a b, Xc X (fun k => θ (.{fld} {BL(*blk)} k)) a b = 0 := by")
        L.append(f"    intro a b")
        L.append(f"    simp only [{base}, if_true, if_false, ite_true, ite_false, eq_self_iff_true, Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq{', ' + ', '.join(ne) if ne else ''}]")
        L.append(f"    simp only [Xc_add, Xc_zero, {zl}, add_zero]")
    pb = f"hθ, {SP}, pairLam, pairV_{uty}, pairPO_{uty}, pairPP_{uty}{NE}"
    L += [f"  have key : ∀ κ1 κ2 : Fin m, κ1 ∉ {SST} → κ2 ∉ {SST} →",
          "      pt κ1 = κ2 → pt κ2 = κ1 → r κ1 = 0 → r κ2 = 1 →",
          "      (∀ (c : Fin 3) (a b : Fin 3), X (.inl (κ1, c), a, b) = 0) ∧ (∀ (c : Fin 3) (a b : Fin 3), X (.inl (κ2, c), a, b) = 0) := by",
          "    intro κ1 κ2 h1 h2' hp1 hp2 hr1 hr2",
          "    simp only [Finset.mem_insert, Finset.mem_singleton, Finset.notMem_empty, not_or, not_false_eq_true] at h1 h2'",
          f"    exact cU_{uty} {I0[0]} {J0[0]} κ1 κ2 θ X hX"]
    pn = [f"(hl_j0 := by simp [{pb}])", f"(hm_i0 := by simp [{pb}])",
          f"(hf := fun _ _ => by simp [{pb}])", f"(hf' := fun _ _ => by simp [{pb}])",
          f"(hg := fun _ _ => by simp [{pb}])", f"(hg' := fun _ _ => by simp [{pb}])",
          f"(hl1 := by simp [{pb}, h1, hr1])", f"(hm1 := by simp [{pb}, h1, hr1])",
          f"(hl2 := by simp [{pb}, h2', hr2])", f"(hm2 := by simp [{pb}, h2', hr2])",
          "(hP0 := hP0)", "(hP2 := hP2)", "(hQ0 := hQ0)", "(hQ1 := hQ1)"]
    for fld in FLD:
        pn.append(f"(h{fld}_κ1 := fun _ => by simp [{pb}, h1, hr1, hp1])")
        pn.append(f"(h{fld}_κ2 := fun _ => by simp [{pb}, h2', hr2, hp2])")
    for x in pn: L.append("      " + x)
    L += ["  funext x",
          "  obtain ⟨k, a, b⟩ := x",
          "  rcases k with ⟨κ, c⟩ | ⟨u, c⟩",
          f"  · by_cases hκ : κ ∈ {SST}"]
    if stdv:
        L += ["    · simp only [Finset.mem_insert, Finset.mem_singleton] at hκ",
              "      obtain " + ' | '.join(['rfl'] * len(stdv)) + " := hκ"]
        for nm in stdv: L.append(f"      · exact hZ_{nm} c a b")
    else:
        L += ["    · simp at hκ"]
    L += ["    obtain ⟨hpt, hptpt, hr⟩ := hpair κ hκ",
          "    rcases Ten.fin2_cases (r κ) with h0 | h1",
          "    · have h1' : r (pt κ) = 1 := by rcases Ten.fin2_cases (r (pt κ)) with h | h <;> simp_all",
          "      exact (key κ (pt κ) hκ hpt rfl hptpt h0 h1').1 c a b",
          "    · have h0' : r (pt κ) = 0 := by rcases Ten.fin2_cases (r (pt κ)) with h | h <;> simp_all",
          "      exact (key (pt κ) κ hpt hκ hptpt rfl h0' h1).2 c a b"]
    if allsm:
        L += ["  · obtain " + ' | '.join(['rfl'] * len(allsm)) + " := hsm u"]
        for nm in allsm: L.append(f"    · exact hZ_{nm} c a b")
    else:
        L += ["  · exact u.elim0"]
    return '\n'.join(L)


if __name__ == '__main__':
    what = sys.argv[1]
    if what == 'base':
        L = [HEADER.format(imp='MixCell', part=': data').replace(' [CharZero K]', '')]
        L.append(BASE)
        for uty in ['sso', 'sxo', 'xso', 'xxd', 'xxo']:
            for _, _, df in td_defs(uty): L.append(df)
        print('\n'.join(L) + FOOTER)
    elif what == 'unit':
        L = [HEADER.format(imp='MixCellsBase', part=': units')]
        for uty in ['sso', 'sxo', 'xso', 'xxd', 'xxo']:
            d = unit(uty); print(f"-- unit {uty}: det {d['det']} atoms {len(d['atoms'])}", file=sys.stderr)
            L.append(unit_lemma(d))
        print('\n\n'.join(L) + FOOTER)
    elif what == 'specbase':
        L = [HEADER.format(imp='MixCellsU', part=': specialization data').replace(' [CharZero K]', '').replace('MixCellsU', 'MixCellsBase')]
        L.append(SPEC_BASE)
        for uty in ['sso', 'sxo', 'xso', 'xxd', 'xxo']:
            L += pair_defs(uty)
        print('\n\n'.join(L) + FOOTER)
    elif what.startswith('spec:'):
        keys = what[5:].split(',')
        L = [HEADER.format(imp='MixSpecBase', part=f": specializations {', '.join(keys)}").replace('import MaxrankLinearErrorFull.MixSpecBase', 'import MaxrankLinearErrorFull.MixSpecBase\npublic import MaxrankLinearErrorFull.MixCellsU\npublic import MaxrankLinearErrorFull.MixCellsS\npublic import MaxrankLinearErrorFull.Spec10')]
        for key in keys:
            L.append(spec_lemma(key))
        print('\n\n'.join(L) + FOOTER)
    else:
        keys = what.split(',')
        L = [HEADER.format(imp='MixCellsBase', part=f": {', '.join(keys)}")]
        for key in keys:
            d = special(key); print(f"-- {key}: det {d['det']} atoms {len(d['atoms'])}", file=sys.stderr)
            L.append(special_lemma(d))
        print('\n\n'.join(L) + FOOTER)

