module

public import WaringEsymm4.GeneralizedSaturationTransfer

/-!
# Graded Gorenstein Duality & Hall-Deficiency Monomial Shadow Bound (W25 Theorems A & B)

We formalize the cross-audited W25 Theorems A and B:

1. **General Graded Gorenstein Annihilator Duality (`gorenstein_colon_hilbert`):**
   For any `n, D` with `D ≤ N`, any homogeneous polynomial `F : MvPolynomial (Fin n) ℂ` of
   degree `D`, and any graded ideal `J` up to degree `N`, let `F^⊥_d = apolarIdeal D F d` and
   `P_e = apolarColon hDN F J e = {p ∈ S_e | ∀ q ∈ J_{D - e}, apolarBilin F p q = 0}`.
   Then `P` is a graded ideal containing `F^⊥` (hence `Q ⊆ P` for `F = σ_{D, n}`), and for all
   `0 ≤ e ≤ D`,
   `finrank (S_e / P_e) = dim (J_{D - e} / (J_{D - e} ∩ F^⊥_{D - e})) =: δ_{D - e}`.
   When `F = σ_{D, n}` (`D ≤ n`), `Q ⊆ P` yields a coordinate-variable basis `V` of `S_1 / P_1`
   of size `v = δ_{D - 1}`, giving `δ_{D - e} ≤ Nat.choose v e` for all `0 ≤ e ≤ D`, together
   with downward top-simplex propagation: `δ_{D - e} = Nat.choose v e → δ_{D - (e - 1)} = Nat.choose v (e - 1)`.

2. **W25 Theorem A for `σ_{6, 7}` at border rank `45` (`sigma67_rank45_delta5_ge_five`,
   `sigma67_rank45_hJ5_le_40`, `sigma67_rank45_satAt_theorem_A`):**
   - `δ_6 = 1`, `h_J(6) ≤ 44`, `h_J(d) + δ_d ≤ 45` (`d ≤ 6`),
   - `h_F(t) - δ_t ≤ h_J(t) - h_J(t - 2)` via a regular diagonal quadric,
   - `4 ≤ δ_1 + δ_3` and `h_J(3) ≤ 38`,
   - Ruling out `v = δ_5 ≤ 3` and `v = 4` (via `δ_3 = 4 ⇒ δ_4 = 6 ⇒ a_4 ≤ 1 ⇒ a_5 ≤ 1`
     against `h_J(3) = 38, h_J(4) ≤ 39, h_J(5) = 41`), we conclude `5 ≤ δ_5` and `h_J(5) ≤ 40`.

3. **W25 Theorem B — Hall-Deficiency Monomial Shadow Bound (`card_sub_le_matching_deficiency`,
   `hilbert_diff_le_matching_deficiency`):**
   For any graded ideal `J`, any monomial set `G ⊆ leadingIndices (J_{d+1})`, and any
   divisibility matching `(A, M)` from `A ⊆ U := univ \ G` into degree-`d` monomials,
   `h_J(d + 1) - h_J(d) ≤ |U| - |A|`. Combining Theorems A and B at `def(G) ≤ 1` yields
   `h_J(6) ≤ 41`.
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial BorderApolarity

/-! ### 1. Apolar bilinear pairing, apolar ideal, and exact catalecticant ranks of `σ_{D, n}` -/

section ApolarBilinear

/-- Bilinear apolar contraction pairing `S_e × S_f → ℂ` induced by `F`. -/
noncomputable def apolarBilin {n e f : ℕ} (F : MvPolynomial (Fin n) ℂ) :
    HomogPoly (K := ℂ) n e →ₗ[ℂ] HomogPoly (K := ℂ) n f →ₗ[ℂ] ℂ where
  toFun p := {
    toFun := fun q => ∑ β : OrderedExp n f, q β * apolarPair p F β
    map_add' := fun q₁ q₂ => by simp [add_mul, Finset.sum_add_distrib]
    map_smul' := fun c q => by simp [Finset.mul_sum, mul_assoc] }
  map_add' := fun p₁ p₂ => LinearMap.ext fun q => by
    simp [apolarPair, add_mul, mul_add, Finset.sum_add_distrib]
  map_smul' := fun c p => LinearMap.ext fun q => by
    simp [apolarPair, Finset.mul_sum, mul_left_comm, mul_assoc]

/-- Symmetry of the apolar bilinear pairing. -/
public theorem apolarBilin_comm {n e f : ℕ} (F : MvPolynomial (Fin n) ℂ)
    (p : HomogPoly (K := ℂ) n e) (q : HomogPoly (K := ℂ) n f) :
    apolarBilin F p q = apolarBilin F q p := by
  simp only [apolarBilin, LinearMap.coe_mk, AddHom.coe_mk, apolarPair, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun α _ => Finset.sum_congr rfl fun β _ => ?_
  have hsum : expDegToFinsupp α + expDegToFinsupp β = expDegToFinsupp β + expDegToFinsupp α :=
    add_comm _ _
  have hprod : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) =
      ∏ i : Fin n, (((β.1 i : ℕ) + (α.1 i : ℕ)).factorial : ℂ) := by
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [Nat.add_comm]
  rw [hsum, hprod]
  ring

private theorem apolarPair_mulCoordinate_eq {n m q : ℕ} (i : Fin n)
    (p : HomogPoly (K := ℂ) n m) (F : MvPolynomial (Fin n) ℂ) (β : OrderedExp n q) :
    apolarPair (mulCoordinate i p) F β = apolarPair p F (mulExponent i β) := by
  classical
  simp only [apolarPair, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_mul,
    ite_mul, zero_mul]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  refine Finset.sum_congr rfl fun α _ => ?_
  have he : expDegToFinsupp (mulExponent i α) + expDegToFinsupp β =
      expDegToFinsupp α + expDegToFinsupp (mulExponent i β) := by
    ext j
    change ((α.1 j : ℕ) + if j = i then 1 else 0) + (β.1 j : ℕ) =
      (α.1 j : ℕ) + ((β.1 j : ℕ) + if j = i then 1 else 0)
    omega
  rw [he]
  congr 2
  refine Finset.prod_congr rfl fun j _ => ?_
  congr 2
  simp only [mulExponent]
  omega

/-- Adjointness of variable multiplication under `apolarBilin`. -/
public theorem apolarBilin_mulCoordinate {n e f : ℕ} (F : MvPolynomial (Fin n) ℂ)
    (i : Fin n) (p : HomogPoly (K := ℂ) n e) (q : HomogPoly (K := ℂ) n f) :
    apolarBilin F (mulCoordinate i p) q = apolarBilin F p (mulCoordinate i q) := by
  classical
  simp only [apolarBilin, LinearMap.coe_mk, AddHom.coe_mk]
  simp_rw [apolarPair_mulCoordinate_eq]
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_mul, ite_mul, zero_mul]
  symm
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]

/-- Degree-`d` homogeneous piece `F^⊥_d` of the apolar ideal of a degree-`D` polynomial `F`. -/
noncomputable def apolarIdeal {n : ℕ} (D : ℕ) (F : MvPolynomial (Fin n) ℂ) (d : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  LinearMap.ker (apolarBilin (e := d) (f := D - d) F)

public theorem mem_apolarIdeal_iff {n D d : ℕ} (F : MvPolynomial (Fin n) ℂ)
    (p : HomogPoly (K := ℂ) n d) :
    p ∈ apolarIdeal D F d ↔ ∀ β : OrderedExp n (D - d), apolarPair p F β = 0 := by
  classical
  constructor
  · intro hp β
    have h := LinearMap.congr_fun (LinearMap.mem_ker.mp hp) (Pi.single β 1)
    simpa [apolarBilin, Pi.single_apply] using h
  · intro hp
    rw [apolarIdeal, LinearMap.mem_ker]
    exact LinearMap.ext fun q => by simp [apolarBilin, hp]

/-- Characterization of `apolarIdeal` via the bilinear pairing from the complementary degree. -/
private theorem mem_apolarIdeal_iff_bilin {n e f D : ℕ} (hef : e + f = D)
    (F : MvPolynomial (Fin n) ℂ) (q : HomogPoly (K := ℂ) n f) :
    q ∈ apolarIdeal D F f ↔ ∀ p : HomogPoly (K := ℂ) n e, apolarBilin F p q = 0 := by
  classical
  rw [mem_apolarIdeal_iff]
  have hsub : D - f = e := by omega
  let toE (β : OrderedExp n (D - f)) : OrderedExp n e :=
    ⟨fun i => ⟨(β.1 i : ℕ), by have := (β.1 i).isLt; omega⟩, by simpa [hsub] using β.2⟩
  let ofE (α : OrderedExp n e) : OrderedExp n (D - f) :=
    ⟨fun i => ⟨(α.1 i : ℕ), by have := (α.1 i).isLt; omega⟩, by simpa [hsub] using α.2⟩
  have hpair_to (β : OrderedExp n (D - f)) : apolarPair q F β = apolarPair q F (toE β) := by
    unfold apolarPair
    refine Finset.sum_congr rfl fun γ _ => ?_
    have hf : expDegToFinsupp β = expDegToFinsupp (toE β) := by ext j; rfl
    rw [hf]
  have hpair_of (α : OrderedExp n e) : apolarPair q F (ofE α) = apolarPair q F α := by
    unfold apolarPair
    refine Finset.sum_congr rfl fun γ _ => ?_
    have hf : expDegToFinsupp (ofE α) = expDegToFinsupp α := by ext j; rfl
    rw [hf]
  constructor
  · intro h p
    rw [apolarBilin_comm]
    simp only [apolarBilin, LinearMap.coe_mk, AddHom.coe_mk]
    exact Finset.sum_eq_zero fun α _ => by rw [← hpair_of α, h (ofE α), mul_zero]
  · intro h β
    rw [hpair_to β]
    have h0 := h (Pi.single (toE β) 1)
    rw [apolarBilin_comm] at h0
    simpa [apolarBilin, Pi.single_apply] using h0

/-- `apolarIdeal` forms a graded ideal through degree `D`. -/
public theorem apolarIdeal_graded {n D : ℕ} (F : MvPolynomial (Fin n) ℂ) :
    IsGradedIdeal (fun m : Fin (D + 1) => apolarIdeal D F m.val) := by
  intro m hm i p hp
  rw [mem_apolarIdeal_iff] at hp ⊢
  intro β
  dsimp only at β ⊢
  rw [apolarPair_mulCoordinate_eq]
  have hsub : D - (m.val + 1) + 1 = D - m.val := by omega
  let β' : OrderedExp n (D - m.val) :=
    ⟨fun j => ⟨((mulExponent i β).1 j : ℕ), by
        have := ((mulExponent i β).1 j).isLt; omega⟩,
      by simpa [hsub] using (mulExponent i β).2⟩
  have hEq : apolarPair p F (mulExponent i β) = apolarPair p F β' := by
    unfold apolarPair
    refine Finset.sum_congr rfl fun α _ => ?_
    have hf : expDegToFinsupp (mulExponent i β) = expDegToFinsupp β' := by ext j; rfl
    rw [hf]
  rw [hEq]
  exact hp β'

section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private theorem esymm_entry_local {n D m q : ℕ} (hmq : m + q = D)
    (α : OrderedExp n m) (β : OrderedExp n q) :
    (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (esymm (Fin n) ℂ D).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = D := by
    rw [Finset.sum_add_distrib, α.2, β.2, hmq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 := by
      refine Finset.prod_eq_one fun i _ => ?_
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
end

/-- For `σ_{D, n}`, the apolar ideal coincides with the squarefree contraction test space. -/
public theorem apolarIdeal_esymm_eq_tests {n D d : ℕ} (hd : d ≤ D) :
    apolarIdeal D (esymm (Fin n) ℂ D) d = esymmApolarTests n D d (D - d) := by
  classical
  ext p
  rw [mem_apolarIdeal_iff]
  have hmem_tests : p ∈ esymmApolarTests n D d (D - d) ↔
      ∀ U : KSub n (D - d), apolarPair p (esymm (Fin n) ℂ D) (sfExp U) = 0 := by
    constructor
    · intro hp U
      have hh := congrFun (show (esymmTestMatrix n D d (D - d)).mulVecLin p = 0 from hp) U
      change (∑ α : OrderedExp n d, esymmTestMatrix n D d (D - d) U α * p α) = 0 at hh
      unfold apolarPair
      convert hh using 1
      refine Finset.sum_congr (by ext α; simp) fun α _ => mul_comm _ _
    · intro hp
      ext U
      have hh := hp U
      unfold apolarPair at hh
      change (∑ α : OrderedExp n d, esymmTestMatrix n D d (D - d) U α * p α) = 0
      convert hh using 1
      refine Finset.sum_congr (by ext α; simp) fun α _ => mul_comm _ _
  rw [hmem_tests]
  constructor
  · intro hp U; exact hp (sfExp U)
  · intro hp β
    by_cases hsf : isSquarefreeExp β
    · let S : Finset (Fin n) := Finset.univ.filter fun i => (β.1 i : ℕ) = 1
      have hScard : S.card = D - d := by
        have hβ2 : (∑ i : Fin n, (β.1 i : ℕ)) = D - d := β.2
        have hsum : (∑ i : Fin n, (β.1 i : ℕ)) = ∑ i : Fin n, if (β.1 i : ℕ) = 1 then 1 else 0 := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [hi]
        rw [← hβ2, hsum]
        simp [S]
      have hβ : sfExp ⟨S, hScard⟩ = β := by
        apply Subtype.ext; funext i; apply Fin.ext
        rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [sfExp, S, hi]
      simpa only [hβ] using hp ⟨S, hScard⟩
    · unfold apolarPair
      refine Finset.sum_eq_zero fun α _ => ?_
      rw [esymm_entry_local (by omega : d + (D - d) = D)]
      have hnot : ¬ ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
        intro hall
        exact hsf fun i => by have := hall i; omega
      simp [hnot]

/-- The square ideal `Q` is contained in `(σ_{D, n})^⊥` in every degree `d ≤ D`. -/
public theorem Q_le_apolarIdeal_esymm {n D d : ℕ} (hd : d ≤ D) :
    Q (K := ℂ) n d ≤ apolarIdeal D (esymm (Fin n) ℂ D) d := by
  classical
  intro p hp
  rw [mem_apolarIdeal_iff]
  intro β
  unfold apolarPair
  refine Finset.sum_eq_zero fun α _ => ?_
  rw [esymm_entry_local (by omega : d + (D - d) = D)]
  split_ifs with h
  · have hsf : isSquarefreeExp α := fun i => by have := h i; omega
    have hn : α ∉ Q_monoms n d := by simp [Q_monoms, hsf]
    simp [hp α hn]
  · simp

/-- Squarefree exponent tuples of degree `e` supported inside `V ⊆ Finset.univ`. -/
noncomputable def sqfreeIn {n : ℕ} (V : Finset (Fin n)) (e : ℕ) : Finset (OrderedExp n e) := by
  classical
  exact Finset.univ.filter fun α => isSquarefreeExp α ∧ ∀ i, (α.1 i : ℕ) = 1 → i ∈ V

public theorem mem_sqfreeIn {n : ℕ} (V : Finset (Fin n)) (e : ℕ) (α : OrderedExp n e) :
    α ∈ sqfreeIn V e ↔ isSquarefreeExp α ∧ ∀ i, (α.1 i : ℕ) = 1 → i ∈ V := by
  classical
  simp [sqfreeIn]

public theorem sqfreeIn_card {n : ℕ} (V : Finset (Fin n)) (e : ℕ) :
    (sqfreeIn V e).card = Nat.choose V.card e := by
  classical
  rw [← Finset.card_powersetCard e V]
  refine Finset.card_bij (fun α _ => Finset.univ.filter fun i => (α.1 i : ℕ) = 1) ?_ ?_ ?_
  · intro α hα
    rw [mem_sqfreeIn] at hα
    rw [Finset.mem_powersetCard]
    refine ⟨fun i hi => hα.2 i (Finset.mem_filter.mp hi).2, ?_⟩
    have hα2 : (∑ i : Fin n, (α.1 i : ℕ)) = e := α.2
    have hsum : (∑ i : Fin n, (α.1 i : ℕ)) = ∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0 := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hα.1 i) with hi | hi <;> simp [hi]
    calc
      (Finset.univ.filter fun i : Fin n => (α.1 i : ℕ) = 1).card
          = ∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0 := by simp
      _ = ∑ i : Fin n, (α.1 i : ℕ) := hsum.symm
      _ = e := hα2
  · intro α₁ hα₁ α₂ hα₂ heq
    rw [mem_sqfreeIn] at hα₁ hα₂
    apply Subtype.ext; funext i; apply Fin.ext
    have hi : ((α₁.1 i : ℕ) = 1) ↔ ((α₂.1 i : ℕ) = 1) := by
      have := Finset.ext_iff.mp heq i
      simpa using this
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hα₁.1 i) with h1 | h1 <;>
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hα₂.1 i) with h2 | h2 <;>
      simp_all
  · intro A hA
    rw [Finset.mem_powersetCard] at hA
    refine ⟨sfExp ⟨A, hA.2⟩, ?_, ?_⟩
    · rw [mem_sqfreeIn]
      refine ⟨fun i => by simp [sfExp]; split_ifs <;> omega, fun i hi => ?_⟩
      simp only [sfExp] at hi
      by_cases hmem : i ∈ A
      · exact hA.1 hmem
      · simp [hmem] at hi
    · ext i
      simp only [sfExp]
      by_cases hmem : i ∈ A <;> simp [hmem]

