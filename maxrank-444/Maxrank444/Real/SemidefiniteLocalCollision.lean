module

public import Maxrank444.Real.DivisionTripleLemma
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Topology.Instances.Matrix
import Maxrank444.Real.LeafRSkewAndLinearLemmas
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic

/-!
# Semidefinite Local Collision at a Rank-3 Double Zero (R63 §6)

Formalizes audited Astra R63 §6 (Lemma 6.1 and §6.2):
1. **Directional derivative vanishing `(6.1)`** (`adjugate_ne_zero_of_rank_three`,
   `symmetrizer_directional_pairing_eq_zero`): at a rank-3 zero `P` of a nonnegative
   determinant family with symmetric invertible symmetrizer `Ω` and right kernel `k ≠ 0`,
   `kᵀ Ω X k = 0` for every direction `X`.
2. **`Ω`-orthogonality and 3D span** (`ker_symmetrizer_orthogonal_nonreal_eigenvector`,
   `ker_and_nonreal_eigenvectors_linearIndependent`, `mem_span_ker_of_symmetrizer_orthogonal`):
   `k` is `Ω`-orthogonal to any nonreal eigenvector pair `ℓ, star ℓ` of `P`, the three
   vectors are linearly independent over `ℂ`, and when `kᵀ Ω k = 0` the `Ω`-orthogonal
   complement of `span_ℂ(k, ℓ, star ℓ)` in `ℝ⁴` is `ℝ • k`.
3. **Semidefinite Hermitian limit `(6.2)`** (`hermitian_two_offdiag_eq_zero_of_semidefinite`,
   `hermitian_two_tendsto_offdiag_eq_zero`): a limit of `2×2` semidefinite Hermitian
   matrices with zero `(0,0)` entry has vanishing off-diagonal entries.
4. **Local Collision Theorem (Lemma 6.1)** (`eventually_simple_along_perturbation`,
   `local_collision_of_common_symmetrizer`, `nonpositive_pfaffians_impossible_at_rank3_double_zero`):
   a real 3-space `H = span(1, P, Y)` with nonnegative determinant, finitely many real
   projective singular points all of rank 3, and `χ_P(t) = t² q(t)` (`q > 0`) cannot have
   nonpositive Pfaffian quadrics at every good simple `0R+2C` presentation.
5. **Ordinary rank-3 double point normalization (§6.2)** (`left_normalize_double_zero_charpoly`,
   `left_normalize_preserves_nonneg_and_finite_rank3`): left-normalizing by an invertible
   direction `X` with positive quadratic leading term produces `χ_{X⁻¹P}(t) = t² q(t)`
   with `q > 0`, preserving determinant nonnegativity and finite rank-3 singular locus.
-/

noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex Filter
open scoped Topology

/-- Complexification of a real 4-vector. -/
@[expose] public def cVec (v : Vec) : Fin 4 → ℂ := fun i => (v i : ℂ)

/-- `H = span(1, P, Y)` has finitely many real projective singular points, all of rank 3. -/
@[expose] public def HasFiniteRank3SingularLocus (P Y : Mat) : Prop :=
  (∃ S : Finset (Fin 3 → ℝ), ∀ c : Fin 3 → ℝ, c ≠ 0 →
    (c 0 • (1 : Mat) + c 1 • P + c 2 • Y).det = 0 → ∃ p ∈ S, ∃ t : ℝ, c = t • p) ∧
  (∀ c : Fin 3 → ℝ, c ≠ 0 →
    (c 0 • (1 : Mat) + c 1 • P + c 2 • Y).det = 0 →
    (c 0 • (1 : Mat) + c 1 • P + c 2 • Y).rank = 3)

/-- `P` has characteristic polynomial `t² q(t)` with `q` a strictly positive monic real quadratic. -/
@[expose] public def HasDoubleZeroCharpoly (P : Mat) : Prop :=
  ∃ q : Polynomial ℝ, q.natDegree = 2 ∧ q.Monic ∧ (∀ t : ℝ, 0 < q.eval t) ∧
    P.charpoly = Polynomial.X ^ 2 * q

private theorem cMat_mul' (A B : Mat) : cMat (A * B) = cMat A * cMat B :=
  (RingHom.mapMatrix Complex.ofRealHom).map_mul A B

private theorem cMat_transpose' (A : Mat) : (cMat A).transpose = cMat A.transpose := by
  ext i j; rfl

