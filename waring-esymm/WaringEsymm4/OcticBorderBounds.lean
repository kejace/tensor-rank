module

public import WaringEsymm4.BorderRemovalCubicFinal

@[expose] public section
namespace WaringEsymm4
open Matrix MvPolynomial Filter Topology

/-- A squarefree quartic in four variables has just one possible exponent. -/
theorem quartic_four_exp_unique (γ : Fin 4 →₀ ℕ)
    (hdeg : ∑ i, γ i = 4) (hsf : ∀ i, γ i ≤ 1) :
    γ = Finsupp.equivFunOnFinite.symm (fun _ : Fin 4 => 1) := by
  have h0 := hsf 0
  have h1 := hsf 1
  have h2 := hsf 2
  have h3 := hsf 3
  simp [Fin.sum_univ_succ] at hdeg
  ext i
  change γ i = 1
  fin_cases i <;> norm_num at * <;> omega

/-- A nonzero homogeneous squarefree quartic cannot have border length at most seven. -/
theorem squarefree_quartic_not_hasBorderWaringDecomp {n r : ℕ} (hr : r ≤ 7)
    (F : MvPolynomial (Fin n) ℂ) (hF : F ≠ 0)
    (hsf : ∀ γ, F.coeff γ ≠ 0 → (∑ i, γ i) = 4 ∧ ∀ i, γ i ≤ 1) :
    ¬ HasBorderWaringDecompℂ 4 r F := by
  classical
  intro hb
  obtain ⟨γ₀, hγ₀⟩ : ∃ γ, F.coeff γ ≠ 0 := by
    by_contra h
    push Not at h
    apply hF
    ext γ
    simpa using h γ
  have hdeg := (hsf γ₀ hγ₀).1
  have hsq := (hsf γ₀ hγ₀).2
  have hcard : γ₀.support.card = 4 := by
    calc
      γ₀.support.card = ∑ i ∈ γ₀.support, γ₀ i := by
        rw [Finset.card_eq_sum_ones]
        apply Finset.sum_congr rfl
        intro i hi
        have := Finsupp.mem_support_iff.mp hi
        have := hsq i
        omega
      _ = ∑ i, γ₀ i := Finset.sum_subset (Finset.subset_univ _)
        (fun i _ hi => Finsupp.notMem_support_iff.mp hi)
      _ = 4 := hdeg
  let q := γ₀.support.equivFinOfCardEq hcard
  let f : Fin 4 → Fin n := fun i => (q.symm i).val
  have hf : Function.Injective f := Subtype.val_injective.comp q.symm.injective
  let δ : Fin 4 →₀ ℕ := Finsupp.equivFunOnFinite.symm (fun _ => 1)
  have hmap : δ.mapDomain f = γ₀ := by
    ext i
    by_cases hi : i ∈ γ₀.support
    · obtain ⟨j, hj⟩ : ∃ j, f j = i := ⟨q ⟨i, hi⟩, by simp [f]⟩
      subst i
      rw [Finsupp.mapDomain_apply_of_injective hf]
      have hm : f j ∈ γ₀.support := (q.symm j).property
      have hn := Finsupp.mem_support_iff.mp hm
      have hl := hsq (f j)
      change 1 = γ₀ (f j)
      omega
    · have hn : i ∉ Set.range f := by
        rintro ⟨j, rfl⟩
        exact hi (q.symm j).property
      rw [Finsupp.mapDomain_of_notMem_range δ i hn, Finsupp.notMem_support_iff.mp hi]
  have heq : F.killCompl hf = F.coeff γ₀ • esymm (Fin 4) ℂ 4 := by
    ext γ
    rw [coeff_killCompl, coeff_smul, coeff_esymm_eq]
    by_cases hγ : γ = δ
    · subst γ
      rw [hmap]
      simp [δ]
    · have hz : F.coeff (γ.mapDomain f) = 0 := by
        by_contra hne
        have hh := hsf _ hne
        have htot : ∑ i, γ i = 4 := by simpa only [sum_mapDomain_fin] using hh.1
        have hsmall : ∀ i, γ i ≤ 1 := fun i => by
          simpa only [Finsupp.mapDomain_apply_of_injective hf] using hh.2 (f i)
        exact hγ (quartic_four_exp_unique γ htot hsmall)
      rw [hz]
      have hnot : ¬ ((∀ i, γ i ≤ 1) ∧ (∑ i, γ i) = 4) := by
        rintro ⟨hs, hd⟩
        exact hγ (quartic_four_exp_unique γ hd hs)
      simp only [and_comm] at hnot
      simp only [hnot, ↓reduceIte, smul_zero]
  have hrestricted := (hb.killCompl f hf).smul (by decide : 0 < 4) (F.coeff γ₀)⁻¹
  rw [heq, smul_smul, inv_mul_cancel₀ hγ₀, one_smul] at hrestricted
  rw [esymm_fin_self_eq_squarefree_monomial] at hrestricted
  exact sqfree_monomial_four_not_hasBorderWaringDecompℂ r (by omega) hrestricted

