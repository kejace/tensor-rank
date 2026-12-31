"""Generate Spec10.lean: the specializations of the four cases and the cell surjectivity lemmas."""
import os, sys
sys.argv_save = list(sys.argv)
here = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, here)
import gen
c10 = gen.c10
FLD = ['p0', 'p2', 'q0', 'q1']

def vs(v): return '![' + ', '.join(str(int(x)) for x in v) + ']'

def rhs(names, vecs):
    t = [f"extendBlock {n} {vs(v)} k" for n, v in zip(names, vecs) if any(int(x) for x in v)]
    return ' + '.join(t) if t else '0'

# pair data
Cp, Spp, pairsp, _ = c10.spec(4, 0, 0); U = pairsp[0]
PO = {}; PP = {}
for fi, f in enumerate(FLD):
    arr = {'p0': Cp.p[0], 'p2': Cp.p[2], 'q0': Cp.q[0], 'q1': Cp.q[1]}[f]
    for r, k in enumerate(U):
        own = arr[k][3*k:3*k+3]; oth = U[1-r]; par = arr[k][3*oth:3*oth+3]
        PO[fi, r] = own; PP[fi, r] = par
lam_pair = [int(Cp.la[U[0]]), int(Cp.la[U[1]])]; mu_pair = [int(Cp.mu[U[0]]), int(Cp.mu[U[1]])]
assert lam_pair == [1, 2] and mu_pair == [1, 2]

out = []
out.append("def pairPO : Fin 4 → Fin 2 → Fin 3 → K := ![" + ', '.join('![' + ', '.join(vs(PO[f, r]) for r in range(2)) + ']' for f in range(4)) + "]")
out.append("def pairPP : Fin 4 → Fin 2 → Fin 3 → K := ![" + ', '.join('![' + ', '.join(vs(PP[f, r]) for r in range(2)) + ']' for f in range(4)) + "]")
out.append("""
/-- The pair part of a third-factor vector: block `j` and its partner `pt j`. -/
def pairP (fld : Fin 4) (r : Fin m → Fin 2) (pt : Fin m → Fin m) (j : Fin m) (k : Fin (3 * m)) : K :=
  extendBlock j (pairPO fld (r j)) k + extendBlock (pt j) (pairPP fld (r j)) k

theorem extendBlock_zero3 (i : Fin m) (k : Fin (3 * m)) : extendBlock i ![(0 : K), 0, 0] k = 0 := by
  rw [extendBlock_apply']
  split_ifs
  · generalize ((blockCoordEquiv m).symm k).2 = c
    fin_cases c <;> rfl
  · rfl

theorem Xc_eq_zero_of (X : BlockRow m → K) (i : Fin m) (v : Fin 3 → K)
    (h : ∀ c a b, X (blockCoordEquiv m (i, c), a, b) = 0) (a b : Fin 3) :
    Xc X (extendBlock i v) a b = 0 := by
  rw [Xc_extendBlock]; simp [h]

theorem fin2_cases (x : Fin 2) : x = 0 ∨ x = 1 := by
  rcases x with ⟨x, hx⟩; interval_cases x <;> simp

/-- A pairing of the blocks outside `S`. -/
theorem exists_pairing (S : Finset (Fin m)) (h : Even Sᶜ.card) :
    ∃ (r : Fin m → Fin 2) (pt : Fin m → Fin m),
      ∀ κ ∉ S, pt κ ∉ S ∧ pt (pt κ) = κ ∧ r (pt κ) ≠ r κ := by
  classical
  obtain ⟨t, ht⟩ := h
  have hc : Fintype.card {x // x ∈ Sᶜ} = Fintype.card (Fin t × Fin 2) := by
    simp only [Fintype.card_coe, Fintype.card_prod, Fintype.card_fin, ht]; ring
  let e : {x // x ∈ Sᶜ} ≃ Fin t × Fin 2 := Fintype.equivOfCardEq hc
  let f : {x // x ∈ Sᶜ} → {x // x ∈ Sᶜ} := fun x => e.symm ((e x).1, (e x).2.rev)
  have hff : ∀ x, f (f x) = x := by intro x; simp [f, Fin.rev_rev]
  have hgf : ∀ x, (e (f x)).2 = (e x).2.rev := by intro x; simp [f]
  let pt : Fin m → Fin m := fun κ => if hκ : κ ∈ Sᶜ then (f ⟨κ, hκ⟩).1 else κ
  let r : Fin m → Fin 2 := fun κ => if hκ : κ ∈ Sᶜ then (e ⟨κ, hκ⟩).2 else 0
  have hpt : ∀ x : {x // x ∈ Sᶜ}, pt x.1 = (f x).1 := fun x => dif_pos x.2
  have hr : ∀ x : {x // x ∈ Sᶜ}, r x.1 = (e x).2 := fun x => dif_pos x.2
  refine ⟨r, pt, fun κ hκS => ?_⟩
  have hκ : κ ∈ Sᶜ := Finset.mem_compl.mpr hκS
  have h1 : pt κ = (f ⟨κ, hκ⟩).1 := hpt ⟨κ, hκ⟩
  refine ⟨?_, ?_, ?_⟩
  · rw [h1]; exact Finset.mem_compl.mp (f ⟨κ, hκ⟩).2
  · rw [h1, hpt (f ⟨κ, hκ⟩), hff]
  · rw [h1, hr (f ⟨κ, hκ⟩), hgf, show r κ = (e ⟨κ, hκ⟩).2 from hr ⟨κ, hκ⟩]
    generalize (e ⟨κ, hκ⟩).2 = y
    rcases fin2_cases y with rfl | rfl <;> decide
""")