private theorem card_KSub_eq_choose (n t : ℕ) :
    Fintype.card (KSub n t) = Nat.choose n t := by
  simp [KSub]

/-- Exact codimension of `(σ_{D, n})^⊥` in every degree `d ≤ D ≤ n`:
`dim (S_d / (σ_{D, n})^⊥_d) = catalecticantRankEsymm n D d = C(n, min(d, D - d))`. -/
public theorem apolarIdeal_esymm_codim {n D d : ℕ} (hd : d ≤ D) (hn : D ≤ n) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ apolarIdeal D (esymm (Fin n) ℂ D) d) =
      catalecticantRankEsymm n D d := by
  classical
  rw [apolarIdeal_esymm_eq_tests hd]
  apply le_antisymm _ (esymmApolarTests_codim (by omega : d + (D - d) = D) hn)
  unfold catalecticantRankEsymm
  by_cases hdt : d ≤ D - d
  · rw [Nat.min_eq_left hdt]
    have hQ : Q (K := ℂ) n d ≤ esymmApolarTests n D d (D - d) := by
      rw [← apolarIdeal_esymm_eq_tests hd]
      exact Q_le_apolarIdeal_esymm hd
    have hanti : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ esymmApolarTests n D d (D - d)) ≤
        Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ Q (K := ℂ) n d) := by
      have h1 := (esymmApolarTests n D d (D - d)).finrank_quotient_add_finrank
      have h2 := (Q (K := ℂ) n d).finrank_quotient_add_finrank
      have hm := Submodule.finrank_mono hQ
      omega
    have hQdim : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ Q (K := ℂ) n d) = Nat.choose n d := by
      rw [Q, finrank_quotient_coordinateSpace]
      have heq : Finset.univ \ Q_monoms n d = sqfreeIn (Finset.univ : Finset (Fin n)) d := by
        ext α
        simp [Q_monoms, sqfreeIn]
      rw [heq, sqfreeIn_card, Finset.card_univ, Fintype.card_fin]
    exact hanti.trans hQdim.le
  · rw [Nat.min_eq_right (by omega)]
    have hq : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ esymmApolarTests n D d (D - d)) =
        Module.finrank ℂ (LinearMap.range (esymmTestMatrix n D d (D - d)).mulVecLin) :=
      LinearEquiv.finrank_eq (esymmTestMatrix n D d (D - d)).mulVecLin.quotKerEquivRange
    rw [hq]
    calc
      Module.finrank ℂ (LinearMap.range (esymmTestMatrix n D d (D - d)).mulVecLin)
          ≤ Module.finrank ℂ (KSub n (D - d) → ℂ) := Submodule.finrank_le _
      _ = Fintype.card (KSub n (D - d)) := by simp
      _ = Nat.choose n (D - d) := card_KSub_eq_choose n (D - d)

private theorem card_orderedExp_one (n : ℕ) : Fintype.card (OrderedExp n 1) = n := by
  have hsq : (Finset.univ : Finset (OrderedExp n 1)) = sqfreeIn Finset.univ 1 := by
    ext α
    simp only [Finset.mem_univ, mem_sqfreeIn, true_iff, implies_true, and_true]
    intro i
    have hα2 : (∑ j : Fin n, (α.1 j : ℕ)) = 1 := α.2
    have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (α.1 j : ℕ))
      (Finset.mem_univ i)
    omega
  rw [← Finset.card_univ, hsq, sqfreeIn_card, Finset.card_univ, Fintype.card_fin,
    Nat.choose_one_right]

/-- For `2 ≤ D ≤ n`, `(σ_{D, n})^⊥_1 = 0`. -/
public theorem apolarIdeal_esymm_one_eq_bot {n D : ℕ} (h2 : 2 ≤ D) (hn : D ≤ n) :
    apolarIdeal D (esymm (Fin n) ℂ D) 1 = ⊥ := by
  have hcod := apolarIdeal_esymm_codim (n := n) (D := D) (d := 1) (by omega) hn
  have hmin : min 1 (D - 1) = 1 := by omega
  have hdim : Module.finrank ℂ (HomogPoly (K := ℂ) n 1) = n := by
    simp [HomogPoly, card_orderedExp_one]
  have hfq := (apolarIdeal D (esymm (Fin n) ℂ D) 1).finrank_quotient_add_finrank
  rw [hcod, hdim] at hfq
  unfold catalecticantRankEsymm at hfq
  rw [hmin, Nat.choose_one_right] at hfq
  exact Submodule.finrank_eq_zero.mp (by omega)

end ApolarBilinear

/-! ### 2. General Graded Gorenstein Annihilator Duality (`gorenstein_colon_hilbert`) -/

section GorensteinDuality

