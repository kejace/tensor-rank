module

public import WaringEsymm4.BorderRemovalCubic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.MvPolynomial.Rename

/-!
# Limiting-span transversality for cubic powers

This module proves that a limiting span of at most three cubic powers has
zero intersection with the squarefree cubic subspace. It includes the
coefficient reconstruction, restriction, and weighted border-limit arguments.

The two-sided six-summand removal theorem and the sextic `+6` lower bounds
remain to be established; no declarations for those results are supplied here.
-/

@[expose] public section

namespace WaringEsymm4

open MvPolynomial Filter Topology

/-- Scalar weights can be absorbed into complex linear forms. -/
theorem exists_linearForm_pow_eq_smul {n d : ℕ} (hd : 0 < d)
    (c : ℂ) (v : Fin n → ℂ) :
    ∃ w : Fin n → ℂ, linearForm w ^ d = c • linearForm v ^ d := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq c hd
  refine ⟨z • v, ?_⟩
  have hlin : linearForm (z • v) = C z * linearForm v := by
    simp [linearForm, Finset.mul_sum, mul_assoc]
  rw [hlin, mul_pow, ← map_pow, hz, ← smul_eq_C_mul]

/-- Coefficientwise limits of weighted sums are border decompositions. -/
theorem hasBorderWaringDecomp_of_weighted_limit {n d r : ℕ} (hd : 0 < d)
    (a : ℕ → Fin r → Fin n → ℂ) (c : ℕ → Fin r → ℂ)
    (F : MvPolynomial (Fin n) ℂ)
    (h : ∀ γ, Tendsto (fun t => (∑ j, c t j • linearForm (a t j) ^ d).coeff γ)
      atTop (nhds (F.coeff γ))) : HasBorderWaringDecompℂ d r F := by
  classical
  choose w hw using fun t j => exists_linearForm_pow_eq_smul hd (c t j) (a t j)
  refine ⟨w, ?_⟩
  change ∀ γ, Tendsto (fun t => (∑ j, linearForm (w t j) ^ d).coeff γ) _ _
  simpa only [hw] using h

/-- Every element of a limiting polynomial frame has the same border-length bound.
No bounds on the coefficients expressing the moving frame are required. -/
theorem hasBorderWaringDecomp_of_limit_span {n d r k : ℕ} (hd : 0 < d)
    (a : ℕ → Fin r → Fin n → ℂ)
    (e : ℕ → Fin k → MvPolynomial (Fin n) ℂ)
    (e₀ : Fin k → MvPolynomial (Fin n) ℂ)
    (hspan : ∀ t i, e t i ∈ Submodule.span ℂ
      (Set.range (fun j => linearForm (a t j) ^ d)))
    (hlim : ∀ i γ, Tendsto (fun t => (e t i).coeff γ) atTop (nhds ((e₀ i).coeff γ)))
    (F : MvPolynomial (Fin n) ℂ)
    (hF : F ∈ Submodule.span ℂ (Set.range e₀)) : HasBorderWaringDecompℂ d r F := by
  classical
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hF
  choose b hb using fun t i =>
    (Submodule.mem_span_range_iff_exists_fun ℂ).mp (hspan t i)
  apply hasBorderWaringDecomp_of_weighted_limit hd a
    (fun t j => ∑ i, c i * b t i j) F
  intro γ
  have heq : ∀ t, (∑ j, (∑ i, c i * b t i j) • linearForm (a t j) ^ d) =
      ∑ i, c i • e t i := by
    intro t
    simp_rw [Finset.sum_smul, mul_smul]
    rw [Finset.sum_comm]
    simp_rw [← Finset.smul_sum, hb]
  simp_rw [heq]
  rw [← hc]
  simpa only [coeff_sum, coeff_smul] using
    tendsto_finsetSum Finset.univ (fun i _ => (hlim i γ).const_smul (c i))

/-- Restricting variables restricts the coefficient vector of a linear form. -/
theorem killCompl_linearForm {m n : ℕ} (f : Fin m → Fin n)
    (hf : Function.Injective f) (v : Fin n → ℂ) :
    (linearForm v).killCompl hf = linearForm (v ∘ f) := by
  classical
  unfold linearForm
  rw [map_sum]
  have hsum : (∑ i : Fin n, (killCompl hf) (C (v i) * X i)) =
      ∑ i ∈ Finset.univ.image f, (killCompl hf) (C (v i) * X i) := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i _ hi
    have hout : i ∉ Set.range f := by simpa using hi
    simp only [map_mul, killCompl, aeval_X]
    rw [dite_eq_right hout, mul_zero]
  rw [hsum, Finset.sum_image (fun i _ j _ h => hf h)]
  apply Finset.sum_congr rfl
  intro i _
  have hX : (killCompl hf) (X (f i) : MvPolynomial (Fin n) ℂ) = X i := by
    simpa only [rename_X] using killCompl_rename_app hf (X i : MvPolynomial (Fin m) ℂ)
  simp [map_mul, hX]

