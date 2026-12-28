module

public import Maxrank444.Real.NonDiv443AndQuat7
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.Tactic

/-!
# Nondivision reductions over the reals

The rank-one escape argument below applies to a summand of a rank-two slice,
without requiring that the slice itself be a projection after normalizing an
invertible complementary slice.

Status: the rank-at-most-two contraction branch is proved in full. The
minimum-rank-three perturbation theorem and the requested unconditional
`nondivision_443_hasRankLe_seven` are not established in this module.
-/

@[expose] public section
namespace Maxrank444.Real
open Matrix

private theorem square_zero_center_unique
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ ν : ℝ) (x : Fin 4 → ℝ)
    (hx : x ≠ 0) (hμ : (C - μ • 1) * (C - μ • 1) = 0)
    (hν : (C - ν • 1) *ᵥ x = 0) : ν = μ := by
  have he : (C - μ • 1) *ᵥ x = (ν - μ) • x := by
    simp only [sub_mulVec, smul_mulVec, one_mulVec, sub_eq_zero] at hν
    simp [sub_mulVec, smul_mulVec, hν, sub_smul]
  have hz : (ν - μ) ^ 2 • x = 0 := by
    calc
      (ν - μ) ^ 2 • x = (C - μ • 1) *ᵥ ((C - μ • 1) *ᵥ x) := by
        rw [he, mulVec_smul, he, smul_smul, pow_two]
      _ = 0 := by rw [mulVec_mulVec, hμ, zero_mulVec]
  exact sub_eq_zero.mp
    ((pow_eq_zero_iff (by decide : 2 ≠ 0)).mp
      ((smul_eq_zero.mp hz).resolve_right hx))

/-- A two-summand slice can absorb a rank-one correction of its complementary
pencil without increasing the total budget of seven terms. -/
public theorem real_443_seven_of_rankTwo_summand_escape
    (C : Matrix (Fin 4) (Fin 4) ℝ) (u v x y : Fin 4 → ℝ) (t : ℝ)
    (ht : ¬ IsExceptionalMatrix (C + t • vecMulVec u v)) :
    HasRankLe (![1, C, vecMulVec u v + vecMulVec x y] : Tensor3 ℝ 4 4 3) 7 := by
  have hp := real_regular_pencil_rank_le_five _ ht
  have hbase := hasRankLe_slice_map (!![1, 0; 0, 1; 0, 0] :
    Matrix (Fin 3) (Fin 2) ℝ) hp
  have h₁ := hasRankLe_rankOne u v (![0, -t, 1] : Fin 3 → ℝ)
  have h₂ := hasRankLe_rankOne x y (![0, 0, 1] : Fin 3 → ℝ)
  convert hasRankLe_add (hasRankLe_add hbase h₁) h₂ using 1
  ext k i j
  fin_cases k <;> simp [Fin.sum_univ_two, rankOne, vecMulVec]; ring

/-- Every nonzero rank-one direction escapes the irreducible quadratic
exception. No claim about a real diagonalization of `C` is needed. -/
public theorem irreducible_quadratic_rankOne_escape
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ lam : ℝ)
    (hC : (C - μ • 1) * (C - μ • 1) = lam • 1) (hlam : lam < 0)
    (u v : Fin 4 → ℝ) (hu : u ≠ 0) (hv : v ≠ 0) :
    ∃ t : ℝ, ¬ IsExceptionalMatrix (C + t • vecMulVec u v) := by
  by_contra! hall
  obtain ⟨ν, hν, _, hker⟩ := exceptional_rankOne_perturbation_eigen C u v hu hv
    ⟨μ, lam, hC, Or.inl hlam⟩ hall
  have he : (C - μ • 1) *ᵥ u = (ν - μ) • u := by
    simp only [sub_mulVec, smul_mulVec, one_mulVec, sub_eq_zero] at hker
    simp [sub_mulVec, smul_mulVec, hker, sub_smul]
  have hs : lam • u = ((ν - μ) * (ν - μ)) • u := by
    calc
      lam • u = ((C - μ • 1) * (C - μ • 1)) *ᵥ u := by
        rw [hC, smul_mulVec, one_mulVec]
      _ = ((ν - μ) * (ν - μ)) • u := by
        rw [← mulVec_mulVec, he, mulVec_smul, he, smul_smul]
  have := smul_left_injective ℝ hu hs
  nlinarith [sq_nonneg (ν - μ)]