/-- Degree-`e` piece of the colon ideal `P = (F^⊥ : J)` relative to a degree-`D` form `F`. -/
noncomputable def apolarColon {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (e : Fin (D + 1)) : Submodule ℂ (HomogPoly (K := ℂ) n e.val) where
  carrier := {p | ∀ q ∈ degPiece J (D - e.val) (by omega), apolarBilin F p q = 0}
  zero_mem' := fun q _ => by simp
  add_mem' := fun {p₁ p₂} hp₁ hp₂ q hq => by simp [hp₁ q hq, hp₂ q hq]
  smul_mem' := fun c {p} hp q hq => by simp [hp q hq]

/-- Apolar defect `δ_d = dim (J_d / (J_d ∩ F^⊥_d))` in degree `d ≤ D`. -/
noncomputable def apolarDefect {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D) : ℕ :=
  Module.finrank ℂ (degPiece J d (by omega) ⧸
    (apolarIdeal D F d).comap (degPiece J d (by omega)).subtype)

private theorem apolarBilin_eq_zero_of_deg_eq {n e a b N : ℕ} (hab : a = b)
    (ha : a ≤ N) (hb : b ≤ N) (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (p : HomogPoly (K := ℂ) n e)
    (hp : ∀ q ∈ degPiece J b hb, apolarBilin F p q = 0)
    (q : HomogPoly (K := ℂ) n a) (hq : q ∈ degPiece J a ha) :
    apolarBilin F p q = 0 := by
  subst hab
  exact hp q hq

/-- `P = (F^⊥ : J)` is a graded ideal through degree `D`. -/
public theorem apolarColon_graded {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) :
    IsGradedIdeal (apolarColon hDN F J) := by
  intro e he i p hp q hq
  rw [apolarBilin_mulCoordinate]
  exact apolarBilin_eq_zero_of_deg_eq (by omega : D - (e.val + 1) + 1 = D - e.val)
    (by omega) (by omega) F J p hp (mulCoordinate i q)
    (hJ ⟨D - (e.val + 1), by omega⟩ (by dsimp; omega) i q hq)

/-- `F^⊥_e ⊆ (F^⊥ : J)_e` in every degree `e ≤ D`. -/
public theorem apolarIdeal_le_apolarColon {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (e : Fin (D + 1)) :
    apolarIdeal D F e.val ≤ apolarColon hDN F J e := by
  intro p hp q _
  exact LinearMap.congr_fun (LinearMap.mem_ker.mp hp) q

/-- For `σ_{D, n}`, `Q_e ⊆ (σ_{D, n}^⊥ : J)_e` for all `e ≤ D`. -/
public theorem Q_le_apolarColon_esymm {n D N : ℕ} (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (e : Fin (D + 1)) :
    Q (K := ℂ) n e.val ≤ apolarColon hDN (esymm (Fin n) ℂ D) J e :=
  (Q_le_apolarIdeal_esymm (Nat.le_of_lt_succ e.isLt)).trans
    (apolarIdeal_le_apolarColon hDN (esymm (Fin n) ℂ D) J e)

/-- The rank of a bilinear map `B : V →ₗ W →ₗ ℂ` equals the rank of its transpose `B.flip`. -/
private theorem finrank_range_bilinear_eq_flip
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (B : V →ₗ[ℂ] W →ₗ[ℂ] ℂ) :
    Module.finrank ℂ (LinearMap.range B) = Module.finrank ℂ (LinearMap.range B.flip) := by
  classical
  let bV := Module.finBasis ℂ V
  let bW := Module.finBasis ℂ W
  let M : Matrix (Fin (Module.finrank ℂ W)) (Fin (Module.finrank ℂ V)) ℂ :=
    fun j i => B (bV i) (bW j)
  let evalW : (W →ₗ[ℂ] ℂ) ≃ₗ[ℂ] (Fin (Module.finrank ℂ W) → ℂ) := {
    toFun := fun f j => f (bW j)
    map_add' := fun _ _ => rfl
    map_smul' := fun _ _ => rfl
    invFun := fun v => bW.constr ℂ v
    left_inv := fun f => bW.ext fun j => by simp
    right_inv := fun v => by ext j; simp }
  let evalV : (V →ₗ[ℂ] ℂ) ≃ₗ[ℂ] (Fin (Module.finrank ℂ V) → ℂ) := {
    toFun := fun f i => f (bV i)
    map_add' := fun _ _ => rfl
    map_smul' := fun _ _ => rfl
    invFun := fun u => bV.constr ℂ u
    left_inv := fun f => bV.ext fun i => by simp
    right_inv := fun u => by ext i; simp }
  have hM : (evalW.toLinearMap.comp B).comp bV.equivFun.symm.toLinearMap = M.mulVecLin := by
    refine LinearMap.ext fun x => funext fun j => ?_
    change (B (bV.equivFun.symm x)) (bW j) = M.mulVec x j
    have hx : bV.equivFun.symm x = ∑ i, x i • bV i := by
      simp [Module.Basis.equivFun_symm_apply]
    rw [hx, map_sum]
    simp [LinearMap.sum_apply, Matrix.mulVec, dotProduct, M, mul_comm]
  have hMt : (evalV.toLinearMap.comp B.flip).comp bW.equivFun.symm.toLinearMap =
      M.transpose.mulVecLin := by
    refine LinearMap.ext fun y => funext fun i => ?_
    change (B (bV i)) (bW.equivFun.symm y) = M.transpose.mulVec y i
    have hy : bW.equivFun.symm y = ∑ j, y j • bW j := by
      simp [Module.Basis.equivFun_symm_apply]
    rw [hy, map_sum]
    simp [Matrix.mulVec, dotProduct, M, mul_comm]
    rfl
  have hr1 : Module.finrank ℂ (LinearMap.range B) = M.rank := by
    unfold Matrix.rank
    have htop : LinearMap.range bV.equivFun.symm.toLinearMap = ⊤ :=
      LinearMap.range_eq_top.mpr bV.equivFun.symm.surjective
    rw [← hM, LinearMap.range_comp, htop, Submodule.map_top, LinearMap.range_comp]
    exact LinearEquiv.finrank_eq (evalW.submoduleMap (LinearMap.range B))
  have hr2 : Module.finrank ℂ (LinearMap.range B.flip) = M.transpose.rank := by
    unfold Matrix.rank
    have htop : LinearMap.range bW.equivFun.symm.toLinearMap = ⊤ :=
      LinearMap.range_eq_top.mpr bW.equivFun.symm.surjective
    rw [← hMt, LinearMap.range_comp, htop, Submodule.map_top, LinearMap.range_comp]
    exact LinearEquiv.finrank_eq (evalV.submoduleMap (LinearMap.range B.flip))
  rw [hr1, hr2, Matrix.rank_transpose]

/-- **General Graded Gorenstein Annihilator Duality:**
for any form `F` of degree `D`, any graded ideal `J` through `N ≥ D`, and any `e ≤ D`,
`H_{S/(F^⊥ : J)}(e) = dim (J_{D - e} / (J_{D - e} ∩ F^⊥_{D - e})) = δ_{D - e}`. -/
public theorem gorenstein_colon_hilbert {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (e : ℕ) (he : e ≤ D) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n e ⧸ apolarColon hDN F J ⟨e, by omega⟩) =
      apolarDefect hDN F J (D - e) (by omega) := by
  let B : HomogPoly (K := ℂ) n e →ₗ[ℂ] degPiece J (D - e) (by omega) →ₗ[ℂ] ℂ :=
    { toFun := fun p => (apolarBilin F p).comp (degPiece J (D - e) (by omega)).subtype
      map_add' := fun p₁ p₂ => LinearMap.ext fun q => by simp
      map_smul' := fun c p => LinearMap.ext fun q => by simp }
  have hkerB : LinearMap.ker B = apolarColon hDN F J ⟨e, by omega⟩ := by
    ext p
    simp only [LinearMap.mem_ker, B, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.ext_iff,
      LinearMap.comp_apply, Submodule.coe_subtype, LinearMap.zero_apply]
    constructor
    · intro hp q hq; exact hp ⟨q, hq⟩
    · rintro hp ⟨q, hq⟩; exact hp q hq
  have hkerFlip : LinearMap.ker B.flip =
      (apolarIdeal D F (D - e)).comap (degPiece J (D - e) (by omega)).subtype := by
    ext ⟨q, hq⟩
    simp only [LinearMap.mem_ker, Submodule.mem_comap, Submodule.coe_subtype, LinearMap.ext_iff,
      LinearMap.flip_apply, LinearMap.zero_apply, B, LinearMap.coe_mk, AddHom.coe_mk,
      LinearMap.comp_apply]
    exact (mem_apolarIdeal_iff_bilin (by omega : e + (D - e) = D) F q).symm
  have hq1 : Module.finrank ℂ (HomogPoly (K := ℂ) n e ⧸ apolarColon hDN F J ⟨e, by omega⟩) =
      Module.finrank ℂ (LinearMap.range B) := by
    rw [← hkerB]
    exact LinearEquiv.finrank_eq B.quotKerEquivRange
  have hq2 : apolarDefect hDN F J (D - e) (by omega) =
      Module.finrank ℂ (LinearMap.range B.flip) := by
    unfold apolarDefect
    rw [← hkerFlip]
    exact LinearEquiv.finrank_eq B.flip.quotKerEquivRange
  rw [hq1, hq2]
  exact finrank_range_bilinear_eq_flip B

/-- If `δ_D ≠ 0`, then `1 ∉ P_0`, i.e., `P_0 = ⊥` (`P` is a proper ideal). -/
public theorem apolarColon_zero_eq_bot_of_defect_ne_zero {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hne : apolarDefect hDN F J D le_rfl ≠ 0) :
    apolarColon hDN F J ⟨0, by omega⟩ = ⊥ := by
  have h0 := gorenstein_colon_hilbert hDN F J 0 (Nat.zero_le D)
  simp only [Nat.sub_zero] at h0
  have hcard : Fintype.card (OrderedExp n 0) = 1 := by
    have huniq : Unique (OrderedExp n 0) :=
      { default := ⟨fun _ => 0, by simp⟩
        uniq := fun α => by
          apply Subtype.ext; funext i; apply Fin.ext
          have hα2 : (∑ j : Fin n, (α.1 j : ℕ)) = 0 := α.2
          have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (α.1 j : ℕ))
            (Finset.mem_univ i)
          omega }
    exact Fintype.card_unique
  have hdim : Module.finrank ℂ (HomogPoly (K := ℂ) n 0) = 1 := by
    simp [HomogPoly, hcard]
  have hfq := (apolarColon hDN F J ⟨0, by omega⟩).finrank_quotient_add_finrank
  rw [h0, hdim] at hfq
  exact Submodule.finrank_eq_zero.mp (by omega)

/-- Submodule dimension identity: `δ_d + dim (J_d ⊓ F^⊥_d) = dim J_d`. -/
public theorem apolarDefect_add_finrank_inf {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D) :
    apolarDefect hDN F J d hd +
      Module.finrank ℂ (degPiece J d (by omega) ⊓ apolarIdeal D F d :
        Submodule ℂ (HomogPoly (K := ℂ) n d)) =
      Module.finrank ℂ (degPiece J d (by omega)) := by
  unfold apolarDefect
  have hfq := ((apolarIdeal D F d).comap (degPiece J d (by omega)).subtype).finrank_quotient_add_finrank
  have hcomap : (apolarIdeal D F d).comap (degPiece J d (by omega)).subtype =
      (degPiece J d (by omega) ⊓ apolarIdeal D F d).comap (degPiece J d (by omega)).subtype := by
    ext ⟨x, hx⟩; simp
  have hfin : Module.finrank ℂ ((apolarIdeal D F d).comap (degPiece J d (by omega)).subtype) =
      Module.finrank ℂ (degPiece J d (by omega) ⊓ apolarIdeal D F d :
        Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
    rw [hcomap]
    exact (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq
  rw [hfin] at hfq
  exact hfq

/-- Codimension of `J_d ∩ F^⊥_d` equals `h_J(d) + δ_d`. -/
public theorem finrank_quotient_inf_apolarIdeal {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ (degPiece J d (by omega) ⊓ apolarIdeal D F d)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) +
        apolarDefect hDN F J d hd := by
  have hinf := (degPiece J d (by omega) ⊓ apolarIdeal D F d).finrank_quotient_add_finrank
  have hJ := (degPiece J d (by omega)).finrank_quotient_add_finrank
  have hdef := apolarDefect_add_finrank_inf hDN F J d hd
  omega

/-- Codimension of `J_d + F^⊥_d` plus `δ_d` equals `h_F(d) = dim (S_d / F^⊥_d)`. -/
public theorem finrank_quotient_sup_apolarIdeal {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ (degPiece J d (by omega) ⊔ apolarIdeal D F d)) +
        apolarDefect hDN F J d hd =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ apolarIdeal D F d) := by
  have hsup := (degPiece J d (by omega) ⊔ apolarIdeal D F d).finrank_quotient_add_finrank
  have hF := (apolarIdeal D F d).finrank_quotient_add_finrank
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq
    (degPiece J d (by omega)) (apolarIdeal D F d)
  have hdef := apolarDefect_add_finrank_inf hDN F J d hd
  omega

/-- Always `δ_d ≤ h_F(d)`. -/
public theorem apolarDefect_le_apolarCodim {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D) :
    apolarDefect hDN F J d hd ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ apolarIdeal D F d) := by
  have h := finrank_quotient_sup_apolarIdeal hDN F J d hd
  omega

/-- If `I_d ≤ J_d` and `I_d ≤ F^⊥_d`, then `h_J(d) + δ_d ≤ h_I(d)`. -/
public theorem hilbert_add_apolarDefect_le {n D N : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ D)
    (hIJ : degPiece I d (by omega) ≤ degPiece J d (by omega))
    (hIF : degPiece I d (by omega) ≤ apolarIdeal D F d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) +
        apolarDefect hDN F J d hd ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece I d (by omega)) := by
  rw [← finrank_quotient_inf_apolarIdeal hDN F J d hd]
  have hle : degPiece I d (by omega) ≤ degPiece J d (by omega) ⊓ apolarIdeal D F d :=
    le_inf hIJ hIF
  have h1 := (degPiece I d (by omega)).finrank_quotient_add_finrank
  have h2 := (degPiece J d (by omega) ⊓ apolarIdeal D F d).finrank_quotient_add_finrank
  have hm := Submodule.finrank_mono hle
  omega

/-- Theorem A(4) in general: for any regular diagonal quadric `q = ∑ c_i y_i^2` on `S / J`
and any `m` with `m + 2 ≤ min D M`,
`h_J(m) + (h_{σ_{D, n}}(m + 2) - δ_{m + 2}) ≤ h_J(m + 2)`. -/
public theorem regular_quadric_hilbert_step_ge {n D N M : ℕ} (hDn : D ≤ n) (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J M c)
    (m : ℕ) (hmD : m + 2 ≤ D) (hmM : m + 2 ≤ M) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ degPiece J m (by omega)) +
        (catalecticantRankEsymm n D (m + 2) - apolarDefect hDN (esymm (Fin n) ℂ D) J (m + 2) hmD) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (m + 2) ⧸ degPiece J (m + 2) (by omega)) := by
  have hsup : degPiece J (m + 2) (by omega) ⊔ LinearMap.range (mulDiagQuadric (m := m) c) ≤
      degPiece J (m + 2) (by omega) ⊔ apolarIdeal D (esymm (Fin n) ℂ D) (m + 2) := by
    refine sup_le le_sup_left ?_
    rintro _ ⟨p, rfl⟩
    exact Submodule.mem_sup_right (Q_le_apolarIdeal_esymm hmD (mulDiagQuadric_mem_Q c p))
  have hcomap : (degPiece J (m + 2) (by omega)).comap (mulDiagQuadric (m := m) c) ≤
      degPiece J m (by omega) :=
    fun p hp => hreg m hmM (by omega) p hp
  have hstep := quotient_step_of_sup_le (mulDiagQuadric (m := m) c)
    (degPiece J m (by omega)) (degPiece J (m + 2) (by omega))
    (degPiece J (m + 2) (by omega) ⊔ apolarIdeal D (esymm (Fin n) ℂ D) (m + 2)) hsup hcomap
  have hcod := finrank_quotient_sup_apolarIdeal hDN (esymm (Fin n) ℂ D) J (m + 2) hmD
  rw [apolarIdeal_esymm_codim hmD hDn] at hcod
  omega

/-- Subtraction form of Theorem A(4): for `2 ≤ t ≤ min D M`,
`h_{σ_{D, n}}(t) - δ_t ≤ h_J(t) - h_J(t - 2)`. -/
public theorem regular_quadric_hilbert_diff_ge {n D N M : ℕ} (hDn : D ≤ n) (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J M c)
    (t : ℕ) (ht2 : 2 ≤ t) (htD : t ≤ D) (htM : t ≤ M) :
    catalecticantRankEsymm n D t - apolarDefect hDN (esymm (Fin n) ℂ D) J t htD ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n t ⧸ degPiece J t (by omega)) -
        Module.finrank ℂ (HomogPoly (K := ℂ) n (t - 2) ⧸ degPiece J (t - 2) (by omega)) := by
  obtain ⟨m, rfl⟩ : ∃ m, t = m + 2 := ⟨t - 2, by omega⟩
  have h := regular_quadric_hilbert_step_ge hDn hDN J c hreg m htD htM
  have hsub : m + 2 - 2 = m := Nat.add_sub_cancel m 2
  have heq : Module.finrank ℂ (HomogPoly (K := ℂ) n (m + 2 - 2) ⧸ degPiece J (m + 2 - 2) (by omega)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ degPiece J m (by omega)) := by
    cases hsub; rfl
  rw [heq]
  omega