CASES = {
 'D':  dict(vars='(i0 : Fin m)', blk=['i0'], J0='i0', S='{i0}', ne=[], hne='', lamks=None),
 'B':  dict(vars='(i0 j0 : Fin m)', blk=['i0', 'j0'], J0='j0', S='{i0, j0}', ne=['h'], hne='(h : i0 ≠ j0)', lamks=None),
 'Dp': dict(vars='(i0 ks : Fin m)', blk=['i0', 'ks'], J0='i0', S='{i0, ks}', ne=['hk'], hne='(hk : ks ≠ i0)', lamks=1),
 'Bp': dict(vars='(i0 j0 ks : Fin m)', blk=['i0', 'j0', 'ks'], J0='j0', S='{i0, j0, ks}', ne=['h', 'hk', 'hk2'],
            hne='(h : i0 ≠ j0) (hk : ks ≠ i0) (hk2 : ks ≠ j0)', lamks=-1),
}

def spec_def(case):
    cd = CASES[case]; d = gen.special(case)
    m_, i0, j0 = {'D': (1, 0, 0), 'B': (2, 0, 1), 'Dp': (2, 0, 0), 'Bp': (3, 0, 1)}[case]
    C, Sp, _, _ = c10.spec(m_, i0, j0)
    names = cd['blk']; J0 = cd['J0']; diag = (J0 == 'i0')
    args = ' '.join(names)
    L = [f"def spec{case} {cd['vars']} (r : Fin m → Fin 2) (pt : Fin m → Fin m) : P10 m → K"]
    def lamline(var, zero_at, one_at):
        conds = [f"if {var} = {zero_at} then 0"]
        if one_at: conds.append(f"if {var} = {one_at} then 1")
        if cd['lamks'] is not None: conds.append(f"if {var} = ks then {cd['lamks']}")
        return ' else '.join(conds) + f" else ![1, 2] (r {var})"
    L.append(f"  | .lam j => " + lamline('j', J0, None if diag else 'i0'))
    L.append(f"  | .mu i => " + lamline('i', 'i0', None if diag else 'j0'))
    L.append("  | .f i s a => if i = i0 then I3 s a else 0")
    L.append("  | .f' i s a => if i = i0 then Fp s a else 0")
    L.append(f"  | .g j s b => if j = {J0} then I3 s b else 0")
    L.append(f"  | .g' j s b => if j = {J0} then Gp s b else 0")
    for fi, (fld, arr) in enumerate((('p0', C.p[0]), ('p2', C.p[2]), ('q0', C.q[0]), ('q1', C.q[1]))):
        var = 'j' if fld[0] == 'p' else 'i'
        conds = []
        for pos, k in enumerate(Sp):
            conds.append(f"if {var} = {names[pos]} then {rhs(names, [arr[k][3*p:3*p+3] for p in Sp])}")
        L.append(f"  | .{fld} {var} k => " + ' else '.join(conds) + f" else pairP {fi} r pt {var} k")
    return '\n'.join(L), d