/-- Border decompositions survive setting complementary variables to zero. -/
theorem HasBorderWaringDecompℂ.killCompl {m n d r : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (h : HasBorderWaringDecompℂ d r F)
    (f : Fin m → Fin n) (hf : Function.Injective f) :
    HasBorderWaringDecompℂ d r (F.killCompl hf) := by
  obtain ⟨a, ha⟩ := h
  refine ⟨fun t j i => a t j (f i), fun γ => ?_⟩
  have ht := ha (γ.mapDomain f)
  change Tendsto (fun t => (∑ j, linearForm (a t j) ^ d).coeff (γ.mapDomain f)) _ _ at ht
  simp only [← coeff_killCompl hf, map_sum, map_pow, killCompl_linearForm] at ht
  exact ht

/-- A fixed scalar can be absorbed without changing border length. -/
theorem HasBorderWaringDecompℂ.smul {n d r : ℕ} (hd : 0 < d)
    {F : MvPolynomial (Fin n) ℂ} (h : HasBorderWaringDecompℂ d r F) (c : ℂ) :
    HasBorderWaringDecompℂ d r (c • F) := by
  obtain ⟨a, ha⟩ := h
  apply hasBorderWaringDecomp_of_weighted_limit hd a (fun _ _ => c)
  intro γ
  simpa only [← Finset.smul_sum, coeff_smul, linearForm] using (ha γ).const_smul c

/-- Total degree is preserved when exponent tuples are embedded. -/
theorem sum_mapDomain_fin {m n : ℕ} (f : Fin m → Fin n) (γ : Fin m →₀ ℕ) :
    (∑ i, (γ.mapDomain f) i) = ∑ i, γ i := by
  calc
    (∑ i, (γ.mapDomain f) i) = (γ.mapDomain f).sum (fun _ x => x) :=
      (Finsupp.sum_fintype (γ.mapDomain f) (fun _ (x : ℕ) => x) (fun _ => rfl)).symm
    _ = γ.sum (fun _ x => x) := Finsupp.sum_mapDomain_index (by simp) (by simp)
    _ = ∑ i, γ i := Finsupp.sum_fintype γ (fun _ (x : ℕ) => x) (fun _ => rfl)

/-- A squarefree cubic in three variables has just one possible exponent. -/
theorem cubic_three_exp_unique (γ : Fin 3 →₀ ℕ)
    (hdeg : ∑ i, γ i = 3) (hsf : ∀ i, γ i ≤ 1) :
    γ = Finsupp.equivFunOnFinite.symm (fun _ : Fin 3 => 1) := by
  have h0 := hsf 0
  have h1 := hsf 1
  have h2 := hsf 2
  simp [Fin.sum_univ_succ] at hdeg
  ext i
  change γ i = 1
  fin_cases i <;> norm_num at * <;> omega

/-- A nonzero homogeneous squarefree cubic cannot have border length at most three. -/
theorem squarefree_cubic_not_hasBorderWaringDecomp {n r : ℕ} (hr : r ≤ 3)
    (F : MvPolynomial (Fin n) ℂ) (hF : F ≠ 0)
    (hsf : ∀ γ, F.coeff γ ≠ 0 → (∑ i, γ i) = 3 ∧ ∀ i, γ i ≤ 1) :
    ¬ HasBorderWaringDecompℂ 3 r F := by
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
  have hcard : γ₀.support.card = 3 := by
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
      _ = 3 := hdeg
  let q := γ₀.support.equivFinOfCardEq hcard
  let f : Fin 3 → Fin n := fun i => (q.symm i).val
  have hf : Function.Injective f := Subtype.val_injective.comp q.symm.injective
  let δ : Fin 3 →₀ ℕ := Finsupp.equivFunOnFinite.symm (fun _ => 1)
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
  have heq : F.killCompl hf = F.coeff γ₀ • esymm (Fin 3) ℂ 3 := by
    ext γ
    rw [coeff_killCompl, coeff_smul, coeff_esymm_eq]
    by_cases hγ : γ = δ
    · subst γ
      rw [hmap]
      simp [δ]
    · have hz : F.coeff (γ.mapDomain f) = 0 := by
        by_contra hne
        have hh := hsf _ hne
        have htot : ∑ i, γ i = 3 := by simpa only [sum_mapDomain_fin] using hh.1
        have hsmall : ∀ i, γ i ≤ 1 := fun i => by
          simpa only [Finsupp.mapDomain_apply_of_injective hf] using hh.2 (f i)
        exact hγ (cubic_three_exp_unique γ htot hsmall)
      rw [hz]
      have hnot : ¬ ((∀ i, γ i ≤ 1) ∧ (∑ i, γ i) = 3) := by
        rintro ⟨hs, hd⟩
        exact hγ (cubic_three_exp_unique γ hd hs)
      simp only [and_comm] at hnot
      simp only [hnot, ↓reduceIte, smul_zero]
  have hrestricted := (hb.killCompl f hf).smul (by decide : 0 < 3) (F.coeff γ₀)⁻¹
  rw [heq, smul_smul, inv_mul_cancel₀ hγ₀, one_smul] at hrestricted
  have hxyz : esymm (Fin 3) ℂ 3 = (X 0 : MvPolynomial (Fin 3) ℂ) * X 1 * X 2 := by
    rw [esymm_fin_self_eq_squarefree_monomial]
    simp [Fin.prod_univ_succ, mul_assoc]
  rw [hxyz] at hrestricted
  exact sqfree_monomial_three_not_hasBorderWaringDecompℂ r hr hrestricted

/-- The subspace of homogeneous squarefree cubic polynomials. -/
def squarefreeCubicPolynomialSubspace (n : ℕ) : Submodule ℂ (MvPolynomial (Fin n) ℂ) where
  carrier := {F | ∀ γ, ((∑ i, γ i) ≠ 3 ∨ ∃ i, 1 < γ i) → F.coeff γ = 0}
  zero_mem' := by simp
  add_mem' := by
    intro F G hF hG γ hγ
    simp [hF γ hγ, hG γ hγ]
  smul_mem' := by
    intro c F hF γ hγ
    simp [hF γ hγ]

/-- Polynomial form of limiting-span squarefree transversality. -/
theorem limit_span_disjoint_squarefree_three_polynomial {n k r : ℕ} (hr : r ≤ 3)
    (a : ℕ → Fin r → Fin n → ℂ)
    (e : ℕ → Fin k → MvPolynomial (Fin n) ℂ)
    (e₀ : Fin k → MvPolynomial (Fin n) ℂ)
    (hspan : ∀ t i, e t i ∈ Submodule.span ℂ
      (Set.range (fun j => linearForm (a t j) ^ 3)))
    (hlim : ∀ i γ, Tendsto (fun t => (e t i).coeff γ) atTop (nhds ((e₀ i).coeff γ))) :
    Submodule.span ℂ (Set.range e₀) ⊓ squarefreeCubicPolynomialSubspace n = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro F hF
  change F = 0
  by_contra hnz
  apply squarefree_cubic_not_hasBorderWaringDecomp hr F hnz ?_
    (hasBorderWaringDecomp_of_limit_span (by decide) a e e₀ hspan hlim F hF.1)
  intro γ hne
  constructor
  · by_contra hd
    exact hne (hF.2 γ (Or.inl hd))
  · intro i
    by_contra hi
    exact hne (hF.2 γ (Or.inr ⟨i, by omega⟩))

/-- The squarefree coordinate subspace in a fixed homogeneous degree. -/
def squarefreeSubspace (n k : ℕ) : Submodule ℂ (ExpDeg n k → ℂ) where
  carrier := {g | ∀ α, ¬ isSquarefreeExp α → g α = 0}
  zero_mem' := by simp
  add_mem' := by intro g h hg hh α hα; simp [hg α hα, hh α hα]
  smul_mem' := by intro c g hg α hα; simp [hg α hα]

/-- Decode a finite vector of homogeneous coefficients. -/
noncomputable def homogeneousDecode (n k : ℕ) :
    (ExpDeg n k → ℂ) →ₗ[ℂ] MvPolynomial (Fin n) ℂ where
  toFun g := ∑ α, monomial (expDegToFinsupp α) (g α)
  map_add' := by
    intro g h
    simp [Pi.add_apply, map_add, Finset.sum_add_distrib]
  map_smul' := by
    intro c g
    simp [Pi.smul_apply, smul_monomial, Finset.smul_sum]

theorem expDegToFinsupp_injective {n k : ℕ} :
    Function.Injective (@expDegToFinsupp n k) := by
  intro α β h
  apply Subtype.ext
  funext i
  apply Fin.ext
  exact congrArg (fun γ => γ i) h

@[simp] theorem coeff_homogeneousDecode {n k : ℕ} (g : ExpDeg n k → ℂ)
    (α : ExpDeg n k) :
    (homogeneousDecode n k g).coeff (expDegToFinsupp α) = g α := by
  classical
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk, coeff_sum, coeff_monomial]
  rw [Finset.sum_eq_single α]
  · simp
  · intro β _ hβα
    have hne : expDegToFinsupp β ≠ expDegToFinsupp α :=
      fun h => hβα (expDegToFinsupp_injective h)
    simp [hne]
  · simp