end GorensteinDuality

/-! ### 3. Squarefree Quotient Bounds (`δ_{D - e} ≤ C(v, e)`) and Top-Simplex Propagation -/

section SquarefreeQuotient

/-- Degree-1 exponent tuple corresponding to coordinate variable `y_i`. -/
def unitExp {n : ℕ} (i : Fin n) : OrderedExp n 1 :=
  ⟨fun j => ⟨if j = i then 1 else 0, by split_ifs <;> omega⟩, by simp⟩

/-- Homogeneous degree-1 polynomial `y_i` as a coefficient vector. -/
noncomputable def unitPoly {n : ℕ} (i : Fin n) : HomogPoly (K := ℂ) n 1 := by
  classical
  exact Pi.single (unitExp i) 1

private theorem orderedExp_one_eq_unitExp {n : ℕ} (α : OrderedExp n 1) :
    ∃ i : Fin n, α = unitExp i := by
  have hex : ∃ i : Fin n, 1 ≤ (α.1 i : ℕ) := by
    by_contra h
    have hz : ∀ i, (α.1 i : ℕ) = 0 := by intro i; have := not_exists.mp h i; omega
    have h1 : (∑ i : Fin n, (α.1 i : ℕ)) = 1 := α.2
    simp [hz] at h1
  obtain ⟨i, hi⟩ := hex
  refine ⟨i, Subtype.ext (funext fun j => Fin.ext ?_)⟩
  have hsum : (∑ k : Fin n, (α.1 k : ℕ)) = 1 := α.2
  by_cases hj : j = i
  · subst hj
    have hle : (α.1 j : ℕ) ≤ 1 := by
      have := Finset.single_le_sum (fun k (_ : k ∈ Finset.univ) => Nat.zero_le (α.1 k : ℕ))
        (Finset.mem_univ j)
      omega
    simp only [unitExp, ite_true]
    omega
  · have hsplit := Finset.add_sum_erase Finset.univ (fun k : Fin n => (α.1 k : ℕ)) (Finset.mem_univ i)
    have hle := Finset.single_le_sum (fun k (_ : k ∈ Finset.univ.erase i) => Nat.zero_le (α.1 k : ℕ))
      (Finset.mem_erase.mpr ⟨hj, Finset.mem_univ j⟩)
    simp only [unitExp, hj, ite_false]
    omega

/-- Extract a subset `V ⊆ Finset.univ` of coordinate variables whose images form a basis of
`S_1 / P_1`, so `|V| = finrank (S_1 / P_1)`. -/
private theorem exists_coord_basis_quotient_one {n : ℕ}
    (P₁ : Submodule ℂ (HomogPoly (K := ℂ) n 1)) :
    ∃ V : Finset (Fin n),
      V.card = Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ P₁) ∧
      Submodule.span ℂ ((fun i => P₁.mkQ (unitPoly i)) '' (V : Set (Fin n))) = ⊤ := by
  classical
  let f : Fin n → (HomogPoly (K := ℂ) n 1 ⧸ P₁) := fun i => P₁.mkQ (unitPoly i)
  have huniv : Submodule.span ℂ (f '' ((Finset.univ : Finset (Fin n)) : Set (Fin n))) = ⊤ := by
    rw [eq_top_iff]
    intro x _
    obtain ⟨p, rfl⟩ := Submodule.Quotient.mk_surjective P₁ x
    change P₁.mkQ p ∈ _
    have hp : p = ∑ α : OrderedExp n 1, p α • Pi.single α (1 : ℂ) := by
      funext β; simp [Pi.single_apply]
    rw [hp, map_sum]
    refine Submodule.sum_mem _ fun α _ => ?_
    rw [map_smul]
    obtain ⟨i, rfl⟩ := orderedExp_one_eq_unitExp α
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, Finset.mem_univ i, rfl⟩)
  let cands : Finset (Finset (Fin n)) :=
    Finset.univ.filter fun S => Submodule.span ℂ (f '' (S : Set (Fin n))) = ⊤
  have hne : cands.Nonempty := ⟨Finset.univ, Finset.mem_filter.mpr ⟨Finset.mem_univ _, huniv⟩⟩
  obtain ⟨V, hVmem, hVmin⟩ := Finset.exists_min_image cands Finset.card hne
  have hVspan : Submodule.span ℂ (f '' (V : Set (Fin n))) = ⊤ := (Finset.mem_filter.mp hVmem).2
  have hli : LinearIndependent ℂ (fun i : V => f i.val) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i₀
    by_contra hne0
    have hsp : f i₀.val ∈ Submodule.span ℂ (f '' ((V.erase i₀.val : Finset (Fin n)) : Set (Fin n))) := by
      have h1 : g i₀ • f i₀.val + ∑ j ∈ Finset.univ.erase i₀, g j • f j.val = 0 := by
        rw [Finset.add_sum_erase _ (fun j : V => g j • f j.val) (Finset.mem_univ i₀)]
        exact hg
      have h2 : g i₀ • f i₀.val = - ∑ j ∈ Finset.univ.erase i₀, g j • f j.val :=
        eq_neg_of_add_eq_zero_left h1
      have h3 : f i₀.val = (g i₀)⁻¹ • (- ∑ j ∈ Finset.univ.erase i₀, g j • f j.val) := by
        rw [← h2, smul_smul, inv_mul_cancel₀ hne0, one_smul]
      rw [h3, smul_neg, Finset.smul_sum, ← Finset.sum_neg_distrib]
      refine Submodule.sum_mem _ fun j hj => ?_
      have hjne : j.val ≠ i₀.val := fun h => (Finset.mem_erase.mp hj).1 (Subtype.ext h)
      rw [smul_smul, ← neg_smul]
      exact Submodule.smul_mem _ _
        (Submodule.subset_span ⟨j.val, Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨hjne, j.2⟩), rfl⟩)
    have htop_erase : Submodule.span ℂ (f '' ((V.erase i₀.val : Finset (Fin n)) : Set (Fin n))) = ⊤ := by
      rw [← hVspan]
      refine le_antisymm
        (Submodule.span_mono (Set.image_mono (Finset.coe_subset.mpr (Finset.erase_subset _ _)))) ?_
      rw [Submodule.span_le]
      rintro _ ⟨j, hj, rfl⟩
      by_cases hji : j = i₀.val
      · subst hji; exact hsp
      · exact Submodule.subset_span ⟨j, Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨hji, hj⟩), rfl⟩
    have hlt : (V.erase i₀.val).card < V.card := Finset.card_erase_lt_of_mem i₀.2
    have hge := hVmin (V.erase i₀.val) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, htop_erase⟩)
    omega
  have hrange : Set.range (fun i : V => f i.val) = f '' (V : Set (Fin n)) := by
    ext x; simp
  let b : Module.Basis V ℂ (HomogPoly (K := ℂ) n 1 ⧸ P₁) :=
    Module.Basis.mk hli (by rw [hrange, hVspan])
  have hcard : V.card = Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ P₁) := by
    rw [Module.finrank_eq_card_basis b, Fintype.card_coe]
  exact ⟨V, hcard, hVspan⟩

private theorem mulCoordinate_single_eq {n e : ℕ} (i : Fin n) (u : OrderedExp n e) :
    mulCoordinate (K := ℂ) i (Pi.single u 1) = Pi.single (mulExponent i u) 1 := by
  classical
  funext v
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
  rw [Finset.sum_eq_single u]
  · simp [eq_comm]
  · intro w _ hw; simp [hw]
  · simp

