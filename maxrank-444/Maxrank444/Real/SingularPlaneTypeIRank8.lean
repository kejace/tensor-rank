module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Maxrank444.Real.SO4SubspaceRank7
import Maxrank444.Real.FactorLemma4RRank8
import Maxrank444.Real.ZeroCornerAndQuatExt
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.MaxRankReal443
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic

/-!
# R38 Theorem 4: Plane Theorem for Types (K) and (I) with Arbitrary 4th Slice `G`

Proves unconditionally (with no `G = I` or `det G ≠ 0` assumption) that any `4 × 4 × 4`
real tensor whose first three slices form a singular 3-space of Type (K) (common kernel
or left-kernel vector) or Type (I) (linear injective kernel map `w_v(v'; 0) = Ψ(v × v')`,
in normal form or arbitrary basis, and up to transposition), together with an arbitrary
fourth matrix `G : Matrix (Fin 4) (Fin 4) ℝ`, has real tensor rank at most `8`.

## Proof architecture

1. **Mode-2 and Mode-3 permutation invariance** (`mode2`, `mode3`, `hasRankLe_mode2`,
   `hasRankLe_mode3`, `hasRankLe_mode2_iff`, `hasRankLe_mode3_iff`).
2. **Type (K)** (`singularPlane_typeK_hasRankLe_eight`,
   `singularPlane_typeK_transpose_hasRankLe_eight`): a common kernel vector `k ≠ 0` makes
   the mode-2 contraction `∑ k_j M_j` have rank at most `1`, closing via the 4×4×3 rank-7
   theorem (`rank_le_eight_of_modeB_combination_of_bound`).
3. **Type (I) normal form** (`singularPlane_typeI_hasRankLe_eight`): in mode 3,
   `det(N_ℓ) = -ρ_R(ℓ) · ρ_C(ℓ)`.
   - Vanishing gradient at `e₃` (`β 3 = 0` or `G 3 0..2 = 0`) gives a rank-`≤ 1` mode-3
     slice `N 3`.
   - Otherwise both `ρ_R, ρ_C` are indefinite.
   - Coprime & non-proportional: `factorLemma_two_indefinite_quadrics_hasRankLe_eight`.
   - Proportional (`ρ_C = α (-ρ_R)`, Family E1): rescaling and shifting `G` puts
     `N_ℓ * diag(1, 1, 1, -1)` into `so(4) ⊕ ℝ · E₃₃`, closing via
     `congruent_so4_plus_rankOne_hasRankLe_eight`.
   - Shared linear factor (Family E2):
     - Subcase `ℓ e₃ ≠ 0` (shared `ℓ₄ + ψ`): unipotent row/column ops and shift reduce to
       `so(3)` (5 rank-1 terms) + 3 explicit rank-1 terms.
     - Subcase `ℓ e₃ = 0` (shared `φ`): unipotent ops and shift reduce to `so(3)` +
       `b δᵀ` + 3 rank-1 terms, solved in 8 terms both when `b × δ ≠ 0` (adapted 5-term
       `so(3)` basis containing `b δᵀ` using `p = b × δ`) and when `b × δ = 0` (merging
       `b δᵀ` with `μ e₃ bᵀ` into a single rank-1 term).