theorem coeff_homogeneousDecode_of_degree_ne {n k : ℕ} (g : ExpDeg n k → ℂ)
    (γ : Fin n →₀ ℕ) (hγ : (∑ i, γ i) ≠ k) :
    (homogeneousDecode n k g).coeff γ = 0 := by
  classical
  change (∑ α, monomial (expDegToFinsupp α) (g α)).coeff γ = 0
  rw [coeff_sum]
  apply Finset.sum_eq_zero (s := Finset.univ) (f := fun α =>
    (monomial (expDegToFinsupp α) (g α)).coeff γ)
  intro α _
  have hne : expDegToFinsupp α ≠ γ := by
    intro heq
    apply hγ
    rw [← heq]
    exact α.property
  simp [coeff_monomial, hne]

theorem exists_expDeg_of_sum {n k : ℕ} (γ : Fin n →₀ ℕ) (hγ : ∑ i, γ i = k) :
    ∃ α : ExpDeg n k, expDegToFinsupp α = γ := by
  let α : ExpDeg n k := ⟨fun i => ⟨γ i, by
    have hi : γ i ≤ ∑ j, γ j := Finset.single_le_sum (fun j _ => Nat.zero_le (γ j))
      (Finset.mem_univ i)
    omega⟩, hγ⟩
  exact ⟨α, by ext i; rfl⟩