private theorem mulMonomialTo_unitPoly {n e : ℕ} (u : OrderedExp n e) (j : Fin n) :
    mulMonomialTo (by omega : 1 + e = e + 1) u (unitPoly j) =
      Pi.single (mulExponent j u) 1 := by
  classical
  have hadd : addExpTo (by omega : 1 + e = e + 1) u (unitExp j) = mulExponent j u := by
    apply Subtype.ext; funext t; apply Fin.ext
    simp only [addExpTo, unitExp, mulExponent]
    omega
  funext v
  simp only [mulMonomialTo, unitPoly, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
  rw [Finset.sum_eq_single (unitExp j)]
  · simp [hadd, eq_comm]
  · intro w _ hw; simp [hw]
  · simp

private theorem exponent_pred_local {n q : ℕ} (β : OrderedExp n (q + 1)) :
    ∃ (i : Fin n) (γ : OrderedExp n q), mulExponent i γ = β := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, 1 ≤ (β.1 i : ℕ) := by
    by_contra h
    have hz : ∀ i, (β.1 i : ℕ) = 0 := by intro i; have := not_exists.mp h i; omega
    have hd : (∑ i : Fin n, (β.1 i : ℕ)) = q + 1 := β.2
    simp only [hz, Finset.sum_const_zero] at hd; omega
  have hd : (∑ j, ((β.1 j : ℕ) - if j = i then 1 else 0)) = q := by
    rw [Finset.sum_tsub_distrib _ (by intro j _; split_ifs with hj; subst j; exact hi; omega)]
    simp [β.2]
  let γ : OrderedExp n q := ⟨fun j => ⟨(β.1 j : ℕ) - if j = i then 1 else 0, by
    have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
      Nat.zero_le ((β.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ j)
    rw [hd] at this; omega⟩, hd⟩
  refine ⟨i, γ, ?_⟩
  apply Subtype.ext; funext j; apply Fin.ext
  change (β.1 j : ℕ) - (if j = i then 1 else 0) + (if j = i then 1 else 0) = _
  split_ifs with hj
  · subst j; omega
  · omega

/-- If `P` is a graded ideal through `D` containing `Q` and `V` spans `S_1 / P_1`, then
`P_e ⊔ coordinateSpace (sqfreeIn V e) = ⊤` for all `0 ≤ e ≤ D`. -/
private theorem sup_coordinateSpace_sqfreeIn_eq_top {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (V : Finset (Fin n)) (hD1 : 1 ≤ D)
    (hV : Submodule.span ℂ
      ((fun i => (degPiece P 1 hD1).mkQ (unitPoly i)) '' (V : Set (Fin n))) = ⊤) :
    ∀ (e : ℕ) (he : e ≤ D),
      degPiece P e he ⊔ coordinateSpace (K := ℂ) (sqfreeIn V e) = ⊤ := by
  classical
  have hdecomp : ∀ j : Fin n, ∃ (r : HomogPoly (K := ℂ) n 1) (c : Fin n → ℂ),
      r ∈ degPiece P 1 hD1 ∧ unitPoly j = r + ∑ i ∈ V, c i • unitPoly i := by
    intro j
    have hmem : (degPiece P 1 hD1).mkQ (unitPoly j) ∈
        Submodule.span ℂ ((fun i => (degPiece P 1 hD1).mkQ (unitPoly i)) '' (V : Set (Fin n))) := by
      rw [hV]; trivial
    rw [Finsupp.mem_span_image_iff_linearCombination] at hmem
    obtain ⟨l, hl, heq⟩ := hmem
    have hsupp : l.support ⊆ V := by
      intro i hi
      exact Finset.mem_coe.mp (hl (Finset.mem_coe.mpr hi))
    refine ⟨unitPoly j - ∑ i ∈ V, l i • unitPoly i, fun i => l i, ?_, by abel⟩
    rw [← Submodule.Quotient.mk_eq_zero]
    change (degPiece P 1 hD1).mkQ (unitPoly j - ∑ i ∈ V, l i • unitPoly i) = 0
    rw [map_sub, map_sum, sub_eq_zero]
    simp only [map_smul]
    rw [← heq, Finsupp.linearCombination_apply, Finsupp.sum]
    exact Finset.sum_subset hsupp fun i _ hi => by
      simp [Finsupp.notMem_support_iff.mp hi]
  intro e he
  induction e with
  | zero =>
    rw [eq_top_iff]
    intro p _
    refine Submodule.mem_sup_right ?_
    intro α hα
    exfalso
    apply hα
    rw [mem_sqfreeIn]
    have hα2 : (∑ k : Fin n, (α.1 k : ℕ)) = 0 := α.2
    refine ⟨fun i => ?_, fun i hi => ?_⟩
    · have := Finset.single_le_sum (fun k (_ : k ∈ Finset.univ) => Nat.zero_le (α.1 k : ℕ))
        (Finset.mem_univ i)
      omega
    · have := Finset.single_le_sum (fun k (_ : k ∈ Finset.univ) => Nat.zero_le (α.1 k : ℕ))
        (Finset.mem_univ i)
      omega
  | succ e ih =>
    rw [eq_top_iff]
    intro p _
    have hp : p = ∑ β : OrderedExp n (e + 1), p β • Pi.single β (1 : ℂ) := by
      funext γ; simp [Pi.single_apply]
    rw [hp]
    refine Submodule.sum_mem _ fun β _ => Submodule.smul_mem _ _ ?_
    obtain ⟨j, u, rfl⟩ := exponent_pred_local β
    have hu : (Pi.single u (1 : ℂ) : HomogPoly (K := ℂ) n e) ∈
        degPiece P e (by omega) ⊔ coordinateSpace (K := ℂ) (sqfreeIn V e) := by
      rw [ih (by omega)]; trivial
    rcases Submodule.mem_sup.mp hu with ⟨a, ha, b, hb, hab⟩
    rw [← mulCoordinate_single_eq, ← hab, map_add]
    refine Submodule.add_mem _
      (Submodule.mem_sup_left (hP ⟨e, by omega⟩ (by dsimp; omega) j a ha)) ?_
    have hb_sum : b = ∑ w ∈ sqfreeIn V e, b w • Pi.single w (1 : ℂ) := by
      funext γ
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply, mul_ite,
        mul_one, mul_zero]
      by_cases hγ : γ ∈ sqfreeIn V e
      · rw [Finset.sum_eq_single γ]
        · simp
        · intro w _ hw; simp [Ne.symm hw]
        · intro h; exact (h hγ).elim
      · rw [hb γ hγ]
        refine (Finset.sum_eq_zero fun w hw => ?_).symm
        have : w ≠ γ := fun h => hγ (h ▸ hw)
        simp [Ne.symm this]
    rw [hb_sum, map_sum]
    refine Submodule.sum_mem _ fun w hw => ?_
    rw [map_smul]
    refine Submodule.smul_mem _ _ ?_
    rw [mulCoordinate_single_eq, ← mulMonomialTo_unitPoly]
    obtain ⟨r, c, hr, hunit⟩ := hdecomp j
    rw [hunit, map_add, map_sum]
    refine Submodule.add_mem _ ?_ ?_
    · exact Submodule.mem_sup_left
        (mulMonomialTo_mem_of_isGradedIdeal hP (by omega : 1 + e = e + 1) he w hr)
    · refine Submodule.sum_mem _ fun i hi => ?_
      rw [map_smul, mulMonomialTo_unitPoly]
      refine Submodule.smul_mem _ _ ?_
      rw [mem_sqfreeIn] at hw
      by_cases hwi : (w.1 i : ℕ) = 0
      · refine Submodule.mem_sup_right ?_
        intro v hv
        simp only [Pi.single_apply]
        split_ifs with hveq
        · exfalso; apply hv; rw [hveq, mem_sqfreeIn]
          refine ⟨fun k => ?_, fun k hk => ?_⟩
          · simp only [mulExponent]
            by_cases hki : k = i
            · subst hki; simp [hwi]
            · simp [hki]; exact hw.1 k
          · simp only [mulExponent] at hk
            by_cases hki : k = i
            · subst hki; exact hi
            · simp [hki] at hk; exact hw.2 k hk
        · rfl
      · refine Submodule.mem_sup_left (hQ ⟨e + 1, by omega⟩ ?_)
        intro v hv
        simp only [Pi.single_apply]
        split_ifs with hveq
        · exfalso; apply hv
          rw [hveq]
          simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
          intro hsf
          have := hsf i
          simp only [mulExponent, ite_true] at this
          omega
        · rfl

/-- For any graded ideal `P` through `D` containing `Q`, `dim (S_e / P_e) ≤ C(dim (S_1 / P_1), e)`. -/
public theorem quotient_le_choose_of_Q_le {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (hD1 : 1 ≤ D) (e : ℕ) (he : e ≤ D) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n e ⧸ degPiece P e he) ≤
      Nat.choose (Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece P 1 hD1)) e := by
  classical
  obtain ⟨V, hVcard, hVspan⟩ := exists_coord_basis_quotient_one (degPiece P 1 hD1)
  have hsup := sup_coordinateSpace_sqfreeIn_eq_top hP hQ V hD1 hVspan e he
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq
    (degPiece P e he) (coordinateSpace (K := ℂ) (sqfreeIn V e))
  rw [hsup, finrank_top] at hmod
  have hfq := (degPiece P e he).finrank_quotient_add_finrank
  have hcs : Module.finrank ℂ (coordinateSpace (K := ℂ) (sqfreeIn V e)) = (sqfreeIn V e).card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  rw [hcs, sqfreeIn_card, hVcard] at hmod
  omega

/-- **Top-Simplex Downward Equality Propagation:**
if `P` is a graded ideal through `D` containing `Q` with `v = dim (S_1 / P_1)`, and for some
`k + 1 ≤ min v D` we have `dim (S_{k+1} / P_{k+1}) = C(v, k + 1)`, then
`dim (S_k / P_k) = C(v, k)`. -/
public theorem quotient_pred_eq_choose_of_eq_choose {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (hD1 : 1 ≤ D) (k : ℕ) (hkD : k + 1 ≤ D)
    (hkv : k + 1 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece P 1 hD1))
    (heq : Module.finrank ℂ (HomogPoly (K := ℂ) n (k + 1) ⧸ degPiece P (k + 1) hkD) =
      Nat.choose (Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece P 1 hD1)) (k + 1)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n k ⧸ degPiece P k (by omega)) =
      Nat.choose (Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece P 1 hD1)) k := by
  classical
  obtain ⟨V, hVcard, hVspan⟩ := exists_coord_basis_quotient_one (degPiece P 1 hD1)
  have hsup_top := sup_coordinateSpace_sqfreeIn_eq_top hP hQ V hD1 hVspan (k + 1) hkD
  have hsup_lo := sup_coordinateSpace_sqfreeIn_eq_top hP hQ V hD1 hVspan k (by omega)
  have hcs (m : ℕ) : Module.finrank ℂ (coordinateSpace (K := ℂ) (sqfreeIn V m)) =
      Nat.choose V.card m := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace, sqfreeIn_card]
  have hinf_top : degPiece P (k + 1) hkD ⊓ coordinateSpace (K := ℂ) (sqfreeIn V (k + 1)) = ⊥ := by
    have hmod := Submodule.finrank_sup_add_finrank_inf_eq
      (degPiece P (k + 1) hkD) (coordinateSpace (K := ℂ) (sqfreeIn V (k + 1)))
    have hfq := (degPiece P (k + 1) hkD).finrank_quotient_add_finrank
    rw [hsup_top, finrank_top, hcs (k + 1), hVcard] at hmod
    exact Submodule.finrank_eq_zero.mp (by omega)
  have hinf_lo : degPiece P k (by omega) ⊓ coordinateSpace (K := ℂ) (sqfreeIn V k) = ⊥ := by
    apply le_antisymm _ bot_le
    intro f ⟨hfP, hfS⟩
    change f = 0
    funext α
    by_cases hα : α ∈ sqfreeIn V k
    · have hα' := (mem_sqfreeIn V k α).mp hα
      let B : Finset (Fin n) := Finset.univ.filter fun i => (α.1 i : ℕ) = 1
      have hBV : B ⊆ V := fun i hi => hα'.2 i (Finset.mem_filter.mp hi).2
      have hBcard : B.card = k := by
        have hα2 : (∑ i : Fin n, (α.1 i : ℕ)) = k := α.2
        have hsum : (∑ i : Fin n, (α.1 i : ℕ)) = ∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0 := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hα'.1 i) with hi | hi <;> simp [hi]
        rw [← hα2, hsum]; simp [B]
      have hne : (V \ B).Nonempty := by
        rw [← Finset.card_pos, Finset.card_sdiff_of_subset hBV]
        omega
      obtain ⟨i, hi⟩ := hne
      have hiV : i ∈ V := (Finset.mem_sdiff.mp hi).1
      have hiB : i ∉ B := (Finset.mem_sdiff.mp hi).2
      have hαi : (α.1 i : ℕ) = 0 := by
        have := hα'.1 i
        have hne1 : (α.1 i : ℕ) ≠ 1 := fun h => hiB (Finset.mem_filter.mpr ⟨Finset.mem_univ i, h⟩)
        omega
      let mf : HomogPoly (K := ℂ) n (k + 1) := mulCoordinate i f
      let g_sf : HomogPoly (K := ℂ) n (k + 1) := fun v => if isSquarefreeExp v then mf v else 0
      let g_sq : HomogPoly (K := ℂ) n (k + 1) := fun v => if isSquarefreeExp v then 0 else mf v
      have hmfP : mf ∈ degPiece P (k + 1) hkD := hP ⟨k, by omega⟩ (by dsimp; omega) i f hfP
      have hsqQ : g_sq ∈ Q (K := ℂ) n (k + 1) := by
        intro v hv
        have hsfv : isSquarefreeExp v := by
          simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not] using hv
        simp [g_sq, hsfv]
      have hsfP : g_sf ∈ degPiece P (k + 1) hkD := by
        have hsub : g_sf = mf - g_sq := by
          funext v; dsimp [g_sf, g_sq]; split_ifs <;> simp
        rw [hsub]
        exact Submodule.sub_mem _ hmfP (hQ ⟨k + 1, by omega⟩ hsqQ)
      have hsfS : g_sf ∈ coordinateSpace (K := ℂ) (sqfreeIn V (k + 1)) := by
        intro v hv
        dsimp [g_sf]
        split_ifs with hsfv
        · dsimp [mf, mulCoordinate]
          refine Finset.sum_eq_zero fun u _ => ?_
          split_ifs with huv
          · by_cases hu : u ∈ sqfreeIn V k
            · exfalso; apply hv
              rw [← huv, mem_sqfreeIn]
              refine ⟨huv ▸ hsfv, fun t ht => ?_⟩
              by_cases hti : t = i
              · subst hti; exact hiV
              · simp only [mulExponent, hti, ite_false, add_zero] at ht
                exact ((mem_sqfreeIn V k u).mp hu).2 t ht
            · exact hfS u hu
          · rfl
        · rfl
      have hg0 : g_sf = 0 := by
        have : g_sf ∈ (⊥ : Submodule ℂ (HomogPoly (K := ℂ) n (k + 1))) :=
          hinf_top ▸ ⟨hsfP, hsfS⟩
        exact this
      have hsf_mul : isSquarefreeExp (mulExponent i α) := by
        intro t
        simp only [mulExponent]
        by_cases hti : t = i
        · subst hti; simp [hαi]
        · simp [hti]; exact hα'.1 t
      have hval := congrFun hg0 (mulExponent i α)
      simp only [g_sf, hsf_mul, ite_true, Pi.zero_apply] at hval
      have hmf_val : mf (mulExponent i α) = f α := by
        dsimp [mf, mulCoordinate]
        rw [Finset.sum_eq_single α]
        · simp
        · intro u _ hu
          have hne_exp : mulExponent i u ≠ mulExponent i α := by
            intro he
            apply hu
            apply Subtype.ext; funext t; apply Fin.ext
            have ht := congrArg (fun x : OrderedExp n (k + 1) => (x.1 t : ℕ)) he
            simp only [mulExponent] at ht
            omega
          simp [hne_exp]
        · simp
      exact hmf_val.symm.trans hval
    · exact hfS α hα
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq
    (degPiece P k (by omega)) (coordinateSpace (K := ℂ) (sqfreeIn V k))
  have hfq := (degPiece P k (by omega)).finrank_quotient_add_finrank
  rw [hsup_lo, hinf_lo, finrank_top, finrank_bot, add_zero, hcs k, hVcard] at hmod
  omega