/-- The subspace of homogeneous squarefree quartic polynomials. -/
def squarefreeQuarticPolynomialSubspace (n : ℕ) : Submodule ℂ (MvPolynomial (Fin n) ℂ) where
  carrier := {F | ∀ γ, ((∑ i, γ i) ≠ 4 ∨ ∃ i, 1 < γ i) → F.coeff γ = 0}
  zero_mem' := by simp
  add_mem' := by
    intro F G hF hG γ hγ
    simp [hF γ hγ, hG γ hγ]
  smul_mem' := by
    intro c F hF γ hγ
    simp [hF γ hγ]

/-- Polynomial form of limiting-span squarefree transversality. -/
theorem limit_span_disjoint_squarefree_four_polynomial {n k r : ℕ} (hr : r ≤ 7)
    (a : ℕ → Fin r → Fin n → ℂ)
    (e : ℕ → Fin k → MvPolynomial (Fin n) ℂ)
    (e₀ : Fin k → MvPolynomial (Fin n) ℂ)
    (hspan : ∀ t i, e t i ∈ Submodule.span ℂ
      (Set.range (fun j => linearForm (a t j) ^ 4)))
    (hlim : ∀ i γ, Tendsto (fun t => (e t i).coeff γ) atTop (nhds ((e₀ i).coeff γ))) :
    Submodule.span ℂ (Set.range e₀) ⊓ squarefreeQuarticPolynomialSubspace n = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro F hF
  change F = 0
  by_contra hnz
  apply squarefree_quartic_not_hasBorderWaringDecomp hr F hnz ?_
    (hasBorderWaringDecomp_of_limit_span (by decide) a e e₀ hspan hlim F hF.1)
  intro γ hne
  constructor
  · by_contra hd
    exact hne (hF.2 γ (Or.inl hd))
  · intro i
    by_contra hi
    exact hne (hF.2 γ (Or.inr ⟨i, by omega⟩))

/-- Actual polynomial coefficients, without divided-power normalization. -/
noncomputable def quarticCoefficientVector {n : ℕ} (v : Fin n → ℂ) : ExpDeg n 4 → ℂ :=
  fun α => (linearForm v ^ 4).coeff (expDegToFinsupp α)

@[simp] theorem homogeneousDecode_quarticCoefficientVector {n : ℕ} (v : Fin n → ℂ) :
    homogeneousDecode n 4 (quarticCoefficientVector v) = linearForm v ^ 4 := by
  ext γ
  by_cases hγ : ∑ i, γ i = 4
  · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ hγ
    exact coeff_homogeneousDecode _ α
  · rw [coeff_homogeneousDecode_of_degree_ne _ γ hγ,
      coeff_linearForm_pow_eq_zero_of_sum_ne v 4 γ hγ]