private theorem cMat_mulVec_star' (M : Mat) (v : Fin 4 → ℂ) :
    cMat M *ᵥ star v = star (cMat M *ᵥ v) := by
  ext i; simp [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

private theorem cMat_mulVec_cVec (M : Mat) (v : Vec) :
    cMat M *ᵥ cVec v = cVec (M *ᵥ v) := by
  ext i; simp [cMat, cVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

private theorem cVec_dot_cVec (u v : Vec) :
    cVec u ⬝ᵥ cVec v = ((u ⬝ᵥ v : ℝ) : ℂ) := by
  simp [cVec, dotProduct, Fin.sum_univ_four]

private theorem star_cVec (v : Vec) : star (cVec v) = cVec v := by
  ext i; simp [cVec]

private theorem cVec_ne_zero {v : Vec} (hv : v ≠ 0) : cVec v ≠ 0 := fun h =>
  hv (funext fun i => Complex.ofReal_eq_zero.mp (congrFun h i))

private theorem cMat_det_ne_zero {M : Mat} (hM : M.det ≠ 0) : (cMat M).det ≠ 0 := by
  change (RingHom.mapMatrix Complex.ofRealHom M).det ≠ 0
  rw [← RingHom.map_det]
  exact Complex.ofReal_ne_zero.mpr hM

/-! ### Part 1: Directional derivative vanishing at nonnegative det zeros `(6.1)` -/

/-- A 4×4 real matrix of rank 3 has nonzero adjugate. -/
public theorem adjugate_ne_zero_of_rank_three (P : Mat) (hP : P.rank = 3) :
    P.adjugate ≠ 0 := by
  have hker_dim : Module.finrank ℝ (LinearMap.ker P.mulVecLin) = 1 := by
    have hrn := P.mulVecLin.finrank_range_add_finrank_ker
    change P.rank + _ = _ at hrn
    simp only [hP, Module.finrank_pi, Fintype.card_fin] at hrn; omega
  obtain ⟨k, hk_ker, hk⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (p := LinearMap.ker P.mulVecLin) (fun h => by rw [h, finrank_bot] at hker_dim; omega)
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, k j ≠ 0 := Function.ne_iff.mp hk
  have hnot_top : LinearMap.range P.mulVecLin ≠ ⊤ := fun htop => by
    have := congrArg (fun S : Submodule ℝ Vec => Module.finrank ℝ S) htop
    change P.rank = _ at this
    simp only [hP, finrank_top, Module.finrank_pi, Fintype.card_fin] at this; omega
  obtain ⟨v, hv⟩ : ∃ v : Vec, v ∉ LinearMap.range P.mulVecLin := by
    by_contra! h; exact hnot_top (Submodule.eq_top_iff'.mpr h)
  have hupd_det : (P.updateCol j v).det ≠ 0 := by
    intro hdet0
    obtain ⟨u, hu_ne, hu_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet0
    have hsplit : P *ᵥ Function.update u j 0 + u j • v = 0 := by
      ext i; have hi := congrFun hu_ker i
      simp only [Matrix.mulVec, dotProduct, Pi.add_apply, Pi.smul_apply, Pi.zero_apply,
        smul_eq_mul] at hi ⊢
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j)] at hi ⊢
      have hne : ∀ a ∈ Finset.univ.erase j,
          (P.updateCol j v) i a * u a = P i a * Function.update u j 0 a := fun a ha => by
        have haj : a ≠ j := Finset.ne_of_mem_erase ha
        simp [Matrix.updateCol_ne haj, Function.update_of_ne haj]
      rw [Finset.sum_congr rfl hne, Matrix.updateCol_self] at hi
      rw [Function.update_self, mul_zero, zero_add]
      linarith
    have huj : u j = 0 := by
      by_contra huj0; apply hv
      refine ⟨(-(u j)⁻¹) • Function.update u j 0, ?_⟩
      change P *ᵥ ((-(u j)⁻¹) • Function.update u j 0) = v
      rw [Matrix.mulVec_smul, eq_neg_of_add_eq_zero_left hsplit, smul_neg, neg_smul, neg_neg,
        smul_smul, inv_mul_cancel₀ huj0, one_smul]
    have hu_eq : Function.update u j 0 = u := by
      ext a; by_cases h : a = j
      · subst h; simp [huj]
      · simp [Function.update_of_ne h]
    rw [huj, zero_smul, add_zero, hu_eq] at hsplit
    have hker_eq : LinearMap.ker P.mulVecLin = Submodule.span ℝ ({k} : Set Vec) :=
      (Submodule.eq_of_le_of_finrank_le
        ((Submodule.span_singleton_le_iff_mem k _).mpr hk_ker)
        (by rw [finrank_span_singleton hk, hker_dim])).symm
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp (by rw [← hker_eq]; exact hsplit)
    have hc : c = 0 := (mul_eq_zero.mp (by simpa using huj)).resolve_right hj
    exact hu_ne (by simp [hc])
  intro hadj0
  have hcr : (P.updateCol j v).det = (P.adjugate *ᵥ v) j := by
    rw [← Matrix.cramer_apply, Matrix.cramer_eq_adjugate_mulVec]
  rw [hadj0, Matrix.zero_mulVec] at hcr
  exact hupd_det hcr

/-- **R63 (6.1)**: at a rank-3 zero `P` of a nonnegative determinant family with symmetric
invertible symmetrizer `Ω` and right kernel vector `k ≠ 0`, `kᵀ Ω X k = 0`. -/
public theorem symmetrizer_directional_pairing_eq_zero (P X Ω : Mat) (k : Vec)
    (hΩ : Ω.IsSymm) (hΩu : IsUnit Ω.det) (hΩP : Ω * P = Pᵀ * Ω)
    (hrank : P.rank = 3) (hk : k ≠ 0) (hPk : P *ᵥ k = 0)
    (hdet : ∀ t : ℝ, 0 ≤ (P + t • X).det) :
    k ⬝ᵥ (Ω *ᵥ (X *ᵥ k)) = 0 := by
  have hl : Ω *ᵥ k ≠ 0 := fun h =>
    hk (Matrix.mulVec_injective_of_det_ne_zero hΩu.ne_zero (h.trans (Matrix.mulVec_zero _).symm))
  have hlP : (Ω *ᵥ k) ᵥ* P = 0 := by
    rw [← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, ← hΩP, ← Matrix.mulVec_mulVec, hPk,
      Matrix.mulVec_zero]
  obtain ⟨c, hc⟩ := leaf_adjugate_factor P k (Ω *ᵥ k) hk hl hPk hlP
  have hc_ne : c ≠ 0 := fun hc0 => adjugate_ne_zero_of_rank_three P hrank (by simp [hc, hc0])
  have hPdet0 : P.det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨k, hk, hPk⟩
  have hmin : IsLocalMin (fun t : ℝ => (P + t • X).det) 0 :=
    Eventually.of_forall fun t => by simpa [hPdet0] using hdet t
  have hderiv0 : leafDetDifferential P X = 0 :=
    hmin.hasDerivAt_eq_zero (leaf_hasDerivAt_det P X)
  rw [leaf_detDifferential_of_adjugate P X k (Ω *ᵥ k) c hc] at hderiv0
  have hpair : (Ω *ᵥ k) ⬝ᵥ (X *ᵥ k) = 0 := (mul_eq_zero.mp hderiv0).resolve_left hc_ne
  rwa [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hΩ.eq,
    dotProduct_comm] at hpair

/-! ### Part 2: `Ω`-orthogonality of `ker P` to nonreal eigenvectors and 3D span -/

/-- If `P *ᵥ k = 0`, `cMat P *ᵥ ℓ = μ • ℓ` (`μ.im ≠ 0`), and `Ω * P = Pᵀ * Ω`,
then `k` is `Ω`-orthogonal to both `ℓ` and `star ℓ`. -/
public theorem ker_symmetrizer_orthogonal_nonreal_eigenvector (P Ω : Mat) (k : Vec)
    (μ : ℂ) (ℓ : Fin 4 → ℂ)
    (hΩP : Ω * P = Pᵀ * Ω) (hPk : P *ᵥ k = 0)
    (hμ : μ.im ≠ 0) (hPℓ : cMat P *ᵥ ℓ = μ • ℓ) :
    cVec k ⬝ᵥ (cMat Ω *ᵥ ℓ) = 0 ∧ cVec k ⬝ᵥ (cMat Ω *ᵥ star ℓ) = 0 := by
  have hμ_ne : μ ≠ 0 := fun h => hμ (by simp [h])
  have hPkC : cMat P *ᵥ cVec k = 0 := by rw [cMat_mulVec_cVec, hPk]; ext i; simp [cVec]
  have h1 : μ * (cVec k ⬝ᵥ (cMat Ω *ᵥ ℓ)) = 0 := by
    calc
      μ * (cVec k ⬝ᵥ (cMat Ω *ᵥ ℓ)) = cVec k ⬝ᵥ (cMat Ω *ᵥ (μ • ℓ)) := by
        simp [Matrix.mulVec_smul, dotProduct_smul]
      _ = cVec k ⬝ᵥ (cMat (Ω * P) *ᵥ ℓ) := by rw [← hPℓ, Matrix.mulVec_mulVec, ← cMat_mul']
      _ = cVec k ⬝ᵥ ((cMat P)ᵀ *ᵥ (cMat Ω *ᵥ ℓ)) := by
        rw [hΩP, cMat_mul', ← cMat_transpose', ← Matrix.mulVec_mulVec]
      _ = (cMat P *ᵥ cVec k) ⬝ᵥ (cMat Ω *ᵥ ℓ) := by
        rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
      _ = 0 := by rw [hPkC, zero_dotProduct]
  have horth : cVec k ⬝ᵥ (cMat Ω *ᵥ ℓ) = 0 := (mul_eq_zero.mp h1).resolve_left hμ_ne
  refine ⟨horth, ?_⟩
  have hst : star (cVec k ⬝ᵥ (cMat Ω *ᵥ ℓ)) = cVec k ⬝ᵥ (cMat Ω *ᵥ star ℓ) := by
    rw [cMat_mulVec_star']; simp [cVec, dotProduct, Fin.sum_univ_four]
  rw [← hst, horth, star_zero]

/-- A real kernel vector `k ≠ 0` and a conjugate pair of nonreal eigenvectors `ℓ, star ℓ`
of `P` are linearly independent over `ℂ`. -/
public theorem ker_and_nonreal_eigenvectors_linearIndependent (P : Mat) (k : Vec)
    (μ : ℂ) (ℓ : Fin 4 → ℂ)
    (hk : k ≠ 0) (hPk : P *ᵥ k = 0) (hμ : μ.im ≠ 0) (hℓ : ℓ ≠ 0)
    (hPℓ : cMat P *ᵥ ℓ = μ • ℓ) :
    LinearIndependent ℂ (![cVec k, ℓ, star ℓ] : Fin 3 → Fin 4 → ℂ) := by
  rw [Fintype.linearIndependent_iff]; intro c hc
  have hPkC : cMat P *ᵥ cVec k = 0 := by rw [cMat_mulVec_cVec, hPk]; ext i; simp [cVec]
  have hPℓs : cMat P *ᵥ star ℓ = star μ • star ℓ := by rw [cMat_mulVec_star', hPℓ, star_smul]
  have hμ0 : μ ≠ 0 := fun h => hμ (by simp [h])
  have hμμs : μ ≠ star μ := fun h => by
    have := congrArg Complex.im h; simp at this; exact hμ (by linarith)
  have h0 : c 0 • cVec k + c 1 • ℓ + c 2 • star ℓ = 0 := by
    simpa [Fin.sum_univ_three, add_assoc] using hc
  have h1 : (c 1 * μ) • ℓ + (c 2 * star μ) • star ℓ = 0 := by
    have h := congrArg (fun v => cMat P *ᵥ v) h0
    simpa [Matrix.mulVec_add, Matrix.mulVec_smul, hPkC, hPℓ, hPℓs, smul_smul] using h
  have h2 : (c 1 * μ * μ) • ℓ + (c 2 * star μ * star μ) • star ℓ = 0 := by
    have h := congrArg (fun v => cMat P *ᵥ v) h1
    simpa [Matrix.mulVec_add, Matrix.mulVec_smul, hPℓ, hPℓs, smul_smul] using h
  have hc2_eq : (c 2 * star μ * (star μ - μ)) • star ℓ = 0 := by
    ext i; have a1 := congrFun h1 i; have a2 := congrFun h2 i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at a1 a2 ⊢
    linear_combination a2 - μ * a1
  have hc2 : c 2 = 0 :=
    ((mul_eq_zero.mp ((mul_eq_zero.mp
      ((smul_eq_zero.mp hc2_eq).resolve_right (by simpa using hℓ))).resolve_right
        (sub_ne_zero.mpr hμμs.symm))).resolve_right (by simpa using hμ0))
  have hc1 : c 1 = 0 := by
    rw [hc2, zero_mul, zero_smul, add_zero] at h1
    exact (mul_eq_zero.mp ((smul_eq_zero.mp h1).resolve_right hℓ)).resolve_right hμ0
  have hc0 : c 0 = 0 := by
    rw [hc1, hc2, zero_smul, zero_smul, add_zero, add_zero] at h0
    exact (smul_eq_zero.mp h0).resolve_right (cVec_ne_zero hk)
  intro i; fin_cases i <;> assumption

/-- If `k ∈ ker P` is `Ω`-isotropic (`kᵀ Ω k = 0`) and `v : Fin 4 → ℝ` is `Ω`-orthogonal
to `k`, `ℓ`, and `star ℓ` (with `Ω` symmetric invertible), then `v ∈ ℝ • k`. -/
public theorem mem_span_ker_of_symmetrizer_orthogonal (P Ω : Mat) (k v : Vec)
    (μ : ℂ) (ℓ : Fin 4 → ℂ)
    (hΩ : Ω.IsSymm) (hΩu : IsUnit Ω.det) (hΩP : Ω * P = Pᵀ * Ω)
    (hk : k ≠ 0) (hPk : P *ᵥ k = 0) (hkΩk : k ⬝ᵥ (Ω *ᵥ k) = 0)
    (hμ : μ.im ≠ 0) (hℓ : ℓ ≠ 0) (hPℓ : cMat P *ᵥ ℓ = μ • ℓ)
    (hvk : k ⬝ᵥ (Ω *ᵥ v) = 0)
    (hvℓ : cVec v ⬝ᵥ (cMat Ω *ᵥ ℓ) = 0)
    (hvℓs : cVec v ⬝ᵥ (cMat Ω *ᵥ star ℓ) = 0) :
    ∃ c : ℝ, v = c • k := by
  have hli := ker_and_nonreal_eigenvectors_linearIndependent P k μ ℓ hk hPk hμ hℓ hPℓ
  have hsymm_dot (x y : Fin 4 → ℂ) : x ⬝ᵥ (cMat Ω *ᵥ y) = y ⬝ᵥ (cMat Ω *ᵥ x) := by
    rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, cMat_transpose', hΩ.eq]
  let L : (Fin 4 → ℂ) →ₗ[ℂ] (Fin 3 → ℂ) :=
    { toFun := fun z => ![cVec k ⬝ᵥ (cMat Ω *ᵥ z), ℓ ⬝ᵥ (cMat Ω *ᵥ z), star ℓ ⬝ᵥ (cMat Ω *ᵥ z)]
      map_add' := fun z₁ z₂ => by ext i; fin_cases i <;> simp [Matrix.mulVec_add, dotProduct_add]
      map_smul' := fun a z => by ext i; fin_cases i <;> simp [Matrix.mulVec_smul, dotProduct_smul] }
  have hsurj : Function.Surjective L := by
    rw [← LinearMap.range_eq_top]; by_contra hlt
    obtain ⟨φ, hφ_ne, hφ_ker⟩ :=
      (LinearMap.range L).exists_le_ker_of_lt_top (lt_top_iff_ne_top.mpr hlt)
    let a : Fin 3 → ℂ := fun i => φ (Pi.single i 1)
    have hφ_eval (w : Fin 3 → ℂ) : φ w = a 0 * w 0 + a 1 * w 1 + a 2 * w 2 := by
      have hw : w = w 0 • Pi.single 0 1 + w 1 • Pi.single 1 1 + w 2 • Pi.single 2 1 := by
        ext i; fin_cases i <;> simp
      conv_lhs => rw [hw, map_add, map_add, map_smul, map_smul, map_smul]
      simp [a, mul_comm]
    have hzero : cMat Ω *ᵥ (a 0 • cVec k + a 1 • ℓ + a 2 • star ℓ) = 0 := by
      ext j
      have h0 := hφ_ker ⟨Pi.single j 1, rfl⟩
      rw [LinearMap.mem_ker, hφ_eval] at h0
      have horth : (a 0 • cVec k + a 1 • ℓ + a 2 • star ℓ) ⬝ᵥ (cMat Ω *ᵥ Pi.single j 1) = 0 := by
        simpa [L, add_dotProduct, smul_dotProduct] using h0
      rw [hsymm_dot] at horth; simpa using horth
    have hlin := Matrix.mulVec_injective_of_det_ne_zero (cMat_det_ne_zero hΩu.ne_zero)
      (hzero.trans (Matrix.mulVec_zero _).symm)
    have ha0 := Fintype.linearIndependent_iff.mp hli a (by simpa [Fin.sum_univ_three, add_assoc] using hlin)
    exact hφ_ne (LinearMap.ext fun w => by rw [hφ_eval, ha0 0, ha0 1, ha0 2]; simp)
  have hker_dim : Module.finrank ℂ (LinearMap.ker L) = 1 := by
    have hrn := LinearMap.finrank_range_add_finrank_ker L
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at hrn
    simp only [Module.finrank_pi, Fintype.card_fin] at hrn; omega
  obtain ⟨hkℓ, hkℓs⟩ := ker_symmetrizer_orthogonal_nonreal_eigenvector P Ω k μ ℓ hΩP hPk hμ hPℓ
  have hk_mem : cVec k ∈ LinearMap.ker L := by
    rw [LinearMap.mem_ker]; ext i; fin_cases i
    · change cVec k ⬝ᵥ (cMat Ω *ᵥ cVec k) = 0
      rw [cMat_mulVec_cVec, cVec_dot_cVec, hkΩk, Complex.ofReal_zero]
    · change ℓ ⬝ᵥ (cMat Ω *ᵥ cVec k) = 0; rw [hsymm_dot, hkℓ]
    · change star ℓ ⬝ᵥ (cMat Ω *ᵥ cVec k) = 0; rw [hsymm_dot, hkℓs]
  have hker_eq : LinearMap.ker L = Submodule.span ℂ ({cVec k} : Set (Fin 4 → ℂ)) :=
    (Submodule.eq_of_le_of_finrank_le ((Submodule.span_singleton_le_iff_mem (cVec k) _).mpr hk_mem)
      (by rw [finrank_span_singleton (cVec_ne_zero hk), hker_dim])).symm
  have hv_mem : cVec v ∈ LinearMap.ker L := by
    rw [LinearMap.mem_ker]; ext i; fin_cases i
    · change cVec k ⬝ᵥ (cMat Ω *ᵥ cVec v) = 0
      rw [cMat_mulVec_cVec, cVec_dot_cVec, hvk, Complex.ofReal_zero]
    · change ℓ ⬝ᵥ (cMat Ω *ᵥ cVec v) = 0; rw [hsymm_dot, hvℓ]
    · change star ℓ ⬝ᵥ (cMat Ω *ᵥ cVec v) = 0; rw [hsymm_dot, hvℓs]
  obtain ⟨α, hα⟩ := Submodule.mem_span_singleton.mp (hker_eq ▸ hv_mem)
  exact ⟨α.re, funext fun i => by simpa [cVec] using (congrArg Complex.re (congrFun hα i)).symm⟩

/-! ### Part 3: Semidefinite 2×2 Hermitian limit forces off-diagonal zero `(6.2)` -/

/-- A semidefinite `2×2` complex Hermitian matrix with zero `(0,0)` entry has vanishing
off-diagonal entries. -/
public theorem hermitian_two_offdiag_eq_zero_of_semidefinite (H : Matrix (Fin 2) (Fin 2) ℂ)
    (hH : H.IsHermitian) (h00 : H 0 0 = 0)
    (hsd : (∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (H *ᵥ star z)).re) ∨
      (∀ z : Fin 2 → ℂ, (z ⬝ᵥ (H *ᵥ star z)).re ≤ 0)) :
    H 0 1 = 0 ∧ H 1 0 = 0 := by
  have h10 : H 1 0 = star (H 0 1) := by
    simpa [Matrix.conjTranspose_apply] using (congrFun (congrFun hH.eq 1) 0).symm
  have h11_im : (H 1 1).im = 0 := by
    have h := congrArg Complex.im (congrFun (congrFun hH.eq 1) 1)
    simp [Matrix.conjTranspose_apply] at h; linarith
  have hquad (t : ℝ) :
      ((![((t : ℂ) * star (H 0 1)), 1] : Fin 2 → ℂ) ⬝ᵥ
        (H *ᵥ star (![((t : ℂ) * star (H 0 1)), 1] : Fin 2 → ℂ))).re =
      2 * t * Complex.normSq (H 0 1) + (H 1 1).re := by
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two, h00, h10, Complex.normSq_apply]; ring
  have h01 : H 0 1 = 0 := by
    by_contra hne
    have hns : 0 < Complex.normSq (H 0 1) := Complex.normSq_pos.mpr hne
    let t_pos : ℝ := (|(H 1 1).re| + 1) / (2 * Complex.normSq (H 0 1))
    let t_neg : ℝ := -(|(H 1 1).re| + 1) / (2 * Complex.normSq (H 0 1))
    have h1 : 2 * t_pos * Complex.normSq (H 0 1) = |(H 1 1).re| + 1 := by
      dsimp [t_pos]; field_simp [hns.ne']
    have h2 : 2 * t_neg * Complex.normSq (H 0 1) = -(|(H 1 1).re| + 1) := by
      dsimp [t_neg]; field_simp [hns.ne']
    rcases hsd with hpsd | hnsd
    · linarith [hpsd ![((t_neg : ℂ) * star (H 0 1)), 1], hquad t_neg, le_abs_self (H 1 1).re]
    · linarith [hnsd ![((t_pos : ℂ) * star (H 0 1)), 1], hquad t_pos, neg_abs_le (H 1 1).re]
  exact ⟨h01, by rw [h10, h01, star_zero]⟩

/-- **R63 (6.2)**: if a sequence of semidefinite `2×2` Hermitian matrices converges to `H`
with `H 0 0 = 0`, then `H 0 1 = 0` and `H 1 0 = 0`. -/
public theorem hermitian_two_tendsto_offdiag_eq_zero
    (Hn : ℕ → Matrix (Fin 2) (Fin 2) ℂ) (H : Matrix (Fin 2) (Fin 2) ℂ)
    (hHn : ∀ n, (Hn n).IsHermitian)
    (hsd : ∀ n, (∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (Hn n *ᵥ star z)).re) ∨
      (∀ z : Fin 2 → ℂ, (z ⬝ᵥ (Hn n *ᵥ star z)).re ≤ 0))
    (hlim : Tendsto Hn atTop (𝓝 H)) (h00 : H 0 0 = 0) :
    H 0 1 = 0 ∧ H 1 0 = 0 := by
  have hentry (i j : Fin 2) : Tendsto (fun n => Hn n i j) atTop (𝓝 (H i j)) :=
    tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hlim i) j
  have hH : H.IsHermitian := by
    ext i j
    have hL : Tendsto (fun n => star (Hn n j i)) atTop (𝓝 (star (H j i))) :=
      (continuous_star.tendsto _).comp (hentry j i)
    have heq : (fun n => star (Hn n j i)) = fun n => Hn n i j :=
      funext fun n => by simpa [Matrix.conjTranspose_apply] using congrFun (congrFun (hHn n).eq i) j
    exact tendsto_nhds_unique (heq ▸ hL) (hentry i j)
  have hq_lim (z : Fin 2 → ℂ) :
      Tendsto (fun n => (z ⬝ᵥ (Hn n *ᵥ star z)).re) atTop (𝓝 ((z ⬝ᵥ (H *ᵥ star z)).re)) := by
    have hmv : Continuous (fun A : Matrix (Fin 2) (Fin 2) ℂ => A *ᵥ star z) :=
      Continuous.matrix_mulVec continuous_id continuous_const
    have hdp : Continuous (fun A : Matrix (Fin 2) (Fin 2) ℂ => z ⬝ᵥ (A *ᵥ star z)) := by
      simp_rw [dotProduct, Fin.sum_univ_two]
      exact (continuous_const.mul ((continuous_apply 0).comp hmv)).add
        (continuous_const.mul ((continuous_apply 1).comp hmv))
    exact ((Complex.continuous_re.comp hdp).tendsto H).comp hlim
  have hH_sd : (∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (H *ᵥ star z)).re) ∨
      (∀ z : Fin 2 → ℂ, (z ⬝ᵥ (H *ᵥ star z)).re ≤ 0) := by
    by_cases hfreq : ∃ᶠ n in atTop, ∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (Hn n *ᵥ star z)).re
    · left; intro z
      exact isClosed_Ici.mem_of_frequently_of_tendsto (hfreq.mono fun n hn => hn z) (hq_lim z)
    · right; intro z
      rw [Filter.not_frequently] at hfreq
      exact le_of_tendsto (hq_lim z) (hfreq.mono fun n hn => (hsd n).resolve_left hn z)
  exact hermitian_two_offdiag_eq_zero_of_semidefinite H hH h00 hH_sd

/-! ### Part 4: Local Collision at a Rank-3 Double Zero (R63 Lemma 6.1) -/

private theorem charpoly_eval_eq_det' (M : Matrix (Fin 4) (Fin 4) ℂ) (z : ℂ) :
    M.charpoly.eval z = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det := by
  change (Polynomial.evalRingHom z) M.charpoly = _
  rw [Matrix.charpoly, Matrix.charmatrix, RingHom.map_det]
  congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem charpoly_real_eval_eq_det' (M : Mat) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Mat) - M).det := by
  change (Polynomial.evalRingHom r) M.charpoly = _
  rw [Matrix.charpoly, Matrix.charmatrix, RingHom.map_det]
  congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem eval_map_ofReal_star' (p : Polynomial ℝ) (z : ℂ) :
    (p.map Complex.ofRealHom).eval (star z) = star ((p.map Complex.ofRealHom).eval z) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
  | monomial n a => simp [Polynomial.map_monomial]

private theorem pos_monic_quadratic_factor (q : Polynomial ℝ)
    (hdeg : q.natDegree = 2) (hmon : q.Monic) (hno : ∀ t : ℝ, q.eval t ≠ 0) :
    ∃ μ : ℂ, 0 < μ.im ∧
      q.map Complex.ofRealHom = (Polynomial.X - Polynomial.C μ) * (Polynomial.X - Polynomial.C (star μ)) := by
  let b : ℝ := q.coeff 1; let c : ℝ := q.coeff 0
  have hform : q = Polynomial.X ^ 2 + Polynomial.C b * Polynomial.X + Polynomial.C c := by
    apply Polynomial.funext; intro r
    rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hlc : q.coeff 2 = 1 := by rw [← hdeg]; exact hmon.coeff_natDegree
    simp [Finset.sum_range_succ, b, c, hlc]; ring
  have hdisc : 0 < 4 * c - b ^ 2 := by
    by_contra hle
    have hge : 0 ≤ b ^ 2 - 4 * c := by linarith
    let r : ℝ := (-b + Real.sqrt (b ^ 2 - 4 * c)) / 2
    apply hno r; rw [hform]; simp [r]
    linear_combination (Real.sq_sqrt hge) / 4
  let μ : ℂ := ⟨-b / 2, Real.sqrt (4 * c - b ^ 2) / 2⟩
  refine ⟨μ, div_pos (Real.sqrt_pos.mpr hdisc) two_pos, ?_⟩
  have hsum : μ + star μ = ((-b : ℝ) : ℂ) := by apply Complex.ext <;> simp [μ]
  have hprod : μ * star μ = (c : ℂ) := by
    rw [Complex.star_def, Complex.mul_conj]; apply Complex.ext
    · simp [μ, Complex.normSq_apply]; linear_combination (Real.sq_sqrt hdisc.le) / 4
    · simp
  apply Polynomial.funext; intro z; rw [hform]
  simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_mul,
    Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
    Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
    Complex.ofRealHom_eq_coe]
  push_cast at hsum; linear_combination z * hsum - hprod

