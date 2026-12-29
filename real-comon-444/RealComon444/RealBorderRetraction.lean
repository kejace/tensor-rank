module

public import RealComon444.Defs
public import Mathlib.Topology.Instances.Matrix

/-!
# Real border rank and the invertible-slice retraction

All closures use the product topology on the real tensor entries.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore Matrix

/-- Ordinary real border rank, using Euclidean closure of the bounded-rank set. -/
def HasRealBorderRankLe {n : ℕ} (T : Tensor3 ℝ n n n) (r : ℕ) : Prop :=
  T ∈ closure {U : Tensor3 ℝ n n n | HasRankLe U r}

/-- Symmetric real border rank, using Euclidean closure of the bounded-rank set. -/
def HasRealSymBorderRankLe {n : ℕ} (T : Tensor3 ℝ n n n) (r : ℕ) : Prop :=
  T ∈ closure {U : Tensor3 ℝ n n n | HasSymRankLe U r}

theorem hasRealSymBorderRankLe_imp_hasRealBorderRankLe {n r : ℕ}
    {T : Tensor3 ℝ n n n} (h : HasRealSymBorderRankLe T r) : HasRealBorderRankLe T r :=
  closure_mono (fun _ hU => hasSymRankLe_imp_hasRankLe hU) h

theorem hasRankLe_imp_hasRealBorderRankLe {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasRankLe T r) : HasRealBorderRankLe T r := subset_closure h

theorem hasSymRankLe_imp_hasRealSymBorderRankLe {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasSymRankLe T r) : HasRealSymBorderRankLe T r := subset_closure h

theorem hasRealBorderRankLe_mono {n r s : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasRealBorderRankLe T r) (hrs : r ≤ s) : HasRealBorderRankLe T s :=
  closure_mono (fun _ hU => hasRankLe_mono hU hrs) h

theorem hasRealSymBorderRankLe_mono {n r s : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasRealSymBorderRankLe T r) (hrs : r ≤ s) : HasRealSymBorderRankLe T s :=
  closure_mono (fun _ hU => hasSymRankLe_mono hU hrs) h

theorem hasRealBorderRankLe_add {n r s : ℕ} {T U : Tensor3 ℝ n n n}
    (hT : HasRealBorderRankLe T r) (hU : HasRealBorderRankLe U s) :
    HasRealBorderRankLe (T + U) (r + s) :=
  map_mem_closure₂ continuous_add hT hU (fun _ hV _ hW => hasRankLe_add hV hW)

theorem hasRealSymBorderRankLe_add {n r s : ℕ} {T U : Tensor3 ℝ n n n}
    (hT : HasRealSymBorderRankLe T r) (hU : HasRealSymBorderRankLe U s) :
    HasRealSymBorderRankLe (T + U) (r + s) :=
  map_mem_closure₂ continuous_add hT hU (fun _ hV _ hW => hasSymRankLe_add hV hW)

theorem isClosed_hasRealBorderRankLe {n : ℕ} (r : ℕ) :
    IsClosed {T : Tensor3 ℝ n n n | HasRealBorderRankLe T r} := isClosed_closure

theorem isClosed_hasRealSymBorderRankLe {n : ℕ} (r : ℕ) :
    IsClosed {T : Tensor3 ℝ n n n | HasRealSymBorderRankLe T r} := isClosed_closure