/-- A square-zero exceptional pencil escapes in any rank-one direction whose
image is outside its kernel. -/
public theorem square_zero_rankOne_escape
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ : ℝ)
    (hC : (C - μ • 1) * (C - μ • 1) = 0)
    (u v : Fin 4 → ℝ) (hu : (C - μ • 1) *ᵥ u ≠ 0) (hv : v ≠ 0) :
    ∃ t : ℝ, ¬ IsExceptionalMatrix (C + t • vecMulVec u v) := by
  by_cases hex : IsExceptionalMatrix C
  · by_contra! hall
    have hune : u ≠ 0 := by intro hz; apply hu; simp [hz]
    obtain ⟨ν, _, _, hν⟩ := exceptional_rankOne_perturbation_eigen C u v hune hv hex hall
    have he := square_zero_center_unique C μ ν u hune hC hν
    exact hu (by simpa only [he] using hν)
  · exact ⟨0, by simpa using hex⟩

/-- A negative centered square in the complementary pencil settles the
rank-two case, including decompositions with a zero first summand. -/
public theorem real_443_seven_of_rankTwo_and_irreducible_pencil
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ lam : ℝ)
    (hC : (C - μ • 1) * (C - μ • 1) = lam • 1) (hlam : lam < 0)
    (u v x y : Fin 4 → ℝ) :
    HasRankLe (![1, C, vecMulVec u v + vecMulVec x y] : Tensor3 ℝ 4 4 3) 7 := by
  by_cases hu : u = 0
  · have hr := hasRankLe_add
      (hasRankLe_slice_map (!![1, 0; 0, 1; 0, 0] : Matrix (Fin 3) (Fin 2) ℝ)
        (real_identity_pencil_rank_le_six C))
      (hasRankLe_rankOne x y (![0, 0, 1] : Fin 3 → ℝ))
    convert hr using 1
    ext k i j
    fin_cases k <;> simp [hu, Fin.sum_univ_two, rankOne, vecMulVec]
  by_cases hv : v = 0
  · have hr := hasRankLe_add
      (hasRankLe_slice_map (!![1, 0; 0, 1; 0, 0] : Matrix (Fin 3) (Fin 2) ℝ)
        (real_identity_pencil_rank_le_six C))
      (hasRankLe_rankOne x y (![0, 0, 1] : Fin 3 → ℝ))
    convert hr using 1
    ext k i j
    fin_cases k <;> simp [hv, Fin.sum_univ_two, rankOne, vecMulVec]
  obtain ⟨t, ht⟩ := irreducible_quadratic_rankOne_escape C μ lam hC hlam u v hu hv
  exact real_443_seven_of_rankTwo_summand_escape C u v x y t ht

/-- Matrix rank at most two supplies two outer products, with zero terms
allowed. -/
public theorem exists_two_outerProducts_of_rank_le_two
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.rank ≤ 2) :
    ∃ u v x y : Fin 4 → ℝ, A = vecMulVec u v + vecMulVec x y := by
  obtain ⟨a, b, c, hc⟩ := hasRankLe_mono
    (hasRankLe_matrix_smul A (![1] : Fin 1 → ℝ)) hA
  refine ⟨fun i => a 0 i * c 0 0, b 0, fun i => a 1 i * c 1 0, b 1, ?_⟩
  ext i j
  have he := hc 0 i j
  simp only [Fin.sum_univ_two] at he
  change (1 : ℝ) * A i j = _ at he
  simp only [one_mul] at he
  change A i j = _
  rw [he]
  simp only [Matrix.add_apply, vecMulVec_apply]
  ring

/-- The irreducible exceptional pencil together with any rank-at-most-two
third slice costs seven terms. -/
public theorem real_443_seven_of_lowRank_and_irreducible_pencil
    (A C : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.rank ≤ 2) (μ lam : ℝ)
    (hC : (C - μ • 1) * (C - μ • 1) = lam • 1) (hlam : lam < 0) :
    HasRankLe (![1, C, A] : Tensor3 ℝ 4 4 3) 7 := by
  obtain ⟨u, v, x, y, rfl⟩ := exists_two_outerProducts_of_rank_le_two A hA
  exact real_443_seven_of_rankTwo_and_irreducible_pencil C μ lam hC hlam u v x y