private theorem real_charpoly_roots_uhp' (M : Mat) (hno : ∀ r : ℝ, (M - r • 1).det ≠ 0) :
    ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧
      (cMat M).charpoly =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by simp [cMat, Matrix.charpoly_map]
  have hmon : M.charpoly.Monic := Matrix.charpoly_monic M
  have hdeg : M.charpoly.natDegree = 4 := by simp
  have hno_r (r : ℝ) : M.charpoly.eval r ≠ 0 := by
    rw [charpoly_real_eval_eq_det']
    have h1 : (r • (1 : Mat) - M).det = (M - r • 1).det := by
      have : r • (1 : Mat) - M = (-1 : ℝ) • (M - r • 1) := by ext i j; simp
      rw [this, Matrix.det_smul]; norm_num
    rw [h1]; exact hno r
  have hno_c (z : ℂ) (hz : (cMat M).charpoly.eval z = 0) : z.im ≠ 0 := fun him => by
    have hzr : z = Complex.ofRealHom z.re := Complex.ext rfl (by simpa using him)
    rw [hzr, hmap, Polynomial.eval_map_apply] at hz
    exact hno_r z.re (Complex.ofReal_eq_zero.mp hz)
  have hdeg_c : (cMat M).charpoly.degree ≠ 0 := by
    rw [hmap, Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]; decide
  obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (cMat M).charpoly hdeg_c
  let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
  have hm₁ : 0 < m₁.im := by
    dsimp [m₁]; split_ifs with h
    · exact h
    · simp; exact lt_of_le_of_ne (le_of_not_gt h) (hno_c z₁ hz₁)
  have hm₁_root : (cMat M).charpoly.eval m₁ = 0 := by
    dsimp [m₁]; split_ifs with h
    · exact hz₁
    · rw [hmap, ← Complex.star_def, eval_map_ofReal_star', ← hmap, hz₁, star_zero]
  let q₁ : Polynomial ℝ :=
    Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X + Polynomial.C (Complex.normSq m₁)
  have hq₁_map : q₁.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) := by
    apply Polynomial.funext; intro z
    have hsq : m₁ * star m₁ = (Complex.normSq m₁ : ℂ) := by rw [Complex.star_def, Complex.mul_conj]
    have hsum : m₁ + star m₁ = ((2 * m₁.re : ℝ) : ℂ) := by
      apply Complex.ext
      · simp; ring
      · simp
    simp only [q₁, Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
      Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
      Complex.ofRealHom_eq_coe]
    linear_combination z * hsum - hsq
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁_map
    rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective] at this
    rw [this, Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
  have hq₁_mon : q₁.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]
    have h1 : (q₁.map Complex.ofRealHom).coeff 2 = 1 := by
      rw [hq₁_map]
      have hd2 : ((Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁))).natDegree = 2 := by
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
          Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
      rw [← hd2]
      exact ((Polynomial.monic_X_sub_C m₁).mul (Polynomial.monic_X_sub_C (star m₁))).coeff_natDegree
    rw [Polynomial.coeff_map] at h1; exact Complex.ofReal_injective (by simpa using h1)
  have hq₁_dvd : q₁ ∣ M.charpoly := by
    have hdvd_c : q₁.map Complex.ofRealHom ∣ M.charpoly.map Complex.ofRealHom := by
      rw [hq₁_map]
      have h1 : (Polynomial.X - Polynomial.C m₁) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rwa [← hmap])
      have h2 : (Polynomial.X - Polynomial.C (star m₁)) ∣ M.charpoly.map Complex.ofRealHom := by
        apply Polynomial.dvd_iff_isRoot.mpr
        rw [Polynomial.IsRoot, eval_map_ofReal_star', ← hmap, hm₁_root, star_zero]
      have hne_c : m₁ ≠ star m₁ := fun h => by
        have := congrArg Complex.im h; simp at this; linarith
      exact (Polynomial.isCoprime_X_sub_C_of_isUnit_sub
        (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))).mul_dvd h1 h2
    have hmod_c : (M.charpoly %ₘ q₁).map Complex.ofRealHom = 0 := by
      rw [Polynomial.map_modByMonic _ hq₁_mon,
        Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_mon.map _)]
      exact hdvd_c
    exact (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_mon).mp
      (Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa using hmod_c))
  obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
  have hq₂_mon : q₂.Monic := hq₁_mon.of_mul_monic_left (hq₂_eq ▸ hmon)
  have hq₂_deg : q₂.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq₂_eq
    rw [hdeg, Polynomial.natDegree_mul hq₁_mon.ne_zero hq₂_mon.ne_zero, hq₁_deg] at h; omega
  obtain ⟨m₂, hm₂, hq₂_map⟩ := pos_monic_quadratic_factor q₂ hq₂_deg hq₂_mon
    (fun r h0 => hno_r r (by rw [hq₂_eq, Polynomial.eval_mul, h0, mul_zero]))
  refine ⟨m₁, m₂, hm₁, hm₂, ?_⟩
  rw [hmap, hq₂_eq, Polynomial.map_mul, hq₁_map, hq₂_map]; ring