private theorem continuous_symAction {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Continuous (symAction A : Tensor3 ℝ n n n → Tensor3 ℝ m m m) := by
  unfold symAction
  fun_prop

private theorem hasRankLe_symAction_aux {m n r : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {T : Tensor3 ℝ n n n} (hT : HasRankLe T r) : HasRankLe (symAction A T) r := by
  have h := hasRankLe_slice_map A (hasRankLe_mul_right Aᵀ (hasRankLe_mul_left A hT))
  convert h using 1
  funext k i j
  simp only [symAction, of_apply, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.mul_apply, transpose_apply, Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro c _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  ring

theorem hasRealBorderRankLe_symAction {m n r : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {T : Tensor3 ℝ n n n} (hT : HasRealBorderRankLe T r) :
    HasRealBorderRankLe (symAction A T) r :=
  map_mem_closure (continuous_symAction A) hT (fun _ hU => hasRankLe_symAction_aux A hU)

theorem hasRealSymBorderRankLe_symAction {m n r : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {T : Tensor3 ℝ n n n} (hT : HasRealSymBorderRankLe T r) :
    HasRealSymBorderRankLe (symAction A T) r :=
  map_mem_closure (continuous_symAction A) hT (fun _ hU => hasSymRankLe_symAction A hU)

/-- Astra's rational symmetrizing retraction, defined using the total matrix inverse. -/
noncomputable def symRetract {n : ℕ} (u : Fin n → ℝ)
    (U : Tensor3 ℝ n n n) : Tensor3 ℝ n n n :=
  fun k i j => dotProduct u
    ((U i * (contractionMat U u)⁻¹ * U j * (contractionMat U u)⁻¹ * U k).mulVec u)

/-- The retraction fixes every symmetric tensor with invertible contraction. -/
theorem symRetract_eq_self_of_isSymmetric {n : ℕ} {T : Tensor3 ℝ n n n}
    (u : Fin n → ℝ) (hT : IsSymmetric T) (hA : IsUnit (contractionMat T u).det) :
    symRetract u T = T := by
  have hl (i : Fin n) : vecMul u (T i) = contractionMat T u i := by
    funext j
    change (∑ a, u a * T i a j) = ∑ a, u a * T a i j
    apply Finset.sum_congr rfl
    intro a _
    exact congrArg (u a * ·) (hT.swap01 i a j)
  have hr (k : Fin n) : (T k).mulVec u = fun i => contractionMat T u i k := by
    funext i
    change (∑ a, T k i a * u a) = ∑ a, u a * T a i k
    apply Finset.sum_congr rfl
    intro a _
    rw [hT.swap02 k i a, mul_comm]
  funext k i j
  dsimp only [symRetract]
  rw [dotProduct_mulVec]
  simp only [← vecMul_vecMul]
  rw [hl, ← mul_apply_eq_vecMul, mul_nonsing_inv _ hA]
  rw [← mul_apply_eq_vecMul, one_mul, ← dotProduct_mulVec,
    ← dotProduct_mulVec, hr]
  change (T j i) ⬝ᵥ ((contractionMat T u)⁻¹ * contractionMat T u)ᵀ k = _
  rw [nonsing_inv_mul _ hA]
  simpa [dotProduct, Matrix.one_apply] using hT.swap02 j i k


/-- A length-`n` decomposition factors each slice through a diagonal matrix. -/
private theorem slice_factor {n : ℕ} (b c a : Fin n → Fin n → ℝ) (k : Fin n) :
    (fun i j => ∑ l, b l i * c l j * a l k) =
      Matrix.of (fun i l => b l i) * diagonal (fun l => a l k) * Matrix.of c := by
  ext i j
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal, Matrix.of_apply]
  apply Finset.sum_congr rfl
  intro l _
  ring

/-- On the invertible-slice locus, ordinary rank at most `n` retracts to `n` cubes. -/
theorem hasSymRankLe_symRetract_of_hasRankLe {n : ℕ} {U : Tensor3 ℝ n n n}
    (u : Fin n → ℝ) (hU : HasRankLe U n) (hA : IsUnit (contractionMat U u).det) :
    HasSymRankLe (symRetract u U) n := by
  classical
  obtain ⟨b, c, a, ha⟩ := hU
  let B : Matrix (Fin n) (Fin n) ℝ := of fun i l => b l i
  let C : Matrix (Fin n) (Fin n) ℝ := of c
  let d : Fin n → ℝ := fun l => ∑ k, u k * a l k
  have hs (k : Fin n) : U k = B * diagonal (fun l => a l k) * C := by
    exact (funext fun i => funext fun j => ha k i j).trans (slice_factor b c a k)
  have hf : contractionMat U u = B * diagonal d * C := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal, B, C, of_apply]
    simp only [contractionMat, of_apply, ha, d, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro l _
    apply Finset.sum_congr rfl
    intro k _
    ring
  have hu : IsUnit (B.det * (diagonal d).det * C.det) := by
    simpa only [hf, Matrix.det_mul] using hA
  have hB : IsUnit B.det := isUnit_of_mul_isUnit_left (isUnit_of_mul_isUnit_left hu)
  have hC : IsUnit C.det := isUnit_of_mul_isUnit_right hu
  have hm : C * (contractionMat U u)⁻¹ * B = (diagonal d)⁻¹ := by
    rw [hf, Matrix.mul_inv_rev, Matrix.mul_inv_rev]
    simp only [Matrix.mul_assoc, Matrix.nonsing_inv_mul B hB, Matrix.mul_one]
    simp only [← Matrix.mul_assoc, Matrix.mul_nonsing_inv C hC, Matrix.one_mul]
  let e := Ring.inverse d
  have hp (i j k : Fin n) :
      U i * (contractionMat U u)⁻¹ * U j * (contractionMat U u)⁻¹ * U k =
        B * diagonal (fun l => a l i * e l * a l j * e l * a l k) * C := by
    rw [hs i, hs j, hs k]
    calc
      _ = B * diagonal (fun l => a l i) * (C * (contractionMat U u)⁻¹ * B) *
          diagonal (fun l => a l j) * (C * (contractionMat U u)⁻¹ * B) *
          diagonal (fun l => a l k) * C := by simp only [Matrix.mul_assoc]
      _ = B * (diagonal (fun l => a l i) * diagonal e *
          diagonal (fun l => a l j) * diagonal e * diagonal (fun l => a l k)) * C := by
        rw [hm, Matrix.inv_diagonal]
        simp only [Matrix.mul_assoc, e]
      _ = _ := by simp only [Matrix.diagonal_mul_diagonal]
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨fun l => (vecMul u B) l * (C.mulVec u) l * e l * e l, a, ?_⟩
  intro k i j
  dsimp only [symRetract]
  rw [hp, ← mulVec_mulVec, dotProduct_mulVec, ← vecMul_vecMul]
  simp only [dotProduct, vecMul_diagonal]
  apply Finset.sum_congr rfl
  intro l _
  ring

private theorem continuous_contractionMat {n : ℕ} (u : Fin n → ℝ) :
    Continuous (fun U : Tensor3 ℝ n n n => contractionMat U u) := by
  unfold contractionMat
  fun_prop

/-- The rational retraction is continuous wherever its contraction is invertible. -/
theorem continuousAt_symRetract {n : ℕ} (u : Fin n → ℝ) {T : Tensor3 ℝ n n n}
    (hA : IsUnit (contractionMat T u).det) : ContinuousAt (symRetract u) T := by
  have hi : ContinuousAt (fun U : Tensor3 ℝ n n n => (contractionMat U u)⁻¹) T := by
    apply (continuousAt_matrix_inv _ ?_).comp (continuous_contractionMat u).continuousAt
    have he : (Ring.inverse : ℝ → ℝ) = Inv.inv := funext Ring.inverse_eq_inv
    rw [he]
    exact continuousAt_inv₀ hA.ne_zero
  unfold symRetract Matrix.mulVec dotProduct
  refine continuousAt_pi.2 fun k => continuousAt_pi.2 fun i => continuousAt_pi.2 fun j => ?_
  apply tendsto_finsetSum
  intro p _
  apply continuousAt_const.mul
  apply tendsto_finsetSum
  intro q _
  have hp := ((((continuous_apply i).continuousAt.mul hi).mul
    (continuous_apply j).continuousAt).mul hi).mul (continuous_apply k).continuousAt
  have he : Continuous (fun M : Matrix (Fin n) (Fin n) ℝ => M p q) := by fun_prop
  exact (he.continuousAt.comp hp).mul continuousAt_const

/-- Ordinary real border rank at most `n` equals the symmetric bound on the
invertible-slice locus of symmetric tensors. -/
theorem hasRealSymBorderRankLe_of_invertible_slice {n : ℕ} {T : Tensor3 ℝ n n n}
    (u : Fin n → ℝ) (hT : IsSymmetric T) (hA : IsUnit (contractionMat T u).det)
    (hR : HasRealBorderRankLe T n) : HasRealSymBorderRankLe T n := by
  let O : Set (Tensor3 ℝ n n n) := {U | (contractionMat U u).det ≠ 0}
  have ho : IsOpen O := isOpen_ne.preimage (continuous_contractionMat u).matrix_det
  have hc : T ∈ closure ({U : Tensor3 ℝ n n n | HasRankLe U n} ∩ O) :=
    ho.closure_inter ⟨hR, hA.ne_zero⟩
  rw [← symRetract_eq_self_of_isSymmetric u hT hA]
  exact (continuousAt_symRetract u hA).continuousWithinAt.mem_closure hc
    (fun U hU => hasSymRankLe_symRetract_of_hasRankLe u hU.1
      (isUnit_iff_ne_zero.mpr hU.2))

end RealComon444