/-- Transpose preserves precisely the two exceptional quadratic types. -/
public theorem isExceptionalMatrix_transpose_iff
    (C : Matrix (Fin 4) (Fin 4) ℝ) : IsExceptionalMatrix Cᵀ ↔ IsExceptionalMatrix C := by
  suffices ∀ C : Matrix (Fin 4) (Fin 4) ℝ,
      IsExceptionalMatrix C → IsExceptionalMatrix Cᵀ by
    exact ⟨fun h => by simpa using this Cᵀ h, this C⟩
  rintro C ⟨μ, lam, hs, ht⟩
  refine ⟨μ, lam, ?_, ?_⟩
  · simpa only [transpose_mul, transpose_sub, transpose_smul, transpose_one] using
      congrArg Matrix.transpose hs
  · rcases ht with h | ⟨h, hn⟩
    · exact Or.inl h
    · refine Or.inr ⟨h, ?_⟩
      rintro ⟨u, v, huv⟩
      refine hn ⟨v, u, ?_⟩
      have he := congrArg Matrix.transpose huv
      change (Cᵀ - μ • 1)ᵀ = (vecMulVec u v)ᵀ at he
      simpa [transpose_sub, transpose_smul, vecMulVec, mul_comm] using he

private theorem stuck_rankOne_left_zero
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ : ℝ)
    (hs : (C - μ • 1) * (C - μ • 1) = 0)
    (u v : Fin 4 → ℝ)
    (hall : ∀ t : ℝ, IsExceptionalMatrix (C + t • vecMulVec u v)) :
    (C - μ • 1) * vecMulVec u v = 0 := by
  by_cases hu : u = 0
  · simp [hu]
  by_cases hv : v = 0
  · simp [hv]
  obtain ⟨ν, _, _, hν⟩ := exceptional_rankOne_perturbation_eigen C u v hu hv
    (by simpa using hall 0) hall
  have he := square_zero_center_unique C μ ν u hu hs hν
  rw [he] at hν
  rw [mul_vecMulVec, hν]
  simp

private theorem stuck_rankOne_right_zero
    (C : Matrix (Fin 4) (Fin 4) ℝ) (μ : ℝ)
    (hs : (C - μ • 1) * (C - μ • 1) = 0)
    (u v : Fin 4 → ℝ)
    (hall : ∀ t : ℝ, IsExceptionalMatrix (C + t • vecMulVec u v)) :
    vecMulVec u v * (C - μ • 1) = 0 := by
  have hs' : (Cᵀ - μ • 1) * (Cᵀ - μ • 1) = 0 := by
    simpa only [transpose_mul, transpose_sub, transpose_smul, transpose_one,
      transpose_zero] using congrArg Matrix.transpose hs
  have hall' (t : ℝ) : IsExceptionalMatrix (Cᵀ + t • vecMulVec v u) := by
    simpa only [transpose_add, transpose_smul, transpose_vecMulVec] using
      (isExceptionalMatrix_transpose_iff _).mpr (hall t)
  have he := congrArg Matrix.transpose (stuck_rankOne_left_zero Cᵀ μ hs' v u hall')
  simpa only [transpose_mul, transpose_sub, transpose_smul, transpose_one,
    transpose_transpose, transpose_vecMulVec, transpose_zero] using he