/-- General binomial upper bound on apolar defects of `σ_{D, n}`:
`δ_{D - e} ≤ C(δ_{D - 1}, e)` for all `0 ≤ e ≤ D`. -/
public theorem apolarDefect_le_choose {n D N : ℕ} (hD1 : 1 ≤ D) (hDN : D ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (e : ℕ) (he : e ≤ D) :
    apolarDefect hDN (esymm (Fin n) ℂ D) J (D - e) (by omega) ≤
      Nat.choose (apolarDefect hDN (esymm (Fin n) ℂ D) J (D - 1) (by omega)) e := by
  have h1 := gorenstein_colon_hilbert hDN (esymm (Fin n) ℂ D) J 1 hD1
  have he' := gorenstein_colon_hilbert hDN (esymm (Fin n) ℂ D) J e he
  rw [← h1, ← he']
  exact quotient_le_choose_of_Q_le
    (apolarColon_graded hDN (esymm (Fin n) ℂ D) hJ)
    (Q_le_apolarColon_esymm hDN J) hD1 e he

/-- Top-simplex equality propagation for apolar defects of `σ_{D, n}`:
if `δ_{D - (k + 1)} = C(δ_{D - 1}, k + 1)` (with `k + 1 ≤ min (δ_{D - 1}) D`), then
`δ_{D - k} = C(δ_{D - 1}, k)`. -/
public theorem apolarDefect_pred_eq_choose {n D N : ℕ} (hD1 : 1 ≤ D) (hDN : D ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (k : ℕ) (hkD : k + 1 ≤ D)
    (hkv : k + 1 ≤ apolarDefect hDN (esymm (Fin n) ℂ D) J (D - 1) (by omega))
    (heq : apolarDefect hDN (esymm (Fin n) ℂ D) J (D - (k + 1)) (by omega) =
      Nat.choose (apolarDefect hDN (esymm (Fin n) ℂ D) J (D - 1) (by omega)) (k + 1)) :
    apolarDefect hDN (esymm (Fin n) ℂ D) J (D - k) (by omega) =
      Nat.choose (apolarDefect hDN (esymm (Fin n) ℂ D) J (D - 1) (by omega)) k := by
  have h1 := gorenstein_colon_hilbert hDN (esymm (Fin n) ℂ D) J 1 hD1
  have hk1 := gorenstein_colon_hilbert hDN (esymm (Fin n) ℂ D) J (k + 1) hkD
  have hk := gorenstein_colon_hilbert hDN (esymm (Fin n) ℂ D) J k (by omega)
  have hprop := quotient_pred_eq_choose_of_eq_choose
    (apolarColon_graded hDN (esymm (Fin n) ℂ D) hJ)
    (Q_le_apolarColon_esymm hDN J) hD1 k hkD
    (by dsimp only [degPiece]; rw [h1]; exact hkv)
    (by dsimp only [degPiece]; rw [h1, hk1]; exact heq)
  dsimp only [degPiece] at hprop
  rw [h1, hk] at hprop
  exact hprop

end SquarefreeQuotient

/-! ### 4. Regular Linear Forms and Elementary Macaulay Bound at Codimension `≤ 1` -/

section RegularLinearMacaulay

/-- Regularity (nonzerodivisor property) of a linear form `ℓ = ∑ ℓ_i y_i` on `S / J`
in all degrees `m` with `m + 1 ≤ M`. -/
def IsRegularLinear {n N : ℕ}
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (M : ℕ) (ℓ : Fin n → ℂ) : Prop :=
  ∀ (m : ℕ) (hm : m + 1 ≤ M) (hN : m + 1 ≤ N) (p : HomogPoly (K := ℂ) n m),
    mulLinear ℓ p ∈ degPiece J (m + 1) hN → p ∈ degPiece J m (by omega)

/-- The graded ideal `J + (ℓ)` obtained by adjoining a linear form `ℓ` to `J`. -/
noncomputable def idealAddLinear {n N : ℕ}
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (ℓ : Fin n → ℂ) : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)
  | ⟨0, h⟩ => J ⟨0, h⟩
  | ⟨m + 1, h⟩ => J ⟨m + 1, h⟩ ⊔ LinearMap.range (mulLinear (m := m) ℓ)

private theorem mulCoordinate_commute_local {n m : ℕ} (i j : Fin n) (p : HomogPoly (K := ℂ) n m) :
    mulCoordinate i (mulCoordinate j p) = mulCoordinate j (mulCoordinate i p) := by
  classical
  have he (u : OrderedExp n m) : mulExponent i (mulExponent j u) = mulExponent j (mulExponent i u) := by
    apply Subtype.ext; funext t; apply Fin.ext; simp only [mulExponent]; omega
  funext v
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) :
      (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]
  rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [← ite_and]
  rw [Finset.sum_eq_single (mulExponent j u), Finset.sum_eq_single (mulExponent i u)]
  · simp [he]
  · intro b _ hb; simp [Ne.symm hb]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp

private theorem mulCoordinate_mulLinear_comm_local {n m : ℕ} (i : Fin n) (ℓ : Fin n → ℂ)
    (p : HomogPoly (K := ℂ) n m) :
    mulCoordinate i (mulLinear ℓ p) = mulLinear ℓ (mulCoordinate i p) := by
  simp only [mulLinear, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mulCoordinate_commute_local]

/-- `J + (ℓ)` is a graded ideal whenever `J` is graded. -/
public theorem idealAddLinear_graded {n N : ℕ}
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (ℓ : Fin n → ℂ) :
    IsGradedIdeal (idealAddLinear J ℓ) := by
  rintro ⟨m, hm'⟩ hm i p hp
  cases m with
  | zero =>
    exact Submodule.mem_sup_left (hJ ⟨0, hm'⟩ hm i p hp)
  | succ m =>
    rcases Submodule.mem_sup.mp hp with ⟨a, ha, _, ⟨b, rfl⟩, rfl⟩
    rw [map_add, mulCoordinate_mulLinear_comm_local]
    exact Submodule.add_mem _
      (Submodule.mem_sup_left (hJ ⟨m + 1, hm'⟩ hm i a ha))
      (Submodule.mem_sup_right ⟨mulCoordinate i b, rfl⟩)

/-- For a regular linear form `ℓ` on `S / J`, `h_J(m) + H_{S/(J + (ℓ))}(m + 1) = h_J(m + 1)`. -/
public theorem hilbert_diff_eq_addLinear {n N M : ℕ}
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (ℓ : Fin n → ℂ) (hreg : IsRegularLinear J M ℓ)
    (m : ℕ) (hmM : m + 1 ≤ M) (hmN : m + 1 ≤ N) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ degPiece J m (by omega)) +
        Module.finrank ℂ (HomogPoly (K := ℂ) n (m + 1) ⧸ degPiece (idealAddLinear J ℓ) (m + 1) hmN) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n (m + 1) ⧸ degPiece J (m + 1) hmN) := by
  have hcomap : (degPiece J (m + 1) hmN).comap (mulLinear (m := m) ℓ) = degPiece J m (by omega) := by
    apply le_antisymm
    · exact fun p hp => hreg m hmM hmN p hp
    · exact fun p hp => mulLinear_mem_of_isGradedIdeal hJ hmN ℓ hp
  have h := finrank_quotient_eq_comap_add_sup (mulLinear (m := m) ℓ) (degPiece J (m + 1) hmN)
  rw [hcomap] at h
  exact h

private theorem finrank_quotient_eq_card_std {n m : ℕ}
    (U : Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    (Finset.univ \ leadingIndices U).card = Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ U) := by
  classical
  have hq := U.finrank_quotient_add_finrank
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n m) = Fintype.card (OrderedExp n m) := by
    simp [HomogPoly]
  have hlead : (leadingIndices U).card = Module.finrank ℂ U := leadingMonomials_card_eq_finrank U
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, hlead]
  omega

private theorem std_divisor_mem {n N m : ℕ}
    {W : (j : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n j.val)}
    (hW : IsGradedIdeal W) (hm : m + 1 ≤ N)
    {i : Fin n} {u : OrderedExp n m} {v : OrderedExp n (m + 1)}
    (huv : mulExponent i u = v)
    (hv : v ∈ Finset.univ \ leadingIndices (degPiece W (m + 1) hm)) :
    u ∈ Finset.univ \ leadingIndices (degPiece W m (by omega)) := by
  classical
  rw [Finset.mem_sdiff] at hv ⊢
  refine ⟨Finset.mem_univ u, fun hu => hv.2 ?_⟩
  have hmul : addExpTo (by omega : m + 1 = m + 1) (unitExp i) u = v := by
    rw [← huv]
    apply Subtype.ext; funext t; apply Fin.ext
    simp only [addExpTo, unitExp, mulExponent]
  rw [← hmul]
  exact leadingIndices_mulMonomialTo (by omega : m + 1 = m + 1) (unitExp i)
    (degPiece W m (by omega)) (degPiece W (m + 1) hm)
    (fun p hp => mulMonomialTo_mem_of_isGradedIdeal hW (by omega) hm (unitExp i) hp) hu

