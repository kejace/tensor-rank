module

public import Maxrank444.Real.QuadraticIdentityERRank8
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import all Maxrank444.Real.QuadraticIdentityERRank8
import Maxrank444.Real.DivisionFourSpaceRank8Theorem
import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.Basis.SMul
import Mathlib.Tactic

/-!
# Completion of the real scalar-square rank bound

The normalized orthogonal-basis theorem records the three-dimensional
Gram–Schmidt reduction. For the rank bound, the sealed split-pencil theorem
handles all three signatures containing a negative direction at once: that
direction has positive scalar square and hence a real diagonalization.
If there is no positive scalar square, a null direction is radical; in the
absence of null directions the conjugate-product identity proves division.
-/

open scoped BigOperators
open Matrix

noncomputable section
namespace Maxrank444.Real

/-- A nondegenerate real symmetric form in three coordinates has a basis
whose Gram matrix is diagonal with entries in `{1, -1}`. -/
public theorem exists_normalized_orthogonal_basis_fin3
    (B : LinearMap.BilinForm ℝ (Fin 3 → ℝ)) (hsym : B.IsSymm)
    (hnd : ∀ x ≠ 0, ∃ y, B x y ≠ 0) :
    ∃ b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ),
      (∀ i j, i ≠ j → B (b i) (b j) = 0) ∧
      ∀ i, B (b i) (b i) = 1 ∨ B (b i) (b i) = -1 := by
  classical
  obtain ⟨b₀, hb₀⟩ := LinearMap.BilinForm.exists_orthogonal_basis hsym
  let e := b₀.indexEquiv (Pi.basisFun ℝ (Fin 3))
  let b := b₀.reindex e
  have hb : B.IsOrthoᵢ b := by
    intro i j hij
    simpa only [Function.onFun, b, Module.Basis.reindex_apply] using
      hb₀ (e.symm.injective.ne hij)
  have hsep : B.SeparatingLeft := by
    intro x hx
    by_contra hn
    obtain ⟨y, hy⟩ := hnd x hn
    exact hy (hx y)
  have hn (i) : B (b i) (b i) ≠ 0 :=
    hb.not_isOrtho_basis_self_of_separatingLeft hsep i
  let s : Fin 3 → ℝ := fun i => (Real.sqrt |B (b i) (b i)|)⁻¹
  have hs (i) : IsUnit (s i) :=
    isUnit_iff_ne_zero.mpr (inv_ne_zero (Real.sqrt_pos.mpr (abs_pos.mpr (hn i))).ne')
  refine ⟨b.isUnitSMul hs, ?_, ?_⟩
  · intro i j hij
    simp [Module.Basis.isUnitSMul_apply, map_smul, LinearMap.smul_apply, hb hij]
  · intro i
    have hnorm : s i * s i * |B (b i) (b i)| = 1 := by
      calc
        _ = (Real.sqrt |B (b i) (b i)| ^ 2)⁻¹ * |B (b i) (b i)| := by dsimp [s]; ring
        _ = 1 := by rw [Real.sq_sqrt (abs_nonneg _), inv_mul_cancel₀ (abs_ne_zero.mpr (hn i))]
    simp only [Module.Basis.isUnitSMul_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
    rcases le_total 0 (B (b i) (b i)) with hp | hp
    · left
      rw [abs_of_nonneg hp] at hnorm
      nlinarith
    · right
      rw [abs_of_nonpos hp] at hnorm
      nlinarith

private theorem positive_square_diagonalization
    (A : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ) (hr : r ≠ 0)
    (hA : A * A = (r * r) • 1) :
    ∃ S : Matrix (Fin 4) (Fin 4) ℝ, ∃ d : Fin 4 → ℝ,
      IsUnit S.det ∧ A = S * diagonal d * S⁻¹ := by
  classical
  let f := A.mulVecLin
  let P := Module.End.eigenspace f r
  let Q := Module.End.eigenspace f (-r)
  have hf (v : Fin 4 → ℝ) : f (f v) = (r * r) • v := by
    change A *ᵥ (A *ᵥ v) = _
    rw [Matrix.mulVec_mulVec, hA, Matrix.smul_mulVec, Matrix.one_mulVec]
  have hs : IsCompl P Q := by
    constructor
    · rw [Submodule.disjoint_def]
      intro v hp hq
      have hp' : f v = r • v := Module.End.mem_eigenspace_iff.mp hp
      have hq' : f v = (-r) • v := Module.End.mem_eigenspace_iff.mp hq
      have hz : (2 * r) • v = 0 := by
        calc
          _ = r • v - (-r) • v := by module
          _ = f v - f v := by rw [← hp', ← hq']
          _ = 0 := sub_self _
      exact (smul_eq_zero.mp hz).resolve_left (mul_ne_zero (by norm_num) hr)
    · rw [codisjoint_iff, Submodule.eq_top_iff']
      intro v
      rw [Submodule.mem_sup]
      refine ⟨(2 * r)⁻¹ • (r • v + f v), ?_,
        (2 * r)⁻¹ • (r • v - f v), ?_, ?_⟩
      · apply Module.End.mem_eigenspace_iff.mpr
        simp only [map_smul, map_add, hf]
        module
      · apply Module.End.mem_eigenspace_iff.mpr
        simp only [map_smul, map_sub, hf]
        module
      · have hi : (2 * r)⁻¹ * (2 * r) = 1 := inv_mul_cancel₀ (mul_ne_zero (by norm_num) hr)
        calc
          _ = ((2 * r)⁻¹ * (2 * r)) • v := by module
          _ = v := by rw [hi, one_smul]
  let bp := Module.finBasis ℝ P
  let bq := Module.finBasis ℝ Q
  let b' := (bp.prod bq).map (P.prodEquivOfIsCompl Q hs)
  let e := b'.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let b := b'.reindex e
  let d : Fin 4 → ℝ := fun i => Sum.elim (fun _ => r) (fun _ => -r) (e.symm i)
  have he (i) : f (b' i) = Sum.elim (fun _ => r) (fun _ => -r) i • b' i := by
    rcases i with i | i
    · simpa [b', Module.Basis.prod_apply, Submodule.coe_prodEquivOfIsCompl'] using
        (Module.End.mem_eigenspace_iff.mp (bp i).property)
    · simpa [b', Module.Basis.prod_apply, Submodule.coe_prodEquivOfIsCompl'] using
        (Module.End.mem_eigenspace_iff.mp (bq i).property)
  have hb (i) : A *ᵥ b i = d i • b i := by
    simpa only [b, Module.Basis.reindex_apply, f, Matrix.mulVecLin_apply] using he (e.symm i)
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  have hS : IsUnit S.det := by
    apply isUnit_iff_ne_zero.mpr
    intro hz
    have hh := congrArg Matrix.det (b₀.toMatrix_mul_toMatrix_flip b)
    rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at hh
    exact zero_ne_one hh
  have hAS : A * S = S * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hSij (i j : Fin 4) : S i j = b j i := by
      simp [S, Module.Basis.toMatrix_apply, b₀]
    simp only [Matrix.mul_apply, hSij]
    have hi := congrFun (hb j) i
    change (∑ k, A i k * b j k) = d j * b j i at hi
    exact hi.trans (mul_comm _ _)
  refine ⟨S, d, hS, ?_⟩
  calc
    A = A * (S * S⁻¹) := by rw [Matrix.mul_nonsing_inv S hS, mul_one]
    _ = S * diagonal d * S⁻¹ := by rw [← mul_assoc, hAS]

private theorem positive_square_rank_eight
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (htr : ∀ i, (E i).trace = 0) (x : Fin 3 → ℝ) (c : ℝ) (hc : 0 < c)
    (hs : quadraticIdentityCombination E x * quadraticIdentityCombination E x = c • 1) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 := by
  classical
  let A := quadraticIdentityCombination E x
  have htrA : A.trace = 0 := by
    simp [A, quadraticIdentityCombination, Matrix.trace_sum, Matrix.trace_smul, htr]
  have hA : A ≠ 0 := by
    intro hz
    have hh := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 0 0) hs
    change (A * A) 0 0 = _ at hh
    simp [hz] at hh
    linarith
  have hli : LinearIndependent ℝ (![1, A] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    apply linearIndependent_fin2.mpr
    refine ⟨hA, ?_⟩
    intro a ha
    have ht := congrArg Matrix.trace ha
    simp [Matrix.trace_smul, htrA] at ht
  obtain ⟨S, d, hS, hdiag⟩ := positive_square_diagonalization A (Real.sqrt c)
    (Real.sqrt_pos.mpr hc).ne' (by simpa [Real.mul_self_sqrt hc.le] using hs)
  apply real_four_plus_four_rank_le_eight _ 1 A
  · exact Submodule.subset_span ⟨0, rfl⟩
  · change (∑ i, x i • E i) ∈ _
    apply Submodule.sum_mem
    intro i _
    apply Submodule.smul_mem
    apply Submodule.subset_span
    refine ⟨i.succ, ?_⟩
    fin_cases i <;> rfl
  · exact hli
  · simp
  · exact ⟨S, d, hS, by simpa using hdiag⟩

private theorem combination_smul_add
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) (x y : Fin 3 → ℝ) :
    quadraticIdentityCombination E (t • x + y) =
      t • quadraticIdentityCombination E x + quadraticIdentityCombination E y := by
  simp [quadraticIdentityCombination, Pi.add_apply, Pi.smul_apply,
    add_smul, smul_smul, Finset.sum_add_distrib, Finset.smul_sum]

private theorem nonpositive_square_zero_radical
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hsq : ∀ x, ∃ c : ℝ, quadraticIdentityCombination E x *
      quadraticIdentityCombination E x = c • 1)
    (hn : ∀ x (c : ℝ), quadraticIdentityCombination E x *
      quadraticIdentityCombination E x = c • 1 → c ≤ 0)
    (x : Fin 3 → ℝ)
    (hx : quadraticIdentityCombination E x * quadraticIdentityCombination E x = 0) :
    ∀ y, quadraticIdentityCombination E x * quadraticIdentityCombination E y +
      quadraticIdentityCombination E y * quadraticIdentityCombination E x = 0 := by
  intro y
  obtain ⟨a, ha⟩ := quadraticIdentity_anticommutator E hsq x y
  obtain ⟨b, hb⟩ := hsq y
  have ht (t : ℝ) : quadraticIdentityCombination E (t • x + y) *
      quadraticIdentityCombination E (t • x + y) = (t * a + b) • 1 := by
    rw [combination_smul_add]
    calc
      _ = (t * t) • (quadraticIdentityCombination E x * quadraticIdentityCombination E x) +
          t • (quadraticIdentityCombination E x * quadraticIdentityCombination E y +
            quadraticIdentityCombination E y * quadraticIdentityCombination E x) +
          quadraticIdentityCombination E y * quadraticIdentityCombination E y := by
        simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul,
          Matrix.mul_smul]
        module
      _ = _ := by rw [hx, ha, hb]; module
  have ha0 : a = 0 := by
    by_contra h
    have hh := hn _ _ (ht ((1 - b) / a))
    have he : (1 - b) / a * a + b = 1 := by field_simp; ring
    rw [he] at hh
    norm_num at hh
  simpa [ha0] using ha

/-- Every traceless three-generator scalar-square family has real rank at most eight.
Positive scalar squares use the sealed split-pencil bound, including repeated roots;
otherwise a null direction is radical, or every nonzero direction is division. -/
public theorem quadraticIdentity_er_hasRankLe_eight
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (htr : ∀ i, (E i).trace = 0)
    (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ,
      (∑ i, x i • E i) * (∑ i, x i • E i) = c • (1 : Matrix (Fin 4) (Fin 4) ℝ)) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 := by
  classical
  by_cases hp : ∃ (x : Fin 3 → ℝ) (c : ℝ), 0 < c ∧ quadraticIdentityCombination E x *
      quadraticIdentityCombination E x = c • 1
  · obtain ⟨x, c, hc, hs⟩ := hp
    exact positive_square_rank_eight E htr x c hc hs
  have hn : ∀ x (c : ℝ), quadraticIdentityCombination E x *
      quadraticIdentityCombination E x = c • 1 → c ≤ 0 := by
    intro x c hs
    exact le_of_not_gt (fun hc => hp ⟨x, c, hc, hs⟩)
  by_cases hz : ∃ x : Fin 3 → ℝ, x ≠ 0 ∧
      quadraticIdentityCombination E x * quadraticIdentityCombination E x = 0
  · obtain ⟨x, hx, hs⟩ := hz
    apply quadraticIdentity_degenerate_hasRankLe_eight E hsq x hx
    intro y
    rw [nonpositive_square_zero_radical E hsq hn x hs y, Matrix.trace_zero]
  apply Div443.real_division_fourSpace_hasRankLe_eight
  intro v hv
  let x : Fin 3 → ℝ := ![v 1, v 2, v 3]
  let A := quadraticIdentityCombination E x
  obtain ⟨c, hc⟩ := hsq x
  have hc' : A * A = c • 1 := hc
  have hcn : c ≤ 0 := hn x c hc
  have hcoef : v 0 * v 0 - c ≠ 0 := by
    intro he
    have hc0 : c = 0 := by nlinarith [sq_nonneg (v 0)]
    have hr0 : v 0 = 0 := by nlinarith
    have hx0 : x = 0 := by
      by_contra h
      exact hz ⟨x, h, by simpa [hc0] using hc'⟩
    apply hv
    ext i
    fin_cases i
    · exact hr0
    · exact congrFun hx0 0
    · exact congrFun hx0 1
    · exact congrFun hx0 2
  have hcomb : (∑ k : Fin 4, v k • ![1, E 0, E 1, E 2] k) = v 0 • 1 + A := by
    simp [A, x, quadraticIdentityCombination, Fin.sum_univ_four, Fin.sum_univ_three,
      add_assoc]
  rw [hcomb]
  have hprod : (v 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + A) * (v 0 • 1 - A) =
      (v 0 * v 0 - c) • 1 := by
    calc
      _ = (v 0 * v 0) • 1 - A * A := by
        simp only [Matrix.add_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul,
          Matrix.one_mul, Matrix.mul_one]
        module
      _ = _ := by rw [hc']; module
  intro hd
  have hh := congrArg Matrix.det hprod
  rw [Matrix.det_mul, hd, zero_mul, Matrix.det_smul, Matrix.det_one, mul_one] at hh
  exact (pow_ne_zero _ hcoef) hh.symm


end Maxrank444.Real