/-- The only remaining rank-two exceptional configuration has the third
slice mapping the common quotient into the common two-plane. -/
public theorem real_rankTwo_exceptional_obstruction
    (A C : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.rank ≤ 2)
    (hseven : ¬ HasRankLe (![1, C, A] : Tensor3 ℝ 4 4 3) 7) :
    ∃ μ : ℝ, let D := C - μ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
      D * D = 0 ∧
      (¬ ∃ u v : Fin 4 → ℝ, D = vecMulVec u v) ∧ D * A = 0 ∧ A * D = 0 := by
  obtain ⟨u, v, x, y, hsplit⟩ := exists_two_outerProducts_of_rank_le_two A hA
  have hstuck (t : ℝ) : IsExceptionalMatrix (C + t • vecMulVec u v) := by
    by_contra ht
    apply hseven
    rw [hsplit]
    exact real_443_seven_of_rankTwo_summand_escape C u v x y t ht
  have hstuck' (t : ℝ) : IsExceptionalMatrix (C + t • vecMulVec x y) := by
    by_contra ht
    apply hseven
    rw [hsplit, add_comm (vecMulVec u v)]
    exact real_443_seven_of_rankTwo_summand_escape C x y u v t ht
  have hex : IsExceptionalMatrix C := by simpa using hstuck 0
  obtain ⟨μ, lam, hs, ht⟩ := hex
  rcases ht with hneg | ⟨rfl, hn⟩
  · exact False.elim (hseven
      (real_443_seven_of_lowRank_and_irreducible_pencil A C hA μ lam hs hneg))
  · refine ⟨μ, by simpa using hs, hn, ?_, ?_⟩
    · rw [hsplit, mul_add, stuck_rankOne_left_zero C μ (by simpa using hs) u v hstuck,
        stuck_rankOne_left_zero C μ (by simpa using hs) x y hstuck', add_zero]
    · rw [hsplit, add_mul, stuck_rankOne_right_zero C μ (by simpa using hs) u v hstuck,
        stuck_rankOne_right_zero C μ (by simpa using hs) x y hstuck', add_zero]

private abbrev V₂ := Fin 2 → ℝ
private abbrev R₂ := Matrix (Fin 2) (Fin 2) ℝ

private theorem functional_entries (φ : R₂ →ₗ[ℝ] ℝ) (X : R₂) :
    φ X = ∑ i, ∑ j, X i j * φ (Matrix.single i j 1) := by
  have he : X = ∑ i, ∑ j, X i j • Matrix.single i j 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.single, Matrix.sum_apply]
  conv_lhs => rw [he]
  simp only [map_sum, map_smul, smul_eq_mul]

private theorem kernel_three_of_pivot (φ : R₂ →ₗ[ℝ] ℝ)
    (ha : φ (Matrix.single 0 0 1) ≠ 0) :
    ∃ a b : Fin 3 → V₂, ∀ X : R₂, φ X = 0 →
      ∃ d : Fin 3 → ℝ, X = ∑ j, d j • vecMulVec (a j) (b j) := by
  let A := φ (Matrix.single 0 0 1)
  let B := φ (Matrix.single 0 1 1)
  let C := φ (Matrix.single 1 0 1)
  let D := φ (Matrix.single 1 1 1)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, A * r + B ≠ 0 := by
    by_cases hb : B = 0
    · exact ⟨1, by simpa [hb, A] using ha⟩
    · exact ⟨0, by simpa using hb⟩
  let q := -(C * r + D) / (A * r + B)
  refine ⟨![![-C / A, 1], ![1, 0], ![q, 1]],
    ![![1, 0], ![-B / A, 1], ![r, 1]], fun X hX ↦ ?_⟩
  have hh : A * X 0 0 + B * X 0 1 + C * X 1 0 + D * X 1 1 = 0 := by
    rw [functional_entries] at hX
    simpa [Fin.sum_univ_two, A, B, C, D, mul_comm, add_assoc] using hX
  refine ⟨![X 1 0 - r * X 1 1, X 0 1 - q * X 1 1, X 1 1], ?_⟩
  have hq : (A * r + B) * q = -(C * r + D) := by
    dsimp [q]
    exact mul_div_cancel₀ _ hr
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_three, vecMulVec]
  · field_simp [show A ≠ 0 from ha]
    linear_combination hh - X 1 1 * hq
  · ring
  · ring

private def permute (p q : Fin 2 ≃ Fin 2) : R₂ →ₗ[ℝ] R₂ where
  toFun X := X.submatrix p q
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] private theorem permute_apply (p q : Fin 2 ≃ Fin 2) (X : R₂) :
    permute p q X = X.submatrix p q := rfl

private theorem kernel_three (φ : R₂ →ₗ[ℝ] ℝ) (hφ : φ ≠ 0) :
    ∃ a b : Fin 3 → V₂, ∀ X : R₂, φ X = 0 →
      ∃ d : Fin 3 → ℝ, X = ∑ j, d j • vecMulVec (a j) (b j) := by
  classical
  obtain ⟨i, j, hij⟩ : ∃ i j, φ (Matrix.single i j 1) ≠ 0 := by
    by_contra! hn
    apply hφ
    ext X
    simp [functional_entries, hn]
  let p := Equiv.swap (0 : Fin 2) i
  let q := Equiv.swap (0 : Fin 2) j
  let ψ := φ.comp (permute p q)
  have hp : permute p q (Matrix.single 0 0 1) = Matrix.single i j 1 := by
    fin_cases i <;> fin_cases j <;> ext r c <;> fin_cases r <;> fin_cases c <;>
      norm_num [permute, Matrix.single, p, q, Equiv.swap_apply_def]
  obtain ⟨a, b, hab⟩ := kernel_three_of_pivot ψ (by
    change φ (permute p q _) ≠ 0
    rwa [hp])
  refine ⟨fun l ↦ a l ∘ p, fun l ↦ b l ∘ q, fun X hX ↦ ?_⟩
  have hinv (X : R₂) : permute p q (permute p q X) = X := by
    ext r c
    simp [permute_apply, p, q, Matrix.submatrix_apply]
  have hz : ψ (permute p q X) = 0 := by
    change φ (permute p q (permute p q X)) = 0
    rwa [hinv]
  obtain ⟨d, hd⟩ := hab (permute p q X) hz
  refine ⟨d, ?_⟩
  have he := congrArg (permute p q) hd
  rw [hinv, map_sum] at he
  rw [he]
  congr 1