private theorem exists_divisor_at {n m : ℕ} (v : OrderedExp n (m + 1)) (i : Fin n)
    (hi : 1 ≤ (v.1 i : ℕ)) :
    ∃ u : OrderedExp n m, mulExponent i u = v := by
  have hd : (∑ j : Fin n, ((v.1 j : ℕ) - if j = i then 1 else 0)) = m := by
    rw [Finset.sum_tsub_distrib _ (by intro j _; split_ifs with hj; subst j; exact hi; omega)]
    simp [v.2]
  refine ⟨⟨fun j => ⟨(v.1 j : ℕ) - if j = i then 1 else 0, by
    have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
      Nat.zero_le ((v.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ j)
    rw [hd] at this; omega⟩, hd⟩, ?_⟩
  apply Subtype.ext; funext j; apply Fin.ext
  change (v.1 j : ℕ) - (if j = i then 1 else 0) + (if j = i then 1 else 0) = _
  split_ifs with hj
  · subst j; omega
  · omega

/-- **Elementary Macaulay Bound at Codimension `≤ 1`:**
for any graded ideal `W` and any degree `d ≥ 1` with `d + 1 ≤ N`,
if `dim (S_d / W_d) ≤ 1`, then `dim (S_{d+1} / W_{d+1}) ≤ dim (S_d / W_d)`. -/
public theorem hilbert_succ_le_of_le_one {n N d : ℕ} (hd1 : 1 ≤ d) (hdN : d + 1 ≤ N)
    {W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hW : IsGradedIdeal W)
    (hle : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) ≤ 1) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece W (d + 1) hdN) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) := by
  classical
  let Td := Finset.univ \ leadingIndices (degPiece W d (by omega))
  let Ts := Finset.univ \ leadingIndices (degPiece W (d + 1) hdN)
  rw [← finrank_quotient_eq_card_std] at hle
  rw [← finrank_quotient_eq_card_std, ← finrank_quotient_eq_card_std]
  change Td.card ≤ 1 at hle
  change Ts.card ≤ Td.card
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hle with h0 | h1
  · have hTe : Td = ∅ := Finset.card_eq_zero.mp h0
    have hSe : Ts = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro v hv
      obtain ⟨i, u, huv⟩ := exponent_pred_local v
      have hu : u ∈ Td := std_divisor_mem hW hdN huv hv
      rw [hTe] at hu
      exact Finset.notMem_empty _ hu
    rw [hSe, h0]; simp
  · rw [h1]
    have huniq : ∀ u₁ ∈ Td, ∀ u₂ ∈ Td, u₁ = u₂ := Finset.card_le_one.mp hle
    have hsingle_var : ∀ v ∈ Ts, ∀ i j : Fin n, 1 ≤ (v.1 i : ℕ) → 1 ≤ (v.1 j : ℕ) → i = j := by
      intro v hv i j hi hj
      obtain ⟨ui, hui⟩ := exists_divisor_at v i hi
      obtain ⟨uj, huj⟩ := exists_divisor_at v j hj
      have huiTd : ui ∈ Td := std_divisor_mem hW hdN hui hv
      have hujTd : uj ∈ Td := std_divisor_mem hW hdN huj hv
      have heq : ui = uj := huniq ui huiTd uj hujTd
      subst heq
      have hcoord := congrArg (fun x : OrderedExp n (d + 1) => (x.1 i : ℕ)) (hui.trans huj.symm)
      simp only [mulExponent, ite_true] at hcoord
      by_contra hne
      simp [hne] at hcoord
    refine Finset.card_le_one.mpr fun v₁ hv₁ v₂ hv₂ => ?_
    obtain ⟨i₁, u₁, hu₁⟩ := exponent_pred_local v₁
    obtain ⟨i₂, u₂, hu₂⟩ := exponent_pred_local v₂
    have hu₁Td : u₁ ∈ Td := std_divisor_mem hW hdN hu₁ hv₁
    have hu₂Td : u₂ ∈ Td := std_divisor_mem hW hdN hu₂ hv₂
    have hu_eq : u₁ = u₂ := huniq u₁ hu₁Td u₂ hu₂Td
    have hv₁_pos : 1 ≤ (v₁.1 i₁ : ℕ) := by
      have := congrArg (fun x : OrderedExp n (d + 1) => (x.1 i₁ : ℕ)) hu₁
      simp only [mulExponent, ite_true] at this; omega
    have hv₂_pos : 1 ≤ (v₂.1 i₂ : ℕ) := by
      have := congrArg (fun x : OrderedExp n (d + 1) => (x.1 i₂ : ℕ)) hu₂
      simp only [mulExponent, ite_true] at this; omega
    have hv₁_zero : ∀ k, k ≠ i₁ → (v₁.1 k : ℕ) = 0 := by
      intro k hk
      by_contra hne
      exact hk (hsingle_var v₁ hv₁ k i₁ (by omega) hv₁_pos)
    have hv₂_zero : ∀ k, k ≠ i₂ → (v₂.1 k : ℕ) = 0 := by
      intro k hk
      by_contra hne
      exact hk (hsingle_var v₂ hv₂ k i₂ (by omega) hv₂_pos)
    have hu₁_i₁ : (u₁.1 i₁ : ℕ) = d := by
      have hsum : (∑ k : Fin n, (v₁.1 k : ℕ)) = d + 1 := v₁.2
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i₁)] at hsum
      have hz : (∑ k ∈ Finset.univ.erase i₁, (v₁.1 k : ℕ)) = 0 :=
        Finset.sum_eq_zero fun k hk => hv₁_zero k (Finset.mem_erase.mp hk).1
      have hvi : (v₁.1 i₁ : ℕ) = d + 1 := by omega
      have hc := congrArg (fun x : OrderedExp n (d + 1) => (x.1 i₁ : ℕ)) hu₁
      simp only [mulExponent, ite_true] at hc
      omega
    have hi_eq : i₁ = i₂ := by
      by_contra hne
      have hv₂i₁ : (v₂.1 i₁ : ℕ) = 0 := hv₂_zero i₁ hne
      have hc := congrArg (fun x : OrderedExp n (d + 1) => (x.1 i₁ : ℕ)) hu₂
      simp only [mulExponent, hne, ite_false, add_zero] at hc
      rw [← hu_eq, hu₁_i₁] at hc
      omega
    rw [← hu₁, ← hu₂, hi_eq, hu_eq]

end RegularLinearMacaulay

/-! ### 5. W25 Theorem A for `σ_{6, 7}` at Border Rank 45 -/

section TheoremASigma67

/-- **W25 Theorem A(2) for `σ_{6, 7}` at rank 45:** `h_J(d) + δ_d ≤ 45` for every `d ≤ 6`. -/
public theorem sigma67_rank45_defect_le_sub {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (d : ℕ) (hd : d ≤ 6) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ degPiece J d (by omega)) +
        apolarDefect hN (esymm (Fin 7) ℂ 6) J d hd ≤ 45 := by
  have hIF : degPiece I d (by omega) ≤ apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := by
    intro p hp
    rw [mem_apolarIdeal_iff]
    exact fun β => apolar_all_of_top_degree hN hI (esymm (Fin 7) ℂ 6) hApolar ⟨d, by omega⟩ hd p hp β
  exact (hilbert_add_apolarDefect_le hN (esymm (Fin 7) ℂ 6) I J d hd
    (hIJ ⟨d, by omega⟩) hIF).trans (hH_le ⟨d, by omega⟩)

/-- **W25 Theorem A(1) for `σ_{6, 7}` at rank 45:** `δ_6 = 1` and `h_J(6) ≤ 44`. -/
public theorem sigma67_rank45_defect_six_eq_one {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c) :
    apolarDefect hN (esymm (Fin 7) ℂ 6) J 6 le_rfl = 1 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece J 6 hN) ≤ 44 := by
  have hle1 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 6 le_rfl ≤ 1 := by
    have h := apolarDefect_le_apolarCodim hN (esymm (Fin 7) ℂ 6) J 6 le_rfl
    rw [apolarIdeal_esymm_codim le_rfl (by decide : 6 ≤ 7)] at h
    exact h
  have hne0 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 6 le_rfl ≠ 0 := by
    intro h0
    have hinf := apolarDefect_add_finrank_inf hN (esymm (Fin 7) ℂ 6) J 6 le_rfl
    rw [h0, zero_add] at hinf
    have heq : degPiece J 6 hN ⊓ apolarIdeal 6 (esymm (Fin 7) ℂ 6) 6 = degPiece J 6 hN :=
      Submodule.eq_of_le_of_finrank_eq inf_le_left hinf
    have hJtop : ∀ p ∈ degPiece J 6 hN, ∀ β : OrderedExp 7 0,
        apolarPair p (esymm (Fin 7) ℂ 6) β = 0 := by
      intro p hp β
      have hp' : p ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) 6 := (heq ▸ hp).2
      exact (mem_apolarIdeal_iff _ p).mp hp' β
    have h49 := even_apolar_saturated_lower_bound_sigma67 hN J hJ hJtop c hreg_q
    have h45 := sigma67_rank45_defect_le_sub hN hI hIJ hH_le hApolar 5 (by decide)
    omega
  have hd6 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 6 le_rfl = 1 := by omega
  have hsum6 := sigma67_rank45_defect_le_sub hN hI hIJ hH_le hApolar 6 le_rfl
  exact ⟨hd6, by omega⟩

private theorem sigma67_h1_add_defect1_eq_seven {N : ℕ} (hN : 6 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 1 ⧸ degPiece J 1 (by omega)) +
      apolarDefect hN (esymm (Fin 7) ℂ 6) J 1 (by decide) = 7 := by
  have hinf := finrank_quotient_inf_apolarIdeal hN (esymm (Fin 7) ℂ 6) J 1 (by decide)
  rw [apolarIdeal_esymm_one_eq_bot (by decide) (by decide), inf_bot_eq] at hinf
  have hfq := (⊥ : Submodule ℂ (HomogPoly (K := ℂ) 7 1)).finrank_quotient_add_finrank
  rw [finrank_bot, add_zero] at hfq
  have hdim : Module.finrank ℂ (HomogPoly (K := ℂ) 7 1) = 7 := by
    simp [HomogPoly, card_orderedExp_one]
  omega

/-- **W25 Theorem A(4) + `δ_1 + δ_3 ≥ 4` and `h_J(3) ≤ 38` for `σ_{6, 7}` at rank 45.** -/
public theorem sigma67_rank45_defect1_add_defect3_ge_four {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c) :
    4 ≤ apolarDefect hN (esymm (Fin 7) ℂ 6) J 1 (by decide) +
        apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) ≤ 38 := by
  have h1_sum := sigma67_h1_add_defect1_eq_seven hN J
  have hq3 := regular_quadric_hilbert_step_ge (n := 7) (D := 6) (by decide) hN J c hreg_q 1
    (by decide) (by decide)
  have hq5 := regular_quadric_hilbert_step_ge (n := 7) (D := 6) (by decide) hN J c hreg_q 3
    (by decide) (by decide)
  have hcat3 : catalecticantRankEsymm 7 6 3 = 35 := by decide
  have hcat5 : catalecticantRankEsymm 7 6 5 = 7 := by decide
  change Module.finrank ℂ (HomogPoly (K := ℂ) 7 1 ⧸ degPiece J 1 (by omega)) +
      (catalecticantRankEsymm 7 6 3 - apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide)) ≤
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) at hq3
  change Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) +
      (catalecticantRankEsymm 7 6 5 - apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) ≤
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) at hq5
  rw [hcat3] at hq3
  rw [hcat5] at hq5
  have hd3_le : apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide) ≤ 35 := by
    have h := apolarDefect_le_apolarCodim hN (esymm (Fin 7) ℂ 6) J 3 (by decide)
    rw [apolarIdeal_esymm_codim (by decide) (by decide)] at h
    exact h
  have hd5_le : apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide) ≤ 7 := by
    have h := apolarDefect_le_apolarCodim hN (esymm (Fin 7) ℂ 6) J 5 (by decide)
    rw [apolarIdeal_esymm_codim (by decide) (by decide)] at h
    exact h
  have h5_ub := sigma67_rank45_defect_le_sub hN hI hIJ hH_le hApolar 5 (by decide)
  omega