def cell_lemma(case):
    cd = CASES[case]; sdef, d = spec_def(case)
    names = cd['blk']; J0 = cd['J0']; args = ' '.join(names)
    ineq = ' '.join(f"{h} (Ne.symm {h})" for h in cd['ne']).split()
    ineqs = ', '.join(sum([[h, f"Ne.symm {h}"] for h in cd['ne']], []))
    SP = f"spec{case}"
    simpset = f"{SP}" + (', ' + ineqs if ineqs else '')
    L = [sdef, "", "set_option maxHeartbeats 16000000 in",
         f"theorem cell_surj_{case} (h2 : (2 : K) ≠ 0) {cd['vars']} {cd['hne']} (r : Fin m → Fin 2) (pt : Fin m → Fin m)",
         f"    (hpair : ∀ κ ∉ ({cd['S']} : Finset (Fin m)), pt κ ∉ ({cd['S']} : Finset (Fin m)) ∧ pt (pt κ) = κ ∧ r (pt κ) ≠ r κ) :",
         f"    Function.Surjective (J10 i0 {J0} ({SP} (K := K) {args} r pt)).mulVec := by",
         "  classical",
         "  apply matrix_surjective_of_annihilator",
         "  intro X hX",
         f"  set θ := {SP} (K := K) {args} r pt with hθ",
         f"  have hXB : ∀ c, ∑ r, X r * blockJac i0 {J0} (bilin10 θ) r c = 0 := fun c => by",
         "    simpa only [J10, Matrix.fromCols_apply_inl] using hX (Sum.inl c)",
         f"  have hXE : ∀ c, ∑ r, X r * exM {J0} θ r c = 0 := fun c => by",
         "    simpa only [J10, Matrix.fromCols_apply_inr] using hX (Sum.inr c)"]
    named = []
    for hn in d['hnames']:
        if hn in ('hf', "hf'", 'hg', "hg'"): named.append(f"({hn} := fun _ _ => by simp [hθ, {simpset}])")
        elif hn.startswith('hp') or hn.startswith('hq'): named.append(f"({hn} := fun _ => by simp [hθ, {simpset}])")
        else: named.append(f"({hn} := by simp [hθ, {simpset}])")
    L.append(f"  have hS := cellS_{case} h2 {args} θ X hXB hXE")
    for nm in named: L.append("    " + nm)
    for t, n in enumerate(names):
        proj = ''.join(['.2'] * t) + ('.1' if t < len(names) - 1 else '')
        L.append(f"  have hZ_{n} : ∀ c a b, X (blockCoordEquiv m ({n}, c), a, b) = 0 := fun c a b => (hS c a b){proj}")
    hz = ', '.join(f"hZ_{n}" for n in names)
    for fld, var in (('p0', J0), ('p2', J0), ('q0', 'i0'), ('q1', 'i0')):
        L.append(f"  have h{fld.upper()} : ∀ a b, Xc X (fun k => θ (.{fld} {var} k)) a b = 0 := by")
        L.append(f"    intro a b")
        L.append(f"    simp only [hθ, {SP}, {(ineqs + ', ') if ineqs else ''}if_true, if_false, ite_true, ite_false, eq_self_iff_true]")
        L.append(f"    simp only [Xc_add, Xc_zero, Xc_eq_zero_of X _ _ hZ_{names[0]}" + ''.join(f", Xc_eq_zero_of X _ _ hZ_{n}" for n in names[1:]) + ", add_zero]")
    L.append(f"  have key : ∀ κ1 κ2 : Fin m, κ1 ∉ ({cd['S']} : Finset (Fin m)) → κ2 ∉ ({cd['S']} : Finset (Fin m)) →")
    L.append("      pt κ1 = κ2 → pt κ2 = κ1 → r κ1 = 0 → r κ2 = 1 →")
    L.append("      ∀ c a b, X (blockCoordEquiv m (κ1, c), a, b) = 0 ∧ X (blockCoordEquiv m (κ2, c), a, b) = 0 := by")
    L.append("    intro κ1 κ2 h1 h2' hp1 hp2 hr1 hr2")
    L.append("    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h1 h2'")
    def hyps_for(kap, hk, hr, hp):
        n = len(names)
        parts = [f"{hk}.{('2.' * t)}{'1' if t < n-1 else ''}".rstrip('.') for t in range(n)] if n > 1 else [hk]
        return parts
    p1 = hyps_for('κ1', 'h1', 'hr1', 'hp1'); p2 = hyps_for('κ2', "h2'", 'hr2', 'hp2')
    ne1 = ', '.join(p1); ne2 = ', '.join(p2)
    base = f"hθ, {SP}, pairP, pairPO, pairPP, extendBlock_zero3" + (', ' + ineqs if ineqs else '')
    L.append(f"    exact cellPair h2 i0 {J0} κ1 κ2 θ X hXB")
    pnamed = [f"(hl_j0 := by simp [{base}])", f"(hm_i0 := by simp [{base}])",
              f"(hf := fun _ _ => by simp [{base}])", f"(hf' := fun _ _ => by simp [{base}])",
              f"(hg := fun _ _ => by simp [{base}])", f"(hg' := fun _ _ => by simp [{base}])",
              f"(hl1 := by simp [{base}, {ne1}, hr1])", f"(hm1 := by simp [{base}, {ne1}, hr1])",
              f"(hl2 := by simp [{base}, {ne2}, hr2])", f"(hm2 := by simp [{base}, {ne2}, hr2])",
              "(hP0 := hP0)", "(hP2 := hP2)", "(hQ0 := hQ0)", "(hQ1 := hQ1)"]
    for fld in FLD:
        pnamed.append(f"(h{fld}_κ1 := fun _ => by simp [{base}, {ne1}, hr1, hp1])")
        pnamed.append(f"(h{fld}_κ2 := fun _ => by simp [{base}, {ne2}, hr2, hp2, add_comm])")
    for x in pnamed: L.append("      " + x)
    L += ["  funext x",
          "  obtain ⟨k, a, b⟩ := x",
          "  obtain ⟨⟨κ, c⟩, rfl⟩ := (blockCoordEquiv m).surjective k",
          f"  by_cases hκ : κ ∈ ({cd['S']} : Finset (Fin m))",
          "  · simp only [Finset.mem_insert, Finset.mem_singleton] at hκ",
          "    obtain " + ' | '.join(['rfl'] * len(names)) + " := hκ",
         ]
    for n in names: L.append(f"    · exact hZ_{n} c a b")
    L += ["  obtain ⟨hpt, hptpt, hr⟩ := hpair κ hκ",
          "  rcases fin2_cases (r κ) with h0 | h1",
          "  · have h1' : r (pt κ) = 1 := by rcases fin2_cases (r (pt κ)) with h | h <;> simp_all",
          "    exact (key κ (pt κ) hκ hpt rfl hptpt h0 h1' c a b).1",
          "  · have h0' : r (pt κ) = 0 := by rcases fin2_cases (r (pt κ)) with h | h <;> simp_all",
          "    exact (key (pt κ) κ hpt hκ hptpt rfl h0' h1 c a b).2"]
    return '\n'.join(L)

HEAD = """module

public import MaxrankLinearErrorFull.Cells10

/-!
# The specializations of the `10 m` cells

Generated by `gen_main.py`. For each of the four cases the specialization
`specD`, `specB`, `specDp`, `specBp` puts the seed data of `S⁺` on its blocks and
the pair data on a pairing of the other blocks; `cell_surj_*` combines the
eliminations of `Cells10` into surjectivity of the cell matrix.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Ten
open TensorRankCore BMAsymptotics

variable {m : ℕ} {K : Type*} [Field K]
"""
if __name__ == '__main__':
    which = os.environ.get('WHICH', 'D,B,Dp,Bp').split(',')
    body = '\n'.join(out) + '\n\n' + '\n\n'.join(cell_lemma(c) for c in which)
    print(HEAD + '\n' + body + '\n\nend Ten\nend MaxrankLinearErrorFull')
