module

public import Maxrank444.Real.LeafRAndLeafCMasterClosure

/-!
# Spectral transport for the real quadratic-factor leaves

This file proves the inertia components of `MasterLeafRTransport` without
additional geometric hypotheses.  The normalization keeps zero eigenvalues
unscaled and therefore also applies to degenerate quadratic forms.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open scoped BigOperators

/-- Three disjoint spectral classes: positive, negative, and zero. -/
def spectralClass (r : ℝ) : Fin 3 :=
  if 0 < r then 0 else if r < 0 then 1 else 2

private theorem spectralClass_zero (r : ℝ) : spectralClass r = 0 ↔ 0 < r := by
  unfold spectralClass
  split_ifs <;> simp_all

private theorem spectralClass_one (r : ℝ) : spectralClass r = 1 ↔ r < 0 := by
  unfold spectralClass
  split_ifs <;> grind

private theorem spectralClass_two (r : ℝ) : spectralClass r = 2 ↔ r = 0 := by
  unfold spectralClass
  split_ifs <;> grind

/-- Positive scaling used in Sylvester normalization; zero is left alone. -/
def spectralScale (r : ℝ) : ℝ :=
  if r = 0 then 1 else (Real.sqrt |r|)⁻¹

public theorem spectralScale_pos (r : ℝ) : 0 < spectralScale r := by
  unfold spectralScale
  split_ifs with h
  · norm_num
  · exact inv_pos.mpr (Real.sqrt_pos.mpr (abs_pos.mpr h))

public theorem spectralScale_ne_zero (r : ℝ) : spectralScale r ≠ 0 :=
  ne_of_gt (spectralScale_pos r)

private theorem spectralScale_normalize_pos (r : ℝ) (h : 0 < r) :
    spectralScale r * r * spectralScale r = 1 := by
  have hs : Real.sqrt r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr h)
  rw [spectralScale, ite_eq_right (ne_of_gt h), abs_of_pos h]
  have he := Real.sq_sqrt (le_of_lt h)
  field_simp
  nlinarith

private theorem spectralScale_normalize_neg (r : ℝ) (h : r < 0) :
    spectralScale r * r * spectralScale r = -1 := by
  have hs : Real.sqrt (-r) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (neg_pos.mpr h))
  rw [spectralScale, ite_eq_right (ne_of_lt h), abs_of_neg h]
  have he := Real.sq_sqrt (le_of_lt (neg_pos.mpr h))
  field_simp
  nlinarith

/-- Normalized values depend only on the sign class of an eigenvalue. -/
public theorem spectralScale_normalize (r : ℝ) :
    spectralScale r * r * spectralScale r =
      if 0 < r then 1 else if r < 0 then -1 else 0 := by
  rcases lt_trichotomy 0 r with h | h | h
  · simp [h, spectralScale_normalize_pos r h]
  · subst r; simp [spectralScale]
  · simp [h, not_lt_of_gt h, spectralScale_normalize_neg r h]

