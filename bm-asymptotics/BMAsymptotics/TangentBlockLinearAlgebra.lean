module

public import TensorRankCore.Tensor3.RegularDecompositionOfZero
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic

/-!
# Coordinate linear algebra for tangent blocks

Tensor coordinates are ordered C, A, B, as in the core library.
-/

@[expose] public section
noncomputable section
namespace TensorRankCore

/-- Surjectivity can be tested against all scalar linear functionals. -/
theorem surjective_iff_annihilator_eq_zero
    {K E F : Type*} [Field K] [AddCommGroup E] [Module K E]
    [AddCommGroup F] [Module K F] (f : E →ₗ[K] F) :
    Function.Surjective f ↔
      ∀ φ : F →ₗ[K] K, (∀ e, φ (f e) = 0) → φ = 0 := by
  rw [← LinearMap.range_eq_top, ← Submodule.dualAnnihilator_eq_bot_iff]
  simp only [Submodule.eq_bot_iff, Submodule.mem_dualAnnihilator,
    LinearMap.mem_range, forall_exists_index, forall_apply_eq_imp_iff]

/-- A coordinate tensor. -/
def tensorUnit {K : Type*} [Zero K] [One K] {a b c : ℕ}
    (k : Fin c) (i : Fin a) (j : Fin b) : Tensor3 K a b c :=
  fun k' i' j' => if k' = k then if i' = i then if j' = j then 1 else 0 else 0 else 0

/-- The coordinate pairing, without complex conjugation. -/
def innerProd {K : Type*} [CommSemiring K] {a b c : ℕ}
    (X Y : Tensor3 K a b c) : K := ∑ k, ∑ i, ∑ j, X k i j * Y k i j

/-- Pairing with a coordinate tensor extracts one entry. -/
@[simp] theorem innerProd_tensorUnit {K : Type*} [CommSemiring K]
    {a b c : ℕ} (X : Tensor3 K a b c) (k : Fin c) (i : Fin a) (j : Fin b) :
    innerProd X (tensorUnit k i j) = X k i j := by
  classical
  simp [innerProd, tensorUnit, mul_ite]

/-- Coordinate expansion of a tensor. -/
theorem tensor_expansion {K : Type*} [CommSemiring K] {a b c : ℕ}
    (T : Tensor3 K a b c) :
    (∑ k, ∑ i, ∑ j, T k i j • tensorUnit k i j) = T := by
  classical
  ext k i j
  simp [tensorUnit, Finset.sum_apply, smul_eq_mul, mul_ite]

/-- Every functional is given by its coordinate coefficients. -/
theorem functional_eq_innerProd {K : Type*} [Field K] {a b c : ℕ}
    (φ : Tensor3 K a b c →ₗ[K] K) (T : Tensor3 K a b c) :
    φ T = innerProd (fun k i j => φ (tensorUnit k i j)) T := by
  rw [← tensor_expansion T, map_sum]
  simp only [map_sum, map_smul, smul_eq_mul]
  rw [tensor_expansion]
  unfold innerProd
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  exact mul_comm _ _

/-- The tensor coordinate form of the annihilator criterion. -/
theorem surjective_addMapDerivLin_iff_annihilator_eq_zero
    {K : Type*} [Field K] {a b c r : ℕ} (x : FactorSpace K a b c r) :
    Function.Surjective (addMapDerivLin x) ↔
      ∀ X : Tensor3 K a b c,
        (∀ v, innerProd X (addMapDerivLin x v) = 0) → X = 0 := by
  constructor
  · intro h X hX
    ext k i j
    obtain ⟨v, hv⟩ := h (tensorUnit k i j)
    simpa [hv] using hX v
  · intro h
    apply (surjective_iff_annihilator_eq_zero _).mpr
    intro φ hφ
    have hz := h (fun k i j => φ (tensorUnit k i j)) (fun v => by
      rw [← functional_eq_innerProd]; exact hφ v)
    apply LinearMap.ext
    intro T
    rw [functional_eq_innerProd]
    change innerProd (fun k i j => φ (tensorUnit k i j)) T = 0
    rw [hz]
    simp [innerProd]