private theorem exists_unit_eigenvector' (M : Matrix (Fin 4) (Fin 4) ℂ) (m : ℂ)
    (hdet : (m • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det = 0) :
    ∃ v : Fin 4 → ℂ, ‖v‖ = 1 ∧ M *ᵥ v = m • v := by
  obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have hnw : 0 < ‖w‖ := norm_pos_iff.mpr hw_ne
  refine ⟨((‖w‖⁻¹ : ℝ) : ℂ) • w, ?_, ?_⟩
  · rw [norm_smul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr hnw.le),
      inv_mul_cancel₀ hnw.ne']
  · rw [Matrix.mulVec_smul, smul_comm]; congr 1
    exact (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hw_ker)).symm

private theorem eigenvalue_norm_le (M : Mat) (m : ℂ) (v : Fin 4 → ℂ)
    (hv : ‖v‖ = 1) (heig : cMat M *ᵥ v = m • v) :
    ‖m‖ ≤ ∑ i : Fin 4, ∑ j : Fin 4, |M i j| := by
  have hm_eq : ‖m‖ = ‖cMat M *ᵥ v‖ := by rw [heig, norm_smul, hv, mul_one]
  rw [hm_eq]
  refine (pi_norm_le_iff_of_nonneg (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _)).mpr fun i => ?_
  calc
    ‖(cMat M *ᵥ v) i‖ = ‖∑ j : Fin 4, (M i j : ℂ) * v j‖ := by simp [cMat, Matrix.mulVec, dotProduct]
    _ ≤ ∑ j : Fin 4, ‖(M i j : ℂ) * v j‖ := norm_sum_le _ _
    _ ≤ ∑ j : Fin 4, |M i j| := Finset.sum_le_sum fun j _ => by
      have hvj : ‖v j‖ ≤ 1 := by rw [← hv]; exact norm_le_pi_norm v j
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg _) hvj
    _ ≤ ∑ i' : Fin 4, ∑ j : Fin 4, |M i' j| :=
      Finset.single_le_sum (f := fun i' => ∑ j : Fin 4, |M i' j|)
        (fun i' _ => Finset.sum_nonneg fun _ _ => abs_nonneg _) (Finset.mem_univ i)

private theorem finite_real_eigenvalue_params (P Y : Mat)
    (hfin : HasFiniteRank3SingularLocus P Y) :
    ∃ F : Finset ℝ, ∀ s : ℝ, s ∉ F → ∀ r : ℝ, (P + s • Y - r • 1).det ≠ 0 := by
  classical
  obtain ⟨S, hS⟩ := hfin.1
  refine ⟨S.image (fun p => p 2 / p 1), fun s hs r hdet => ?_⟩
  have hc_ne : (![-r, 1, s] : Fin 3 → ℝ) ≠ 0 := fun h => by have := congrFun h 1; simp at this
  obtain ⟨p, hpS, t, ht⟩ := hS ![-r, 1, s] hc_ne (by convert hdet using 2; ext i j; simp; ring)
  have h1 : (1 : ℝ) = t * p 1 := by simpa using congrFun ht 1
  have h2 : s = t * p 2 := by simpa using congrFun ht 2
  have hp1 : p 1 ≠ 0 := right_ne_zero_of_mul (h1 ▸ one_ne_zero)
  exact hs (Finset.mem_image.mpr ⟨p, hpS, by rw [h2, div_eq_iff hp1]; linear_combination p 2 * h1⟩)

private theorem no_common_eigenline_of_finite_singular (P Y : Mat) (k : Vec)
    (hfin : HasFiniteRank3SingularLocus P Y) (hk : k ≠ 0)
    (hPk : ∃ α : ℝ, P *ᵥ k = α • k) (hYk : ∃ β : ℝ, Y *ᵥ k = β • k) : False := by
  obtain ⟨S, hS⟩ := hfin.1; obtain ⟨α, hα⟩ := hPk; obtain ⟨β, hβ⟩ := hYk
  let s : ℝ := 1 + ∑ p ∈ S, |p 2 / p 1|
  have hdet : ((-α - s * β) • (1 : Mat) + (1 : ℝ) • P + s • Y).det = 0 :=
    Matrix.exists_mulVec_eq_zero_iff.mp ⟨k, hk, by
      simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, one_smul, hα, hβ]
      ext i; simp; ring⟩
  have hc_ne : (![-α - s * β, 1, s] : Fin 3 → ℝ) ≠ 0 := fun h => by have := congrFun h 1; simp at this
  obtain ⟨p, hpS, t, ht⟩ := hS ![-α - s * β, 1, s] hc_ne (by simpa using hdet)
  have h1 : (1 : ℝ) = t * p 1 := by simpa using congrFun ht 1
  have h2 : s = t * p 2 := by simpa using congrFun ht 2
  have hp1 : p 1 ≠ 0 := right_ne_zero_of_mul (h1 ▸ one_ne_zero)
  have hs_eq : s = p 2 / p 1 := by rw [h2, eq_div_iff hp1]; linear_combination -p 2 * h1
  have hle : |p 2 / p 1| ≤ ∑ q ∈ S, |q 2 / q 1| :=
    Finset.single_le_sum (f := fun q => |q 2 / q 1|) (fun q _ => abs_nonneg _) hpS
  linarith [le_abs_self (p 2 / p 1)]