private theorem exists_three_rankOne_span_of_finrank_le_three
    (W : Submodule ℝ R₂) (hW : Module.finrank ℝ W ≤ 3) :
    ∃ a b : Fin 3 → V₂, ∀ X ∈ W,
      ∃ d : Fin 3 → ℝ, X = ∑ j, d j • vecMulVec (a j) (b j) := by
  have hn : W < ⊤ := lt_top_iff_ne_top.mpr (by
    intro he
    rw [he, finrank_top] at hW
    norm_num [Module.finrank_matrix] at hW)
  obtain ⟨φ, hφ, hker⟩ := W.exists_le_ker_of_lt_top hn
  obtain ⟨a, b, hab⟩ := kernel_three φ hφ
  exact ⟨a, b, fun X hX ↦ hab X (hker hX)⟩

/-- Every real two-by-two pencil uses at most three simple terms. -/
public theorem real_222_hasRankLe_three (T : Tensor3 ℝ 2 2 2) : HasRankLe T 3 := by
  let F := Fintype.linearCombination ℝ T
  have hdim : Module.finrank ℝ (LinearMap.range F) ≤ 3 := by
    have h := LinearMap.finrank_range_le F
    simp only [Module.finrank_pi, Fintype.card_fin] at h
    omega
  obtain ⟨a, b, hab⟩ := exists_three_rankOne_span_of_finrank_le_three
    (LinearMap.range F) hdim
  have hmem (k : Fin 2) : T k ∈ LinearMap.range F := by
    exact ⟨Pi.single k 1, by simp [F]⟩
  choose d hd using fun k => hab (T k) (hmem k)
  refine ⟨a, b, fun l k => d k l, ?_⟩
  intro k i j
  rw [hd k]
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, vecMulVec_apply]
  apply Finset.sum_congr rfl
  intro l _
  ring

private abbrev V := Fin 4 → ℝ