/-- Count matching sign classes, including the zero class. -/
private theorem spectralClass_card_eq (f g : Fin 4 → ℝ)
    (hp : Fintype.card {i // 0 < f i} = Fintype.card {i // 0 < g i})
    (hm : Fintype.card {i // f i < 0} = Fintype.card {i // g i < 0}) :
    ∀ c : Fin 3,
      Fintype.card {i // spectralClass (f i) = c} =
      Fintype.card {i // spectralClass (g i) = c} := by
  classical
  have hp' : Fintype.card {i // spectralClass (f i) = 0} =
      Fintype.card {i // spectralClass (g i) = 0} := by
    simpa only [spectralClass_zero] using hp
  have hm' : Fintype.card {i // spectralClass (f i) = 1} =
      Fintype.card {i // spectralClass (g i) = 1} := by
    simpa only [spectralClass_one] using hm
  have hf := Fintype.card_congr (Equiv.sigmaFiberEquiv (fun i => spectralClass (f i)))
  have hg := Fintype.card_congr (Equiv.sigmaFiberEquiv (fun i => spectralClass (g i)))
  simp only [Fintype.card_sigma, Fin.sum_univ_three, Fintype.card_fin] at hf hg
  intro c
  fin_cases c
  · exact hp'
  · exact hm'
  · dsimp at *
    omega

/-- An actual permutation of eigenvalue indices, obtained by matching fibers. -/
public theorem exists_spectralClass_permutation (f g : Fin 4 → ℝ)
    (hp : Fintype.card {i // 0 < f i} = Fintype.card {i // 0 < g i})
    (hm : Fintype.card {i // f i < 0} = Fintype.card {i // g i < 0}) :
    ∃ e : Fin 4 ≃ Fin 4, ∀ i, spectralClass (f (e i)) = spectralClass (g i) := by
  classical
  let ef := fun c => Fintype.equivOfCardEq (spectralClass_card_eq g f hp.symm hm.symm c)
  exact ⟨Equiv.ofFiberEquiv ef, Equiv.ofFiberEquiv_map ef⟩

/-- Diagonalization with any prescribed reindexing of the eigenvalues.
The determinant condition is proved from orthonormality, independently of the
values of the eigenvalues. -/
public theorem spectral_diagonalize_reindex
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsHermitian) (e : Fin 4 ≃ Fin 4) :
    ∃ U : Matrix (Fin 4) (Fin 4) ℝ,
      Uᵀ * U = 1 ∧ U.det ≠ 0 ∧
      Uᵀ * Q * U = Matrix.diagonal (fun i => hQ.eigenvalues (e i)) := by
  classical
  let b := hQ.eigenvectorBasis
  let U : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => (b (e j)).ofLp i
  have hdot (i j : Fin 4) :
      (b (e i)).ofLp ⬝ᵥ (b (e j)).ofLp = if i = j then 1 else 0 := by
    simpa [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, mul_comm] using
      orthonormal_iff_ite.mp b.orthonormal (e i) (e j)
  have horth : Uᵀ * U = 1 := by
    ext i j
    simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, U, dotProduct]
      using hdot i j
  have hdet : U.det ≠ 0 := by
    have hd := congrArg Matrix.det horth
    rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at hd
    exact fun hz => by rw [hz, zero_mul] at hd; exact zero_ne_one hd
  refine ⟨U, horth, hdet, ?_⟩
  ext i j
  have heig : Q *ᵥ (b (e j)).ofLp = hQ.eigenvalues (e j) • (b (e j)).ofLp :=
    hQ.mulVec_eigenvectorBasis (e j)
  have he : (Uᵀ * Q * U) i j =
      (b (e i)).ofLp ⬝ᵥ (Q *ᵥ (b (e j)).ofLp) := by
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct, U,
      Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
  rw [he, heig, dotProduct_smul, smul_eq_mul, hdot, Matrix.diagonal_apply]
  split_ifs with hij
  · subst hij; simp
  · simp

/-- Scaling a diagonalized real form to entries in `{-1,0,1}` preserves
invertibility, even when the original form has a nontrivial radical. -/
public theorem spectral_normalize_reindex
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsHermitian) (e : Fin 4 ≃ Fin 4) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧
      Pᵀ * Q * P = Matrix.diagonal (fun i =>
        if 0 < hQ.eigenvalues (e i) then 1
        else if hQ.eigenvalues (e i) < 0 then -1 else 0) := by
  classical
  obtain ⟨U, _, hU, hdiag⟩ := spectral_diagonalize_reindex Q hQ e
  let D : Matrix (Fin 4) (Fin 4) ℝ :=
    Matrix.diagonal (fun i => spectralScale (hQ.eigenvalues (e i)))
  have hD : D.det ≠ 0 := by
    rw [Matrix.det_diagonal]
    exact Finset.prod_ne_zero_iff.mpr fun i _ => spectralScale_ne_zero _
  refine ⟨U * D, by simpa only [Matrix.det_mul] using mul_ne_zero hU hD, ?_⟩
  calc
    (U * D)ᵀ * Q * (U * D) = Dᵀ * (Uᵀ * Q * U) * D := by
      rw [Matrix.transpose_mul]
      simp only [Matrix.mul_assoc]
    _ = Dᵀ * Matrix.diagonal (fun i => hQ.eigenvalues (e i)) * D := by rw [hdiag]
    _ = _ := by
      simp only [D, Matrix.diagonal_transpose, Matrix.diagonal_mul_diagonal]
      congr 1
      funext i
      exact spectralScale_normalize _

/-- Sylvester congruence for any prescribed diagonal with entries `1,-1,0`.
Only the two nonzero sign counts are required: the zero count is forced by
the dimension. -/
public theorem spectral_congruence_of_sign_counts
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsHermitian) (d : Fin 4 → ℝ)
    (hd : ∀ i, d i = 1 ∨ d i = -1 ∨ d i = 0)
    (hp : Fintype.card {i // 0 < hQ.eigenvalues i} = Fintype.card {i // 0 < d i})
    (hm : Fintype.card {i // hQ.eigenvalues i < 0} = Fintype.card {i // d i < 0}) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ Pᵀ * Q * P = Matrix.diagonal d := by
  obtain ⟨e, he⟩ := exists_spectralClass_permutation hQ.eigenvalues d hp hm
  obtain ⟨P, hP, hnorm⟩ := spectral_normalize_reindex Q hQ e
  refine ⟨P, hP, hnorm.trans ?_⟩
  congr 1
  funext i
  have hi := he i
  rcases hd i with h | h | h
  · rw [h] at hi ⊢
    have hpos : 0 < hQ.eigenvalues (e i) := spectralClass_zero _ |>.mp (by
      norm_num [spectralClass] at hi ⊢
      exact hi)
    simp [hpos]
  · rw [h] at hi ⊢
    have hneg : hQ.eigenvalues (e i) < 0 := spectralClass_one _ |>.mp (by
      norm_num [spectralClass] at hi ⊢
      exact hi)
    simp [hneg, not_lt_of_gt hneg]
  · rw [h] at hi ⊢
    have hzero : hQ.eigenvalues (e i) = 0 := spectralClass_two _ |>.mp (by
      norm_num [spectralClass] at hi ⊢
      exact hi)
    simp [hzero]

/-- The `(3,1)` inertia field of `MasterLeafRTransport`, unconditionally. -/
public theorem masterLeafRTransport_inertia31 (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : HasInertia Q 3 1) : IsSignature31 Q := by
  obtain ⟨hQ, hp, hm⟩ := h
  apply spectral_congruence_of_sign_counts Q hQ ![1, 1, 1, -1]
  · intro i; fin_cases i <;> norm_num
  · rw [hp]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num
  · rw [hm]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num

/-- The `(2,2)` inertia field of `MasterLeafRTransport`, unconditionally. -/
public theorem masterLeafRTransport_inertia22 (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : HasInertia Q 2 2) : IsSignature22 Q := by
  obtain ⟨hQ, hp, hm⟩ := h
  apply spectral_congruence_of_sign_counts Q hQ ![1, 1, -1, -1]
  · intro i; fin_cases i <;> norm_num
  · rw [hp]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num
  · rw [hm]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num

/-- The `(2,1,0)` inertia field of `MasterLeafRTransport`, unconditionally.
The scaling on the radical is one, so the congruence matrix is invertible. -/
public theorem masterLeafRTransport_inertia210 (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : HasInertia Q 2 1) : IsSignature210 Q := by
  obtain ⟨hQ, hp, hm⟩ := h
  apply spectral_congruence_of_sign_counts Q hQ ![1, 1, -1, 0]
  · intro i; fin_cases i <;> norm_num
  · rw [hp]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num
  · rw [hm]
    simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter,
      Fin.sum_univ_four]
    norm_num

/-- All three inertia transport obligations, with no geometric assumptions. -/
public theorem masterLeafRTransport_inertia_holds :
    (∀ Q, HasInertia Q 3 1 → IsSignature31 Q) ∧
    (∀ Q, HasInertia Q 2 2 → IsSignature22 Q) ∧
    (∀ Q, HasInertia Q 2 1 → IsSignature210 Q) :=
  ⟨masterLeafRTransport_inertia31, masterLeafRTransport_inertia22,
    masterLeafRTransport_inertia210⟩

/-- Spectral inertia in any of the three accepted classes supplies the exact
congruence signature used in quadratic cokernel extraction. -/
public theorem masterSignature_of_inertia (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : HasInertia Q 3 1 ∨ HasInertia Q 2 2 ∨ HasInertia Q 2 1) :
    MasterSignature Q := by
  rcases h with h | h | h
  · exact Or.inl (masterLeafRTransport_inertia31 Q h)
  · exact Or.inr (Or.inl (masterLeafRTransport_inertia22 Q h))
  · exact Or.inr (Or.inr (masterLeafRTransport_inertia210 Q h))

/-! The next statements isolate the algebraic first step of full-cokernel
transport. They do not assume a classification of skew three-spaces. -/

/-- A real matrix whose quadratic evaluation vanishes everywhere is skew.
Testing the sum of two coordinate vectors proves the off-diagonal identities
without a nonsingularity assumption. -/
public theorem skew_of_quadratic_zero (A : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ x : Fin 4 → ℝ, x ⬝ᵥ (A *ᵥ x) = 0) : Aᵀ = -A := by
  ext i j
  have hi := h (Pi.single i 1)
  have hj := h (Pi.single j 1)
  have hij := h (Pi.single i 1 + Pi.single j 1)
  simp only [Matrix.mulVec_add, add_dotProduct, dotProduct_add] at hij
  simp only [Matrix.mulVec_single_one, single_dotProduct, one_mul] at hi hj hij
  change A j i = -A i j
  simp only [Matrix.col, Matrix.transpose_apply] at hi hj hij
  linarith

/-- The coefficient matrix of one column of a tensor pencil. -/
def leafColumnMatrix (T : Tensor3 ℝ 4 4 4) (j : Fin 4) :
    Matrix (Fin 4) (Fin 4) ℝ := fun i k => T k i j

/-- Column extraction commutes with evaluation of the pencil. -/
public theorem leafColumnMatrix_mulVec (T : Tensor3 ℝ 4 4 4)
    (j : Fin 4) (x : Fin 4 → ℝ) :
    leafColumnMatrix T j *ᵥ x = fun i => leafMatrix T x i j := by
  ext i
  simp only [leafColumnMatrix, Matrix.mulVec, dotProduct, leafMatrix,
    Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

/-- Every linear-cokernel identity gives four skew coefficient matrices.
Left multiplication by `Λᵀ` is the actual output coordinate change. Neither
invertibility nor a signature assumption is needed for this algebraic step. -/
public theorem linear_cokernel_skew_columns
    (T : Tensor3 ℝ 4 4 4) (Q Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    ∃ K : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ,
      (∀ j, (K j)ᵀ = -K j) ∧
      ∀ x i j, (Λᵀ * leafMatrix T x) i j = ((τ j • Q + K j) *ᵥ x) i := by
  let K := fun j => Λᵀ * leafColumnMatrix T j - τ j • Q
  have hK (j : Fin 4) : (K j)ᵀ = -K j := by
    apply skew_of_quadratic_zero
    intro x
    have hj := congrFun (hcok x) j
    have he : x ⬝ᵥ ((Λᵀ * leafColumnMatrix T j) *ᵥ x) =
        ((Λ *ᵥ x) ᵥ* leafMatrix T x) j := by
      rw [← Matrix.mulVec_mulVec, leafColumnMatrix_mulVec,
        Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
      rfl
    dsimp [K]
    rw [Matrix.sub_mulVec, dotProduct_sub, he, Matrix.smul_mulVec,
      dotProduct_smul]
    change _ - τ j * (x ⬝ᵥ (Q *ᵥ x)) = 0
    change _ = (x ⬝ᵥ (Q *ᵥ x)) * τ j at hj
    linarith
  refine ⟨K, hK, ?_⟩
  intro x i j
  have he : τ j • Q + K j = Λᵀ * leafColumnMatrix T j := by
    dsimp [K]
    abel
  rw [he, ← Matrix.mulVec_mulVec, leafColumnMatrix_mulVec]
  rfl

/-- After normalizing the cokernel row to the first coordinate, the pencil
has precisely one symmetric column and three skew columns. This statement
retains `Λᵀ`, making the output change of coordinates explicit. -/
public theorem linear_cokernel_first_column_form
    (T : Tensor3 ℝ 4 4 4) (Q Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x =
      (x ⬝ᵥ (Q *ᵥ x)) • Pi.single 0 1) :
    ∃ E K₁ K₂ K₃ : Matrix (Fin 4) (Fin 4) ℝ,
      Eᵀ = -E ∧ K₁ᵀ = -K₁ ∧ K₂ᵀ = -K₂ ∧ K₃ᵀ = -K₃ ∧
      ∀ x, Λᵀ * leafMatrix T x =
        (Matrix.of ![(Q + E) *ᵥ x, K₁ *ᵥ x, K₂ *ᵥ x, K₃ *ᵥ x])ᵀ := by
  obtain ⟨K, hK, he⟩ := linear_cokernel_skew_columns T Q Λ (Pi.single 0 1) hcok
  refine ⟨K 0, K 1, K 2, K 3, hK 0, hK 1, hK 2, hK 3, ?_⟩
  intro x
  ext i j
  fin_cases j
  · simpa using he x i 0
  · simpa using he x i 1
  · simpa using he x i 2
  · simpa using he x i 3

/-- The converse quadratic vanishing statement for skew matrices. -/
public theorem quadratic_zero_of_skew (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : Aᵀ = -A) (x : Fin 4 → ℝ) : x ⬝ᵥ (A *ᵥ x) = 0 := by
  have he := Matrix.dotProduct_transpose_mulVec A x x
  rw [hA, Matrix.neg_mulVec, dotProduct_neg] at he
  linarith

/-- Real skewness is exactly the vanishing of the quadratic evaluation. -/
public theorem skew_iff_quadratic_zero (A : Matrix (Fin 4) (Fin 4) ℝ) :
    Aᵀ = -A ↔ ∀ x : Fin 4 → ℝ, x ⬝ᵥ (A *ᵥ x) = 0 :=
  ⟨quadratic_zero_of_skew A, skew_of_quadratic_zero A⟩

/-- Translation along a radical vector preserves a symmetric quadratic form.
This is the coordinate-free identity used before choosing a vertex chart. -/
public theorem quadratic_radical_translate (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (v : Fin 4 → ℝ) (hv : Q *ᵥ v = 0)
    (x : Fin 4 → ℝ) (s : ℝ) :
    (x + s • v) ⬝ᵥ (Q *ᵥ (x + s • v)) = x ⬝ᵥ (Q *ᵥ x) := by
  have hcross : v ⬝ᵥ (Q *ᵥ x) = 0 := by
    rw [← Matrix.dotProduct_transpose_mulVec Q x v, hQ, hv, dotProduct_zero]
  simp [Matrix.mulVec_add, Matrix.mulVec_smul, hv, add_dotProduct,
    smul_dotProduct, hcross]

/-- The determinant along a radical direction is at most quadratic in the
translation parameter. The displayed coefficients are exact, with no
assumptions on the rank of the vertex slice or on definiteness of `H`. -/
public theorem masterPositiveFactorization_radical_expansion
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hH : H.IsSymm)
    (v : Fin 4 → ℝ) (hv : Q *ᵥ v = 0) (x : Fin 4 → ℝ) (s : ℝ) :
    (leafMatrix T (x + s • v)).det =
      (x ⬝ᵥ (Q *ᵥ x)) *
        (x ⬝ᵥ (H *ᵥ x) + 2 * s * (v ⬝ᵥ (H *ᵥ x)) +
          s ^ 2 * (v ⬝ᵥ (H *ᵥ v))) := by
  rw [hdet, quadratic_radical_translate Q hQ v hv]
  have hcross : x ⬝ᵥ (H *ᵥ v) = v ⬝ᵥ (H *ᵥ x) := by
    rw [← Matrix.dotProduct_transpose_mulVec H x v, hH]
  simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct,
    dotProduct_add, smul_dotProduct, dotProduct_smul, smul_eq_mul, hcross]
  ring

/-- Every vector in the radical of the quadratic factor gives a singular
slice. No assumption that this vector is nonzero is needed for the identity. -/
public theorem masterPositiveFactorization_radical_zero
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H)
    (v : Fin 4 → ℝ) (hv : Q *ᵥ v = 0) : (leafMatrix T v).det = 0 := by
  rw [hdet, hv, dotProduct_zero, zero_mul]

/-- A branch closed directly by a rank bound can be returned through the
existing interface. In particular, absence of a separate `(2,2)` constructor
does not by itself make the full-cokernel field inconsistent. -/
public theorem masterSkewReduction_of_hasRankLe (T : Tensor3 ℝ 4 4 4)
    (h : HasRankLe T 8) : MasterSkewReduction T := by
  exact MasterSkewReduction.coneQuaternion 1 1 1 0 0 0
    (by norm_num) (by norm_num) (by norm_num) (fun _ => h)

/-- A directly closed radical-slice branch also fits the vertex interface. -/
public theorem masterVertexReduction_of_hasRankLe (T : Tensor3 ℝ 4 4 4)
    (h : HasRankLe T 8) : MasterVertexReduction T :=
  MasterVertexReduction.skew (masterSkewReduction_of_hasRankLe T h)

end Maxrank444.Real