/-- Limiting spans of at most seven quartic powers are transverse to squarefree quartics.
The frame may have any finite size; its orthonormality is unnecessary here. -/
theorem limit_span_disjoint_squarefree_four {n k r : ℕ} (hr : r ≤ 7)
    (a : ℕ → Fin r → Fin n → ℂ)
    (e : ℕ → Fin k → (ExpDeg n 4 → ℂ)) (e₀ : Fin k → (ExpDeg n 4 → ℂ))
    (hspan : ∀ t i, e t i ∈ Submodule.span ℂ
      (Set.range (fun j => quarticCoefficientVector (a t j))))
    (hlim : Tendsto e atTop (nhds e₀)) :
    Submodule.span ℂ (Set.range e₀) ⊓ squarefreeSubspace n 4 = ⊥ := by
  classical
  let L := homogeneousDecode n 4
  have hpolyspan : ∀ t i, L (e t i) ∈ Submodule.span ℂ
      (Set.range (fun j => linearForm (a t j) ^ 4)) := by
    intro t i
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp (hspan t i)
    apply (Submodule.mem_span_range_iff_exists_fun ℂ).mpr
    refine ⟨c, ?_⟩
    simpa only [map_sum, map_smul, L, homogeneousDecode_quarticCoefficientVector] using congrArg L hc
  have hpolylim : ∀ i γ, Tendsto (fun t => (L (e t i)).coeff γ)
      atTop (nhds ((L (e₀ i)).coeff γ)) := by
    intro i γ
    by_cases hγ : ∑ j, γ j = 4
    · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ hγ
      simpa only [L, coeff_homogeneousDecode] using
        tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hlim i) α
    · simpa only [L, coeff_homogeneousDecode_of_degree_ne _ γ hγ] using
        (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0))
  have hdis := limit_span_disjoint_squarefree_four_polynomial hr a
    (fun t i => L (e t i)) (fun i => L (e₀ i)) hpolyspan hpolylim
  apply le_antisymm ?_ bot_le
  intro g hg
  have hLg : L g ∈ Submodule.span ℂ (Set.range (fun i => L (e₀ i))) := by
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hg.1
    apply (Submodule.mem_span_range_iff_exists_fun ℂ).mpr
    exact ⟨c, by simpa only [map_sum, map_smul] using congrArg L hc⟩
  have hsf : L g ∈ squarefreeQuarticPolynomialSubspace n := by
    intro γ hγ
    by_cases hd : ∑ i, γ i = 4
    · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ hd
      rw [coeff_homogeneousDecode]
      apply hg.2 α
      intro hα
      rcases hγ with hdeg | ⟨i, hi⟩
      · exact hdeg α.property
      · exact (not_lt_of_ge (hα i)) hi
    · exact coeff_homogeneousDecode_of_degree_ne _ γ hd
  have hz : L g = 0 := by
    have hm : L g ∈ Submodule.span ℂ (Set.range (fun i => L (e₀ i))) ⊓
        squarefreeQuarticPolynomialSubspace n := ⟨hLg, hsf⟩
    rwa [hdis, Submodule.mem_bot] at hm
  change g = 0
  funext α
  have hh := congrArg (fun F => F.coeff (expDegToFinsupp α)) hz
  simpa [L] using hh