private theorem plane_basis (P : Submodule ℝ V) (hP : Module.finrank ℝ P = 2) :
    ∃ b : Module.Basis (Fin 4) ℝ V,
      (∀ j : Fin 2, b (Fin.castAdd 2 j) ∈ P) ∧
      ∀ v ∈ P, ∀ i : Fin 2, b.repr v (Fin.natAdd 2 i) = 0 := by
  classical
  obtain ⟨Q, hQ⟩ := P.exists_isCompl
  have hdim : Module.finrank ℝ Q = 2 := by
    have he := Submodule.finrank_add_eq_of_isCompl hQ
    simp only [hP, Module.finrank_pi, Fintype.card_fin] at he
    omega
  let bp := Module.finBasisOfFinrankEq ℝ P hP
  let bq := Module.finBasisOfFinrankEq ℝ Q hdim
  let E := P.prodEquivOfIsCompl Q hQ
  let b := ((bp.prod bq).map E).reindex (finSumFinEquiv : Fin 2 ⊕ Fin 2 ≃ Fin 4)
  refine ⟨b, ?_, ?_⟩
  · intro j
    have he : b (Fin.castAdd 2 j) = (bp j).val := by
      dsimp only [b]
      rw [Module.Basis.reindex_apply, finSumFinEquiv_symm_apply_castAdd,
        Module.Basis.map_apply, Module.Basis.prod_apply]
      simp [E, Submodule.coe_prodEquivOfIsCompl']
    rw [he]
    exact (bp j).property
  · intro v hv i
    change (bp.prod bq).repr (E.symm v) (finSumFinEquiv.symm (Fin.natAdd 2 i)) = 0
    rw [finSumFinEquiv_symm_apply_natAdd, Module.Basis.prod_repr_inr]
    have he : (E.symm v).2 = 0 :=
      (Submodule.prodEquivOfIsCompl_symm_apply_snd_eq_zero P Q hQ).mpr hv
    rw [he, map_zero, Finsupp.zero_apply]

private theorem common_plane_pencil_rank
    (D A : Matrix (Fin 4) (Fin 4) ℝ) (P : Submodule ℝ V)
    (hdim : Module.finrank ℝ P = 2)
    (himage : ∀ M ∈ ({D, A} : Set (Matrix (Fin 4) (Fin 4) ℝ)),
      ∀ x, M *ᵥ x ∈ P)
    (hkill : ∀ M ∈ ({D, A} : Set (Matrix (Fin 4) (Fin 4) ℝ)),
      ∀ x ∈ P, M *ᵥ x = 0) :
    HasRankLe (![D, A] : Tensor3 ℝ 4 4 2) 3 := by
  obtain ⟨b, hb, hrepr⟩ := plane_basis P hdim
  let K : Matrix (Fin 4) (Fin 4) ℝ → Matrix (Fin 4) (Fin 4) ℝ :=
    fun M => LinearMap.toMatrix b b M.toLin'
  let U : Matrix (Fin 4) (Fin 2) ℝ := fun i j => if i = Fin.castAdd 2 j then 1 else 0
  let W : Matrix (Fin 2) (Fin 4) ℝ := fun i j => if Fin.natAdd 2 i = j then 1 else 0
  have hblock (M) (hM : M ∈ ({D, A} : Set (Matrix (Fin 4) (Fin 4) ℝ))) :
      K M = U * (K M).submatrix (Fin.castAdd 2) (Fin.natAdd 2) * W := by
    have hl (i : Fin 4) (j : Fin 2) : K M i (Fin.castAdd 2 j) = 0 := by
      dsimp only [K]
      rw [LinearMap.toMatrix_apply, Matrix.toLin'_apply]
      rw [hkill M hM _ (hb j), map_zero]
      rfl
    have hd (i : Fin 2) (j : Fin 4) : K M (Fin.natAdd 2 i) j = 0 := by
      simpa only [K, LinearMap.toMatrix_apply, Matrix.toLin'_apply] using
        hrepr _ (himage M hM (b j)) i
    ext i j
    change K M i j = ∑ l : Fin 2,
      (∑ h : Fin 2, U i h * K M (Fin.castAdd 2 h) (Fin.natAdd 2 l)) * W l j
    fin_cases i <;> fin_cases j <;>
      simp only [Fin.sum_univ_two, U, W]
    all_goals simp [Fin.ext_iff]
    all_goals first
      | exact hl _ 0
      | exact hl _ 1
      | exact hd 0 _
      | exact hd 1 _
  have hD : D ∈ ({D, A} : Set (Matrix (Fin 4) (Fin 4) ℝ)) := by simp
  have hA : A ∈ ({D, A} : Set (Matrix (Fin 4) (Fin 4) ℝ)) := by simp
  have hp := hasRankLe_mul_right W (hasRankLe_mul_left U
    (real_222_hasRankLe_three (![(K D).submatrix (Fin.castAdd 2) (Fin.natAdd 2),
      (K A).submatrix (Fin.castAdd 2) (Fin.natAdd 2)])))
  have hK : HasRankLe (![K D, K A] : Tensor3 ℝ 4 4 2) 3 := by
    convert hp using 1
    funext k
    fin_cases k
    · exact hblock D hD
    · exact hblock A hA
  let b₀ := Pi.basisFun ℝ (Fin 4)
  have hrec (M : Matrix (Fin 4) (Fin 4) ℝ) :
      M = b₀.toMatrix b * K M * b.toMatrix b₀ := by
    dsimp only [K]
    rw [basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]
    exact (LinearMap.toMatrix'_toLin' M).symm
  convert hasRankLe_mul_right (b.toMatrix b₀) (hasRankLe_mul_left (b₀.toMatrix b) hK) using 1
  funext k
  fin_cases k
  · exact hrec D
  · exact hrec A

/-- The common square-zero block costs three terms, and its scalar part
costs four. -/
public theorem real_443_seven_of_common_square_zero_block
    (A C : Matrix (Fin 4) (Fin 4) ℝ) (μ : ℝ)
    (hs : (C - μ • 1) * (C - μ • 1) = 0)
    (hn : ¬ ∃ u v : Fin 4 → ℝ, C - μ • 1 = vecMulVec u v)
    (hDA : (C - μ • 1) * A = 0) (hAD : A * (C - μ • 1) = 0) :
    HasRankLe (![1, C, A] : Tensor3 ℝ 4 4 3) 7 := by
  let D := C - μ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
  obtain ⟨heq, _, hdim⟩ := square_zero_not_rankOne_range_eq_ker D hs hn
  have hp : HasRankLe (![D, A] : Tensor3 ℝ 4 4 2) 3 := by
    apply common_plane_pencil_rank D A (LinearMap.ker D.toLin') hdim
    · intro M hM x
      rcases Set.mem_insert_iff.mp hM with rfl | hM
      · rw [← heq]
        exact LinearMap.mem_range_self D.toLin' x
      · have hM' : M = A := Set.mem_singleton_iff.mp hM
        subst M
        change D *ᵥ (A *ᵥ x) = 0
        rw [mulVec_mulVec, hDA, zero_mulVec]
    · intro M hM x hx
      rcases Set.mem_insert_iff.mp hM with rfl | hM
      · exact hx
      · have hM' : M = A := Set.mem_singleton_iff.mp hM
        subst M
        rw [← heq] at hx
        obtain ⟨v, rfl⟩ := hx
        change A *ᵥ (D *ᵥ v) = 0
        rw [mulVec_mulVec, hAD, zero_mulVec]
  have hrest := hasRankLe_slice_map (!![0, 0; 1, 0; 0, 1] :
    Matrix (Fin 3) (Fin 2) ℝ) hp
  have hdiag := hasRankLe_of_diag (![fun _ : Fin 4 => (1 : ℝ), fun _ => μ, fun _ => 0] :
    Fin 3 → Fin 4 → ℝ)
  convert hasRankLe_add hdiag hrest using 1
  ext k i j
  fin_cases k <;> simp [D, Fin.sum_univ_two, Matrix.diagonal_apply, Matrix.one_apply]

/-- All normalized rank-two third slices are covered, including both real
exceptional pencil types. -/
public theorem real_443_seven_of_identity_and_lowRank
    (A C : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.rank ≤ 2) :
    HasRankLe (![1, C, A] : Tensor3 ℝ 4 4 3) 7 := by
  by_contra hseven
  obtain ⟨μ, hs, hn, hDA, hAD⟩ := real_rankTwo_exceptional_obstruction A C hA hseven
  exact hseven (real_443_seven_of_common_square_zero_block A C μ hs hn hDA hAD)

/-- The complementary pencil may be singular, regular nonexceptional, or either
exceptional real quadratic type. -/
public theorem real_443_hasRankLe_seven_of_lowRank_last_slice
    (T : Tensor3 ℝ 4 4 3) (hA : (T 2).rank ≤ 2) : HasRankLe T 7 := by
  by_cases hsing : ∀ s t : ℝ, (s • T 0 + t • T 1).det = 0
  · exact rank_le_seven_of_lowrank_slice_and_pencil T hA
      (real_singular_pencil_rank_le_five _ _ hsing)
  push Not at hsing
  obtain ⟨s, t, hunit⟩ := hsing
  let G := s • T 0 + t • T 1
  let H := (-t) • T 0 + s • T 1
  have hG : IsUnit G.det := isUnit_iff_ne_zero.mpr hunit
  have hst : s * s + t * t ≠ 0 := by
    intro hz
    have hs : s = 0 := by nlinarith [sq_nonneg s, sq_nonneg t]
    have ht : t = 0 := by nlinarith [sq_nonneg s, sq_nonneg t]
    exact hunit (by simp [hs, ht])
  have hn : (G⁻¹ * T 2).rank ≤ 2 :=
    (Matrix.rank_mul_le_right _ _).trans hA
  have hp := hasRankLe_mul_left G
    (real_443_seven_of_identity_and_lowRank (G⁻¹ * T 2) (G⁻¹ * H) hn)
  have htriple : HasRankLe (![G, H, T 2] : Tensor3 ℝ 4 4 3) 7 := by
    convert hp using 1
    funext k
    fin_cases k
    · simp
    · exact (G.mul_nonsing_inv_cancel_left H hG).symm
    · exact (G.mul_nonsing_inv_cancel_left (T 2) hG).symm
  let Q : Matrix (Fin 3) (Fin 3) ℝ :=
    !![(s*s+t*t)⁻¹*s, (s*s+t*t)⁻¹ * -t, 0;
       (s*s+t*t)⁻¹*t, (s*s+t*t)⁻¹*s, 0; 0, 0, 1]
  convert hasRankLe_slice_map Q htriple using 1
  ext k i j
  simp only [Fin.sum_univ_three]
  fin_cases k
  · change T 0 i j = ((s*s+t*t)⁻¹*s)*(s*T 0 i j+t*T 1 i j) +
        ((s*s+t*t)⁻¹ * -t)*(-t*T 0 i j+s*T 1 i j) + 0 * T 2 i j
    calc
      T 0 i j = (s*s+t*t)*(s*s+t*t)⁻¹*T 0 i j := by rw [mul_inv_cancel₀ hst, one_mul]
      _ = _ := by ring
  · change T 1 i j = ((s*s+t*t)⁻¹*t)*(s*T 0 i j+t*T 1 i j) +
        ((s*s+t*t)⁻¹*s)*(-t*T 0 i j+s*T 1 i j) + 0 * T 2 i j
    calc
      T 1 i j = (s*s+t*t)*(s*s+t*t)⁻¹*T 1 i j := by rw [mul_inv_cancel₀ hst, one_mul]
      _ = _ := by ring
  · simp [Q]

private theorem exists_basis_last_three (c : Fin 3 → ℝ) (hc : c ≠ 0) :
    ∃ b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ), b 2 = c := by
  classical
  have hs : LinearIndepOn ℝ id ({c} : Set (Fin 3 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hc
  let b := Module.Basis.extend hs
  let f := b.indexEquiv (Pi.basisFun ℝ (Fin 3))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨c, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton c)⟩
  refine ⟨(b.reindex f).reindex (Equiv.swap (f j) 2), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

private theorem rank_of_slice_basis (T : Tensor3 ℝ 4 4 3)
    (b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ)) {r : ℕ}
    (hr : HasRankLe (fun k => ∑ l, b k l • T l) r) : HasRankLe T r := by
  let F := Fintype.linearCombination ℝ T
  have hrec (k : Fin 3) : T k = ∑ l, b.repr (Pi.single k 1) l • F (b l) := by
    calc
      T k = F (Pi.single k 1) := by simp [F]
      _ = F (∑ l, b.repr (Pi.single k 1) l • b l) :=
        congrArg F (b.sum_repr (Pi.single k 1)).symm
      _ = _ := by simp only [map_sum, map_smul]
  have hh := hasRankLe_slice_map (fun k l => b.repr (Pi.single k 1) l) hr
  convert hh using 1
  funext k
  exact hrec k

/-- The entire rank-at-most-two contraction branch, with a nonzero
coefficient vector, is unconditional over the reals. -/
public theorem real_443_hasRankLe_seven_of_rankTwo_combination
    (T : Tensor3 ℝ 4 4 3) (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hr : (∑ k, c k • T k).rank ≤ 2) : HasRankLe T 7 := by
  obtain ⟨b, hb⟩ := exists_basis_last_three c hc
  apply rank_of_slice_basis T b
  apply real_443_hasRankLe_seven_of_lowRank_last_slice
  simpa only [hb] using hr

/-- Any counterexample to the nondivision bound must be an independent
minimum-rank-three triple, with an actual rank-three singular contraction. -/
public theorem nondivision_443_remaining_case
    (T : Tensor3 ℝ 4 4 3) (hT : ¬ IsDivision443 T)
    (hseven : ¬ HasRankLe T 7) :
    LinearIndependent ℝ T ∧
      (∀ c : Fin 3 → ℝ, c ≠ 0 → 3 ≤ (∑ k, c k • T k).rank) ∧
      ∃ c : Fin 3 → ℝ, c ≠ 0 ∧ (∑ k, c k • T k).rank = 3 ∧
        (∑ k, c k • T k).det = 0 := by
  have hmin (c : Fin 3 → ℝ) (hc : c ≠ 0) : 3 ≤ (∑ k, c k • T k).rank := by
    by_contra hn
    exact hseven (real_443_hasRankLe_seven_of_rankTwo_combination T c hc (by omega))
  refine ⟨?_, hmin, ?_⟩
  · by_contra hdep
    exact hseven (hasRankLe_mono (real_443_hasRankLe_six_of_dependent T hdep) (by omega))
  · obtain ⟨c, hc, hd⟩ := singular_combination_of_not_division hT
    have hr := matrix_rank_le_of_det_eq_zero (∑ k, c k • T k) hd
    exact ⟨c, hc, le_antisymm hr (hmin c hc), hd⟩

/-- The unconditional nondivision theorem is reduced precisely to the
minimum-rank-three case. The latter bound is an explicit hypothesis here. -/
public theorem nondivision_443_hasRankLe_seven_of_minRankThree
    (hthree : ∀ T : Tensor3 ℝ 4 4 3, LinearIndependent ℝ T →
      (∀ c : Fin 3 → ℝ, c ≠ 0 → 3 ≤ (∑ k, c k • T k).rank) →
      (∃ c : Fin 3 → ℝ, c ≠ 0 ∧ (∑ k, c k • T k).rank = 3 ∧
        (∑ k, c k • T k).det = 0) → HasRankLe T 7)
    (T : Tensor3 ℝ 4 4 3) (hT : ¬ IsDivision443 T) : HasRankLe T 7 := by
  by_contra hseven
  obtain ⟨hli, hmin, hc⟩ := nondivision_443_remaining_case T hT hseven
  exact hseven (hthree T hli hmin hc)




end Maxrank444.Real