/-- Restrict all three factor coordinates to initial segments. -/
def projectFactors {K : Type*} {a b c a' b' c' r : ℕ}
    (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (x : FactorSpace K a' b' c' r) : FactorSpace K a b c r :=
  (fun l i => x.1 l (Fin.castLE ha i),
   fun l j => x.2.1 l (Fin.castLE hb j),
   fun l k => x.2.2 l (Fin.castLE hc k))

/-- Restrict a tensor to initial segments in each mode. -/
def projectTensor {K : Type*} {a b c a' b' c' : ℕ}
    (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (T : Tensor3 K a' b' c') : Tensor3 K a b c :=
  fun k i j => T (Fin.castLE hc k) (Fin.castLE ha i) (Fin.castLE hb j)

/-- Extend a tensor by zero outside the smaller format. -/
def padTensor {K : Type*} [Zero K] {a b c a' b' c' : ℕ}
    (T : Tensor3 K a b c) : Tensor3 K a' b' c' :=
  fun k i j => if hk : k.val < c then
    if hi : i.val < a then if hj : j.val < b then
      T ⟨k.val, hk⟩ ⟨i.val, hi⟩ ⟨j.val, hj⟩ else 0 else 0 else 0

@[simp] theorem projectTensor_padTensor {K : Type*} [Zero K]
    {a b c a' b' c' : ℕ} (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (T : Tensor3 K a b c) : projectTensor ha hb hc (padTensor T) = T := by
  ext k i j
  simp [projectTensor, padTensor]

/-- Addition commutes with restriction of factors. -/
theorem addMap_projectFactors {K : Type*} [CommSemiring K]
    {a b c a' b' c' r : ℕ} (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (x : FactorSpace K a' b' c' r) :
    addMap (projectFactors ha hb hc x) = projectTensor ha hb hc (addMap x) := rfl

/-- Rank bounds in a larger format imply the same bounds in a smaller one. -/
theorem maxRankLe_mono_format {K : Type*} [CommSemiring K]
    {a b c a' b' c' r : ℕ} (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (h : MaxRankLe K a' b' c' r) : MaxRankLe K a b c r := by
  intro T
  obtain ⟨x, hx⟩ := hasRankLe_iff_exists_addMap.mp (h (padTensor T))
  apply hasRankLe_iff_exists_addMap.mpr
  refine ⟨projectFactors ha hb hc x, ?_⟩
  rw [addMap_projectFactors, hx, projectTensor_padTensor]

/-- The differential commutes with restriction of factors. -/
theorem addMapDerivLin_projectFactors {K : Type*} [CommSemiring K]
    {a b c a' b' c' r : ℕ} (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (x v : FactorSpace K a' b' c' r) :
    addMapDerivLin (projectFactors ha hb hc x) (projectFactors ha hb hc v) =
      projectTensor ha hb hc (addMapDerivLin x v) := rfl

/-- Projection of a surjective tangent map is still surjective. -/
theorem surjective_addMapDerivLin_project {K : Type*} [CommSemiring K]
    {a b c a' b' c' r : ℕ} (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c')
    (x : FactorSpace K a' b' c' r) (h : Function.Surjective (addMapDerivLin x)) :
    Function.Surjective (addMapDerivLin (projectFactors ha hb hc x)) := by
  intro T
  obtain ⟨v, hv⟩ := h (padTensor T)
  refine ⟨projectFactors ha hb hc v, ?_⟩
  rw [addMapDerivLin_projectFactors, hv, projectTensor_padTensor]

/-- Rational preimages of coordinate tensors give real preimages of a basis. -/
theorem surjective_addMapDerivLin_map_rat_to_real {a b c r : ℕ}
    (x : FactorSpace ℚ a b c r) (h : Function.Surjective (addMapDerivLin x)) :
    Function.Surjective (addMapDerivLin (mapFactors (Rat.castHom ℝ) x)) := by
  classical
  have hp (k : Fin c) (i : Fin a) (j : Fin b) :
      ∃ v : FactorSpace ℝ a b c r,
        addMapDerivLin (mapFactors (Rat.castHom ℝ) x) v = tensorUnit k i j := by
    obtain ⟨v, hv⟩ := h (tensorUnit k i j)
    refine ⟨mapFactors (Rat.castHom ℝ) v, ?_⟩
    rw [addMapDerivLin_mapFactors, hv]
    ext k' i' j'
    simp only [mapTensor, tensorUnit]
    split_ifs <;> norm_num
  choose v hv using hp
  intro T
  refine ⟨∑ k, ∑ i, ∑ j, T k i j • v k i j, ?_⟩
  simp only [map_sum, map_smul, hv]
  exact tensor_expansion T

/-- Varying only one A factor gives its rank-one tangent summand. -/
theorem addMapDerivLin_single_A {K : Type*} [CommSemiring K]
    {a b c r : ℕ} (x : FactorSpace K a b c r) (l : Fin r) (u : Fin a → K) :
    addMapDerivLin x (Pi.single l u, 0, 0) = rankOne u (x.2.1 l) (x.2.2 l) := by
  classical
  ext k i j
  change (∑ t, ((Pi.single l u : Fin r → Fin a → K) t i * x.2.1 t j * x.2.2 t k +
    x.1 t i * 0 * x.2.2 t k + x.1 t i * x.2.1 t j * 0)) = _
  simp [rankOne, Pi.single_apply, ite_apply, ite_mul]

/-- Varying only one B factor gives its rank-one tangent summand. -/
theorem addMapDerivLin_single_B {K : Type*} [CommSemiring K]
    {a b c r : ℕ} (x : FactorSpace K a b c r) (l : Fin r) (v : Fin b → K) :
    addMapDerivLin x (0, Pi.single l v, 0) = rankOne (x.1 l) v (x.2.2 l) := by
  classical
  ext k i j
  change (∑ t, (0 * x.2.1 t j * x.2.2 t k +
    x.1 t i * (Pi.single l v : Fin r → Fin b → K) t j * x.2.2 t k + x.1 t i * x.2.1 t j * 0)) = _
  simp [rankOne, Pi.single_apply, ite_apply, mul_ite, ite_mul]

/-- Varying only one C factor gives its rank-one tangent summand. -/
theorem addMapDerivLin_single_C {K : Type*} [CommSemiring K]
    {a b c r : ℕ} (x : FactorSpace K a b c r) (l : Fin r) (w : Fin c → K) :
    addMapDerivLin x (0, 0, Pi.single l w) = rankOne (x.1 l) (x.2.1 l) w := by
  classical
  ext k i j
  change (∑ t, (0 * x.2.1 t j * x.2.2 t k +
    x.1 t i * 0 * x.2.2 t k + x.1 t i * x.2.1 t j * (Pi.single l w : Fin r → Fin c → K) t k)) = _
  simp [rankOne, Pi.single_apply, ite_apply, mul_ite]

end TensorRankCore