/-- Actual polynomial coefficients, without divided-power normalization. -/
noncomputable def cubicCoefficientVector {n : ℕ} (v : Fin n → ℂ) : ExpDeg n 3 → ℂ :=
  fun α => (linearForm v ^ 3).coeff (expDegToFinsupp α)

@[simp] theorem homogeneousDecode_cubicCoefficientVector {n : ℕ} (v : Fin n → ℂ) :
    homogeneousDecode n 3 (cubicCoefficientVector v) = linearForm v ^ 3 := by
  ext γ
  by_cases hγ : ∑ i, γ i = 3
  · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ hγ
    exact coeff_homogeneousDecode _ α
  · rw [coeff_homogeneousDecode_of_degree_ne _ γ hγ,
      coeff_linearForm_pow_eq_zero_of_sum_ne v 3 γ hγ]

/-- Limiting spans of at most three cubic powers are transverse to squarefree cubics.
The frame may have any finite size; its orthonormality is unnecessary here. -/
theorem limit_span_disjoint_squarefree_three {n k r : ℕ} (hr : r ≤ 3)
    (a : ℕ → Fin r → Fin n → ℂ)
    (e : ℕ → Fin k → (ExpDeg n 3 → ℂ)) (e₀ : Fin k → (ExpDeg n 3 → ℂ))
    (hspan : ∀ t i, e t i ∈ Submodule.span ℂ
      (Set.range (fun j => cubicCoefficientVector (a t j))))
    (hlim : Tendsto e atTop (nhds e₀)) :
    Submodule.span ℂ (Set.range e₀) ⊓ squarefreeSubspace n 3 = ⊥ := by
  classical
  let L := homogeneousDecode n 3
  have hpolyspan : ∀ t i, L (e t i) ∈ Submodule.span ℂ
      (Set.range (fun j => linearForm (a t j) ^ 3)) := by
    intro t i
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp (hspan t i)
    apply (Submodule.mem_span_range_iff_exists_fun ℂ).mpr
    refine ⟨c, ?_⟩
    simpa only [map_sum, map_smul, L, homogeneousDecode_cubicCoefficientVector] using congrArg L hc
  have hpolylim : ∀ i γ, Tendsto (fun t => (L (e t i)).coeff γ)
      atTop (nhds ((L (e₀ i)).coeff γ)) := by
    intro i γ
    by_cases hγ : ∑ j, γ j = 3
    · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ hγ
      simpa only [L, coeff_homogeneousDecode] using
        tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hlim i) α
    · simpa only [L, coeff_homogeneousDecode_of_degree_ne _ γ hγ] using
        (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0))
  have hdis := limit_span_disjoint_squarefree_three_polynomial hr a
    (fun t i => L (e t i)) (fun i => L (e₀ i)) hpolyspan hpolylim
  apply le_antisymm ?_ bot_le
  intro g hg
  have hLg : L g ∈ Submodule.span ℂ (Set.range (fun i => L (e₀ i))) := by
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hg.1
    apply (Submodule.mem_span_range_iff_exists_fun ℂ).mpr
    exact ⟨c, by simpa only [map_sum, map_smul] using congrArg L hc⟩
  have hsf : L g ∈ squarefreeCubicPolynomialSubspace n := by
    intro γ hγ
    by_cases hd : ∑ i, γ i = 3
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
        squarefreeCubicPolynomialSubspace n := ⟨hLg, hsf⟩
    rwa [hdis, Submodule.mem_bot] at hm
  change g = 0
  funext α
  have hh := congrArg (fun F => F.coeff (expDegToFinsupp α)) hz
  simpa [L] using hh





end WaringEsymm4