4. **General Type (I) and basis-free closure** (`singularPlane_typeI_raw_hasRankLe_eight`,
   `singularPlane_typeI_general_hasRankLe_eight`,
   `singularPlane_typeI_general_transpose_hasRankLe_eight`,
   `singularPlane_typeI_linear_hasRankLe_eight`):
   - `rank Ψ ≤ 2` (`∃ n ≠ 0, Ψ *ᵥ n = 0`): explicit change of basis creates a mode-3
     `2 × 2` zero corner, closing via `zeroCorner_444_hasRankLe_eight`.
   - `rank Ψ = 3` (`Ψ` injective): left-multiplication reduces `Ψ` to `[I₃; 0]`, closing
     via `singularPlane_typeI_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix

set_option maxHeartbeats 800000

/-! ### Part 1: Mode-2 and Mode-3 Permutation Invariance -/

/-- Mode-2 (column) slice view of `T`: `(mode2 T j) i k = T k i j`. -/
def mode2 {K : Type*} {m n p : ℕ} (T : Tensor3 K m n p) : Tensor3 K m p n :=
  modeB T

/-- Mode-3 (row) slice view of `T`: `(mode3 T i) k j = T k i j`, so
`∑ i, ℓ i • mode3 T i` has rows `ℓ ᵥ* T k`. -/
def mode3 {K : Type*} {m n p : ℕ} (T : Tensor3 K m n p) : Tensor3 K p n m :=
  fun i => Matrix.of fun k j => T k i j

/-- Mode-2 permutation preserves `HasRankLe`. -/
theorem hasRankLe_mode2 {K : Type*} [CommSemiring K] {m n p r : ℕ}
    {T : Tensor3 K m n p} (h : HasRankLe T r) :
    HasRankLe (mode2 T) r :=
  hasRankLe_modeB h

/-- Mode-3 permutation preserves `HasRankLe`. -/
theorem hasRankLe_mode3 {K : Type*} [CommSemiring K] {m n p r : ℕ}
    {T : Tensor3 K m n p} (h : HasRankLe T r) :
    HasRankLe (mode3 T) r := by
  rcases h with ⟨u, v, w, hT⟩
  refine ⟨w, v, u, ?_⟩
  intro i k j
  simp only [mode3, Matrix.of_apply, hT]
  refine Finset.sum_congr rfl fun l _ => ?_
  ring

/-- Mode-2 permutation is an equivalence on `HasRankLe`. -/
theorem hasRankLe_mode2_iff {K : Type*} [CommSemiring K] {m n p r : ℕ}
    (T : Tensor3 K m n p) :
    HasRankLe (mode2 T) r ↔ HasRankLe T r :=
  ⟨fun h => hasRankLe_mode2 h, hasRankLe_mode2⟩

/-- Mode-3 permutation is an equivalence on `HasRankLe`. -/
theorem hasRankLe_mode3_iff {K : Type*} [CommSemiring K] {m n p r : ℕ}
    (T : Tensor3 K m n p) :
    HasRankLe (mode3 T) r ↔ HasRankLe T r :=
  ⟨fun h => hasRankLe_mode3 h, hasRankLe_mode3⟩

/-! ### Part 2: Type (K) — Common Kernel or Left-Kernel Vector -/

/-- **R38 Theorem 4 (Type K):** If `W 0, W 1, W 2 : Matrix (Fin 4) (Fin 4) ℝ` share a
nonzero right kernel vector `k ≠ 0`, then for ANY fourth slice `G` (invertible or not),
`![W 0, W 1, W 2, G]` has real tensor rank at most `8`. -/
theorem singularPlane_typeK_hasRankLe_eight
    (W : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (G : Matrix (Fin 4) (Fin 4) ℝ)
    (k : Fin 4 → ℝ) (hk : k ≠ 0)
    (hker : ∀ i : Fin 3, W i *ᵥ k = 0) :
    HasRankLe (![W 0, W 1, W 2, G] : Tensor3 ℝ 4 4 4) 8 := by
  let T : Tensor3 ℝ 4 4 4 := ![W 0, W 1, W 2, G]
  apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T k hk
  have hcomb :
      (∑ j : Fin 4, k j • modeB T j) = Matrix.vecMulVec (G *ᵥ k) (Pi.single 3 1) := by
    ext i s
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, modeB, Matrix.of_apply,
      Matrix.vecMulVec_apply, Pi.single_apply]
    have hmul : (∑ j : Fin 4, k j * T s i j) = (T s *ᵥ k) i := by
      simp only [Matrix.mulVec, dotProduct]
      refine Finset.sum_congr rfl fun j _ => mul_comm _ _
    rw [hmul]
    fin_cases s
    · simpa [T] using congrFun (hker 0) i
    · simpa [T] using congrFun (hker 1) i
    · simpa [T] using congrFun (hker 2) i
    · simp [T]
  rw [hcomb]
  exact Matrix.rank_vecMulVec_le _ _

/-- **R38 Theorem 4 (Type K, transpose):** If `W 0, W 1, W 2 : Matrix (Fin 4) (Fin 4) ℝ`
share a nonzero left kernel vector `k ≠ 0`, then for ANY fourth slice `G`,
`![W 0, W 1, W 2, G]` has real tensor rank at most `8`. -/
theorem singularPlane_typeK_transpose_hasRankLe_eight
    (W : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (G : Matrix (Fin 4) (Fin 4) ℝ)
    (k : Fin 4 → ℝ) (hk : k ≠ 0)
    (hlker : ∀ i : Fin 3, k ᵥ* W i = 0) :
    HasRankLe (![W 0, W 1, W 2, G] : Tensor3 ℝ 4 4 4) 8 := by
  have htr : HasRankLe (![(W 0)ᵀ, (W 1)ᵀ, (W 2)ᵀ, Gᵀ] : Tensor3 ℝ 4 4 4) 8 :=
    singularPlane_typeK_hasRankLe_eight (fun i => (W i)ᵀ) Gᵀ k hk fun i => by
      rw [Matrix.mulVec_transpose]
      exact hlker i
  convert hasRankLe_transpose htr using 1
  funext s
  fin_cases s <;> simp

/-! ### Part 3: Type (I) Definitions and Algebraic Helpers -/

/-- The `3 × 3` skew-symmetric cross-product matrix `[v]×` satisfying `[v]× *ᵥ w = v × w`. -/
def crossMat (v : Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![    0, -v 2,  v 1;
       v 2,    0, -v 0;
      -v 1,  v 0,    0]

/-- Standard rank-3 embedding `[I₃; 0] : ℝ³ → ℝ⁴`. -/
def psiStd : Matrix (Fin 4) (Fin 3) ℝ :=
  !![1, 0, 0;
     0, 1, 0;
     0, 0, 1;
     0, 0, 0]

/-- General Type (I) slice `w_v = [Ψ * [v]× | β *ᵥ v]`, so `w_v *ᵥ (v'; 0) = Ψ *ᵥ (v × v')`. -/
def typeISlice (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (v : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j =>
    if hj : j.val < 3 then (Ψ * crossMat v) i ⟨j.val, hj⟩ else (β *ᵥ v) i

/-- Type (I) normal-form tensor `![w(e₀), w(e₁), w(e₂), G]` for `Ψ = [I₃; 0]`. -/
def typeINormalTensor (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    Tensor3 ℝ 4 4 4 :=
  ![typeISlice psiStd β (Pi.single 0 1),
    typeISlice psiStd β (Pi.single 1 1),
    typeISlice psiStd β (Pi.single 2 1),
    G]

/-- Type (I) general-`Ψ` tensor `![w(e₀), w(e₁), w(e₂), G]`. -/
def typeIGeneralTensor (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    Tensor3 ℝ 4 4 4 :=
  ![typeISlice Ψ β (Pi.single 0 1),
    typeISlice Ψ β (Pi.single 1 1),
    typeISlice Ψ β (Pi.single 2 1),
    G]

private def cross3 (a d : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![a 1 * d 2 - a 2 * d 1, a 2 * d 0 - a 0 * d 2, a 0 * d 1 - a 1 * d 0]

private def embed3 (v : Fin 3 → ℝ) : Fin 4 → ℝ :=
  ![v 0, v 1, v 2, 0]

private def shearing4 (v : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1, 0, 0, v 0;
     0, 1, 0, v 1;
     0, 0, 1, v 2;
     0, 0, 0,   1]

private def zeroTopBeta (b : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  Matrix.of fun i j => if i = 3 then b j else 0

private def padColZero (M : Matrix (Fin 4) (Fin 3) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j => if hj : j.val < 3 then M i ⟨j.val, hj⟩ else 0

private def truncCol3 (G : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j => if j.val < 3 then G i j else 0

private lemma single_dotProduct_mulVec_single {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ)
    (i j : Fin n) :
    Pi.single i (1 : ℝ) ⬝ᵥ M *ᵥ Pi.single j 1 = M i j := by
  simp [Matrix.mulVec, dotProduct, Pi.single_apply]

private lemma shearing4_mul (u v : Fin 3 → ℝ) :
    shearing4 u * shearing4 v = shearing4 (u + v) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [shearing4, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private lemma shearing4_zero : shearing4 0 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [shearing4]

private lemma shearing4_mul_inv (v : Fin 3 → ℝ) :
    shearing4 v * shearing4 (-v) = 1 := by
  rw [shearing4_mul, add_neg_cancel, shearing4_zero]

private lemma typeISlice_linear (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (v : Fin 3 → ℝ) :
    typeISlice Ψ β v = ∑ k : Fin 3, v k • typeISlice Ψ β (Pi.single k 1) := by
  ext i j
  fin_cases j <;>
    simp [typeISlice, crossMat, Matrix.sum_apply, Matrix.mul_apply, Matrix.mulVec,
      dotProduct, Fin.sum_univ_three] <;> ring

private lemma mul_typeISlice (L : Matrix (Fin 4) (Fin 4) ℝ)
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (v : Fin 3 → ℝ) :
    L * typeISlice Ψ β v = typeISlice (L * Ψ) (L * β) v := by
  ext i j
  fin_cases j <;>
    simp [typeISlice, crossMat, Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

private lemma shearing4_mul_psiStd (v : Fin 3 → ℝ) :
    shearing4 v * psiStd = psiStd := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [shearing4, psiStd, Matrix.mul_apply, Fin.sum_univ_four]

private lemma hasRankLe_of_eight_rankOne
    (T : Tensor3 ℝ 4 4 4)
    (u v : Fin 8 → Fin 4 → ℝ) (c : Fin 4 → Fin 8 → ℝ)
    (h : ∀ k : Fin 4, T k = ∑ l : Fin 8, c k l • Matrix.vecMulVec (u l) (v l)) :
    HasRankLe T 8 := by
  refine ⟨u, v, fun l k => c k l, fun k i j => ?_⟩
  rw [h k]
  simp only [Matrix.sum_apply, Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun l _ => by ring

private lemma hasRankLe_typeINormal_of_slice_shift
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (μ : ℝ) (hμ : μ ≠ 0) (σ : Fin 3 → ℝ)
    (h : HasRankLe (typeINormalTensor β (μ • G - typeISlice psiStd β σ)) 8) :
    HasRankLe (typeINormalTensor β G) 8 := by
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       0, 0, 1, 0;
       μ⁻¹ * σ 0, μ⁻¹ * σ 1, μ⁻¹ * σ 2, μ⁻¹]
  convert hasRankLe_slice_map R h using 1
  funext k
  fin_cases k
  · simp [R, typeINormalTensor, Fin.sum_univ_four]
  · simp [R, typeINormalTensor, Fin.sum_univ_four]
  · simp [R, typeINormalTensor, Fin.sum_univ_four]
  · have hlin := typeISlice_linear psiStd β σ
    rw [Fin.sum_univ_three] at hlin
    ext i j
    simp [R, typeINormalTensor, Fin.sum_univ_four, hlin]
    field_simp [hμ]
    ring

private lemma hasRankLe_typeINormal_of_rowOp
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) (ψ : Fin 3 → ℝ)
    (h : HasRankLe (typeINormalTensor (shearing4 (-ψ) * β) (shearing4 (-ψ) * G)) 8) :
    HasRankLe (typeINormalTensor β G) 8 := by
  convert hasRankLe_mul_left (shearing4 ψ) h using 1
  funext k
  fin_cases k
  · simp [typeINormalTensor, mul_typeISlice, ← Matrix.mul_assoc, shearing4_mul_inv,
      shearing4_mul_psiStd]
  · simp [typeINormalTensor, mul_typeISlice, ← Matrix.mul_assoc, shearing4_mul_inv,
      shearing4_mul_psiStd]
  · simp [typeINormalTensor, mul_typeISlice, ← Matrix.mul_assoc, shearing4_mul_inv,
      shearing4_mul_psiStd]
  · simp [typeINormalTensor, ← Matrix.mul_assoc, shearing4_mul_inv]

private lemma typeISlice_mul_shearing4_skew
    (β : Matrix (Fin 4) (Fin 3) ℝ) (τ v : Fin 3 → ℝ)
    (hβ : ∀ i j : Fin 3, β i.castSucc j = crossMat τ i j) :
    typeISlice psiStd β v * shearing4 τ =
      typeISlice psiStd (zeroTopBeta (fun j => β 3 j)) v := by
  have h00 : β 0 0 = 0 := by simpa [crossMat] using hβ 0 0
  have h01 : β 0 1 = -τ 2 := by simpa [crossMat] using hβ 0 1
  have h02 : β 0 2 = τ 1 := by simpa [crossMat] using hβ 0 2
  have h10 : β 1 0 = τ 2 := by simpa [crossMat] using hβ 1 0
  have h11 : β 1 1 = 0 := by simpa [crossMat] using hβ 1 1
  have h12 : β 1 2 = -τ 0 := by simpa [crossMat] using hβ 1 2
  have h20 : β 2 0 = -τ 1 := by simpa [crossMat] using hβ 2 0
  have h21 : β 2 1 = τ 0 := by simpa [crossMat] using hβ 2 1
  have h22 : β 2 2 = 0 := by simpa [crossMat] using hβ 2 2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeISlice, psiStd, crossMat, shearing4, zeroTopBeta, Matrix.mul_apply,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three,
      h00, h01, h02, h10, h11, h12, h20, h21, h22] <;> ring

private lemma hasRankLe_typeINormal_of_colOp
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 3 → ℝ)
    (hβ : ∀ i j : Fin 3, β i.castSucc j = crossMat τ i j)
    (h : HasRankLe (typeINormalTensor (zeroTopBeta (fun j => β 3 j)) (G * shearing4 τ)) 8) :
    HasRankLe (typeINormalTensor β G) 8 := by
  convert hasRankLe_mul_right (shearing4 (-τ)) h using 1
  funext k
  fin_cases k
  · simp [typeINormalTensor, ← typeISlice_mul_shearing4_skew β τ (Pi.single 0 1) hβ,
      Matrix.mul_assoc, shearing4_mul_inv]
  · simp [typeINormalTensor, ← typeISlice_mul_shearing4_skew β τ (Pi.single 1 1) hβ,
      Matrix.mul_assoc, shearing4_mul_inv]
  · simp [typeINormalTensor, ← typeISlice_mul_shearing4_skew β τ (Pi.single 2 1) hβ,
      Matrix.mul_assoc, shearing4_mul_inv]
  · simp [typeINormalTensor, Matrix.mul_assoc, shearing4_mul_inv]

/-! ### Part 4: `so(3)` Rank-5 Spanning Lemmas and Family E2 Explicit Decompositions -/

private lemma so3_standard_five (w : Fin 3 → ℝ) :
    let u : Fin 5 → Fin 4 → ℝ :=
      ![ ![1, 0, -1, 0], ![1, 0, 1, 0], ![0, 1, -1, 0], ![0, 1, 1, 0], ![1, -1, 0, 0] ]
    let v : Fin 5 → Fin 4 → ℝ :=
      ![ ![1, 0, 1, 0], ![1, 0, -1, 0], ![0, 1, 1, 0], ![0, 1, -1, 0], ![1, 1, 0, 0] ]
    let c : Fin 5 → ℝ :=
      ![(w 1 + w 2) / 2, (-w 1 + w 2) / 2, (-w 0 - w 2) / 2, (w 0 - w 2) / 2, -w 2]
    typeISlice psiStd 0 w = ∑ l : Fin 5, c l • Matrix.vecMulVec (u l) (v l) := by
  intro u v c
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeISlice, psiStd, crossMat, u, v, c, Matrix.sum_apply, Matrix.mul_apply,
      Matrix.vecMulVec_apply, Fin.sum_univ_five, Fin.sum_univ_three] <;> ring

/-- Family E2(ii) normal form (and E2(i) collinear subcase): `β' = 0` and
`G = uG vGᵀ + (g'; 0) e₃ᵀ + g₄ E₃₃`. -/
private lemma hasRankLe_e2_standard_so3
    (b : Fin 3 → ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (uG vG : Fin 4 → ℝ) (g' : Fin 3 → ℝ) (g₄ : ℝ)
    (hG : G = Matrix.vecMulVec uG vG +
      Matrix.vecMulVec (embed3 g') (Pi.single 3 1) +
      g₄ • Matrix.vecMulVec (Pi.single 3 1) (Pi.single 3 1)) :
    HasRankLe (typeINormalTensor (zeroTopBeta b) G) 8 := by
  let u5 : Fin 5 → Fin 4 → ℝ :=
    ![ ![1, 0, -1, 0], ![1, 0, 1, 0], ![0, 1, -1, 0], ![0, 1, 1, 0], ![1, -1, 0, 0] ]
  let v5 : Fin 5 → Fin 4 → ℝ :=
    ![ ![1, 0, 1, 0], ![1, 0, -1, 0], ![0, 1, 1, 0], ![0, 1, -1, 0], ![1, 1, 0, 0] ]
  let u : Fin 8 → Fin 4 → ℝ :=
    ![u5 0, u5 1, u5 2, u5 3, u5 4, Pi.single 3 1, embed3 g', uG]
  let v : Fin 8 → Fin 4 → ℝ :=
    ![v5 0, v5 1, v5 2, v5 3, v5 4, Pi.single 3 1, Pi.single 3 1, vG]
  let cW (w : Fin 3 → ℝ) : Fin 8 → ℝ :=
    ![(w 1 + w 2) / 2, (-w 1 + w 2) / 2, (-w 0 - w 2) / 2, (w 0 - w 2) / 2, -w 2,
      b 0 * w 0 + b 1 * w 1 + b 2 * w 2, 0, 0]
  let c : Fin 4 → Fin 8 → ℝ :=
    ![cW (Pi.single 0 1), cW (Pi.single 1 1), cW (Pi.single 2 1),
      ![0, 0, 0, 0, 0, g₄, 1, 1]]
  apply hasRankLe_of_eight_rankOne _ u v c
  have hslice (w : Fin 3 → ℝ) :
      typeISlice psiStd (zeroTopBeta b) w =
        ∑ l : Fin 8, cW w l • Matrix.vecMulVec (u l) (v l) := by
    have hso := so3_standard_five w
    dsimp only at hso
    have hsplit : typeISlice psiStd (zeroTopBeta b) w =
        typeISlice psiStd 0 w +
        (b 0 * w 0 + b 1 * w 1 + b 2 * w 2) •
          Matrix.vecMulVec (Pi.single 3 1) (Pi.single 3 1) := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [typeISlice, psiStd, zeroTopBeta, Matrix.mulVec, dotProduct,
          Matrix.vecMulVec_apply, Fin.sum_univ_three]
    rw [hsplit, hso]
    simp [Fin.sum_univ_eight, Fin.sum_univ_five, u, v, u5, v5, cW]
  intro k
  fin_cases k
  · simpa [typeINormalTensor, c] using hslice (Pi.single 0 1)
  · simpa [typeINormalTensor, c] using hslice (Pi.single 1 1)
  · simpa [typeINormalTensor, c] using hslice (Pi.single 2 1)
  · simp [typeINormalTensor, c, u, v, Fin.sum_univ_eight]
    rw [hG]
    abel

/-- Generic line-pair `so(3)` determinant identity (Fable R38 `s2` C5–C6): for any
`a, d, p ∈ ℝ³`, the axial vectors of `R₀ - R₁`, `R₂ - R₃`, and
`R₄ - (R₂ + R₃)/2 + (R₀ + R₁)/2` have determinant `(det ![a, d, p]) ^ 2`. -/
private lemma linePair_axial_det (a d p : Fin 3 → ℝ) :
    let R0 := Matrix.vecMulVec a d
    let R1 := Matrix.vecMulVec d a
    let R2 := Matrix.vecMulVec (a + p) (d + p)
    let R3 := Matrix.vecMulVec (d + p) (a + p)
    let R4 := Matrix.vecMulVec p (a + d + p)
    let K0 := R0 - R1
    let K1 := R2 - R3
    let K2 := R4 - (1 / 2 : ℝ) • (R2 + R3) + (1 / 2 : ℝ) • (R0 + R1)
    let M : Matrix (Fin 3) (Fin 3) ℝ :=
      !![K0 2 1, K1 2 1, K2 2 1;
         K0 0 2, K1 0 2, K2 0 2;
         K0 1 0, K1 1 0, K2 1 0]
    M.det = (Matrix.of ![a, d, p]).det ^ 2 := by
  intro R0 R1 R2 R3 R4 K0 K1 K2 M
  simp only [M, K0, K1, K2, R0, R1, R2, R3, R4, Matrix.det_fin_three,
    Matrix.of_apply, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
    Matrix.vecMulVec_apply, Pi.add_apply, smul_eq_mul, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private lemma det_with_cross3 (a d : Fin 3 → ℝ) :
    (Matrix.of ![a, d, cross3 a d]).det =
      (cross3 a d 0) ^ 2 + (cross3 a d 1) ^ 2 + (cross3 a d 2) ^ 2 := by
  simp only [cross3, Matrix.det_fin_three, Matrix.of_apply, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

/-- Adapted 5-term `so(3)` spanning lemma containing `a dᵀ`: whenever `a × d ≠ 0`,
`R₀ = (a;0)(d;0)ᵀ` together with four other rank-1 matrices spans all of `so(3) ⊕ 0`. -/
private lemma so3_adapted_five (a d : Fin 3 → ℝ) (hcross : cross3 a d ≠ 0) :
    let p := cross3 a d
    let u5 : Fin 5 → Fin 4 → ℝ :=
      ![embed3 a, embed3 d, embed3 (a + p), embed3 (d + p), embed3 p]
    let v5 : Fin 5 → Fin 4 → ℝ :=
      ![embed3 d, embed3 a, embed3 (d + p), embed3 (a + p), embed3 (a + d + p)]
    ∀ w : Fin 3 → ℝ, ∃ c : Fin 5 → ℝ,
      typeISlice psiStd 0 w = ∑ l : Fin 5, c l • Matrix.vecMulVec (u5 l) (v5 l) := by
  intro p u5 v5 w
  let R0 := Matrix.vecMulVec a d
  let R1 := Matrix.vecMulVec d a
  let R2 := Matrix.vecMulVec (a + p) (d + p)
  let R3 := Matrix.vecMulVec (d + p) (a + p)
  let R4 := Matrix.vecMulVec p (a + d + p)
  let K0 := R0 - R1
  let K1 := R2 - R3
  let K2 := R4 - (1 / 2 : ℝ) • (R2 + R3) + (1 / 2 : ℝ) • (R0 + R1)
  let M : Matrix (Fin 3) (Fin 3) ℝ :=
    !![K0 2 1, K1 2 1, K2 2 1;
       K0 0 2, K1 0 2, K2 0 2;
       K0 1 0, K1 1 0, K2 1 0]
  have hp_pos : 0 < (p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 := by
    have hex : p 0 ≠ 0 ∨ p 1 ≠ 0 ∨ p 2 ≠ 0 := by
      by_contra! h0
      apply hcross
      ext i; fin_cases i <;> simp [p, h0]
    rcases hex with h0 | h1 | h2
    · nlinarith [sq_pos_of_ne_zero h0, sq_nonneg (p 1), sq_nonneg (p 2)]
    · nlinarith [sq_nonneg (p 0), sq_pos_of_ne_zero h1, sq_nonneg (p 2)]
    · nlinarith [sq_nonneg (p 0), sq_nonneg (p 1), sq_pos_of_ne_zero h2]
  have hMdet : M.det ≠ 0 := by
    have h1 := linePair_axial_det a d p
    have h2 := det_with_cross3 a d
    dsimp only at h1
    rw [h1, h2]
    exact pow_ne_zero 2 hp_pos.ne'
  let α : Fin 3 → ℝ := M⁻¹ *ᵥ w
  have hMα : M *ᵥ α = w := by
    dsimp [α]
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hMdet),
      Matrix.one_mulVec]
  have hα0 : K0 2 1 * α 0 + K1 2 1 * α 1 + K2 2 1 * α 2 = w 0 := by
    simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using congrFun hMα 0
  have hα1 : K0 0 2 * α 0 + K1 0 2 * α 1 + K2 0 2 * α 2 = w 1 := by
    simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using congrFun hMα 1
  have hα2 : K0 1 0 * α 0 + K1 1 0 * α 1 + K2 1 0 * α 2 = w 2 := by
    simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using congrFun hMα 2
  have hK0_sk : K0ᵀ = -K0 := by
    ext r s; fin_cases r <;> fin_cases s <;> simp [K0, R0, R1, Matrix.vecMulVec_apply] <;> ring
  have hK1_sk : K1ᵀ = -K1 := by
    ext r s; fin_cases r <;> fin_cases s <;> simp [K1, R2, R3, Matrix.vecMulVec_apply] <;> ring
  have hK2_sk : K2ᵀ = -K2 := by
    ext r s; fin_cases r <;> fin_cases s <;>
      simp [K2, R0, R1, R2, R3, R4, Matrix.vecMulVec_apply] <;> ring
  have hcomb3 : crossMat w = α 0 • K0 + α 1 • K1 + α 2 • K2 := by
    have hsk (K : Matrix (Fin 3) (Fin 3) ℝ) (hK : Kᵀ = -K) :
        K 0 0 = 0 ∧ K 1 1 = 0 ∧ K 2 2 = 0 ∧
        K 0 1 = -K 1 0 ∧ K 2 0 = -K 0 2 ∧ K 1 2 = -K 2 1 := by
      have hd (r : Fin 3) : K r r = 0 := by
        have := congrFun (congrFun hK r) r
        simp only [Matrix.transpose_apply, Matrix.neg_apply] at this; linarith
      have hs (r s : Fin 3) : K s r = -K r s := by
        have := congrFun (congrFun hK r) s
        simpa only [Matrix.transpose_apply, Matrix.neg_apply] using this
      exact ⟨hd 0, hd 1, hd 2, hs 1 0, hs 0 2, hs 2 1⟩
    obtain ⟨k000, k011, k022, k001, k020, k012⟩ := hsk K0 hK0_sk
    obtain ⟨k100, k111, k122, k101, k120, k112⟩ := hsk K1 hK1_sk
    obtain ⟨k200, k211, k222, k201, k220, k212⟩ := hsk K2 hK2_sk
    ext r s
    fin_cases r <;> fin_cases s <;>
      simp [crossMat, k000, k011, k022, k001, k020, k012,
        k100, k111, k122, k101, k120, k112,
        k200, k211, k222, k201, k220, k212] <;> linarith
  refine ⟨![α 0 + α 2 / 2, -α 0 + α 2 / 2, α 1 - α 2 / 2, -α 1 - α 2 / 2, α 2], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeISlice, psiStd, hcomb3, K0, K1, K2, R0, R1, R2, R3, R4, u5, v5, embed3,
      Matrix.sum_apply, Matrix.mul_apply, Matrix.vecMulVec_apply,
      Fin.sum_univ_five, Fin.sum_univ_three] <;> ring

/-! ### Part 5: Mode-3 Determinant Formula and Indefiniteness -/

/-- Exact mode-3 determinant identity (Fable R38 `s2` A4): for `N = mode3 (typeINormalTensor β G)`,
`det (∑ ℓ_k N_k) = - (ℓᵀ (G Π) ℓ) · (ℓᵀ [β | 0] ℓ)`. -/
private lemma mode3_typeINormal_det
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) (ℓ : Fin 4 → ℝ) :
    (∑ k : Fin 4, ℓ k • mode3 (typeINormalTensor β G) k).det =
      quadEval (-truncCol3 G) ℓ * quadEval (padColZero β) ℓ := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
    quadEval, Matrix.mulVec, dotProduct,
    truncCol3, padColZero, mode3, typeINormalTensor, typeISlice, psiStd, crossMat,
    Matrix.sum_apply, Matrix.smul_apply, Matrix.mul_apply, Matrix.of_apply,
    Fin.sum_univ_three, smul_eq_mul, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    Pi.single_apply]
  norm_num
  ring

private lemma quadEval_indefinite_of_lastRow_ne_zero
    (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hcol : ∀ i : Fin 4, Q i 3 = 0)
    (hrow : ∃ j : Fin 3, Q 3 j.castSucc ≠ 0) :
    (∃ x, 0 < quadEval Q x) ∧ (∃ y, quadEval Q y < 0) := by
  obtain ⟨j, hj⟩ := hrow
  have heval (t : ℝ) :
      quadEval Q (Pi.single j.castSucc 1 + t • Pi.single 3 1) =
        Q j.castSucc j.castSucc + t * Q 3 j.castSucc := by
    simp only [quadEval, Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul, single_dotProduct_mulVec_single, hcol]
    ring
  refine ⟨⟨Pi.single j.castSucc 1 + ((1 - Q j.castSucc j.castSucc) / Q 3 j.castSucc) • Pi.single 3 1, ?_⟩,
          ⟨Pi.single j.castSucc 1 + ((-1 - Q j.castSucc j.castSucc) / Q 3 j.castSucc) • Pi.single 3 1, ?_⟩⟩
  · rw [heval, div_mul_cancel₀ _ hj]; linarith
  · rw [heval, div_mul_cancel₀ _ hj]; linarith

private lemma quadEval_eq_zero_imp_skew (M : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ c : Fin 4 → ℝ, quadEval M c = 0) : Mᵀ = -M := by
  have hdiag (i : Fin 4) : M i i = 0 := by
    have := h (Pi.single i 1)
    rwa [quadEval, single_dotProduct_mulVec_single] at this
  ext i j
  simp only [Matrix.transpose_apply, Matrix.neg_apply]
  have hij := h (Pi.single i 1 + Pi.single j 1)
  simp only [quadEval, Matrix.mulVec_add, dotProduct_add, add_dotProduct,
    single_dotProduct_mulVec_single, hdiag i, hdiag j] at hij
  linarith

private lemma quadEval_top3_eq_zero_imp_crossMat (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ c : Fin 4 → ℝ, c 3 = 0 → quadEval Q c = 0) :
    ∃ σ : Fin 3 → ℝ, ∀ i j : Fin 3, Q i.castSucc j.castSucc = crossMat σ i j := by
  have hdiag (i : Fin 3) : Q i.castSucc i.castSucc = 0 := by
    have hc3 : (Pi.single i.castSucc (1 : ℝ) : Fin 4 → ℝ) 3 = 0 := by fin_cases i <;> simp
    have := h (Pi.single i.castSucc 1) hc3
    rwa [quadEval, single_dotProduct_mulVec_single] at this
  have hskew (i j : Fin 3) : Q i.castSucc j.castSucc + Q j.castSucc i.castSucc = 0 := by
    have hc3 : (Pi.single i.castSucc (1 : ℝ) + Pi.single j.castSucc 1 : Fin 4 → ℝ) 3 = 0 := by
      fin_cases i <;> fin_cases j <;> simp
    have hij := h (Pi.single i.castSucc 1 + Pi.single j.castSucc 1) hc3
    simp only [quadEval, Matrix.mulVec_add, dotProduct_add, add_dotProduct,
      single_dotProduct_mulVec_single, hdiag i, hdiag j] at hij
    linarith
  have hd0 : Q 0 0 = 0 := hdiag 0
  have hd1 : Q 1 1 = 0 := hdiag 1
  have hd2 : Q 2 2 = 0 := hdiag 2
  have hs01 : Q 0 1 + Q 1 0 = 0 := hskew 0 1
  have hs02 : Q 0 2 + Q 2 0 = 0 := hskew 0 2
  have hs12 : Q 1 2 + Q 2 1 = 0 := hskew 1 2
  refine ⟨![Q 2 1, Q 0 2, Q 1 0], fun i j => ?_⟩
  fin_cases i <;> fin_cases j <;> simp [crossMat] <;> linarith

private lemma quadEval_rowOp_pullback (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hcol : ∀ i : Fin 4, Q i 3 = 0) (ψ : Fin 3 → ℝ) (c : Fin 4 → ℝ) :
    quadEval (shearing4 (-ψ) * Q) c = quadEval Q ((shearing4 (-ψ))ᵀ *ᵥ c) := by
  have hQ : Q * (shearing4 (-ψ))ᵀ = Q := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [shearing4, Matrix.mul_apply, Fin.sum_univ_four, hcol]
  have hPQ : shearing4 (-ψ) * Q = shearing4 (-ψ) * (Q * (shearing4 (-ψ))ᵀ) := by
    rw [hQ]
  rw [hPQ]
  unfold quadEval
  rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
    ← Matrix.mulVec_mulVec]

private lemma linearMap_eval_four (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (c : Fin 4 → ℝ) :
    ℓ c = c 0 * ℓ (Pi.single 0 1) + c 1 * ℓ (Pi.single 1 1) +
          c 2 * ℓ (Pi.single 2 1) + c 3 * ℓ (Pi.single 3 1) := by
  have hc : c = ∑ i : Fin 4, c i • Pi.single i (1 : ℝ) := by
    ext j; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hc]
  simp [Fin.sum_univ_four, smul_eq_mul]

private lemma factor_eval_at_e3 (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hcol : ∀ i : Fin 4, Q i 3 = 0)
    (ℓ m : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (hQ : ∀ c : Fin 4 → ℝ, quadEval Q c = ℓ c * m c) :
    ℓ (Pi.single 3 1) * m (Pi.single 3 1) = 0 ∧
    ∀ j : Fin 3,
      Q 3 j.castSucc =
        ℓ (Pi.single 3 1) * m (Pi.single j.castSucc 1) +
        m (Pi.single 3 1) * ℓ (Pi.single j.castSucc 1) := by
  have h3 : ℓ (Pi.single 3 1) * m (Pi.single 3 1) = 0 := by
    rw [← hQ (Pi.single 3 1), quadEval, single_dotProduct_mulVec_single, hcol]
  refine ⟨h3, fun j => ?_⟩
  have h0 : Q j.castSucc j.castSucc =
      ℓ (Pi.single j.castSucc 1) * m (Pi.single j.castSucc 1) := by
    simpa [quadEval, single_dotProduct_mulVec_single] using hQ (Pi.single j.castSucc 1)
  have h1 := hQ (Pi.single j.castSucc 1 + Pi.single 3 1)
  simp only [quadEval, Matrix.mulVec_add, dotProduct_add, add_dotProduct, map_add,
    single_dotProduct_mulVec_single, hcol] at h1
  linarith

/-! ### Part 6: Type (I) Normal Form — Complete Case Split (R38 Theorem 4) -/

/-- Family E1 closure: when `ρ_C = α · (-ρ_R)` with `α ≠ 0`, `typeINormalTensor β G`
reduces in mode 3 to `(so(4) ⊕ ℝ · E₃₃) * diag(1, 1, 1, -1)` and has rank `≤ 8`. -/
private lemma hasRankLe_typeINormal_E1
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (α : ℝ) (hα : α ≠ 0)
    (hprop : ∀ c : Fin 4 → ℝ, quadEval (padColZero β) c = α * quadEval (-truncCol3 G) c) :
    HasRankLe (typeINormalTensor β G) 8 := by
  let μ : ℝ := -α
  have hμ : μ ≠ 0 := neg_ne_zero.mpr hα
  let M : Matrix (Fin 4) (Fin 4) ℝ := truncCol3 (μ • G) - padColZero β
  have hMquad : ∀ c : Fin 4 → ℝ, quadEval M c = 0 := by
    intro c
    have h1 := hprop c
    have hM_eval : quadEval M c = μ * quadEval (truncCol3 G) c - quadEval (padColZero β) c := by
      have hsc : truncCol3 (μ • G) = μ • truncCol3 G := by
        ext i j; by_cases hj : j.val < 3 <;> simp [truncCol3, hj]
      simp only [M, hsc, quadEval, Matrix.sub_mulVec, Matrix.smul_mulVec, dotProduct_sub,
        dotProduct_smul, smul_eq_mul]
    have hneg : quadEval (-truncCol3 G) c = -quadEval (truncCol3 G) c := by
      simp [quadEval, Matrix.neg_mulVec, dotProduct_neg]
    rw [hM_eval, h1, hneg]
    dsimp [μ]
    ring
  have hMskew : Mᵀ = -M := quadEval_eq_zero_imp_skew M hMquad
  have hMcol3 (i : Fin 4) : M i 3 = 0 := by simp [M, truncCol3, padColZero]
  have hMrow3 (j : Fin 4) : M 3 j = 0 := by
    have := congrFun (congrFun hMskew j) 3
    simp only [Matrix.transpose_apply, Matrix.neg_apply, hMcol3 j, neg_zero] at this
    exact this
  let σ : Fin 3 → ℝ := ![M 2 1, M 0 2, M 1 0]
  let G₂ : Matrix (Fin 4) (Fin 4) ℝ := μ • G - typeISlice psiStd β σ
  apply hasRankLe_typeINormal_of_slice_shift β G μ hμ σ
  have hG₂_eq : ∀ (i : Fin 4) (j : Fin 3), G₂ i j.castSucc = β i j := by
    have hMdiag (i : Fin 4) : M i i = 0 := by
      have := congrFun (congrFun hMskew i) i
      simp only [Matrix.transpose_apply, Matrix.neg_apply] at this; linarith
    have hMswap (i j : Fin 4) : M j i = -M i j := by
      have := congrFun (congrFun hMskew i) j
      simpa only [Matrix.transpose_apply, Matrix.neg_apply] using this
    intro i j
    have hMij : M i j.castSucc = μ * G i j.castSucc - β i j := by
      fin_cases j <;> simp [M, truncCol3, padColZero]
    have hslice : typeISlice psiStd β σ i j.castSucc = M i j.castSucc := by
      have hd0 := hMdiag 0; have hd1 := hMdiag 1; have hd2 := hMdiag 2
      have hs01 := hMswap 0 1; have hs02 := hMswap 0 2; have hs12 := hMswap 1 2
      have hr0 := hMrow3 0; have hr1 := hMrow3 1; have hr2 := hMrow3 2
      fin_cases i <;> fin_cases j <;>
        simp [typeISlice, psiStd, crossMat, σ, Matrix.mul_apply, Fin.sum_univ_three,
          hd0, hd1, hd2, hs01, hs02, hs12, hr0, hr1, hr2]
    change μ * G i j.castSucc - typeISlice psiStd β σ i j.castSucc = β i j
    rw [hslice, hMij]; ring
  have hG₂_0 (i : Fin 4) : G₂ i 0 = β i 0 := hG₂_eq i 0
  have hG₂_1 (i : Fin 4) : G₂ i 1 = β i 1 := hG₂_eq i 1
  have hG₂_2 (i : Fin 4) : G₂ i 2 = β i 2 := hG₂_eq i 2
  rw [← hasRankLe_mode3_iff]
  let N₂ : Tensor3 ℝ 4 4 4 := mode3 (typeINormalTensor β G₂)
  let D : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, 1, 1, -1]
  let g : Fin 4 → ℝ := fun i => G₂ i 3
  let S : Tensor3 ℝ 4 4 4 :=
    fun i => N₂ i * D + g i • Matrix.vecMulVec (Pi.single 3 1) (Pi.single 3 1)
  apply congruent_so4_plus_rankOne_hasRankLe_eight N₂ 1 D S
    (Pi.single 3 1) (Pi.single 3 1) (fun i => -g i)
  · intro i
    ext k j
    fin_cases i <;> fin_cases k <;> fin_cases j <;>
      simp [S, N₂, D, g, mode3, typeINormalTensor, typeISlice, psiStd, crossMat,
        Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply,
        Fin.sum_univ_four, Fin.sum_univ_three, hG₂_0, hG₂_1, hG₂_2]
  · intro i
    have hDD : D * D = 1 := by
      ext r s; fin_cases r <;> fin_cases s <;> simp [D, Matrix.mul_apply, Fin.sum_univ_four]
    simp only [S, Matrix.one_mul, neg_smul, add_neg_cancel_right, Matrix.mul_assoc, hDD,
      Matrix.mul_one]

/-- Family E2 closure when `ℓ (e₃) ≠ 0` (shared factor `ℓ₄ + ψ`). -/
private lemma hasRankLe_typeINormal_E2ii
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hQR : ∀ c : Fin 4 → ℝ, quadEval (truncCol3 G) c = ℓ c * m₁ c)
    (hQC : ∀ c : Fin 4 → ℝ, quadEval (padColZero β) c = ℓ c * m₂ c)
    (hℓ3 : ℓ (Pi.single 3 1) ≠ 0) :
    HasRankLe (typeINormalTensor β G) 8 := by
  let ψ : Fin 3 → ℝ := fun j => ℓ (Pi.single j.castSucc 1) / ℓ (Pi.single 3 1)
  apply hasRankLe_typeINormal_of_rowOp β G ψ
  let β₁ := shearing4 (-ψ) * β
  let G₁ := shearing4 (-ψ) * G
  have hℓ_pull (c : Fin 4 → ℝ) (hc3 : c 3 = 0) : ℓ ((shearing4 (-ψ))ᵀ *ᵥ c) = 0 := by
    rw [linearMap_eval_four]
    simp only [shearing4, Matrix.mulVec, dotProduct, Matrix.transpose_apply,
      Fin.sum_univ_four, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply, hc3]
    dsimp [ψ]
    field_simp [hℓ3]
    ring
  have hβ₁_pad : padColZero β₁ = shearing4 (-ψ) * padColZero β := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [β₁, padColZero, shearing4, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four]
  have hG₁_tr : truncCol3 G₁ = shearing4 (-ψ) * truncCol3 G := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [G₁, truncCol3, shearing4, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four]
  obtain ⟨τ, hτ⟩ := quadEval_top3_eq_zero_imp_crossMat (padColZero β₁) fun c hc3 => by
    rw [hβ₁_pad, quadEval_rowOp_pullback _ (fun i => by simp [padColZero]), hQC, hℓ_pull c hc3,
      zero_mul]
  obtain ⟨σ, hσ⟩ := quadEval_top3_eq_zero_imp_crossMat (truncCol3 G₁) fun c hc3 => by
    rw [hG₁_tr, quadEval_rowOp_pullback _ (fun i => by simp [truncCol3]), hQR, hℓ_pull c hc3,
      zero_mul]
  have hβ₁_skew : ∀ i j : Fin 3, β₁ i.castSucc j = crossMat τ i j := fun i j => by
    have := hτ i j
    fin_cases j <;> simpa [padColZero] using this
  apply hasRankLe_typeINormal_of_colOp β₁ G₁ τ hβ₁_skew
  let b : Fin 3 → ℝ := fun j => β₁ 3 j
  let G₂ : Matrix (Fin 4) (Fin 4) ℝ := G₁ * shearing4 τ
  apply hasRankLe_typeINormal_of_slice_shift (zeroTopBeta b) G₂ 1 one_ne_zero σ
  let G₃ : Matrix (Fin 4) (Fin 4) ℝ := (1 : ℝ) • G₂ - typeISlice psiStd (zeroTopBeta b) σ
  let g' : Fin 3 → ℝ := fun i => G₃ i.castSucc 3
  let G₄ : Fin 3 → ℝ := fun j => G₃ 3 j.castSucc
  apply hasRankLe_e2_standard_so3 b G₃ (Pi.single 3 1) (embed3 G₄) g' (G₃ 3 3)
  have hG₃_top (i j : Fin 3) : G₃ i.castSucc j.castSucc = 0 := by
    have h1 : G₂ i.castSucc j.castSucc = G₁ i.castSucc j.castSucc := by
      fin_cases j <;> simp [G₂, shearing4, Matrix.mul_apply, Fin.sum_univ_four]
    have h2 : G₁ i.castSucc j.castSucc = crossMat σ i j := by
      have := hσ i j; fin_cases j <;> simpa [truncCol3] using this
    have h3 : typeISlice psiStd (zeroTopBeta b) σ i.castSucc j.castSucc = crossMat σ i j := by
      fin_cases i <;> fin_cases j <;>
        simp [typeISlice, psiStd, crossMat, Matrix.mul_apply, Fin.sum_univ_three]
    change 1 * G₂ i.castSucc j.castSucc -
      typeISlice psiStd (zeroTopBeta b) σ i.castSucc j.castSucc = 0
    rw [one_mul, h1, h2, h3, sub_self]
  have h00 : G₃ 0 0 = 0 := hG₃_top 0 0
  have h01 : G₃ 0 1 = 0 := hG₃_top 0 1
  have h02 : G₃ 0 2 = 0 := hG₃_top 0 2
  have h10 : G₃ 1 0 = 0 := hG₃_top 1 0
  have h11 : G₃ 1 1 = 0 := hG₃_top 1 1
  have h12 : G₃ 1 2 = 0 := hG₃_top 1 2
  have h20 : G₃ 2 0 = 0 := hG₃_top 2 0
  have h21 : G₃ 2 1 = 0 := hG₃_top 2 1
  have h22 : G₃ 2 2 = 0 := hG₃_top 2 2
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    simp [g', G₄, embed3, h00, h01, h02, h10, h11, h12, h20, h21, h22]

/-- Family E2 closure when `ℓ (e₃) = 0` (shared factor `φ(ℓ')`). -/
private lemma hasRankLe_typeINormal_E2i
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hQR : ∀ c : Fin 4 → ℝ, quadEval (truncCol3 G) c = ℓ c * m₁ c)
    (hQC : ∀ c : Fin 4 → ℝ, quadEval (padColZero β) c = ℓ c * m₂ c)
    (hℓ3 : ℓ (Pi.single 3 1) = 0)
    (hβ4 : ∃ j : Fin 3, β 3 j ≠ 0) :
    HasRankLe (typeINormalTensor β G) 8 := by
  have hC3 := (factor_eval_at_e3 (padColZero β) (fun i => by simp [padColZero]) ℓ m₂ hQC).2
  have hR3 := (factor_eval_at_e3 (truncCol3 G) (fun i => by simp [truncCol3]) ℓ m₁ hQR).2
  have hm2_3 : m₂ (Pi.single 3 1) ≠ 0 := by
    intro h0
    obtain ⟨j₀, hj₀⟩ := hβ4
    have h := hC3 j₀
    rw [hℓ3, h0, zero_mul, zero_mul, add_zero] at h
    have hpad : padColZero β 3 j₀.castSucc = β 3 j₀ := by fin_cases j₀ <;> simp [padColZero]
    rw [hpad] at h
    exact hj₀ h
  let b : Fin 3 → ℝ := fun j => β 3 j
  have hℓ_eq (j : Fin 3) : m₂ (Pi.single 3 1) * ℓ (Pi.single j.castSucc 1) = b j := by
    have h := hC3 j
    rw [hℓ3, zero_mul, zero_add] at h
    have hpad : padColZero β 3 j.castSucc = b j := by fin_cases j <;> simp [padColZero, b]
    rw [hpad] at h
    exact h.symm
  let μ : ℝ := m₁ (Pi.single 3 1) / m₂ (Pi.single 3 1)
  have hG3_eq (j : Fin 3) : G 3 j.castSucc = μ * b j := by
    have h := hR3 j
    rw [hℓ3, zero_mul, zero_add] at h
    have htr : truncCol3 G 3 j.castSucc = G 3 j.castSucc := by fin_cases j <;> simp [truncCol3]
    rw [htr] at h
    rw [h, ← hℓ_eq j]
    dsimp [μ]
    field_simp [hm2_3]
  let ψC : Fin 3 → ℝ := fun j => m₂ (Pi.single j.castSucc 1) / m₂ (Pi.single 3 1)
  let δ : Fin 3 → ℝ :=
    fun j => m₁ (Pi.single j.castSucc 1) / m₂ (Pi.single 3 1) - μ * ψC j
  apply hasRankLe_typeINormal_of_rowOp β G ψC
  let β₁ := shearing4 (-ψC) * β
  let G₁ := shearing4 (-ψC) * G
  have hβ₁_row3 (j : Fin 3) : β₁ 3 j = b j := by
    fin_cases j <;> simp [β₁, b, shearing4, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  have hG₁_row3 (j : Fin 3) : G₁ 3 j.castSucc = μ * b j := by
    have h1 : G₁ 3 j.castSucc = G 3 j.castSucc := by
      fin_cases j <;> simp [G₁, shearing4, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
    rw [h1, hG3_eq j]
  have hm2_pull (c : Fin 4 → ℝ) (hc3 : c 3 = 0) :
      m₂ ((shearing4 (-ψC))ᵀ *ᵥ c) = 0 := by
    rw [linearMap_eval_four]
    simp only [shearing4, Matrix.mulVec, dotProduct, Matrix.transpose_apply,
      Fin.sum_univ_four, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply, hc3]
    dsimp [ψC]
    field_simp [hm2_3]
    ring
  have hℓ_pull (c : Fin 4 → ℝ) :
      m₂ (Pi.single 3 1) * ℓ ((shearing4 (-ψC))ᵀ *ᵥ c) =
        c 0 * b 0 + c 1 * b 1 + c 2 * b 2 := by
    rw [linearMap_eval_four ℓ, hℓ3, mul_zero, add_zero]
    simp only [shearing4, Matrix.mulVec, dotProduct, Matrix.transpose_apply,
      Fin.sum_univ_four, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply]
    have h0 : m₂ (Pi.single 3 1) * ℓ (Pi.single 0 1) = b 0 := hℓ_eq 0
    have h1 : m₂ (Pi.single 3 1) * ℓ (Pi.single 1 1) = b 1 := hℓ_eq 1
    have h2 : m₂ (Pi.single 3 1) * ℓ (Pi.single 2 1) = b 2 := hℓ_eq 2
    linear_combination c 0 * h0 + c 1 * h1 + c 2 * h2
  have hm1_pull (c : Fin 4 → ℝ) (hc3 : c 3 = 0) :
      m₁ ((shearing4 (-ψC))ᵀ *ᵥ c) / m₂ (Pi.single 3 1) =
        c 0 * δ 0 + c 1 * δ 1 + c 2 * δ 2 := by
    rw [linearMap_eval_four m₁]
    simp only [shearing4, Matrix.mulVec, dotProduct, Matrix.transpose_apply,
      Fin.sum_univ_four, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply, hc3]
    dsimp [δ, μ, ψC]
    field_simp [hm2_3]
    ring
  have hβ₁_pad : padColZero β₁ = shearing4 (-ψC) * padColZero β := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [β₁, padColZero, shearing4, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four]
  have hG₁_tr : truncCol3 G₁ = shearing4 (-ψC) * truncCol3 G := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [G₁, truncCol3, shearing4, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four]
  obtain ⟨τ, hτ⟩ := quadEval_top3_eq_zero_imp_crossMat (padColZero β₁) fun c hc3 => by
    rw [hβ₁_pad, quadEval_rowOp_pullback _ (fun i => by simp [padColZero]), hQC,
      hm2_pull c hc3, mul_zero]
  have hβ₁_skew : ∀ i j : Fin 3, β₁ i.castSucc j = crossMat τ i j := fun i j => by
    have := hτ i j; fin_cases j <;> simpa [padColZero] using this
  let Qdiff : Matrix (Fin 4) (Fin 4) ℝ :=
    truncCol3 G₁ - Matrix.vecMulVec (embed3 b) (embed3 δ)
  obtain ⟨σ, hσ⟩ := quadEval_top3_eq_zero_imp_crossMat Qdiff fun c hc3 => by
    have hdiff_eval :
        quadEval Qdiff c =
          quadEval (truncCol3 G₁) c -
          (c 0 * b 0 + c 1 * b 1 + c 2 * b 2) * (c 0 * δ 0 + c 1 * δ 1 + c 2 * δ 2) := by
      dsimp only [Qdiff]
      rw [quadEval, Matrix.sub_mulVec, dotProduct_sub]
      change quadEval (truncCol3 G₁) c -
        c ⬝ᵥ Matrix.vecMulVec (embed3 b) (embed3 δ) *ᵥ c = _
      congr 1
      simp only [Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, embed3,
        Fin.sum_univ_four, Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val]
      ring
    have hL := hℓ_pull c
    have hM := hm1_pull c hc3
    rw [hdiff_eval, hG₁_tr, quadEval_rowOp_pullback _ (fun i => by simp [truncCol3]), hQR,
      ← hL, ← hM]
    field_simp [hm2_3]
    ring
  apply hasRankLe_typeINormal_of_colOp β₁ G₁ τ hβ₁_skew
  have hβ₁_eq : zeroTopBeta (fun j => β₁ 3 j) = zeroTopBeta b := by
    ext i j; simp [zeroTopBeta, hβ₁_row3]
  rw [hβ₁_eq]
  let G₂ : Matrix (Fin 4) (Fin 4) ℝ := G₁ * shearing4 τ
  apply hasRankLe_typeINormal_of_slice_shift (zeroTopBeta b) G₂ 1 one_ne_zero σ
  let G₃ : Matrix (Fin 4) (Fin 4) ℝ := (1 : ℝ) • G₂ - typeISlice psiStd (zeroTopBeta b) σ
  let g' : Fin 3 → ℝ := fun i => G₃ i.castSucc 3
  have hG₃_top (i j : Fin 3) : G₃ i.castSucc j.castSucc = b i * δ j := by
    have h1 : G₂ i.castSucc j.castSucc = G₁ i.castSucc j.castSucc := by
      fin_cases j <;> simp [G₂, shearing4, Matrix.mul_apply, Fin.sum_univ_four]
    have h2 : G₁ i.castSucc j.castSucc - b i * δ j = crossMat σ i j := by
      have := hσ i j
      fin_cases i <;> fin_cases j <;>
        simpa [Qdiff, truncCol3, embed3, Matrix.vecMulVec_apply] using this
    have h3 : typeISlice psiStd (zeroTopBeta b) σ i.castSucc j.castSucc = crossMat σ i j := by
      fin_cases i <;> fin_cases j <;>
        simp [typeISlice, psiStd, crossMat, Matrix.mul_apply, Fin.sum_univ_three]
    change 1 * G₂ i.castSucc j.castSucc -
      typeISlice psiStd (zeroTopBeta b) σ i.castSucc j.castSucc = b i * δ j
    rw [one_mul, h1, h3]
    linarith
  have hG₃_bot (j : Fin 3) : G₃ 3 j.castSucc = μ * b j := by
    have h1 : G₂ 3 j.castSucc = G₁ 3 j.castSucc := by
      fin_cases j <;> simp [G₂, shearing4, Matrix.mul_apply, Fin.sum_univ_four]
    have h3 : typeISlice psiStd (zeroTopBeta b) σ 3 j.castSucc = 0 := by
      fin_cases j <;> simp [typeISlice, psiStd, Matrix.mul_apply, Fin.sum_univ_three]
    change 1 * G₂ 3 j.castSucc - typeISlice psiStd (zeroTopBeta b) σ 3 j.castSucc = μ * b j
    rw [one_mul, h1, h3, sub_zero, hG₁_row3 j]
  have ht00 : G₃ 0 0 = b 0 * δ 0 := hG₃_top 0 0
  have ht01 : G₃ 0 1 = b 0 * δ 1 := hG₃_top 0 1
  have ht02 : G₃ 0 2 = b 0 * δ 2 := hG₃_top 0 2
  have ht10 : G₃ 1 0 = b 1 * δ 0 := hG₃_top 1 0
  have ht11 : G₃ 1 1 = b 1 * δ 1 := hG₃_top 1 1
  have ht12 : G₃ 1 2 = b 1 * δ 2 := hG₃_top 1 2
  have ht20 : G₃ 2 0 = b 2 * δ 0 := hG₃_top 2 0
  have ht21 : G₃ 2 1 = b 2 * δ 1 := hG₃_top 2 1
  have ht22 : G₃ 2 2 = b 2 * δ 2 := hG₃_top 2 2
  have hb0 : G₃ 3 0 = μ * b 0 := hG₃_bot 0
  have hb1 : G₃ 3 1 = μ * b 1 := hG₃_bot 1
  have hb2 : G₃ 3 2 = μ * b 2 := hG₃_bot 2
  by_cases hcross : cross3 b δ ≠ 0
  · -- Generic subcase `b × δ ≠ 0`: adapted 5-term `so(3)` basis containing `b δᵀ` + 3 rank-1 terms.
    let p := cross3 b δ
    let u5 : Fin 5 → Fin 4 → ℝ :=
      ![embed3 b, embed3 δ, embed3 (b + p), embed3 (δ + p), embed3 p]
    let v5 : Fin 5 → Fin 4 → ℝ :=
      ![embed3 δ, embed3 b, embed3 (δ + p), embed3 (b + p), embed3 (b + δ + p)]
    obtain ⟨c0, hc0⟩ := so3_adapted_five b δ hcross (Pi.single 0 1)
    obtain ⟨c1, hc1⟩ := so3_adapted_five b δ hcross (Pi.single 1 1)
    obtain ⟨c2, hc2⟩ := so3_adapted_five b δ hcross (Pi.single 2 1)
    let u : Fin 8 → Fin 4 → ℝ :=
      ![u5 0, u5 1, u5 2, u5 3, u5 4, Pi.single 3 1, embed3 g', Pi.single 3 1]
    let v : Fin 8 → Fin 4 → ℝ :=
      ![v5 0, v5 1, v5 2, v5 3, v5 4, Pi.single 3 1, Pi.single 3 1, embed3 b]
    let c : Fin 4 → Fin 8 → ℝ :=
      ![ ![c0 0, c0 1, c0 2, c0 3, c0 4, b 0, 0, 0],
         ![c1 0, c1 1, c1 2, c1 3, c1 4, b 1, 0, 0],
         ![c2 0, c2 1, c2 2, c2 3, c2 4, b 2, 0, 0],
         ![1,    0,    0,    0,    0,    G₃ 3 3, 1, μ] ]
    apply hasRankLe_of_eight_rankOne _ u v c
    have hsplit (j : Fin 3) :
        typeISlice psiStd (zeroTopBeta b) (Pi.single j 1) =
          typeISlice psiStd 0 (Pi.single j 1) +
          b j • Matrix.vecMulVec (Pi.single 3 1) (Pi.single 3 1) := by
      ext r s
      fin_cases j <;> fin_cases r <;> fin_cases s <;>
        simp [typeISlice, psiStd, zeroTopBeta, Matrix.mulVec, dotProduct,
          Matrix.vecMulVec_apply, Fin.sum_univ_three]
    intro k
    fin_cases k
    · change typeISlice psiStd (zeroTopBeta b) (Pi.single 0 1) = _
      rw [hsplit 0, hc0]
      simp [c, u, v, u5, v5, p, Fin.sum_univ_eight, Fin.sum_univ_five]
    · change typeISlice psiStd (zeroTopBeta b) (Pi.single 1 1) = _
      rw [hsplit 1, hc1]
      simp [c, u, v, u5, v5, p, Fin.sum_univ_eight, Fin.sum_univ_five]
    · change typeISlice psiStd (zeroTopBeta b) (Pi.single 2 1) = _
      rw [hsplit 2, hc2]
      simp [c, u, v, u5, v5, p, Fin.sum_univ_eight, Fin.sum_univ_five]
    · change G₃ = _
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [c, u, v, u5, v5, embed3, g', Fin.sum_univ_eight,
          Matrix.sum_apply, Matrix.vecMulVec_apply,
          ht00, ht01, ht02, ht10, ht11, ht12, ht20, ht21, ht22, hb0, hb1, hb2]
  · -- Collinear subcase `b × δ = 0`: `δ = ν • b`, merging top-left and bottom-left into 1 rank-1 term!
    push Not at hcross
    have hbb_pos : 0 < (b 0) ^ 2 + (b 1) ^ 2 + (b 2) ^ 2 := by
      obtain ⟨j₀, hj₀⟩ := hβ4
      fin_cases j₀
      · nlinarith [sq_pos_of_ne_zero (show b 0 ≠ 0 from hj₀), sq_nonneg (b 1), sq_nonneg (b 2)]
      · nlinarith [sq_nonneg (b 0), sq_pos_of_ne_zero (show b 1 ≠ 0 from hj₀), sq_nonneg (b 2)]
      · nlinarith [sq_nonneg (b 0), sq_nonneg (b 1), sq_pos_of_ne_zero (show b 2 ≠ 0 from hj₀)]
    let ν : ℝ := (b 0 * δ 0 + b 1 * δ 1 + b 2 * δ 2) / ((b 0) ^ 2 + (b 1) ^ 2 + (b 2) ^ 2)
    have hδ_eq (j : Fin 3) : δ j = ν * b j := by
      have hc0 : b 1 * δ 2 - b 2 * δ 1 = 0 := by simpa [cross3] using congrFun hcross 0
      have hc1 : b 2 * δ 0 - b 0 * δ 2 = 0 := by simpa [cross3] using congrFun hcross 1
      have hc2 : b 0 * δ 1 - b 1 * δ 0 = 0 := by simpa [cross3] using congrFun hcross 2
      fin_cases j
      · dsimp [ν]; field_simp [hbb_pos.ne']; linear_combination -b 1 * hc2 + b 2 * hc1
      · dsimp [ν]; field_simp [hbb_pos.ne']; linear_combination b 0 * hc2 - b 2 * hc0
      · dsimp [ν]; field_simp [hbb_pos.ne']; linear_combination -b 0 * hc1 + b 1 * hc0
    apply hasRankLe_e2_standard_so3 b G₃ ![ν * b 0, ν * b 1, ν * b 2, μ] (embed3 b) g' (G₃ 3 3)
    ext i j
    simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
    fin_cases i <;> fin_cases j <;>
      simp [embed3, g', ht00, ht01, ht02, ht10, ht11, ht12, ht20, ht21, ht22,
        hb0, hb1, hb2, hδ_eq] <;> ring

/-- **R38 Theorem 4 (Type I normal form):** For ANY `β : Matrix (Fin 4) (Fin 3) ℝ` and
ANY fourth slice `G : Matrix (Fin 4) (Fin 4) ℝ` (invertible or singular),
`typeINormalTensor β G` has real tensor rank at most `8`. -/
theorem singularPlane_typeI_hasRankLe_eight
    (β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (typeINormalTensor β G) 8 := by
  let T : Tensor3 ℝ 4 4 4 := typeINormalTensor β G
  let N : Tensor3 ℝ 4 4 4 := mode3 T
  by_cases hβ4 : ∀ j : Fin 3, β 3 j = 0
  · -- Vanishing gradient `β₄ = 0` ⇒ mode-3 slice `N 3` has a single nonzero row (rank ≤ 1).
    rw [← hasRankLe_mode3_iff]
    refine rank_le_eight_of_rankOne_slice_of_bound maxrank_real_443_eq_seven.1 N 3
      (Pi.single 3 1) (G 3) ?_
    ext k j
    fin_cases k <;> fin_cases j <;>
      simp [N, T, mode3, typeINormalTensor, typeISlice, psiStd, crossMat,
        Matrix.mulVec, dotProduct, Fin.sum_univ_three, hβ4]
  by_cases hG4 : ∀ j : Fin 3, G 3 j.castSucc = 0
  · -- Vanishing gradient `G_{4,1..3} = 0` ⇒ mode-3 slice `N 3` has a single nonzero column (rank ≤ 1).
    have h0 : G 3 0 = 0 := hG4 0
    have h1 : G 3 1 = 0 := hG4 1
    have h2 : G 3 2 = 0 := hG4 2
    rw [← hasRankLe_mode3_iff]
    refine rank_le_eight_of_rankOne_slice_of_bound maxrank_real_443_eq_seven.1 N 3
      ![β 3 0, β 3 1, β 3 2, G 3 3] (Pi.single 3 1) ?_
    ext k j
    fin_cases k <;> fin_cases j <;>
      simp [N, T, mode3, typeINormalTensor, typeISlice, psiStd, crossMat,
        Matrix.mulVec, dotProduct, Fin.sum_univ_three, h0, h1, h2]
  push Not at hβ4 hG4
  -- Both gradients at `e₃` are nonzero ⇒ both `-ρ_R` and `ρ_C` are indefinite.
  have hindR : (∃ x, 0 < quadEval (-truncCol3 G) x) ∧ (∃ y, quadEval (-truncCol3 G) y < 0) :=
    quadEval_indefinite_of_lastRow_ne_zero (-truncCol3 G)
      (fun i => by simp [truncCol3])
      (let ⟨j, hj⟩ := hG4; ⟨j, by fin_cases j <;> simpa [truncCol3] using hj⟩)
  have hindC : (∃ x, 0 < quadEval (padColZero β) x) ∧ (∃ y, quadEval (padColZero β) y < 0) :=
    quadEval_indefinite_of_lastRow_ne_zero (padColZero β)
      (fun i => by simp [padColZero])
      (let ⟨j, hj⟩ := hβ4; ⟨j, by fin_cases j <;> simpa [padColZero] using hj⟩)
  by_cases hprop : ∃ α : ℝ, ∀ c : Fin 4 → ℝ,
      quadEval (padColZero β) c = α * quadEval (-truncCol3 G) c
  · -- Family E1: proportional quadrics
    obtain ⟨α, hαeq⟩ := hprop
    have hα : α ≠ 0 := by
      intro h0
      obtain ⟨x, hx⟩ := hindC.1
      rw [hαeq x, h0, zero_mul] at hx
      exact lt_irrefl 0 hx
    exact hasRankLe_typeINormal_E1 β G α hα hαeq
  by_cases hcf : ∃ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
      (∀ c : Fin 4 → ℝ, quadEval (-truncCol3 G) c = ℓ c * m₁ c) ∧
      (∀ c : Fin 4 → ℝ, quadEval (padColZero β) c = ℓ c * m₂ c)
  · -- Family E2: shared linear factor
    obtain ⟨ℓ, m₁, m₂, h1, h2⟩ := hcf
    have hQR : ∀ c : Fin 4 → ℝ, quadEval (truncCol3 G) c = ℓ c * (-m₁) c := fun c => by
      have hc := h1 c
      simp only [quadEval, Matrix.neg_mulVec, dotProduct_neg] at hc
      simp only [quadEval, LinearMap.neg_apply, mul_neg]
      linarith
    by_cases hℓ3 : ℓ (Pi.single 3 1) = 0
    · exact hasRankLe_typeINormal_E2i β G ℓ (-m₁) m₂ hQR h2 hℓ3 hβ4
    · exact hasRankLe_typeINormal_E2ii β G ℓ (-m₁) m₂ hQR h2 hℓ3
  · -- Generic coprime indefinite quadrics: R38 Lemma F(a) gives a mode-3 4R line!
    rw [← hasRankLe_mode3_iff]
    exact factorLemma_two_indefinite_quadrics_hasRankLe_eight N (-truncCol3 G) (padColZero β)
      (mode3_typeINormal_det β G) hindR hindC
      (fun α h => hprop ⟨α, h⟩)
      (fun ℓ m₁ m₂ h1 h2 => hcf ⟨ℓ, m₁, m₂, h1, h2⟩)

/-! ### Part 7: General Type (I) (`rank Ψ ≤ 2` and `rank Ψ = 3`) and Basis-Free Closure -/

private lemma exists_orthog_frame_of_ne_zero (n : Fin 3 → ℝ) (hn : n ≠ 0) :
    ∃ (R : Matrix (Fin 3) (Fin 3) ℝ), R.det ≠ 0 ∧
      ∃ s : ℝ, cross3 (fun i => R i 0) (fun i => R i 1) = s • n := by
  have hex : n 0 ≠ 0 ∨ n 1 ≠ 0 ∨ n 2 ≠ 0 := by
    by_contra! h0
    apply hn
    ext i; fin_cases i <;> simp [h0]
  rcases hex with h0 | h1 | h2
  · refine ⟨!![-n 1, -n 2, 1; n 0, 0, 0; 0, n 0, 0], ?_, n 0, ?_⟩
    · simp only [Matrix.det_fin_three, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val]
      have : n 0 * n 0 ≠ 0 := mul_ne_zero h0 h0
      intro hz; apply this; linarith
    · ext i; fin_cases i <;> (dsimp [cross3]; ring)
  · refine ⟨!![n 1, 0, 0; -n 0, -n 2, 1; 0, n 1, 0], ?_, -n 1, ?_⟩
    · simp only [Matrix.det_fin_three, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val]
      have : n 1 * n 1 ≠ 0 := mul_ne_zero h1 h1
      intro hz; apply this; linarith
    · ext i; fin_cases i <;> (dsimp [cross3]; ring)
  · refine ⟨!![n 2, 0, 0; 0, n 2, 0; -n 0, -n 1, 1], ?_, n 2, ?_⟩
    · simp only [Matrix.det_fin_three, Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val]
      have : n 2 * n 2 ≠ 0 := mul_ne_zero h2 h2
      intro hz; apply this; linarith
    · ext i; fin_cases i <;> (dsimp [cross3]; ring)

private lemma typeISlice_mul_embed3 (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (u v : Fin 3 → ℝ) :
    typeISlice Ψ β u *ᵥ embed3 v = Ψ *ᵥ cross3 u v := by
  ext i
  simp [typeISlice, embed3, crossMat, cross3, Matrix.mulVec, dotProduct, Matrix.mul_apply,
    Fin.sum_univ_four, Fin.sum_univ_three]
  ring

private lemma hasRankLe_typeIGeneral_of_ker
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ)
    (n : Fin 3 → ℝ) (hn : n ≠ 0) (hΨn : Ψ *ᵥ n = 0) :
    HasRankLe (typeIGeneralTensor Ψ β G) 8 := by
  obtain ⟨R, hRdet, s, hcross⟩ := exists_orthog_frame_of_ne_zero n hn
  let v₀ : Fin 3 → ℝ := fun i => R i 0
  let v₁ : Fin 3 → ℝ := fun i => R i 1
  let v₂ : Fin 3 → ℝ := fun i => R i 2
  let Q : Matrix (Fin 4) (Fin 4) ℝ :=
    !![R 0 2, 0, R 0 0, R 0 1;
       R 1 2, 0, R 1 0, R 1 1;
       R 2 2, 0, R 2 0, R 2 1;
       0,     1, 0,     0]
  have hQdet : Q.det ≠ 0 := by
    have hdet : Q.det = R.det := by
      rw [Matrix.det_succ_row_zero, Matrix.det_fin_three]
      simp [Q, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hdet]
    exact hRdet
  -- Transform slices to `[typeISlice v₂, G, typeISlice v₀, typeISlice v₁] * Q`,
  -- so slices `2, 3` kill columns `2, 3` ⇒ mode-3 has a `2 × 2` zero corner in `(≥ 2, ≥ 2)`!
  let T' : Tensor3 ℝ 4 4 4 :=
    ![typeISlice Ψ β v₂ * Q, G * Q, typeISlice Ψ β v₀ * Q, typeISlice Ψ β v₁ * Q]
  have hT'_corner : ∀ (k : Fin 4) (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → mode3 T' k i j = 0 := by
    have hkill (a b : Fin 3 → ℝ)
        (hab : cross3 a b = 0 ∨ cross3 a b = s • n ∨ cross3 a b = (-s) • n) :
        typeISlice Ψ β a *ᵥ embed3 b = 0 := by
      rw [typeISlice_mul_embed3]
      rcases hab with h | h | h
      · rw [h, Matrix.mulVec_zero]
      · rw [h, Matrix.mulVec_smul, hΨn, smul_zero]
      · rw [h, Matrix.mulVec_smul, hΨn, smul_zero]
    have h00 : cross3 v₀ v₀ = 0 := by ext i; fin_cases i <;> (simp [cross3]; ring)
    have h11 : cross3 v₁ v₁ = 0 := by ext i; fin_cases i <;> (simp [cross3]; ring)
    have h01 : cross3 v₀ v₁ = s • n := hcross
    have h10 : cross3 v₁ v₀ = (-s) • n := by
      have : cross3 v₁ v₀ = -cross3 v₀ v₁ := by ext i; fin_cases i <;> (simp [cross3]; ring)
      rw [this, h01, neg_smul]
    have hcol2 (M : Matrix (Fin 4) (Fin 4) ℝ) (r : Fin 4) : (M * Q) r 2 = (M *ᵥ embed3 v₀) r := by
      simp [Q, embed3, v₀, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have hcol3 (M : Matrix (Fin 4) (Fin 4) ℝ) (r : Fin 4) : (M * Q) r 3 = (M *ᵥ embed3 v₁) r := by
      simp [Q, embed3, v₁, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    intro r k j hk hj
    fin_cases k
    · simp at hk
    · simp at hk
    · fin_cases j
      · simp at hj
      · simp at hj
      · simpa [mode3, T', hcol2] using congrFun (hkill v₀ v₀ (Or.inl h00)) r
      · simpa [mode3, T', hcol3] using congrFun (hkill v₀ v₁ (Or.inr (Or.inl h01))) r
    · fin_cases j
      · simp at hj
      · simp at hj
      · simpa [mode3, T', hcol2] using congrFun (hkill v₁ v₀ (Or.inr (Or.inr h10))) r
      · simpa [mode3, T', hcol3] using congrFun (hkill v₁ v₁ (Or.inl h11)) r
  have hT'_rank : HasRankLe T' 8 :=
    (hasRankLe_mode3_iff T').mp (zeroCorner_444_hasRankLe_eight (mode3 T') hT'_corner)
  -- Undo right multiplication by `Q` and the invertible slice basis change `S`.
  have hT'' : HasRankLe
      (![typeISlice Ψ β v₂, G, typeISlice Ψ β v₀, typeISlice Ψ β v₁] : Tensor3 ℝ 4 4 4) 8 := by
    convert hasRankLe_mul_right Q⁻¹ hT'_rank using 1
    funext k
    fin_cases k <;>
      simp [T', Matrix.mul_assoc, Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr hQdet)]
  let S : Matrix (Fin 4) (Fin 4) ℝ :=
    !![R 0 2, R 1 2, R 2 2, 0;
       0,     0,     0,     1;
       R 0 0, R 1 0, R 2 0, 0;
       R 0 1, R 1 1, R 2 1, 0]
  have hSdet : S.det ≠ 0 := by
    have hdet : S.det = R.det := by
      rw [Matrix.det_succ_row_zero, Matrix.det_fin_three]
      simp [S, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hdet]
    exact hRdet
  have hST : (fun k => ∑ l : Fin 4, S k l • typeIGeneralTensor Ψ β G l) =
      ![typeISlice Ψ β v₂, G, typeISlice Ψ β v₀, typeISlice Ψ β v₁] := by
    funext k
    fin_cases k
    · simp [S, typeIGeneralTensor, Fin.sum_univ_four, typeISlice_linear Ψ β v₂,
        Fin.sum_univ_three, v₂]
    · simp [S, typeIGeneralTensor, Fin.sum_univ_four]
    · simp [S, typeIGeneralTensor, Fin.sum_univ_four, typeISlice_linear Ψ β v₀,
        Fin.sum_univ_three, v₀]
    · simp [S, typeIGeneralTensor, Fin.sum_univ_four, typeISlice_linear Ψ β v₁,
        Fin.sum_univ_three, v₁]
  convert hasRankLe_slice_map S⁻¹ hT'' using 1
  rw [← hST]
  funext k
  ext i j
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  have hinv : S⁻¹ * S = 1 := Matrix.nonsing_inv_mul S (isUnit_iff_ne_zero.mpr hSdet)
  have hcoeff (m : Fin 4) : (∑ l : Fin 4, S⁻¹ k l * S l m) = if k = m then 1 else 0 := by
    have := congrFun (congrFun hinv k) m
    simpa [Matrix.mul_apply, Matrix.one_apply] using this
  trans ∑ m : Fin 4, (∑ l : Fin 4, S⁻¹ k l * S l m) * typeIGeneralTensor Ψ β G m i j
  · simp [hcoeff]
  · refine Finset.sum_congr rfl fun m _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun l _ => by ring

private lemma exists_left_normalizer_of_inj
    (Ψ : Matrix (Fin 4) (Fin 3) ℝ) (hinj : ∀ n : Fin 3 → ℝ, Ψ *ᵥ n = 0 → n = 0) :
    ∃ L : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧ L * psiStd = Ψ := by
  let f : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) := Ψ.toLin'
  have hf_inj : Function.Injective f := by
    rw [injective_iff_map_eq_zero]
    exact hinj
  have hrange_lt : LinearMap.range f ≠ ⊤ := by
    intro htop
    have hr := LinearMap.finrank_range_add_finrank_ker f
    rw [htop, finrank_top, LinearMap.ker_eq_bot.mpr hf_inj, finrank_bot, add_zero,
      Module.finrank_fin_fun, Module.finrank_fin_fun] at hr
    omega
  obtain ⟨u, hu⟩ : ∃ u : Fin 4 → ℝ, u ∉ LinearMap.range f := by
    by_contra! hall
    exact hrange_lt (Submodule.eq_top_iff'.mpr hall)
  let L : Matrix (Fin 4) (Fin 4) ℝ :=
    Matrix.of fun i j => if hj : j.val < 3 then Ψ i ⟨j.val, hj⟩ else u i
  have hL_inj : Function.Injective L.toLin' := by
    rw [injective_iff_map_eq_zero]
    intro c hc
    have hsplit : L *ᵥ c = Ψ *ᵥ ![c 0, c 1, c 2] + c 3 • u := by
      ext i
      simp [L, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
      ring
    have h0 : Ψ *ᵥ ![c 0, c 1, c 2] + c 3 • u = 0 := by rw [← hsplit]; exact hc
    have hc3 : c 3 = 0 := by
      by_contra hc3
      apply hu
      refine ⟨-(c 3)⁻¹ • ![c 0, c 1, c 2], ?_⟩
      change Ψ *ᵥ (-(c 3)⁻¹ • ![c 0, c 1, c 2]) = u
      rw [Matrix.mulVec_smul]
      ext i
      have hi := congrFun h0 i
      simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢
      field_simp [hc3]
      linarith
    rw [hc3, zero_smul, add_zero] at h0
    have h123 := hinj ![c 0, c 1, c 2] h0
    ext i
    fin_cases i
    · exact congrFun h123 0
    · exact congrFun h123 1
    · exact congrFun h123 2
    · exact hc3
  have hL_unit : IsUnit L := by
    rw [← Matrix.isUnit_toLin'_iff, Module.End.isUnit_iff]
    exact ⟨hL_inj, LinearMap.injective_iff_surjective.mp hL_inj⟩
  refine ⟨L, (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det L).mp hL_unit)), ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [L, psiStd, Matrix.mul_apply, Fin.sum_univ_four]

/-- **R38 Theorem 4 (Type I, arbitrary `Ψ`):** For ANY `Ψ, β : Matrix (Fin 4) (Fin 3) ℝ`
(of any rank `0, 1, 2, 3`) and ANY fourth slice `G : Matrix (Fin 4) (Fin 4) ℝ`,
`typeIGeneralTensor Ψ β G` has real tensor rank at most `8`. -/
theorem singularPlane_typeI_raw_hasRankLe_eight
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (typeIGeneralTensor Ψ β G) 8 := by
  by_cases hinj : ∀ n : Fin 3 → ℝ, Ψ *ᵥ n = 0 → n = 0
  · obtain ⟨L, hLdet, hLΨ⟩ := exists_left_normalizer_of_inj Ψ hinj
    have hnorm : HasRankLe (typeINormalTensor (L⁻¹ * β) (L⁻¹ * G)) 8 :=
      singularPlane_typeI_hasRankLe_eight (L⁻¹ * β) (L⁻¹ * G)
    convert hasRankLe_mul_left L hnorm using 1
    have hLinv : L * L⁻¹ = 1 := Matrix.mul_nonsing_inv L (isUnit_iff_ne_zero.mpr hLdet)
    funext k
    fin_cases k
    · simp [typeIGeneralTensor, typeINormalTensor, mul_typeISlice, hLΨ,
        ← Matrix.mul_assoc, hLinv]
    · simp [typeIGeneralTensor, typeINormalTensor, mul_typeISlice, hLΨ,
        ← Matrix.mul_assoc, hLinv]
    · simp [typeIGeneralTensor, typeINormalTensor, mul_typeISlice, hLΨ,
        ← Matrix.mul_assoc, hLinv]
    · simp [typeIGeneralTensor, typeINormalTensor, ← Matrix.mul_assoc, hLinv]
  · push Not at hinj
    obtain ⟨n, hΨn, hn⟩ := hinj
    exact hasRankLe_typeIGeneral_of_ker Ψ β G n hn hΨn

/-- **R38 Theorem 4 (General Basis-Free Type I):** For ANY invertible `P, Q`
(`P.det ≠ 0`, `Q.det ≠ 0`), ANY `Ψ, β : Matrix (Fin 4) (Fin 3) ℝ`, and ANY fourth slice
`G : Matrix (Fin 4) (Fin 4) ℝ` (invertible or not),
`![P * w(e₀) * Q, P * w(e₁) * Q, P * w(e₂) * Q, G]` has real tensor rank at most `8`. -/
theorem singularPlane_typeI_general_hasRankLe_eight
    (P Q : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0) (hQ : Q.det ≠ 0)
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![P * typeISlice Ψ β (Pi.single 0 1) * Q,
                 P * typeISlice Ψ β (Pi.single 1 1) * Q,
                 P * typeISlice Ψ β (Pi.single 2 1) * Q,
                 G] : Tensor3 ℝ 4 4 4) 8 := by
  have hbase := singularPlane_typeI_raw_hasRankLe_eight Ψ β (P⁻¹ * G * Q⁻¹)
  convert hasRankLe_mul_right Q (hasRankLe_mul_left P hbase) using 1
  have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hQQ : Q⁻¹ * Q = 1 := Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQ)
  funext k
  fin_cases k
  · simp [typeIGeneralTensor]
  · simp [typeIGeneralTensor]
  · simp [typeIGeneralTensor]
  · simp [typeIGeneralTensor, Matrix.mul_assoc, hQQ]
    rw [← Matrix.mul_assoc, hPP, Matrix.one_mul]

/-- **R38 Theorem 4 (General Basis-Free Type I, arbitrary slice basis):** Allows arbitrary
vectors `v 0, v 1, v 2 : Fin 3 → ℝ` in the slice space as well as arbitrary invertible `P, Q`
and arbitrary fourth slice `G`. -/
theorem singularPlane_typeI_linear_hasRankLe_eight
    (P Q : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0) (hQ : Q.det ≠ 0)
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (v : Fin 3 → Fin 3 → ℝ)
    (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![P * typeISlice Ψ β (v 0) * Q,
                 P * typeISlice Ψ β (v 1) * Q,
                 P * typeISlice Ψ β (v 2) * Q,
                 G] : Tensor3 ℝ 4 4 4) 8 := by
  have hbase := singularPlane_typeI_general_hasRankLe_eight P Q hP hQ Ψ β G
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![v 0 0, v 0 1, v 0 2, 0;
       v 1 0, v 1 1, v 1 2, 0;
       v 2 0, v 2 1, v 2 2, 0;
       0,     0,     0,     1]
  convert hasRankLe_slice_map R hbase using 1
  funext k
  fin_cases k
  · rw [typeISlice_linear Ψ β (v 0), Fin.sum_univ_three]
    simp [R, Fin.sum_univ_four, Matrix.mul_add, Matrix.add_mul]
  · rw [typeISlice_linear Ψ β (v 1), Fin.sum_univ_three]
    simp [R, Fin.sum_univ_four, Matrix.mul_add, Matrix.add_mul]
  · rw [typeISlice_linear Ψ β (v 2), Fin.sum_univ_three]
    simp [R, Fin.sum_univ_four, Matrix.mul_add, Matrix.add_mul]
  · simp [R, Fin.sum_univ_four]

/-- **R38 Theorem 4 (General Basis-Free Type I, transpose):** Covers a singular 3-space whose
*left-kernel* map is linear and injective, together with ANY fourth slice `G`. -/
theorem singularPlane_typeI_general_transpose_hasRankLe_eight
    (P Q : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0) (hQ : Q.det ≠ 0)
    (Ψ β : Matrix (Fin 4) (Fin 3) ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![(P * typeISlice Ψ β (Pi.single 0 1) * Q)ᵀ,
                 (P * typeISlice Ψ β (Pi.single 1 1) * Q)ᵀ,
                 (P * typeISlice Ψ β (Pi.single 2 1) * Q)ᵀ,
                 G] : Tensor3 ℝ 4 4 4) 8 := by
  have htr := singularPlane_typeI_general_hasRankLe_eight P Q hP hQ Ψ β Gᵀ
  convert hasRankLe_transpose htr using 1
  funext k
  fin_cases k <;> simp


end Maxrank444.Real