/-- For all sufficiently small nonzero `s`, `P + s • Y` is simple `0R+2C` with two distinct
upper-half-plane eigenpairs. -/
public theorem eventually_simple_along_perturbation (P Y : Mat)
    (hfin : HasFiniteRank3SingularLocus P Y) (hchar : HasDoubleZeroCharpoly P) :
    ∃ δ > 0, ∀ s : ℝ, 0 < |s| → |s| < δ →
      ∃ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧ ‖f₁‖ = 1 ∧ ‖f₂‖ = 1 ∧
        cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ ∧ cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ ∧
        (cMat (P + s • Y)).charpoly =
          (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
          (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  classical
  obtain ⟨F, hF⟩ := finite_real_eigenvalue_params P Y hfin
  obtain ⟨q, _, _, hq_pos, hPcp⟩ := hchar
  have hδ₁_ex : ∃ δ₁ > 0, ∀ s : ℝ, 0 < |s| → |s| < δ₁ → s ∉ F := by
    let Fnz := F.filter (· ≠ 0)
    by_cases hne : Fnz.Nonempty
    · obtain ⟨b, hb, hbm⟩ := Finset.exists_mem_eq_inf' hne (fun s => |s|)
      refine ⟨Fnz.inf' hne (fun s => |s|), hbm ▸ abs_pos.mpr (Finset.mem_filter.mp hb).2,
        fun s hs0 hlt hsF => ?_⟩
      have hs_mem : s ∈ Fnz := Finset.mem_filter.mpr ⟨hsF, abs_pos.mp hs0⟩
      linarith [Finset.inf'_le (fun x => |x|) hs_mem]
    · exact ⟨1, one_pos, fun s hs0 _ hsF => hne ⟨s, Finset.mem_filter.mpr ⟨hsF, abs_pos.mp hs0⟩⟩⟩
  obtain ⟨δ₁, hδ₁_pos, hδ₁⟩ := hδ₁_ex
  have hsimple_ex : ∃ δ₂ > 0, ∀ s : ℝ, 0 < |s| → |s| < δ₂ →
      ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧
        (cMat (P + s • Y)).charpoly =
          (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
          (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    by_contra! hno
    have hseq (n : ℕ) : ∃ s : ℝ, 0 < |s| ∧ |s| < min δ₁ (1 / ((n : ℝ) + 1)) ∧
        ∀ m₁ m₂ : ℂ, 0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ →
          (cMat (P + s • Y)).charpoly ≠
            (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
            (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) :=
      hno _ (lt_min hδ₁_pos (by positivity))
    choose sn hsn_pos hsn_lt hsn_rep using hseq
    have hsn_uhp (n : ℕ) : ∃ m : ℂ, 0 < m.im ∧
        (cMat (P + sn n • Y)).charpoly =
          (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) *
          (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) := by
      have hnotF : sn n ∉ F := hδ₁ _ (hsn_pos n) (lt_of_lt_of_le (hsn_lt n) (min_le_left _ _))
      obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ := real_charpoly_roots_uhp' (P + sn n • Y) (hF _ hnotF)
      by_cases heq : m₁ = m₂
      · exact ⟨m₁, hm₁, heq ▸ hcp⟩
      · exact absurd hcp (hsn_rep n m₁ m₂ hm₁ hm₂ heq)
    choose mn _ hmn_cp using hsn_uhp
    have hsn_lim : Tendsto sn atTop (𝓝 0) := by
      rw [Metric.tendsto_atTop]; intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
      refine ⟨N, fun n hn => ?_⟩
      simp only [Real.dist_eq, sub_zero]
      have h1 : |sn n| < 1 / ((n : ℝ) + 1) := lt_of_lt_of_le (hsn_lt n) (min_le_right _ _)
      have h2 : 1 / ((n : ℝ) + 1) < ε := by
        rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
        have hN' : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hn
        rw [div_lt_iff₀ hε] at hN; nlinarith
      linarith
    let C : ℝ := ∑ i : Fin 4, ∑ j : Fin 4, (|P i j| + δ₁ * |Y i j|)
    have hmn_bd (n : ℕ) : mn n ∈ Metric.closedBall (0 : ℂ) C := by
      have hdet : (mn n • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat (P + sn n • Y)).det = 0 := by
        rw [← charpoly_eval_eq_det', hmn_cp n]; simp
      obtain ⟨v, hv_n, hv_e⟩ := exists_unit_eigenvector' _ (mn n) hdet
      simp only [Metric.mem_closedBall, dist_zero_right]
      exact (eigenvalue_norm_le _ _ _ hv_n hv_e).trans
        (Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by
          calc |P i j + sn n * Y i j| ≤ |P i j| + |sn n * Y i j| := abs_add_le _ _
            _ = |P i j| + |sn n| * |Y i j| := by rw [abs_mul]
            _ ≤ |P i j| + δ₁ * |Y i j| := by gcongr; exact (lt_of_lt_of_le (hsn_lt n) (min_le_left _ _)).le)
    obtain ⟨m₀, _, σ, hσ, hm₀_lim⟩ := (isCompact_closedBall (0 : ℂ) C).tendsto_subseq hmn_bd
    have hsn_sub : Tendsto (sn ∘ σ) atTop (𝓝 0) := hsn_lim.comp hσ.tendsto_atTop
    have hcp_eq (z : ℂ) : (cMat P).charpoly.eval z =
        (z - m₀) * (z - star m₀) * (z - m₀) * (z - star m₀) := by
      have hM_lim : Tendsto (fun n => cMat (P + sn (σ n) • Y)) atTop (𝓝 (cMat P)) := by
        have hc : Continuous (fun s : ℝ => cMat (P + s • Y)) := by
          apply continuous_pi; intro i; apply continuous_pi; intro j
          exact Complex.continuous_ofReal.comp (by fun_prop)
        simpa [Function.comp_def] using (hc.tendsto 0).comp hsn_sub
      have hL : Tendsto (fun n => (cMat (P + sn (σ n) • Y)).charpoly.eval z) atTop
          (𝓝 ((cMat P).charpoly.eval z)) := by
        simp_rw [charpoly_eval_eq_det']
        exact ((continuous_const.sub continuous_id).matrix_det.tendsto _).comp hM_lim
      have hms : Tendsto (fun n => star (mn (σ n))) atTop (𝓝 (star m₀)) :=
        (continuous_star.tendsto _).comp hm₀_lim
      have hR : Tendsto (fun n => (z - mn (σ n)) * (z - star (mn (σ n))) *
          (z - mn (σ n)) * (z - star (mn (σ n)))) atTop
          (𝓝 ((z - m₀) * (z - star m₀) * (z - m₀) * (z - star m₀))) :=
        (((tendsto_const_nhds.sub hm₀_lim).mul (tendsto_const_nhds.sub hms)).mul
          (tendsto_const_nhds.sub hm₀_lim)).mul (tendsto_const_nhds.sub hms)
      exact tendsto_nhds_unique (hL.congr fun n => by rw [hmn_cp (σ n)]; simp) hR
    have hPcp_c (z : ℂ) : (cMat P).charpoly.eval z = z ^ 2 * (q.map Complex.ofRealHom).eval z := by
      have hmap : (cMat P).charpoly = P.charpoly.map Complex.ofRealHom := by simp [cMat, Matrix.charpoly_map]
      rw [hmap, hPcp, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_X]; simp
    have hm₀_zero : m₀ = 0 := by
      have h0 := hcp_eq 0
      rw [hPcp_c 0] at h0; simp only [zero_pow two_ne_zero, zero_mul, zero_sub] at h0
      have hsq : ((Complex.normSq m₀ ^ 2 : ℝ) : ℂ) = 0 := by
        have h1 : (-m₀) * (-star m₀) * (-m₀) * (-star m₀) = (m₀ * star m₀) ^ 2 := by ring
        rw [h1, Complex.star_def, Complex.mul_conj] at h0; exact_mod_cast h0.symm
      exact Complex.normSq_eq_zero.mp (sq_eq_zero_iff.mp (Complex.ofReal_eq_zero.mp hsq))
    have hqr (r : ℝ) (hr : r ≠ 0) : q.eval r = r ^ 2 := by
      have h := hcp_eq (r : ℂ)
      rw [hPcp_c (r : ℂ), hm₀_zero] at h
      simp only [star_zero, sub_zero] at h
      have hmap_r : (q.map Complex.ofRealHom).eval (r : ℂ) = ((q.eval r : ℝ) : ℂ) := by
        simpa using Polynomial.eval_map_apply (f := Complex.ofRealHom) (p := q) (x := r)
      rw [hmap_r] at h
      have hreal : r ^ 2 * q.eval r = r ^ 4 :=
        Complex.ofReal_injective (by push_cast; convert h using 1; ring)
      exact mul_left_cancel₀ (pow_ne_zero 2 hr) (by linear_combination hreal)
    have hq0 : q.eval 0 = 0 := by
      have hL : Tendsto (fun n : ℕ => q.eval (1 / ((n : ℝ) + 1))) atTop (𝓝 (q.eval 0)) :=
        (q.continuous.tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
      have hR : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 1)) ^ 2) atTop (𝓝 0) := by
        simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).pow 2
      exact tendsto_nhds_unique (hL.congr fun n => hqr _ (by positivity)) hR
    linarith [hq_pos 0]
  obtain ⟨δ₂, hδ₂_pos, hsimple⟩ := hsimple_ex
  refine ⟨δ₂, hδ₂_pos, fun s hs0 hs_lt => ?_⟩
  obtain ⟨m₁, m₂, hm₁, hm₂, hne, hcp⟩ := hsimple s hs0 hs_lt
  obtain ⟨f₁, hf₁n, he₁⟩ := exists_unit_eigenvector' (cMat (P + s • Y)) m₁
    (by rw [← charpoly_eval_eq_det', hcp]; simp)
  obtain ⟨f₂, hf₂n, he₂⟩ := exists_unit_eigenvector' (cMat (P + s • Y)) m₂
    (by rw [← charpoly_eval_eq_det', hcp]; simp)
  exact ⟨m₁, m₂, f₁, f₂, hm₁, hm₂, hne, hf₁n, hf₂n, he₁, he₂, hcp⟩

private theorem shrink_avoiding_finite (δ : ℝ) (hδ : 0 < δ) {B : Set ℝ} (hB : B.Finite) :
    ∃ δ' > 0, δ' ≤ δ ∧ ∀ s : ℝ, 0 < |s| → |s| < δ' → s ∉ B := by
  classical
  let Bnz := hB.toFinset.filter (· ≠ 0)
  by_cases hne : Bnz.Nonempty
  · obtain ⟨b, hb, hbm⟩ := Finset.exists_mem_eq_inf' hne (fun s => |s|)
    have hm : 0 < Bnz.inf' hne (fun s => |s|) := hbm ▸ abs_pos.mpr (Finset.mem_filter.mp hb).2
    refine ⟨min δ (Bnz.inf' hne (fun s => |s|)), lt_min hδ hm, min_le_left _ _, fun s hs0 hlt hsB => ?_⟩
    have hs_mem : s ∈ Bnz := Finset.mem_filter.mpr ⟨hB.mem_toFinset.mpr hsB, abs_pos.mp hs0⟩
    linarith [Finset.inf'_le (fun x => |x|) hs_mem, lt_of_lt_of_le hlt (min_le_right _ _)]
  · exact ⟨δ, hδ, le_rfl, fun s hs0 _ hsB => hne ⟨s, Finset.mem_filter.mpr ⟨hB.mem_toFinset.mpr hsB, abs_pos.mp hs0⟩⟩⟩

/-- **R63 Lemma 6.1 (fixed-symmetrizer core)**: given a common invertible symmetric
symmetrizer `Ω` for `P` and `Y`, nonpositive Pfaffian quadrics at good simple perturbations
`P + s • Y` are impossible at a rank-3 double zero. -/
public theorem local_collision_of_common_symmetrizer (P Y Ω : Mat)
    (hΩ : Ω.IsSymm) (hΩu : IsUnit Ω.det) (hΩP : Ω * P = Pᵀ * Ω) (hΩY : Ω * Y = Yᵀ * Ω)
    (hdet : ∀ x y z : ℝ, 0 ≤ (x • (1 : Mat) + y • P + z • Y).det)
    (hfin : HasFiniteRank3SingularLocus P Y)
    (hchar : HasDoubleZeroCharpoly P)
    (hgood_cross : ∃ B : Set ℝ, B.Finite ∧ ∀ s : ℝ, s ∉ B →
      ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
        cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
        (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
        (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0)
    (hQ : ∀ (s : ℝ) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
      s ≠ 0 → 0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
      cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
      (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      ∀ X' Y' Z' T' : ℝ,
        pfaffian (skewForm (quadricOmega X' Y' Z' T')
          ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)) ≤ 0) :
    False := by
  obtain ⟨q, hq_deg, hq_mon, hq_pos, hPcp⟩ := hchar
  obtain ⟨μ, hμ_pos, hq_map⟩ := pos_monic_quadratic_factor q hq_deg hq_mon (fun t => (hq_pos t).ne')
  have hPdet0 : P.det = 0 := by
    have h0 := charpoly_real_eval_eq_det' P 0
    rw [hPcp] at h0; simp only [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X,
      zero_pow two_ne_zero, zero_mul, zero_smul, zero_sub] at h0
    have hneg : (-P).det = P.det := by
      have : -P = (-1 : ℝ) • P := by ext i j; simp
      rw [this, Matrix.det_smul]; norm_num
    linarith
  have hPrank : P.rank = 3 := by
    simpa using hfin.2 ![0, 1, 0] (fun h0 => by have := congrFun h0 1; simp at this) (by simpa using hPdet0)
  obtain ⟨k, hk_ne, hPk⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hPdet0
  have hkΩk : k ⬝ᵥ (Ω *ᵥ k) = 0 := by
    simpa [Matrix.one_mulVec] using symmetrizer_directional_pairing_eq_zero P 1 Ω k hΩ hΩu hΩP
      hPrank hk_ne hPk (fun t => by simpa [add_comm] using hdet t 1 0)
  have hkΩYk : k ⬝ᵥ (Ω *ᵥ (Y *ᵥ k)) = 0 :=
    symmetrizer_directional_pairing_eq_zero P Y Ω k hΩ hΩu hΩP hPrank hk_ne hPk
      (fun t => by simpa using hdet 0 1 t)
  obtain ⟨δ₀, hδ₀_pos, hsimp⟩ := eventually_simple_along_perturbation P Y hfin
    ⟨q, hq_deg, hq_mon, hq_pos, hPcp⟩
  obtain ⟨B_bad, hB_fin, hB_cross⟩ := hgood_cross
  obtain ⟨δ, hδ_pos, hδ_le, hδ_notB⟩ := shrink_avoiding_finite δ₀ hδ₀_pos hB_fin
  let sn : ℕ → ℝ := fun n => δ / ((n : ℝ) + 2)
  have hsn_pos (n : ℕ) : 0 < sn n := div_pos hδ_pos (by positivity)
  have hsn_lt (n : ℕ) : |sn n| < δ := by
    rw [abs_of_pos (hsn_pos n), div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]; nlinarith
  have hsn_lim : Tendsto sn atTop (𝓝 0) := by
    have h2 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 2)) atTop (𝓝 0) :=
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)).congr
        fun n => by dsimp [Function.comp_def]; push_cast; ring
    simpa [sn, div_eq_mul_inv] using h2.const_mul δ
  choose m₁s m₂s fs gs hm₁ hm₂ hne hfn hgn he1 he2 hcp using
    fun n => hsimp (sn n) (abs_pos.mpr (hsn_pos n).ne') (lt_of_lt_of_le (hsn_lt n) hδ_le)
  let B : ℝ := ∑ i : Fin 4, ∑ j : Fin 4, (|P i j| + δ * |Y i j|)
  let K : Set (ℂ × ℂ × (Fin 4 → ℂ) × (Fin 4 → ℂ)) :=
    Metric.closedBall 0 B ×ˢ Metric.closedBall 0 B ×ˢ Metric.sphere 0 1 ×ˢ Metric.sphere 0 1
  have hK_compact : IsCompact K :=
    (isCompact_closedBall (0 : ℂ) B).prod <| (isCompact_closedBall (0 : ℂ) B).prod <|
      (isCompact_sphere (0 : Fin 4 → ℂ) 1).prod (isCompact_sphere (0 : Fin 4 → ℂ) 1)
  have hbd (n : ℕ) (m : ℂ) (v : Fin 4 → ℂ) (hvn : ‖v‖ = 1)
      (hve : cMat (P + sn n • Y) *ᵥ v = m • v) : ‖m‖ ≤ B :=
    (eigenvalue_norm_le _ _ _ hvn hve).trans (Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by
      calc |P i j + sn n * Y i j| ≤ |P i j| + |sn n * Y i j| := abs_add_le _ _
        _ = |P i j| + |sn n| * |Y i j| := by rw [abs_mul]
        _ ≤ |P i j| + δ * |Y i j| := by gcongr; exact (hsn_lt n).le)
  have hmem (n : ℕ) : (m₁s n, m₂s n, fs n, gs n) ∈ K :=
    ⟨by simp [Metric.mem_closedBall, dist_zero_right]; exact hbd n _ _ (hfn n) (he1 n),
     by simp [Metric.mem_closedBall, dist_zero_right]; exact hbd n _ _ (hgn n) (he2 n),
     by simp [hfn n],
     by simp [hgn n]⟩
  obtain ⟨⟨m₁, m₂, u, v⟩, hlim_mem, σ, hσ, hlim⟩ := hK_compact.tendsto_subseq hmem
  have hm₁_lim : Tendsto (m₁s ∘ σ) atTop (𝓝 m₁) := (continuous_fst.tendsto _).comp hlim
  have hm₂_lim : Tendsto (m₂s ∘ σ) atTop (𝓝 m₂) := ((continuous_fst.comp continuous_snd).tendsto _).comp hlim
  have hu_lim : Tendsto (fs ∘ σ) atTop (𝓝 u) :=
    ((continuous_fst.comp (continuous_snd.comp continuous_snd)).tendsto _).comp hlim
  have hv_lim : Tendsto (gs ∘ σ) atTop (𝓝 v) :=
    ((continuous_snd.comp (continuous_snd.comp continuous_snd)).tendsto _).comp hlim
  have hM_lim : Tendsto (fun n => cMat (P + sn (σ n) • Y)) atTop (𝓝 (cMat P)) := by
    have hc : Continuous (fun s : ℝ => cMat (P + s • Y)) := by
      apply continuous_pi; intro i; apply continuous_pi; intro j
      exact Complex.continuous_ofReal.comp (by fun_prop)
    simpa [Function.comp_def] using (hc.tendsto 0).comp (hsn_lim.comp hσ.tendsto_atTop)
  have hu_eig : cMat P *ᵥ u = m₁ • u :=
    tendsto_nhds_unique (((Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
      (hM_lim.prodMk_nhds hu_lim)).congr fun n => he1 (σ n)) (hm₁_lim.smul hu_lim)
  have hv_eig : cMat P *ᵥ v = m₂ • v :=
    tendsto_nhds_unique (((Continuous.matrix_mulVec continuous_fst continuous_snd).tendsto _ |>.comp
      (hM_lim.prodMk_nhds hv_lim)).congr fun n => he2 (σ n)) (hm₂_lim.smul hv_lim)
  have hu_ne : u ≠ 0 := fun h => by
    have : ‖u‖ = 1 := by simpa [K, Metric.mem_sphere, dist_zero_right] using hlim_mem.2.2.1
    rw [h, norm_zero] at this; norm_num at this
  have hv_ne : v ≠ 0 := fun h => by
    have : ‖v‖ = 1 := by simpa [K, Metric.mem_sphere, dist_zero_right] using hlim_mem.2.2.2
    rw [h, norm_zero] at this; norm_num at this
  have hcp0 : (cMat P).charpoly =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    apply Polynomial.funext; intro z
    have hL : Tendsto (fun n => (cMat (P + sn (σ n) • Y)).charpoly.eval z) atTop
        (𝓝 ((cMat P).charpoly.eval z)) := by
      simp_rw [charpoly_eval_eq_det']
      exact ((continuous_const.sub continuous_id).matrix_det.tendsto _).comp hM_lim
    have hm1s := (continuous_star.tendsto _).comp hm₁_lim
    have hm2s := (continuous_star.tendsto _).comp hm₂_lim
    have hR : Tendsto (fun n => (z - m₁s (σ n)) * (z - star (m₁s (σ n))) *
        (z - m₂s (σ n)) * (z - star (m₂s (σ n)))) atTop
        (𝓝 ((z - m₁) * (z - star m₁) * (z - m₂) * (z - star m₂))) :=
      (((tendsto_const_nhds.sub hm₁_lim).mul (tendsto_const_nhds.sub hm1s)).mul
        (tendsto_const_nhds.sub hm₂_lim)).mul (tendsto_const_nhds.sub hm2s)
    simpa [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] using
      tendsto_nhds_unique (hL.congr fun n => by rw [hcp (σ n)]; simp) hR
  have hcpP : (cMat P).charpoly =
      Polynomial.X ^ 2 * (Polynomial.X - Polynomial.C μ) * (Polynomial.X - Polynomial.C (star μ)) := by
    have hmap : (cMat P).charpoly = P.charpoly.map Complex.ofRealHom := by simp [cMat, Matrix.charpoly_map]
    rw [hmap, hPcp, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_X, hq_map]; ring
  have hm₁_nn : 0 ≤ m₁.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hm₁_lim)
    (Eventually.of_forall fun n => (hm₁ (σ n)).le)
  have hm₂_nn : 0 ≤ m₂.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hm₂_lim)
    (Eventually.of_forall fun n => (hm₂ (σ n)).le)
  have hroots_cases : (m₁ = 0 ∧ m₂ = μ) ∨ (m₁ = μ ∧ m₂ = 0) := by
    have hμ_eval := congrArg (Polynomial.eval μ) (hcp0.symm.trans hcpP)
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
      Polynomial.eval_C, sub_self, mul_zero, zero_mul] at hμ_eval
    have hne1s : μ - star m₁ ≠ 0 := sub_ne_zero.mpr fun h => by have := congrArg Complex.im h; simp at this; linarith
    have hne2s : μ - star m₂ ≠ 0 := sub_ne_zero.mpr fun h => by have := congrArg Complex.im h; simp at this; linarith
    have hfac_ne : (Polynomial.X - Polynomial.C μ) * (Polynomial.X - Polynomial.C (star μ)) ≠ 0 :=
      mul_ne_zero (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _)
    have hzero_of_cancel (m : ℂ) (h : (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) = Polynomial.X ^ 2) :
        m = 0 := by
      have h0 := congrArg (Polynomial.eval 0) h
      simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
        Polynomial.eval_C, zero_sub, zero_pow two_ne_zero] at h0
      have hns : ((Complex.normSq m : ℝ) : ℂ) = 0 := by
        rw [← Complex.mul_conj, ← Complex.star_def]; linear_combination h0
      exact Complex.normSq_eq_zero.mp (Complex.ofReal_eq_zero.mp hns)
    rcases mul_eq_zero.mp hμ_eval with h | h
    · rcases mul_eq_zero.mp h with h' | h'
      · rcases mul_eq_zero.mp h' with h1 | h1
        · have hm1 : m₁ = μ := (sub_eq_zero.mp h1).symm
          right; refine ⟨hm1, hzero_of_cancel m₂ (mul_left_cancel₀ hfac_ne ?_)⟩
          calc _ = (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
                (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by rw [hm1]; ring
            _ = (cMat P).charpoly := hcp0.symm
            _ = _ := by rw [hcpP]; ring
        · exact absurd h1 hne1s
      · have hm2 : m₂ = μ := (sub_eq_zero.mp h').symm
        left; refine ⟨hzero_of_cancel m₁ (mul_left_cancel₀ hfac_ne ?_), hm2⟩
        calc _ = (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
              (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by rw [hm2]; ring
          _ = (cMat P).charpoly := hcp0.symm
          _ = _ := by rw [hcpP]; ring
    · exact absurd h hne2s
  have hS_symm : (Ω * Y).IsSymm := by rw [Matrix.IsSymm, Matrix.transpose_mul, hΩ.eq, ← hΩY]
  let gramMat (a b : Fin 4 → ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
    !![hForm (Ω * Y) a a, hForm (Ω * Y) a (star b);
       hForm (Ω * Y) (star b) a, hForm (Ω * Y) (star b) (star b)]
  have hgram_herm (a b : Fin 4 → ℂ) : (gramMat a b).IsHermitian := by
    ext i j; fin_cases i <;> fin_cases j
    · simpa [gramMat, Matrix.conjTranspose_apply] using (hForm_symm_swap (Ω * Y) hS_symm a a).symm
    · simpa [gramMat, Matrix.conjTranspose_apply] using (hForm_symm_swap (Ω * Y) hS_symm (star b) a).symm
    · simpa [gramMat, Matrix.conjTranspose_apply] using (hForm_symm_swap (Ω * Y) hS_symm a (star b)).symm
    · simpa [gramMat, Matrix.conjTranspose_apply] using (hForm_symm_swap (Ω * Y) hS_symm (star b) (star b)).symm
  have hgram_eval (a b : Fin 4 → ℂ) (z : Fin 2 → ℂ) :
      z ⬝ᵥ (gramMat a b *ᵥ star z) =
        hForm (Ω * Y) (z 0 • a + z 1 • star b) (z 0 • a + z 1 • star b) := by
    simp only [gramMat, dotProduct, Matrix.mulVec, Fin.sum_univ_two, Pi.star_apply,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      hForm_add_left, hForm_add_right, hForm_smul_left, hForm_smul_right]; ring
  have hHn_sd (n : ℕ) :
      (∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (gramMat (fs (σ n)) (gs (σ n)) *ᵥ star z)).re) ∨
      (∀ z : Fin 2 → ℂ, (z ⬝ᵥ (gramMat (fs (σ n)) (gs (σ n)) *ᵥ star z)).re ≤ 0) := by
    have hfn_ne : fs (σ n) ≠ 0 := fun h => by have := hfn (σ n); rw [h, norm_zero] at this; norm_num at this
    have hgn_ne : gs (σ n) ≠ 0 := fun h => by have := hgn (σ n); rw [h, norm_zero] at this; norm_num at this
    have hΩM : Ω * (P + sn (σ n) • Y) = (P + sn (σ n) • Y)ᵀ * Ω := by
      simp only [Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add, Matrix.transpose_smul,
        Matrix.add_mul, Matrix.smul_mul, hΩP, hΩY]
    obtain ⟨hc12, hc21⟩ := hB_cross (sn (σ n)) (hδ_notB _ (abs_pos.mpr (hsn_pos _).ne') (hsn_lt _))
      _ _ _ _ (hm₁ _) (hm₂ _) (hne _) hfn_ne hgn_ne (he1 _) (he2 _)
    have hQn := hQ (sn (σ n)) _ _ _ _ (hsn_pos _).ne' (hm₁ _) (hm₂ _) (hne _) hfn_ne hgn_ne
      (he1 _) (he2 _) hc12 hc21
    rcases hForm_semidefinite_of_pfaffian_nonpos (P + sn (σ n) • Y) Y Ω
        _ _ _ _ (hm₁ _) (hm₂ _) (hne _) hfn_ne hgn_ne (he1 _) (he2 _) hΩ hΩu.ne_zero hΩM hΩY hQn with hpos | hneg
    · left; intro z; rw [hgram_eval]; exact hpos (z 0) (z 1)
    · right; intro z; rw [hgram_eval]; exact hneg (z 0) (z 1)
  have hform_lim (a b : Fin 4 → ℂ) (an bn : ℕ → Fin 4 → ℂ)
      (ha : Tendsto an atTop (𝓝 a)) (hb : Tendsto bn atTop (𝓝 b)) :
      Tendsto (fun n => hForm (Ω * Y) (an n) (bn n)) atTop (𝓝 (hForm (Ω * Y) a b)) := by
    have hcont : Continuous (fun p : (Fin 4 → ℂ) × (Fin 4 → ℂ) => hForm (Ω * Y) p.1 p.2) := by
      unfold hForm
      have hmv : Continuous (fun p : (Fin 4 → ℂ) × (Fin 4 → ℂ) => cMat (Ω * Y) *ᵥ star p.2) :=
        Continuous.matrix_mulVec continuous_const (continuous_star.comp continuous_snd)
      simp_rw [dotProduct, Fin.sum_univ_four]
      have ht (i : Fin 4) := ((continuous_apply i).comp continuous_fst).mul ((continuous_apply i).comp hmv)
      exact (((ht 0).add (ht 1)).add (ht 2)).add (ht 3)
    exact (hcont.tendsto (a, b)).comp (ha.prodMk_nhds hb)
  have hgram_lim : Tendsto (fun n => gramMat (fs (σ n)) (gs (σ n))) atTop (𝓝 (gramMat u v)) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_
    have hvs : Tendsto (fun n => star (gs (σ n))) atTop (𝓝 (star v)) :=
      (continuous_star.tendsto _).comp hv_lim
    fin_cases i <;> fin_cases j
    · exact hform_lim u u _ _ hu_lim hu_lim
    · exact hform_lim u (star v) _ _ hu_lim hvs
    · exact hform_lim (star v) u _ _ hvs hu_lim
    · exact hform_lim (star v) (star v) _ _ hvs hvs
  have hker_complex (w : Fin 4 → ℂ) (hw : w ≠ 0) (hPw : cMat P *ᵥ w = 0) :
      ∃ c : ℂ, c ≠ 0 ∧ w = c • cVec k := by
    have hker_dim : Module.finrank ℝ (LinearMap.ker P.mulVecLin) = 1 := by
      have hrn := P.mulVecLin.finrank_range_add_finrank_ker
      change P.rank + _ = _ at hrn; simp only [hPrank, Module.finrank_pi, Fintype.card_fin] at hrn; omega
    have hker_eq : LinearMap.ker P.mulVecLin = Submodule.span ℝ ({k} : Set Vec) :=
      (Submodule.eq_of_le_of_finrank_le ((Submodule.span_singleton_le_iff_mem k _).mpr hPk)
        (by rw [finrank_span_singleton hk_ne, hker_dim])).symm
    have hre : (fun i => (w i).re) ∈ LinearMap.ker P.mulVecLin := by
      change P *ᵥ (fun i => (w i).re) = 0; ext i
      simpa [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using congrArg Complex.re (congrFun hPw i)
    have him : (fun i => (w i).im) ∈ LinearMap.ker P.mulVecLin := by
      change P *ᵥ (fun i => (w i).im) = 0; ext i
      simpa [cMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using congrArg Complex.im (congrFun hPw i)
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (hker_eq ▸ hre)
    obtain ⟨b, hb⟩ := Submodule.mem_span_singleton.mp (hker_eq ▸ him)
    have hweq : w = (⟨a, b⟩ : ℂ) • cVec k := by
      ext i; apply Complex.ext
      · simpa [cVec] using (congrFun ha i).symm
      · simpa [cVec] using (congrFun hb i).symm
    exact ⟨⟨a, b⟩, fun h0 => hw (by rw [hweq, h0, zero_smul]), hweq⟩
  have hk0 : hForm (Ω * Y) (cVec k) (cVec k) = 0 := by
    simp only [hForm, star_cVec, cMat_mulVec_cVec, cVec_dot_cVec, ← Matrix.mulVec_mulVec,
      hkΩYk, Complex.ofReal_zero]
  have hoff_and_eig : ∃ ℓ : Fin 4 → ℂ, ℓ ≠ 0 ∧ cMat P *ᵥ ℓ = μ • ℓ ∧
      cVec k ⬝ᵥ (cMat (Ω * Y) *ᵥ ℓ) = 0 := by
    rcases hroots_cases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · obtain ⟨c, hc_ne, rfl⟩ := hker_complex u hu_ne (by simpa using hu_eig)
      have h00 : (gramMat (c • cVec k) v) 0 0 = 0 := by
        change hForm (Ω * Y) (c • cVec k) (c • cVec k) = 0
        rw [hForm_smul_left, hForm_smul_right, hk0, mul_zero, mul_zero]
      have h01 := (hermitian_two_tendsto_offdiag_eq_zero _ _ (fun n => hgram_herm _ _)
        hHn_sd hgram_lim h00).1
      change hForm (Ω * Y) (c • cVec k) (star v) = 0 at h01
      rw [hForm_smul_left] at h01
      have h0 := (mul_eq_zero.mp h01).resolve_left hc_ne
      simp only [hForm, star_star] at h0
      exact ⟨v, hv_ne, hv_eig, h0⟩
    · obtain ⟨c, hc_ne, rfl⟩ := hker_complex v hv_ne (by simpa using hv_eig)
      let sw (A : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ := !![A 1 1, A 1 0; A 0 1, A 0 0]
      have hsw_herm (A : Matrix (Fin 2) (Fin 2) ℂ) (hA : A.IsHermitian) : (sw A).IsHermitian := by
        ext i j; fin_cases i <;> fin_cases j <;>
          [simpa [sw, Matrix.conjTranspose_apply] using congrFun (congrFun hA.eq 1) 1;
           simpa [sw, Matrix.conjTranspose_apply] using congrFun (congrFun hA.eq 1) 0;
           simpa [sw, Matrix.conjTranspose_apply] using congrFun (congrFun hA.eq 0) 1;
           simpa [sw, Matrix.conjTranspose_apply] using congrFun (congrFun hA.eq 0) 0]
      have hsw_eval (A : Matrix (Fin 2) (Fin 2) ℂ) (z : Fin 2 → ℂ) :
          z ⬝ᵥ (sw A *ᵥ star z) = ![z 1, z 0] ⬝ᵥ (A *ᵥ star ![z 1, z 0]) := by
        simp [sw, dotProduct, Matrix.mulVec, Fin.sum_univ_two]; ring
      have hsw_sd (n : ℕ) :
          (∀ z : Fin 2 → ℂ, 0 ≤ (z ⬝ᵥ (sw (gramMat (fs (σ n)) (gs (σ n))) *ᵥ star z)).re) ∨
          (∀ z : Fin 2 → ℂ, (z ⬝ᵥ (sw (gramMat (fs (σ n)) (gs (σ n))) *ᵥ star z)).re ≤ 0) :=
        (hHn_sd n).imp
          (fun h z => by rw [hsw_eval]; exact h ![z 1, z 0])
          (fun h z => by rw [hsw_eval]; exact h ![z 1, z 0])
      have hsw_lim : Tendsto (fun n => sw (gramMat (fs (σ n)) (gs (σ n)))) atTop
          (𝓝 (sw (gramMat u (c • cVec k)))) := by
        refine tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_
        fin_cases i <;> fin_cases j
        · exact tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hgram_lim 1) 1
        · exact tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hgram_lim 1) 0
        · exact tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hgram_lim 0) 1
        · exact tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hgram_lim 0) 0
      have h00 : (sw (gramMat u (c • cVec k))) 0 0 = 0 := by
        change hForm (Ω * Y) (star (c • cVec k)) (star (c • cVec k)) = 0
        rw [hForm_star (Ω * Y) hS_symm, hForm_smul_left, hForm_smul_right, hk0, mul_zero, mul_zero]
      have h01 := (hermitian_two_tendsto_offdiag_eq_zero _ _ (fun n => hsw_herm _ (hgram_herm _ _))
        hsw_sd hsw_lim h00).1
      change hForm (Ω * Y) (star (c • cVec k)) u = 0 at h01
      rw [star_smul, star_cVec, hForm_smul_left] at h01
      have h0 := (mul_eq_zero.mp h01).resolve_left (by simpa using hc_ne)
      have hst : star (hForm (Ω * Y) (cVec k) u) = cVec k ⬝ᵥ (cMat (Ω * Y) *ᵥ u) := by
        have h1 : star (cMat (Ω * Y) *ᵥ star u) = cMat (Ω * Y) *ᵥ u := by
          rw [← cMat_mulVec_star', star_star]
        rw [hForm, ← h1]
        simp [cVec, dotProduct, Fin.sum_univ_four]
      exact ⟨u, hu_ne, hu_eig, by rw [← hst, h0, star_zero]⟩
  obtain ⟨ℓ, hℓ_ne, hPℓ, hYℓ⟩ := hoff_and_eig
  have hvℓ : cVec (Y *ᵥ k) ⬝ᵥ (cMat Ω *ᵥ ℓ) = 0 := by
    calc cVec (Y *ᵥ k) ⬝ᵥ (cMat Ω *ᵥ ℓ) = (cMat Y *ᵥ cVec k) ⬝ᵥ (cMat Ω *ᵥ ℓ) := by rw [cMat_mulVec_cVec]
      _ = cVec k ⬝ᵥ (cMat (Yᵀ * Ω) *ᵥ ℓ) := by
        rw [← Matrix.vecMul_transpose, ← Matrix.dotProduct_mulVec, cMat_transpose',
          Matrix.mulVec_mulVec, ← cMat_mul']
      _ = 0 := by rw [← hΩY]; exact hYℓ
  have hvℓs : cVec (Y *ᵥ k) ⬝ᵥ (cMat Ω *ᵥ star ℓ) = 0 := by
    have hst : star (cVec (Y *ᵥ k) ⬝ᵥ (cMat Ω *ᵥ ℓ)) = cVec (Y *ᵥ k) ⬝ᵥ (cMat Ω *ᵥ star ℓ) := by
      rw [cMat_mulVec_star']; simp [cVec, dotProduct, Fin.sum_univ_four]
    rw [← hst, hvℓ, star_zero]
  exact no_common_eigenline_of_finite_singular P Y k hfin hk_ne ⟨0, by simpa using hPk⟩
    (mem_span_ker_of_symmetrizer_orthogonal P Ω k (Y *ᵥ k) μ ℓ hΩ hΩu hΩP hk_ne hPk hkΩk
      hμ_pos.ne' hℓ_ne hPℓ hkΩYk hvℓ hvℓs)

/-- **R63 Lemma 6.1 (Local Collision at a Rank-3 Double Zero)**: if `H = span(1, P, Y)` has
nonnegative determinant, finitely many real projective singular points all of rank 3,
`χ_P(t) = t² q(t)` (`q > 0`), negative cross determinants outside a finite set of slices
(R63 §§2.2–2.3), and nonpositive Pfaffian quadrics at every good simple `0R+2C` presentation,
then `False`. -/
public theorem nonpositive_pfaffians_impossible_at_rank3_double_zero (P Y : Mat)
    (hdet : ∀ x y z : ℝ, 0 ≤ (x • (1 : Mat) + y • P + z • Y).det)
    (hfin : HasFiniteRank3SingularLocus P Y)
    (hchar : HasDoubleZeroCharpoly P)
    (hcross_neg : ∃ B : Set ℝ, B.Finite ∧ ∀ s : ℝ, s ∉ B →
      ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
        cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
        0 < betaVal ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂) ∧
        0 < deltaVal ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂))
    (hQ : ∀ (s : ℝ) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
      s ≠ 0 → 0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
      cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
      (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      ∀ X' Y' Z' T' : ℝ,
        pfaffian (skewForm (quadricOmega X' Y' Z' T')
          ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)) ≤ 0) :
    False := by
  obtain ⟨δ₀, hδ₀_pos, hsimp⟩ := eventually_simple_along_perturbation P Y hfin hchar
  obtain ⟨B, hB_fin, hB_neg⟩ := hcross_neg
  obtain ⟨δ, hδ_pos, hδ_le, hδ_notB⟩ := shrink_avoiding_finite δ₀ hδ₀_pos hB_fin
  let s₀ : ℝ := δ / 2
  have hs₀_pos : 0 < s₀ := half_pos hδ_pos
  have hs₀_lt : |s₀| < δ := by rw [abs_of_pos hs₀_pos]; dsimp [s₀]; linarith
  obtain ⟨m₁, m₂, f₁, f₂, hm₁, hm₂, hne, hf₁n, hf₂n, he₁, he₂, _⟩ :=
    hsimp s₀ (abs_pos.mpr hs₀_pos.ne') (lt_of_lt_of_le hs₀_lt hδ_le)
  have hf₁ : f₁ ≠ 0 := fun h => by rw [h, norm_zero] at hf₁n; norm_num at hf₁n
  have hf₂ : f₂ ≠ 0 := fun h => by rw [h, norm_zero] at hf₂n; norm_num at hf₂n
  let R := realBasisOfEigenpairs f₁ f₂
  let M₀ := P + s₀ • Y
  let A₀ := R⁻¹ * Y * R
  obtain ⟨hRdet, hRMR⟩ := realBasisOfEigenpairs_spec M₀ m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  obtain ⟨hβ, hδ⟩ := hB_neg s₀ (hδ_notB s₀ (abs_pos.mpr hs₀_pos.ne') hs₀_lt) m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  have hc12 : (cross12 A₀).det ≠ 0 := by simp [betaVal] at hβ; linarith
  have hc21 : (cross21 A₀).det ≠ 0 := by simp [deltaVal] at hδ; linarith
  have hQ₀ := hQ s₀ m₁ m₂ f₁ f₂ hs₀_pos.ne' hm₁ hm₂ hne hf₁ hf₂ he₁ he₂ hc12 hc21
  obtain ⟨X₀, Y₀, Z₀, T₀, hXY, hZT, hskew0⟩ :=
    exists_common_symmetrizer_of_pfaffian_nonpos A₀ hβ hδ hQ₀
  let Ω₀ := quadricOmega X₀ Y₀ Z₀ T₀
  let Ω := R⁻¹.transpose * Ω₀ * R⁻¹
  have hΩ₀_symm : Ω₀.IsSymm := (quadricOmega_symmetrizes m₁.re m₁.im m₂.re m₂.im X₀ Y₀ Z₀ T₀).1
  have hΩ₀_M := (quadricOmega_symmetrizes m₁.re m₁.im m₂.re m₂.im X₀ Y₀ Z₀ T₀).2
  have hΩ₀_A : Ω₀ * A₀ = A₀.transpose * Ω₀ := sub_eq_zero.mp hskew0
  have hΩ_symm : Ω.IsSymm := by simp [Ω, Matrix.IsSymm, Matrix.transpose_mul, hΩ₀_symm.eq, Matrix.mul_assoc]
  have hRinv_det : R⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hRdet
  have hΩ_det : Ω.det ≠ 0 := by
    have hΩ₀_det : Ω₀.det ≠ 0 := by rw [quadricOmega_det]; exact (mul_pos hXY hZT).ne'
    dsimp [Ω]; rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero (mul_ne_zero hRinv_det hΩ₀_det) hRinv_det
  have hRRinv : R * R⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hRdet)
  have hRinvtRt : R⁻¹.transpose * R.transpose = 1 := by
    rw [← Matrix.transpose_mul, hRRinv, Matrix.transpose_one]
  have hpull (M : Mat) (hM : Ω₀ * (R⁻¹ * M * R) = (R⁻¹ * M * R).transpose * Ω₀) :
      Ω * M = M.transpose * Ω := by
    dsimp [Ω]
    calc
      R⁻¹.transpose * Ω₀ * R⁻¹ * M
          = R⁻¹.transpose * (Ω₀ * (R⁻¹ * M * R)) * R⁻¹ := by
        simp only [Matrix.mul_assoc, hRRinv, Matrix.mul_one]
      _ = (R⁻¹.transpose * R.transpose) * M.transpose * (R⁻¹.transpose * Ω₀ * R⁻¹) := by
        rw [hM]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
      _ = M.transpose * (R⁻¹.transpose * Ω₀ * R⁻¹) := by rw [hRinvtRt, Matrix.one_mul]
  have hΩY : Ω * Y = Y.transpose * Ω := hpull Y hΩ₀_A
  have hΩM₀ : Ω * M₀ = M₀.transpose * Ω := hpull M₀ (by rwa [hRMR])
  have hΩP : Ω * P = P.transpose * Ω := by
    have hP_eq : P = M₀ - s₀ • Y := by dsimp [M₀]; abel
    rw [hP_eq, Matrix.mul_sub, Matrix.mul_smul, Matrix.transpose_sub, Matrix.transpose_smul,
      Matrix.sub_mul, Matrix.smul_mul, hΩM₀, hΩY]
  have hgood_cross : ∃ B' : Set ℝ, B'.Finite ∧ ∀ s : ℝ, s ∉ B' →
      ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
        cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
        (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
        (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 :=
    ⟨B, hB_fin, fun s hs m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂ => by
      obtain ⟨hb, hd⟩ := hB_neg s hs m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
      simp [betaVal, deltaVal] at hb hd; exact ⟨by linarith, by linarith⟩⟩
  exact local_collision_of_common_symmetrizer P Y Ω hΩ_symm (isUnit_iff_ne_zero.mpr hΩ_det)
    hΩP hΩY hdet hfin hchar hgood_cross hQ

/-! ### Part 5: Ordinary rank-3 double point normalization (R63 §6.2) -/

/-- **R63 §6.2 (part 1)**: if `P` is a singular point and `X` is an invertible direction
with `det(P + t X) ≥ 0`, no other real zero on the line `[P, X]`, and positive quadratic
leading term at `t = 0`, then `det X > 0` and `X⁻¹ * P` has characteristic polynomial
`t² q(t)` with `q` a strictly positive monic real quadratic. -/
public theorem left_normalize_double_zero_charpoly (P X : Mat)
    (hX : X.det ≠ 0) (hP : P.det = 0)
    (hnonneg : ∀ t : ℝ, 0 ≤ (P + t • X).det)
    (hno_other : ∀ t : ℝ, t ≠ 0 → (P + t • X).det ≠ 0)
    (hquad : 0 < deriv (deriv (fun t : ℝ => (P + t • X).det)) 0) :
    0 < X.det ∧ HasDoubleZeroCharpoly (X⁻¹ * P) := by
  let P' : Mat := X⁻¹ * P
  have hXXinv : X * X⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hX)
  have hXinvX : X⁻¹ * X = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hX)
  have hrel (t : ℝ) : (P + t • X).det = X.det * P'.charpoly.eval (-t) := by
    rw [charpoly_real_eval_eq_det']
    have h1 : (-t) • (1 : Mat) - P' = (-1 : ℝ) • (X⁻¹ * (P + t • X)) := by
      dsimp [P']; rw [Matrix.mul_add, Matrix.mul_smul, hXinvX]; ext i j; simp; ring
    rw [h1, Matrix.det_smul, show Fintype.card (Fin 4) = 4 from rfl]
    calc (P + t • X).det = (X * (X⁻¹ * (P + t • X))).det := by rw [← Matrix.mul_assoc, hXXinv, Matrix.one_mul]
      _ = X.det * ((-1 : ℝ) ^ 4 * (X⁻¹ * (P + t • X)).det) := by rw [Matrix.det_mul]; ring
  have hdeg : P'.charpoly.natDegree = 4 := by simp
  have hlc : P'.charpoly.coeff 4 = 1 := by
    have hm := (Matrix.charpoly_monic P').coeff_natDegree; rwa [hdeg] at hm
  let c0 := P'.charpoly.coeff 0; let c1 := P'.charpoly.coeff 1
  let c2 := P'.charpoly.coeff 2; let c3 := P'.charpoly.coeff 3
  have hexp (t : ℝ) : P'.charpoly.eval t = c0 + c1 * t + c2 * t ^ 2 + c3 * t ^ 3 + t ^ 4 := by
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ, c0, c1, c2, c3, hlc]
  have hXpos : 0 < X.det := by
    by_contra hle
    have hXneg : X.det < 0 := lt_of_le_of_ne (not_lt.mp hle) hX
    let t : ℝ := 1 + |c0| + |c1| + |c2| + |c3|
    have ht1 : 1 ≤ t := by dsimp [t]; linarith [abs_nonneg c0, abs_nonneg c1, abs_nonneg c2, abs_nonneg c3]
    have ht0 : 0 ≤ t := by linarith
    have ht2 : t ≤ t ^ 2 := by rw [pow_two]; exact le_mul_of_one_le_right ht0 ht1
    have ht3 : t ^ 2 ≤ t ^ 3 := by rw [show t ^ 3 = t ^ 2 * t by ring]; exact le_mul_of_one_le_right (sq_nonneg t) ht1
    have ht03 : 1 ≤ t ^ 3 := by linarith
    have ht3_pos : 0 < t ^ 3 := by linarith
    have hval_pos : 0 < P'.charpoly.eval (-t) := by
      rw [hexp (-t)]
      have h0 : |c0| ≤ |c0| * t ^ 3 := le_mul_of_one_le_right (abs_nonneg _) ht03
      have h1 : |c1| * t ≤ |c1| * t ^ 3 := mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)
      have h2 : |c2| * t ^ 2 ≤ |c2| * t ^ 3 := mul_le_mul_of_nonneg_left ht3 (abs_nonneg _)
      have hsum : (|c0| + |c1| + |c2| + |c3|) * t ^ 3 < t ^ 4 := by
        rw [show t ^ 4 = t * t ^ 3 by ring]
        exact mul_lt_mul_of_pos_right (by dsimp [t]; linarith) ht3_pos
      have hb0 := neg_abs_le c0
      have hb1 : -(|c1| * t) ≤ c1 * (-t) := by
        rw [show c1 * (-t) = -(c1 * t) by ring]
        linarith [mul_le_mul_of_nonneg_right (le_abs_self c1) ht0]
      have hb2 : -(|c2| * t ^ 2) ≤ c2 * (-t) ^ 2 := by
        rw [neg_sq]; linarith [mul_le_mul_of_nonneg_right (neg_abs_le c2) (sq_nonneg t)]
      have hb3 : -(|c3| * t ^ 3) ≤ c3 * (-t) ^ 3 := by
        rw [show c3 * (-t) ^ 3 = -(c3 * t ^ 3) by ring]
        linarith [mul_le_mul_of_nonneg_right (le_abs_self c3) ht3_pos.le]
      have hpow4 : (-t) ^ 4 = t ^ 4 := by ring
      linarith
    have h0 := hnonneg t; rw [hrel t] at h0
    linarith [mul_neg_of_neg_of_pos hXneg hval_pos]
  have hc0 : c0 = 0 := by
    have h0 := hrel 0; rw [zero_smul, add_zero, hP, neg_zero, hexp 0] at h0
    simp only [mul_zero, add_zero, zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true] at h0
    exact (mul_eq_zero.mp h0.symm).resolve_left hXpos.ne'
  have hd1 (t : ℝ) : HasDerivAt (fun u : ℝ => (P + u • X).det)
      (X.det * (-c1 + 2 * c2 * t - 3 * c3 * t ^ 2 + 4 * t ^ 3)) t := by
    have heq : (fun u : ℝ => (P + u • X).det) =
        fun u => X.det * (c0 - c1 * u + c2 * u ^ 2 - c3 * u ^ 3 + u ^ 4) :=
      funext fun u => by rw [hrel u, hexp (-u)]; ring
    rw [heq]
    have h0 : HasDerivAt (fun u : ℝ => c0 - c1 * u + c2 * u ^ 2 - c3 * u ^ 3 + u ^ 4)
        (-c1 + 2 * c2 * t - 3 * c3 * t ^ 2 + 4 * t ^ 3) t := by
      have ha := (hasDerivAt_id t).const_mul c1
      have hb := (hasDerivAt_pow 2 t).const_mul c2
      have hc := (hasDerivAt_pow 3 t).const_mul c3
      have hd := hasDerivAt_pow 4 t
      convert ((((hasDerivAt_const t c0).sub ha).add hb).sub hc).add hd using 1
      · ext u; simp
      · norm_num; ring
    exact h0.const_mul X.det
  have hc1 : c1 = 0 := by
    have hmin : IsLocalMin (fun t : ℝ => (P + t • X).det) 0 :=
      Eventually.of_forall fun t => by simpa [hP] using hnonneg t
    have h0 := hmin.hasDerivAt_eq_zero (hd1 0)
    simp at h0; exact h0.resolve_left hXpos.ne'
  have hd2 : HasDerivAt (deriv (fun u : ℝ => (P + u • X).det)) (2 * X.det * c2) 0 := by
    rw [show deriv (fun u : ℝ => (P + u • X).det) =
      fun t => X.det * (-c1 + 2 * c2 * t - 3 * c3 * t ^ 2 + 4 * t ^ 3) from funext fun t => (hd1 t).deriv]
    have h0 := ((((hasDerivAt_const (0 : ℝ) (-c1)).add
      ((hasDerivAt_id (0 : ℝ)).const_mul (2 * c2))).sub
      ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (3 * c3))).add
      ((hasDerivAt_pow 3 (0 : ℝ)).const_mul 4)).const_mul X.det
    convert h0 using 1
    · ext u; simp
    · norm_num; ring
  have hc2 : 0 < c2 := by rw [hd2.deriv] at hquad; nlinarith
  let q : Polynomial ℝ := Polynomial.X ^ 2 + Polynomial.C c3 * Polynomial.X + Polynomial.C c2
  have hq_deg : q.natDegree = 2 := by dsimp [q]; compute_degree!
  have hq_mon : q.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq_deg]; simp [q, Polynomial.coeff_X_pow]
  have hP'_eq : P'.charpoly = Polynomial.X ^ 2 * q := by
    apply Polynomial.funext; intro t; rw [hexp t, hc0, hc1]; simp [q]; ring
  have hq_pos : ∀ t : ℝ, 0 < q.eval t := fun t => by
    by_cases ht : t = 0
    · subst ht; simpa [q] using hc2
    · have hpos : 0 < (P + (-t) • X).det := lt_of_le_of_ne (hnonneg (-t)) (hno_other (-t) (neg_ne_zero.mpr ht)).symm
      rw [hrel (-t), neg_neg, hP'_eq, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X] at hpos
      have ht2 : 0 < X.det * t ^ 2 := mul_pos hXpos (sq_pos_of_ne_zero ht)
      nlinarith
  exact ⟨hXpos, ⟨q, hq_deg, hq_mon, hq_pos, hP'_eq⟩⟩

/-- **R63 §6.2 (part 2)**: left-normalizing `H = span(X, P, Y)` by `X⁻¹` (with `det X > 0`)
preserves determinant nonnegativity and finite rank-3 singular locus. -/
public theorem left_normalize_preserves_nonneg_and_finite_rank3 (P X Y : Mat)
    (hXpos : 0 < X.det)
    (hdet : ∀ x y z : ℝ, 0 ≤ (x • X + y • P + z • Y).det)
    (hfin : ∃ S : Finset (Fin 3 → ℝ), ∀ c : Fin 3 → ℝ, c ≠ 0 →
      (c 0 • X + c 1 • P + c 2 • Y).det = 0 → ∃ p ∈ S, ∃ t : ℝ, c = t • p)
    (hrank3 : ∀ c : Fin 3 → ℝ, c ≠ 0 →
      (c 0 • X + c 1 • P + c 2 • Y).det = 0 → (c 0 • X + c 1 • P + c 2 • Y).rank = 3) :
    (∀ x y z : ℝ, 0 ≤ (x • (1 : Mat) + y • (X⁻¹ * P) + z • (X⁻¹ * Y)).det) ∧
    HasFiniteRank3SingularLocus (X⁻¹ * P) (X⁻¹ * Y) := by
  have hXinvX : X⁻¹ * X = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hXpos.ne')
  have hXXinv : X * X⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hXpos.ne')
  have hXinv_pos : 0 < X⁻¹.det := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_pos.mpr hXpos
  have hfact (x y z : ℝ) :
      x • (1 : Mat) + y • (X⁻¹ * P) + z • (X⁻¹ * Y) = X⁻¹ * (x • X + y • P + z • Y) := by
    rw [Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul, hXinvX]
  refine ⟨fun x y z => by rw [hfact, Matrix.det_mul]; exact mul_nonneg hXinv_pos.le (hdet x y z), ?_, ?_⟩
  · obtain ⟨S, hS⟩ := hfin
    refine ⟨S, fun c hc hd => ?_⟩
    rw [hfact, Matrix.det_mul] at hd
    exact hS c hc ((mul_eq_zero.mp hd).resolve_left hXinv_pos.ne')
  · intro c hc hd
    rw [hfact, Matrix.det_mul] at hd
    have hd' := (mul_eq_zero.mp hd).resolve_left hXinv_pos.ne'
    rw [hfact]
    let e : Vec ≃ₗ[ℝ] Vec :=
      LinearEquiv.ofLinearMap X⁻¹.mulVecLin X.mulVecLin
        (LinearMap.ext fun v => by simp [Matrix.mulVec_mulVec, hXinvX])
        (LinearMap.ext fun v => by simp [Matrix.mulVec_mulVec, hXXinv])
    have hmul : (X⁻¹ * (c 0 • X + c 1 • P + c 2 • Y)).rank = (c 0 • X + c 1 • P + c 2 • Y).rank := by
      rw [Matrix.rank, Matrix.rank, Matrix.mulVecLin_mul, LinearMap.range_comp]
      exact e.finrank_map_eq _
    rw [hmul]; exact hrank3 c hc hd'

end Maxrank444.Real.Div443