theorem exists_seven_spanning_frame_subsequence {S : Type*} [Fintype S]
    (E : ℕ → Submodule ℂ (EuclideanSpace ℂ S))
    (hdim : ∀ t, Module.finrank ℂ (E t) ≤ 7) :
    ∃ (k : ℕ) (_ : k ≤ 7) (e : ℕ → Fin k → EuclideanSpace ℂ S)
      (e₀ : Fin k → EuclideanSpace ℂ S) (φ : ℕ → ℕ), StrictMono φ ∧
      (∀ t, Orthonormal ℂ (e t)) ∧
      (∀ t, Submodule.span ℂ (Set.range (e t)) = E (φ t)) ∧
      Tendsto e atTop (nhds e₀) ∧ Orthonormal ℂ e₀ := by
  classical
  let d (t : ℕ) : Fin 8 := ⟨Module.finrank ℂ (E t), by have := hdim t; omega⟩
  obtain ⟨k, hk⟩ := Finite.exists_infinite_fiber d
  have hs : (d ⁻¹' {k}).Infinite := Set.infinite_coe_iff.mp hk
  obtain ⟨ψ, hψ, hψmem⟩ := Nat.exists_strictMono_subsequence (P := fun t => d t = k)
    (fun N => by
      obtain ⟨t, ht, hNt⟩ := hs.exists_gt N
      exact ⟨t, hNt, ht⟩)
  have hconstant : ∀ t, Module.finrank ℂ (E (ψ t)) = k.val := fun t =>
    congrArg Fin.val (hψmem t)
  obtain ⟨e, e₀, φ, hφ, he, hspan, hconv, he₀⟩ :=
    exists_spanning_frame_subsequence (E ∘ ψ) k.val hconstant
  exact ⟨k.val, by omega, e, e₀, ψ ∘ φ, hψ.comp hφ, he, hspan, hconv, he₀⟩

private theorem transverse_chart {S K : Type*} [Fintype S] [Fintype K] [DecidableEq S] [DecidableEq K] (e : K → S → ℂ)
    (he : LinearIndependent ℂ e) (V : Submodule ℂ (S → ℂ))
    (hd : Submodule.span ℂ (Set.range e) ⊓ V = ⊥) :
    ∃ R : Matrix K S ℂ, R * (Matrix.of fun s k => e k s) = 1 ∧ ∀ x ∈ V, R *ᵥ x = 0 := by
  let E : (K → ℂ) →ₗ[ℂ] (S → ℂ) := Matrix.toLin' (fun s k => e k s)
  have hrange : LinearMap.range E = Submodule.span ℂ (Set.range e) := Matrix.range_toLin' _
  have hinj : Function.Injective E := by
    intro x y h
    apply (linearIndependent_iff_injective_fintypeLinearCombination.mp he)
    ext s
    have hs := congrFun h s
    change (Matrix.of (fun s k => e k s) *ᵥ x) s =
      (Matrix.of (fun s k => e k s) *ᵥ y) s at hs
    simpa [E, Matrix.mulVec, dotProduct,
      Fintype.linearCombination_apply, Finset.sum_apply, smul_eq_mul, mul_comm] using hs
  have hq : LinearMap.ker (V.mkQ.comp E) = ⊥ := by
    rw [LinearMap.ker_eq_bot]
    intro x y h; apply hinj
    have hv : E (x - y) ∈ V := by
      apply (Submodule.Quotient.mk_eq_zero V).mp
      simpa using sub_eq_zero.mpr h
    have hz : E (x - y) ∈ Submodule.span ℂ (Set.range e) ⊓ V :=
      ⟨hrange ▸ ⟨x - y, rfl⟩, hv⟩
    rw [hd, Submodule.mem_bot] at hz
    exact sub_eq_zero.mp (by simpa using hz)
  obtain ⟨L, hL⟩ := (V.mkQ.comp E).exists_leftInverse_of_injective hq
  refine ⟨LinearMap.toMatrix' (L.comp V.mkQ), ?_, ?_⟩
  · have hE : LinearMap.toMatrix' E = Matrix.of (fun s k => e k s) :=
      LinearMap.toMatrix'_toLin' _
    rw [← hE, ← LinearMap.toMatrix'_comp]
    change LinearMap.toMatrix' (L.comp (V.mkQ.comp E)) = 1
    rw [hL]; simp
  · intro x hx
    rw [LinearMap.toMatrix'_mulVec]
    simp [(Submodule.Quotient.mk_eq_zero V).mpr hx]
private theorem quartic_projectors {n r : ℕ} (hr : r ≤ 7) (a : ℕ → Fin r → Fin n → ℂ) :
    ∃ (φ : ℕ → ℕ) (P : ℕ → Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ)
      (P₀ : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ),
      StrictMono φ ∧ Tendsto P atTop (nhds P₀) ∧
      (∀ x ∈ squarefreeSubspace n 4, P₀ *ᵥ x = x) ∧
      (∀ᶠ t in atTop, ∀ j, P t *ᵥ quarticCoefficientVector (a (φ t) j) = 0) := by
  classical
  let c := EuclideanSpace.equiv (ExpDeg n 4) ℂ
  let E t := Submodule.span ℂ (Set.range (fun j => c.symm (quarticCoefficientVector (a t j))))
  obtain ⟨k, _, e, e₀, φ, hφ, _, hs, ht, he₀⟩ :=
    exists_seven_spanning_frame_subsequence E (fun t =>
      (finrank_range_le_card _).trans (by simpa using hr))
  let f t i := c (e t i)
  let f₀ i := c (e₀ i)
  have hspan t : Submodule.span ℂ (Set.range (f t)) =
      Submodule.span ℂ (Set.range (fun j => quarticCoefficientVector (a (φ t) j))) := by
    have h := congrArg (Submodule.map c.toLinearMap) (hs t)
    simpa [E, f, Submodule.map_span, ← Set.range_comp, Function.comp_def] using h
  have hf : Tendsto f atTop (nhds f₀) :=
    tendsto_pi_nhds.mpr fun i => c.continuous.tendsto _ |>.comp (tendsto_pi_nhds.mp ht i)
  have hd := limit_span_disjoint_squarefree_four hr (fun t => a (φ t)) f f₀
    (fun t i => hspan t ▸ Submodule.subset_span (Set.mem_range_self i)) hf
  obtain ⟨R, hR, hRV⟩ := transverse_chart f₀
    (he₀.linearIndependent.map' c.toLinearMap (LinearMap.ker_eq_bot.mpr c.injective)) (squarefreeSubspace n 4) hd
  let B t : Matrix (ExpDeg n 4) (Fin k) ℂ := Matrix.of fun s i => f t i s
  let B₀ : Matrix (ExpDeg n 4) (Fin k) ℂ := Matrix.of fun s i => f₀ i s
  have hB : Tendsto B atTop (nhds B₀) := tendsto_pi_nhds.mpr fun s =>
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hf i) s
  have hdet : (R * B₀).det ≠ 0 := by rw [show R * B₀ = 1 from hR]; simp
  refine ⟨φ, fun t => frameProjector (B t) R, frameProjector B₀ R, hφ,
    tendsto_frameProjector B B₀ R hB hdet, ?_, ?_⟩
  · intro x hx
    change (1 - B₀ * (R * B₀)⁻¹ * R) *ᵥ x = x
    simp only [Matrix.sub_mulVec, Matrix.one_mulVec, ← Matrix.mulVec_mulVec,
      hRV x hx, Matrix.mulVec_zero, sub_zero]
  · filter_upwards [eventually_frame_chart B B₀ R hB hdet] with t ht j
    have hm : quarticCoefficientVector (a (φ t) j) ∈ Submodule.span ℂ (Set.range (f t)) :=
      (hspan t).symm ▸ Submodule.subset_span (Set.mem_range_self j)
    obtain ⟨v, hv⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hm
    have hv' : B t *ᵥ v = quarticCoefficientVector (a (φ t) j) := by
      ext s
      change (∑ i, f t i s * v i) = _
      have hvs := congrFun hv s
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hvs
      rw [← hvs]
      exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
    rw [← hv', Matrix.mulVec_mulVec, frameProjector_kill _ _ ht, Matrix.zero_mulVec]
private noncomputable def quarticWeight {n : ℕ} (α : ExpDeg n 4) : ℂ := ∏ i, ((α.1 i : ℕ).factorial : ℂ)
private theorem quarticWeight_ne_zero {n : ℕ} (α : ExpDeg n 4) : quarticWeight α ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun _ _ => Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
private theorem quartic_eval {n : ℕ} (v : Fin n → ℂ) (α : ExpDeg n 4) :
    symmetricEval v α = quarticWeight α * quarticCoefficientVector v α / 24 := by
  have h := factorial_mul_coeff_linearForm_pow v 4 (expDegToFinsupp α) α.2
  change quarticWeight α * quarticCoefficientVector v α = 24 * symmetricEval v α at h
  rw [h]; ring
private noncomputable def quarticLift {n : ℕ} {U : Type*} [DecidableEq U]
    (P : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ) : Matrix (ExpDeg n 4 × U) (ExpDeg n 4 × U) ℂ :=
  Matrix.of fun (row col : ExpDeg n 4 × U) => if row.2 = col.2 then
    quarticWeight row.1 * P row.1 col.1 / quarticWeight col.1 else 0
private theorem quarticLift_mul {n : ℕ} {U J : Type*} [Fintype U] [DecidableEq U]
    (P : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ)
    (M : Matrix (ExpDeg n 4 × U) J ℂ) (α : ExpDeg n 4) (u : U) (j : J) :
    (quarticLift (U := U) P * M) (α, u) j =
      quarticWeight α * (P *ᵥ (fun β => M (β, u) j / quarticWeight β)) α := by
  classical
  simp [quarticLift, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mulVec,
    dotProduct, Finset.mul_sum, div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm]
private theorem quarticLift_fix {n : ℕ} {U J : Type*} [Fintype U] [DecidableEq U]
    (P : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ)
    (hP : ∀ x ∈ squarefreeSubspace n 4, P *ᵥ x = x)
    (M : Matrix (ExpDeg n 4 × U) J ℂ) (hM : ∀ α, ¬ isSquarefreeExp α → ∀ u j, M (α, u) j = 0) :
    quarticLift (U := U) P * M = M := by
  ext ⟨α, u⟩ j
  rw [quarticLift_mul, hP _ (show (fun β => M (β, u) j / quarticWeight β) ∈
      squarefreeSubspace n 4 from fun β hβ => by simp [hM β hβ])]
  exact mul_div_cancel₀ _ (quarticWeight_ne_zero α)
private theorem quarticLift_kill {n d a D : ℕ} {U W : Type*} [Fintype U] [Fintype W] [DecidableEq U]
    (Φ : SymmetricFlattening n d a 4 D U W)
    (P : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ) (v : Fin n → ℂ)
    (hP : P *ᵥ quarticCoefficientVector v = 0) : quarticLift (U := U) P * Φ.toLinearMap (linearForm v ^ d) = 0 := by
  obtain ⟨T, hT⟩ := Φ.pureFactor v
  ext ⟨α, u⟩ ⟨β, w⟩
  rw [quarticLift_mul]
  have heq : (fun γ => Φ.toLinearMap (linearForm v ^ d) (γ, u) (β, w) /
      quarticWeight γ) = (T u w * symmetricEval v β / 24) • quarticCoefficientVector v := by
    funext γ; rw [hT, quartic_eval]
    simp only [Pi.smul_apply, smul_eq_mul]
    field_simp [quarticWeight_ne_zero γ]
  rw [heq, Matrix.mulVec_smul, hP]; simp
private theorem tendsto_quarticLift {n : ℕ} {U : Type*} [DecidableEq U]
    (P : ℕ → Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ)
    (P₀ : Matrix (ExpDeg n 4) (ExpDeg n 4) ℂ) (h : Tendsto P atTop (nhds P₀)) :
    Tendsto (fun t => quarticLift (U := U) (P t)) atTop (nhds (quarticLift P₀)) := by
  apply tendsto_pi_nhds.mpr fun row => tendsto_pi_nhds.mpr fun col => ?_
  simp only [quarticLift, Matrix.of_apply]
  split_ifs
  · exact ((tendsto_pi_nhds.mp (tendsto_pi_nhds.mp h row.1) col.1).const_mul _).div_const _
  · exact tendsto_const_nhds
namespace SymmetricFlattening
/-- Fourteen-summand removal for a flattening with quartic symmetric factors. -/
public theorem border_removal_quartic {n d D r : ℕ} {U W : Type*}
    [Fintype U] [Fintype W] [DecidableEq U] [DecidableEq W]
    (Φ : SymmetricFlattening n d 4 4 D U W) (F : MvPolynomial (Fin n) ℂ)
    (hrows : ∀ α, ¬ isSquarefreeExp α → ∀ u col, Φ.toLinearMap F (α, u) col = 0)
    (hcols : ∀ β, ¬ isSquarefreeExp β → ∀ row w, Φ.toLinearMap F row (β, w) = 0)
    (hborder : HasBorderWaringDecompℂ d r F) : (Φ.toLinearMap F).rank ≤ (r - 14) * D := by
  classical
  obtain ⟨A, hA⟩ := hborder
  let l : Fin (min r 7) → Fin r := fun j => ⟨j, lt_of_lt_of_le j.2 (min_le_left _ _)⟩
  let q : Fin (min (r - 7) 7) → Fin r := fun j => ⟨j.val + 7, by have := j.2; omega⟩
  obtain ⟨φ, P, P₀, hφ, hP, hPfix, hPk⟩ := quartic_projectors (min_le_right _ _) (fun t j => A t (l j))
  obtain ⟨ψ, Q, Q₀, hψ, hQ, hQfix, hQk⟩ := quartic_projectors (min_le_right _ _) (fun t j => A (φ t) (q j))
  let M t j := Φ.toLinearMap (linearForm (A (φ (ψ t)) j) ^ d)
  let LP t := quarticLift (U := U) (P (ψ t))
  let RQ t := (quarticLift (U := W) (Q t))ᵀ
  let LP₀ := quarticLift (U := U) P₀
  let RQ₀ := (quarticLift (U := W) Q₀)ᵀ
  have hLP := tendsto_quarticLift (U := U) _ _ (hP.comp hψ.tendsto_atTop)
  have hRQ : Tendsto RQ atTop (nhds RQ₀) :=
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j =>
      tendsto_pi_nhds.mp (tendsto_pi_nhds.mp (tendsto_quarticLift (U := W) _ _ hQ) j) i
  have hpfix : LP₀ * Φ.toLinearMap F = Φ.toLinearMap F := quarticLift_fix _ hPfix _ hrows
  have hqfix : Φ.toLinearMap F * RQ₀ = Φ.toLinearMap F := by
    have h := quarticLift_fix Q₀ hQfix (Φ.toLinearMap F)ᵀ (fun β hβ w row => hcols β hβ row w)
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose] using congrArg Matrix.transpose h
  let rem : Fin (min r 14) ↪ Fin r := ⟨fun j => ⟨j, lt_of_lt_of_le j.2 (min_le_left _ _)⟩,
    fun i j h => Fin.ext (congrArg (fun x : Fin r => x.val) h)⟩
  have hk : ∀ᶠ t in atTop, ∀ j ∈ Finset.univ.map rem, LP t * M t j * RQ t = 0 := by
    filter_upwards [hψ.tendsto_atTop.eventually hPk, hQk] with t hpt hqt j hj
    obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hj
    by_cases hi : i.val < 7
    · have he : rem i = l ⟨i.val, by have := i.2; omega⟩ := Fin.ext rfl
      rw [he]
      change quarticLift (P (ψ t)) * Φ.toLinearMap (linearForm _ ^ d) * RQ t = 0
      rw [quarticLift_kill Φ _ _ (hpt _), Matrix.zero_mul]
    · have he : rem i = q ⟨i.val - 7, by have := i.2; omega⟩ := Fin.ext (by change i.val = i.val - 7 + 7; omega)
      rw [he, Matrix.mul_assoc]
      have hz := quarticLift_kill Φ.transpose (Q t) _ (hqt ⟨i.val - 7, by have := i.2; omega⟩)
      have hz' := congrArg Matrix.transpose hz
      simp only [transpose_apply, Matrix.transpose_mul, Matrix.transpose_transpose,
        Matrix.transpose_zero] at hz'
      change LP t * (Φ.toLinearMap (linearForm _ ^ d) * (quarticLift (Q t))ᵀ) = 0
      rw [hz', Matrix.mul_zero]
  have hM : Tendsto (fun t => ∑ j, M t j) atTop (nhds (Φ.toLinearMap F)) := by
    have hh := Φ.tendsto_of_coeff (fun t => ∑ j, linearForm (A t j) ^ d) F hA
    simpa only [map_sum, M, Function.comp_def] using hh.comp (hφ.comp hψ).tendsto_atTop
  have hb := matrix_border_removal_of_projectors M (Φ.toLinearMap F) LP LP₀ RQ RQ₀
    (Finset.univ.map rem) D hM hLP hRQ (by rw [hpfix, hqfix])
    (fun t j => Φ.pureRank _) hk
  have hc : r - min r 14 = r - 14 := by omega
  simpa only [Finset.card_map, Finset.card_univ, Fintype.card_fin, hc] using hb
end SymmetricFlattening
public theorem esymm_eight_borderRank_ge (n : ℕ) (hn : 8 ≤ n) :
    ∀ r < Nat.choose n 4 + 14, ¬ HasBorderWaringDecompℂ 8 r (esymm (Fin n) ℂ 8) := by
  intro r hr hb
  have h := (middleSymmetricFlattening n 4).border_removal_quartic _
    (fun α hα u col => catalecticantMatrix_esymm_nonsquarefree_row α col.1 hα)
    (fun β hβ row w => catalecticantMatrix_esymm_nonsquarefree_col row.1 β hβ) hb
  rw [middleSymmetricFlattening_esymm_rank (by decide) hn, Nat.mul_one] at h
  have hp : 0 < Nat.choose n 4 := Nat.choose_pos (by omega)
  omega

public theorem esymm_eight_nine_borderRank_ge_140 :
    ∀ r < 140, ¬ HasBorderWaringDecompℂ 8 r (esymm (Fin 9) ℂ 8) := by
  simpa [Nat.choose] using esymm_eight_borderRank_ge 9 (by decide)

public theorem esymm_eight_ten_borderRank_ge_224 :
    ∀ r < 224, ¬ HasBorderWaringDecompℂ 8 r (esymm (Fin 10) ℂ 8) := by
  simpa [Nat.choose] using esymm_eight_borderRank_ge 10 (by decide)


end WaringEsymm4