/-- **W25 Theorem A(5) for `σ_{6, 7}` at rank 45:** `5 ≤ δ_5`. -/
public theorem sigma67_rank45_delta5_ge_five {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear J 5 ℓ) :
    5 ≤ apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide) := by
  have h13_h3 := sigma67_rank45_defect1_add_defect3_ge_four hN hI hIJ hH_le hApolar c hreg_q
  have hδ1_le : apolarDefect hN (esymm (Fin 7) ℂ 6) J 1 (by decide) ≤
      Nat.choose (apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) 5 :=
    apolarDefect_le_choose (by decide) hN hJ 5 (by decide)
  have hδ3_le : apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide) ≤
      Nat.choose (apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) 3 :=
    apolarDefect_le_choose (by decide) hN hJ 3 (by decide)
  by_contra hlt
  have hv_le : apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide) ≤ 4 := by omega
  rcases Nat.lt_or_eq_of_le hv_le with hv3 | hv4
  · have hch5 : Nat.choose (apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) 5 = 0 :=
      Nat.choose_eq_zero_of_lt (by omega)
    have hch3 : Nat.choose (apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) 3 ≤ 1 := by
      have hle3 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide) ≤ 3 := by omega
      generalize apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide) = v at hle3 ⊢
      interval_cases v <;> decide
    omega
  · -- Case v = δ_5 = 4: δ_1 = 0, δ_3 = 4 = C(4,3) ⇒ δ_4 = 6 ⇒ h(3) = 38, h(4) ≤ 39, h(5) = 41
    have hδ1_0 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 1 (by decide) = 0 := by
      rw [hv4] at hδ1_le; exact Nat.eq_zero_of_le_zero hδ1_le
    have hδ3_4 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide) = 4 := by
      rw [hv4] at hδ3_le
      have h43 : Nat.choose 4 3 = 4 := by decide
      rw [h43] at hδ3_le
      omega
    have hδ4_6 : apolarDefect hN (esymm (Fin 7) ℂ 6) J 4 (by decide) = 6 := by
      have hv4' : apolarDefect hN (esymm (Fin 7) ℂ 6) J (6 - 1) (by decide) = 4 := hv4
      have hprop := apolarDefect_pred_eq_choose (n := 7) (D := 6) (by decide) hN hJ 2
        (by decide) (by omega) (by rw [hv4', hδ3_4]; rfl)
      rw [hv4'] at hprop
      exact hprop
    have h1_sum := sigma67_h1_add_defect1_eq_seven hN J
    have hq3 := regular_quadric_hilbert_step_ge (n := 7) (D := 6) (by decide) hN J c hreg_q 1
      (by decide) (by decide)
    have hq5 := regular_quadric_hilbert_step_ge (n := 7) (D := 6) (by decide) hN J c hreg_q 3
      (by decide) (by decide)
    have hcat3 : catalecticantRankEsymm 7 6 3 = 35 := by decide
    have hcat5 : catalecticantRankEsymm 7 6 5 = 7 := by decide
    change Module.finrank ℂ (HomogPoly (K := ℂ) 7 1 ⧸ degPiece J 1 (by omega)) +
        (catalecticantRankEsymm 7 6 3 - apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) at hq3
    change Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) +
        (catalecticantRankEsymm 7 6 5 - apolarDefect hN (esymm (Fin 7) ℂ 6) J 5 (by decide)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) at hq5
    rw [hcat3, hδ3_4] at hq3
    rw [hcat5, hv4] at hq5
    have hh3_eq : Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) = 38 := by
      omega
    have hh4_le : Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) ≤ 39 := by
      have h4_ub := sigma67_rank45_defect_le_sub hN hI hIJ hH_le hApolar 4 (by decide)
      omega
    have hh5_ge : 41 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) := by
      omega
    have hstep4 := hilbert_diff_eq_addLinear hJ ℓ hreg_l 3 (by decide) (by omega)
    have hstep5 := hilbert_diff_eq_addLinear hJ ℓ hreg_l 4 (by decide) (by omega)
    change Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) +
        Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece (idealAddLinear J ℓ) 4 (by omega)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) at hstep4
    change Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) +
        Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece (idealAddLinear J ℓ) 5 (by omega)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) at hstep5
    have ha4_le : Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸
        degPiece (idealAddLinear J ℓ) 4 (by omega)) ≤ 1 := by omega
    have ha5_le : Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸
        degPiece (idealAddLinear J ℓ) 5 (by omega)) ≤ 1 :=
      (hilbert_succ_le_of_le_one (by decide) (by omega) (idealAddLinear_graded hJ ℓ) ha4_le).trans ha4_le
    omega

/-- **W25 Theorem A(5) Corollary for `σ_{6, 7}` at rank 45:** `h_J(5) ≤ 40`. -/
public theorem sigma67_rank45_hJ5_le_40 {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear J 5 ℓ) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) ≤ 40 := by
  have hd5 := sigma67_rank45_delta5_ge_five hN hI hJ hIJ hH_le hApolar c hreg_q ℓ hreg_l
  have hsum5 := sigma67_rank45_defect_le_sub hN hI hIJ hH_le hApolar 5 (by decide)
  omega

/-- Packaged W25 Theorem A applied directly to the cutoff saturation `J = satAt I`. -/
public theorem sigma67_rank45_satAt_theorem_A {N : ℕ} (hN : 6 ≤ N)
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric (satAt I) 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear (satAt I) 5 ℓ) :
    apolarDefect hN (esymm (Fin 7) ℂ 6) (satAt I) 6 le_rfl = 1 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece (satAt I) 6 hN) ≤ 44 ∧
      5 ≤ apolarDefect hN (esymm (Fin 7) ℂ 6) (satAt I) 5 (by decide) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece (satAt I) 5 (by omega)) ≤ 40 := by
  have h1 := sigma67_rank45_defect_six_eq_one hN hI (satAt_graded I) (le_satAt hI)
    hH_le hApolar c hreg_q
  have h5 := sigma67_rank45_delta5_ge_five hN hI (satAt_graded I) (le_satAt hI)
    hH_le hApolar c hreg_q ℓ hreg_l
  have hh5 := sigma67_rank45_hJ5_le_40 hN hI (satAt_graded I) (le_satAt hI)
    hH_le hApolar c hreg_q ℓ hreg_l
  exact ⟨h1.1, h1.2, h5, hh5⟩

end TheoremASigma67

/-! ### 6. W25 Theorem B — Hall-Deficiency Monomial Shadow Bound -/

section MatchingDeficiencyShadow

/-- **Pure Combinatorial Matching-Deficiency Bound:**
for any finite universe `U`, matching domain `A ⊆ U`, map `M` injective on `A`, subset `T ⊆ U`,
and target `T'` containing `M(u)` for every `u ∈ T ∩ A`:
`T.card + A.card ≤ T'.card + U.card`, hence `T.card - T'.card ≤ U.card - A.card`. -/
public theorem card_sub_le_matching_deficiency {α β : Type*} [DecidableEq α] [DecidableEq β]
    (U A T : Finset α) (T' : Finset β) (M : α → β)
    (hAU : A ⊆ U) (hTU : T ⊆ U) (hMinj : Set.InjOn M A)
    (hM_mem : ∀ u ∈ T ∩ A, M u ∈ T') :
    T.card + A.card ≤ T'.card + U.card ∧ T.card - T'.card ≤ U.card - A.card := by
  have himg_sub : (T ∩ A).image M ⊆ T' := by
    intro v hv
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hv
    exact hM_mem u hu
  have hcard_inter : (T ∩ A).card ≤ T'.card := by
    have hinj : Set.InjOn M ((T ∩ A : Finset α) : Set α) :=
      hMinj.mono fun x hx => Finset.mem_coe.mpr (Finset.mem_inter.mp (Finset.mem_coe.mp hx)).2
    rw [← Finset.card_image_of_injOn hinj]
    exact Finset.card_le_card himg_sub
  have hcard_union : (T ∪ A).card ≤ U.card :=
    Finset.card_le_card (Finset.union_subset hTU hAU)
  have hie := Finset.card_union_add_card_inter T A
  have hsum : T.card + A.card ≤ T'.card + U.card := by omega
  exact ⟨hsum, by omega⟩

/-- One-step monomial divisibility: `v` of degree `d` divides `u` of degree `d + 1`. -/
def expDivides {n d : ℕ} (v : OrderedExp n d) (u : OrderedExp n (d + 1)) : Prop :=
  ∃ i : Fin n, mulExponent i v = u

/-- **Monomial-Divisibility Shadow Deficiency Bound:**
if `T ⊆ U` is closed downward under degree-`d` divisors into `T'` and `(A, M)` is a
divisibility matching from `A ⊆ U` into degree-`d` monomials, then
`|T| - |T'| ≤ |U| - |A|`. -/
public theorem monomial_shadow_deficiency_bound {n d : ℕ}
    (U A T : Finset (OrderedExp n (d + 1))) (T' : Finset (OrderedExp n d))
    (M : OrderedExp n (d + 1) → OrderedExp n d)
    (hAU : A ⊆ U) (hTU : T ⊆ U)
    (hMinj : Set.InjOn M A)
    (hMdiv : ∀ u ∈ A, expDivides (M u) u)
    (hdown : ∀ u ∈ T, ∀ v : OrderedExp n d, expDivides v u → v ∈ T') :
    T.card - T'.card ≤ U.card - A.card := by
  classical
  exact (card_sub_le_matching_deficiency U A T T' M hAU hTU hMinj
    (fun u hu => hdown u (Finset.mem_inter.mp hu).1 (M u)
      (hMdiv u (Finset.mem_inter.mp hu).2))).2

/-- **W25 Theorem B — Hall-Deficiency Hilbert Difference Bound:**
for any graded ideal `J` through `N ≥ d + 1`, any monomial set `G ⊆ leadingIndices (J_{d+1})`
(with complement `U := univ \ G`), and any divisibility matching `(A, M)` from `A ⊆ U` into
degree-`d` monomials,
`h_J(d + 1) - h_J(d) ≤ |U| - |A|`. -/
public theorem hilbert_diff_le_matching_deficiency {n d N : ℕ} (hdN : d + 1 ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J)
    (G : Finset (OrderedExp n (d + 1)))
    (hG : G ⊆ leadingIndices (degPiece J (d + 1) hdN))
    (A : Finset (OrderedExp n (d + 1)))
    (M : OrderedExp n (d + 1) → OrderedExp n d)
    (hAU : A ⊆ Finset.univ \ G)
    (hMinj : Set.InjOn M A)
    (hMdiv : ∀ u ∈ A, expDivides (M u) u) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece J (d + 1) hdN) -
        Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) ≤
      (Finset.univ \ G).card - A.card := by
  classical
  let T := Finset.univ \ leadingIndices (degPiece J (d + 1) hdN)
  let T' := Finset.univ \ leadingIndices (degPiece J d (by omega))
  rw [← finrank_quotient_eq_card_std, ← finrank_quotient_eq_card_std]
  refine monomial_shadow_deficiency_bound (Finset.univ \ G) A T T' M hAU
    (Finset.sdiff_subset_sdiff Subset.rfl hG) hMinj hMdiv ?_
  rintro u hu v ⟨i, huv⟩
  exact std_divisor_mem hJ hdN huv hu

/-- **W25 Theorem B Corollary:** zero matching deficiency (`|U| - |A| = 0`) is impossible
whenever `h_J(d) < h_J(d + 1)`. -/
public theorem matching_deficiency_pos_of_hilbert_lt {n d N : ℕ} (hdN : d + 1 ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J)
    (G : Finset (OrderedExp n (d + 1)))
    (hG : G ⊆ leadingIndices (degPiece J (d + 1) hdN))
    (A : Finset (OrderedExp n (d + 1)))
    (M : OrderedExp n (d + 1) → OrderedExp n d)
    (hAU : A ⊆ Finset.univ \ G)
    (hMinj : Set.InjOn M A)
    (hMdiv : ∀ u ∈ A, expDivides (M u) u)
    (hlt : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) <
      Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece J (d + 1) hdN)) :
    1 ≤ (Finset.univ \ G).card - A.card := by
  have h := hilbert_diff_le_matching_deficiency hdN hJ G hG A M hAU hMinj hMdiv
  omega

/-- **Combined W25 Theorems A + B (`σ_{6, 7}` at rank 45, `def(G) ≤ 1 ⇒ h_J(6) ≤ 41`):** -/
public theorem sigma67_rank45_hJ6_le_41_of_deficiency_le_one {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J)
    (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear J 5 ℓ)
    (G : Finset (OrderedExp 7 6))
    (hG : G ⊆ leadingIndices (degPiece J 6 hN))
    (A : Finset (OrderedExp 7 6))
    (M : OrderedExp 7 6 → OrderedExp 7 5)
    (hAU : A ⊆ Finset.univ \ G)
    (hMinj : Set.InjOn M A)
    (hMdiv : ∀ u ∈ A, expDivides (M u) u)
    (hdef : (Finset.univ \ G).card - A.card ≤ 1) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece J 6 hN) ≤ 41 := by
  have h5 := sigma67_rank45_hJ5_le_40 hN hI hJ hIJ hH_le hApolar c hreg_q ℓ hreg_l
  have hdiff := hilbert_diff_le_matching_deficiency (d := 5) hN hJ G hG A M hAU hMinj hMdiv
  change Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece J 6 hN) -
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) ≤ _ at hdiff
  omega

end MatchingDeficiencyShadow


end WaringEsymm4
