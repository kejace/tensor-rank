module

public import MaxrankRdzAsymptotics.BlockObstruction

/-!
# Kronecker and diagonal splitting obstructions

Splitting is represented by updating the selected term and appending the
second new term. Thus all unaffected term indices retain their order.
-/

@[expose] public section

noncomputable section

namespace MaxrankRdzAsymptotics

open Module TensorRankCore

variable {K : Type*} [Field K]

/-- Every factor of every summand is nonzero. -/
def AllNonzero {n r : ℕ} (P : FactorSpace K n n n r) : Prop :=
  ∀ t, P.1 t ≠ 0 ∧ P.2.1 t ≠ 0 ∧ P.2.2 t ≠ 0

/-- Split a first-mode vector, retaining the other two vectors. -/
def splitFactorsA {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) := by
  classical
  exact (Fin.snoc (Function.update P.1 t a) b,
    Fin.snoc P.2.1 (P.2.1 t), Fin.snoc P.2.2 (P.2.2 t))

/-- Split a second-mode vector. -/
def splitFactorsB {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) :=
  let Q := splitFactorsA (P.2.1, P.1, P.2.2) t a b
  (Q.2.1, Q.1, Q.2.2)

/-- Split a third-mode vector. -/
def splitFactorsC {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) :=
  let Q := splitFactorsA (P.2.2, P.1, P.2.1) t a b
  (Q.2.1, Q.2.2, Q.1)

/-- First-mode splitting preserves the nonzero-factor condition. -/
theorem allNonzero_splitFactorsA {n r : ℕ} (P : FactorSpace K n n n r)
    (hP : AllNonzero P) (t : Fin r) (a b : Fin n → K)
    (ha : a ≠ 0) (hb : b ≠ 0) : AllNonzero (splitFactorsA P t a b) := by
  classical
  intro s
  refine Fin.lastCases ?_ (fun i => ?_) s
  · simpa only [splitFactorsA, Fin.snoc_last] using And.intro hb (hP t).2
  · by_cases h : i = t
    · subst i
      simpa [splitFactorsA] using And.intro ha (hP t).2
    · simpa [splitFactorsA, h] using hP i

private def pureA {a b c : ℕ} (v : Fin b → K) (w : Fin c → K) :
    (Fin a → K) →ₗ[K] Tensor3 K a b c where
  toFun u := fun k i j => u i * v j * w k
  map_add' u u' := by
    ext k i j
    change (u i + u' i) * v j * w k = u i * v j * w k + u' i * v j * w k
    ring
  map_smul' c u := by
    ext k i j
    change (c * u i) * v j * w k = c * (u i * v j * w k)
    ring

private def pureB {a b c : ℕ} (u : Fin a → K) (w : Fin c → K) :
    (Fin b → K) →ₗ[K] Tensor3 K a b c where
  toFun v := fun k i j => u i * v j * w k
  map_add' v v' := by
    ext k i j
    change u i * (v j + v' j) * w k = u i * v j * w k + u i * v' j * w k
    ring
  map_smul' c v := by
    ext k i j
    change u i * (c * v j) * w k = c * (u i * v j * w k)
    ring

private def pureC {a b c : ℕ} (u : Fin a → K) (v : Fin b → K) :
    (Fin c → K) →ₗ[K] Tensor3 K a b c where
  toFun w := fun k i j => u i * v j * w k
  map_add' w w' := by
    ext k i j
    change u i * v j * (w k + w' k) = u i * v j * w k + u i * v j * w' k
    ring
  map_smul' c w := by
    ext k i j
    change u i * v j * (c * w k) = c * (u i * v j * w k)
    ring

private theorem pureA_mem {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (u : Fin n → K) :
    pureA (P.2.1 t) (P.2.2 t) u ∈ rdzTangentSubmodule P := by
  classical
  refine ⟨(Pi.single t u, 0, 0), ?_⟩
  ext k i j
  change (∑ l, (((Pi.single t u : Fin r → Fin n → K) l) i * P.2.1 l j * P.2.2 l k +
    P.1 l i * 0 * P.2.2 l k + P.1 l i * P.2.1 l j * 0)) = _
  change _ = u i * P.2.1 t j * P.2.2 t k
  simp [Pi.single_apply, ite_apply, ite_mul]

private theorem pureB_mem {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (v : Fin n → K) :
    pureB (P.1 t) (P.2.2 t) v ∈ rdzTangentSubmodule P := by
  classical
  refine ⟨(0, Pi.single t v, 0), ?_⟩
  ext k i j
  change (∑ l, (0 * P.2.1 l j * P.2.2 l k +
    P.1 l i * ((Pi.single t v : Fin r → Fin n → K) l) j * P.2.2 l k + P.1 l i * P.2.1 l j * 0)) = _
  change _ = P.1 t i * v j * P.2.2 t k
  simp [Pi.single_apply, ite_apply, ite_mul, mul_ite]

private theorem pureC_mem {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (w : Fin n → K) :
    pureC (P.1 t) (P.2.1 t) w ∈ rdzTangentSubmodule P := by
  classical
  refine ⟨(0, 0, Pi.single t w), ?_⟩
  ext k i j
  change (∑ l, (0 * P.2.1 l j * P.2.2 l k +
    P.1 l i * 0 * P.2.2 l k + P.1 l i * P.2.1 l j * ((Pi.single t w : Fin r → Fin n → K) l) k)) = _
  change _ = P.1 t i * P.2.1 t j * w k
  simp [Pi.single_apply, ite_apply, mul_ite]

private theorem tangent_le {a b c r : ℕ} (P : FactorSpace K a b c r)
    (S : Submodule K (Tensor3 K a b c))
    (hA : ∀ t u, pureA (P.2.1 t) (P.2.2 t) u ∈ S)
    (hB : ∀ t v, pureB (P.1 t) (P.2.2 t) v ∈ S)
    (hC : ∀ t w, pureC (P.1 t) (P.2.1 t) w ∈ S) :
    rdzTangentSubmodule P ≤ S := by
  rintro _ ⟨d, rfl⟩
  have he : addMapDerivLin P d = ∑ t,
      (pureA (P.2.1 t) (P.2.2 t) (d.1 t) +
       pureB (P.1 t) (P.2.2 t) (d.2.1 t) +
       pureC (P.1 t) (P.2.1 t) (d.2.2 t)) := by
    ext k i j
    change (∑ t : Fin r, (d.1 t i * P.2.1 t j * P.2.2 t k +
      P.1 t i * d.2.1 t j * P.2.2 t k + P.1 t i * P.2.1 t j * d.2.2 t k)) = _
    simp only [Finset.sum_apply, Matrix.sum_apply]
    rfl
  rw [he]
  exact Submodule.sum_mem _ fun t _ =>
    S.add_mem (S.add_mem (hA t _) (hB t _)) (hC t _)

private theorem pure_ne_zero {n : ℕ} (u v w : Fin n → K)
    (hu : u ≠ 0) (hv : v ≠ 0) (hw : w ≠ 0) : pureA v w u ≠ 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hu
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hv
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hw
  intro h
  have he := congrFun (congrFun (congrFun h k) i) j
  exact (mul_ne_zero (mul_ne_zero hi hj) hk) he

private theorem finrank_sup_le_of_shared {E : Type*} [AddCommGroup E]
    [Module K E] [Module.Finite K E] (S T : Submodule K E)
    (z : E) (hz : z ≠ 0) (hs : z ∈ S) (ht : z ∈ T) :
    finrank K ↥(S ⊔ T) + 1 ≤ finrank K S + finrank K T := by
  have hle : K ∙ z ≤ S ⊓ T := (Submodule.span_singleton_le_iff_mem _ _).mpr ⟨hs, ht⟩
  have hd := Submodule.finrank_mono hle
  rw [finrank_span_singleton hz] at hd
  have he := Submodule.finrank_sup_add_finrank_inf_eq S T
  omega

private theorem tangent_splitA_le {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) (hab : a + b = P.1 t) :
    rdzTangentSubmodule (splitFactorsA P t a b) ≤
      rdzTangentSubmodule P ⊔ LinearMap.range (pureB a (P.2.2 t)) ⊔
        LinearMap.range (pureC a (P.2.1 t)) := by
  classical
  let S := rdzTangentSubmodule P ⊔ LinearMap.range (pureB a (P.2.2 t)) ⊔
    LinearMap.range (pureC a (P.2.1 t))
  have hP : rdzTangentSubmodule P ≤ S := le_sup_left.trans le_sup_left
  have hB : LinearMap.range (pureB a (P.2.2 t)) ≤ S := le_sup_right.trans le_sup_left
  have hC : LinearMap.range (pureC a (P.2.1 t)) ≤ S := le_sup_right
  have hbB (v : Fin n → K) : pureB b (P.2.2 t) v ∈ S := by
    have he : pureB b (P.2.2 t) v =
        pureB (P.1 t) (P.2.2 t) v - pureB a (P.2.2 t) v := by
      rw [← hab]
      ext k i j
      change b i * v j * P.2.2 t k = (a i + b i) * v j * P.2.2 t k - a i * v j * P.2.2 t k
      ring
    rw [he]
    exact Submodule.sub_mem _ (hP (pureB_mem P t v)) (hB ⟨v, rfl⟩)
  have hbC (w : Fin n → K) : pureC b (P.2.1 t) w ∈ S := by
    have he : pureC b (P.2.1 t) w =
        pureC (P.1 t) (P.2.1 t) w - pureC a (P.2.1 t) w := by
      rw [← hab]
      ext k i j
      change b i * P.2.1 t j * w k = (a i + b i) * P.2.1 t j * w k - a i * P.2.1 t j * w k
      ring
    rw [he]
    exact Submodule.sub_mem _ (hP (pureC_mem P t w)) (hC ⟨w, rfl⟩)
  apply tangent_le
  · intro s u
    refine Fin.lastCases ?_ (fun i => ?_) s
    · simpa only [splitFactorsA, Fin.snoc_last] using hP (pureA_mem P t u)
    · simpa only [splitFactorsA, Fin.snoc_castSucc] using hP (pureA_mem P i u)
  · intro s v
    refine Fin.lastCases ?_ (fun i => ?_) s
    · simpa only [splitFactorsA, Fin.snoc_last] using hbB v
    · by_cases hi : i = t
      · subst i
        simpa only [splitFactorsA, Fin.snoc_castSucc, Function.update_self] using hB ⟨v, rfl⟩
      · simpa only [splitFactorsA, Fin.snoc_castSucc, Function.update_of_ne hi] using
          hP (pureB_mem P i v)
  · intro s w
    refine Fin.lastCases ?_ (fun i => ?_) s
    · simpa only [splitFactorsA, Fin.snoc_last] using hbC w
    · by_cases hi : i = t
      · subst i
        simpa only [splitFactorsA, Fin.snoc_castSucc, Function.update_self] using hC ⟨w, rfl⟩
      · simpa only [splitFactorsA, Fin.snoc_castSucc, Function.update_of_ne hi] using
          hP (pureC_mem P i w)

/-- A nonzero first-mode split increases tangent dimension by at most `2n-2`.
The two new mode spaces each share the same nonzero tensor with the old tangent. -/
theorem finrank_tangent_splitA_le {n r : ℕ} (hn : 2 ≤ n)
    (P : FactorSpace K n n n r) (hP : AllNonzero P)
    (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (_hb : b ≠ 0)
    (hab : a + b = P.1 t) :
    finrank K (rdzTangentSubmodule (splitFactorsA P t a b)) ≤
      finrank K (rdzTangentSubmodule P) + (2 * n - 2) := by
  let T := rdzTangentSubmodule P
  let B := LinearMap.range (pureB (b := n) a (P.2.2 t))
  let C := LinearMap.range (pureC (c := n) a (P.2.1 t))
  let z := pureA (P.2.1 t) (P.2.2 t) a
  have hz : z ≠ 0 := pure_ne_zero a _ _ ha (hP t).2.1 (hP t).2.2
  have hzT : z ∈ T := pureA_mem P t a
  have hzB : z ∈ B := ⟨P.2.1 t, rfl⟩
  have hzC : z ∈ C := ⟨P.2.2 t, rfl⟩
  have h₁ := finrank_sup_le_of_shared T B z hz hzT hzB
  have h₂ := finrank_sup_le_of_shared (T ⊔ B) C z hz
    ((le_sup_left : T ≤ T ⊔ B) hzT) hzC
  have hB : finrank K B ≤ n := by
    simpa [B] using LinearMap.finrank_range_le (pureB a (P.2.2 t))
  have hC : finrank K C ≤ n := by
    simpa [C] using LinearMap.finrank_range_le (pureC a (P.2.1 t))
  have hnew := Submodule.finrank_mono (tangent_splitA_le P t a b hab)
  change finrank K (rdzTangentSubmodule (splitFactorsA P t a b)) ≤
    finrank K ↥(T ⊔ B ⊔ C) at hnew
  change finrank K (rdzTangentSubmodule (splitFactorsA P t a b)) ≤
    finrank K T + (2 * n - 2)
  omega

private theorem finrank_tangent_swap {n r : ℕ} (P : FactorSpace K n n n r) :
    finrank K (rdzTangentSubmodule (P.2.1, P.1, P.2.2)) =
      finrank K (rdzTangentSubmodule P) := by
  have he : (rdzTangentSubmodule (P.2.1, P.1, P.2.2)).map
      (swapAB (K := K)).toLinearMap = rdzTangentSubmodule P := by
    apply le_antisymm
    · rintro _ ⟨_, ⟨d, rfl⟩, rfl⟩
      refine ⟨(d.2.1, d.1, d.2.2), ?_⟩
      ext k i j
      change (∑ t, (d.2.1 t i * P.2.1 t j * P.2.2 t k +
        P.1 t i * d.1 t j * P.2.2 t k + P.1 t i * P.2.1 t j * d.2.2 t k)) = _
      apply Finset.sum_congr rfl
      intro t _
      dsimp [swapAB, addMapDerivLin]
      ring
    · rintro _ ⟨d, rfl⟩
      refine ⟨_, ⟨(d.2.1, d.1, d.2.2), rfl⟩, ?_⟩
      ext k i j
      change (∑ t, (d.2.1 t j * P.1 t i * P.2.2 t k +
        P.2.1 t j * d.1 t i * P.2.2 t k + P.2.1 t j * P.1 t i * d.2.2 t k)) = _
      apply Finset.sum_congr rfl
      intro t _
      ring
  rw [← he, LinearEquiv.finrank_map_eq]

private theorem finrank_tangent_rotate {n r : ℕ} (P : FactorSpace K n n n r) :
    finrank K (rdzTangentSubmodule (P.2.2, P.1, P.2.1)) =
      finrank K (rdzTangentSubmodule P) := by
  have he : (rdzTangentSubmodule (P.2.2, P.1, P.2.1)).map
      (rotateCAB (K := K)).toLinearMap = rdzTangentSubmodule P := by
    apply le_antisymm
    · rintro _ ⟨_, ⟨d, rfl⟩, rfl⟩
      refine ⟨(d.2.1, d.2.2, d.1), ?_⟩
      ext k i j
      change (∑ t, (d.2.1 t i * P.2.1 t j * P.2.2 t k +
        P.1 t i * d.2.2 t j * P.2.2 t k + P.1 t i * P.2.1 t j * d.1 t k)) = _
      apply Finset.sum_congr rfl
      intro t _
      dsimp [rotateCAB, addMapDerivLin]
      ring
    · rintro _ ⟨d, rfl⟩
      refine ⟨_, ⟨(d.2.2, d.1, d.2.1), rfl⟩, ?_⟩
      ext k i j
      change (∑ t, (d.2.2 t k * P.1 t i * P.2.1 t j +
        P.2.2 t k * d.1 t i * P.2.1 t j + P.2.2 t k * P.1 t i * d.2.1 t j)) = _
      apply Finset.sum_congr rfl
      intro t _
      ring
  rw [← he, LinearEquiv.finrank_map_eq]

/-- The same dimension increment holds for a second-mode split. -/
theorem finrank_tangent_splitB_le {n r : ℕ} (hn : 2 ≤ n)
    (P : FactorSpace K n n n r) (hP : AllNonzero P)
    (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a + b = P.2.1 t) :
    finrank K (rdzTangentSubmodule (splitFactorsB P t a b)) ≤
      finrank K (rdzTangentSubmodule P) + (2 * n - 2) := by
  have hp : AllNonzero (P.2.1, P.1, P.2.2) :=
    fun s => ⟨(hP s).2.1, (hP s).1, (hP s).2.2⟩
  have h := finrank_tangent_splitA_le hn (P.2.1, P.1, P.2.2) hp t a b ha hb hab
  rw [finrank_tangent_swap P] at h
  exact (finrank_tangent_swap (splitFactorsA (P.2.1, P.1, P.2.2) t a b)).le.trans h

/-- The same dimension increment holds for a third-mode split. -/
theorem finrank_tangent_splitC_le {n r : ℕ} (hn : 2 ≤ n)
    (P : FactorSpace K n n n r) (hP : AllNonzero P)
    (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a + b = P.2.2 t) :
    finrank K (rdzTangentSubmodule (splitFactorsC P t a b)) ≤
      finrank K (rdzTangentSubmodule P) + (2 * n - 2) := by
  have hp : AllNonzero (P.2.2, P.1, P.2.1) :=
    fun s => ⟨(hP s).2.2, (hP s).1, (hP s).2.1⟩
  have h := finrank_tangent_splitA_le hn (P.2.2, P.1, P.2.1) hp t a b ha hb hab
  rw [finrank_tangent_rotate P] at h
  exact (finrank_tangent_rotate (splitFactorsC P t a b)).symm.le.trans h

open scoped TensorProduct

private def tensorCoordinates (n : ℕ) :
    (((Fin n → K) ⊗[K] (Fin n → K)) ⊗[K] (Fin n → K)) ≃ₗ[K]
      Tensor3 K n n n :=
  (TensorProduct.piScalarRight K K _ (Fin n)).trans
    (LinearEquiv.piCongrRight fun _ => TensorProduct.piScalarRight K K _ (Fin n))

private theorem tensorCoordinates_pure {n : ℕ} (u v w : Fin n → K) :
    tensorCoordinates n ((v ⊗ₜ[K] u) ⊗ₜ[K] w) = pureA v w u := by
  ext k i j
  change ((TensorProduct.piScalarRight K K _ (Fin n))
    ((v ⊗ₜ[K] u) ⊗ₜ[K] w) k |> TensorProduct.piScalarRight K K _ (Fin n)) i j = _
  simp only [TensorProduct.piScalarRight_apply, TensorProduct.piScalarRightHom_tmul]
  rw [map_smul, TensorProduct.piScalarRightHom_tmul]
  change w k * (u i * v j) = u i * v j * w k
  ring

private def tensorBasisChange {n : ℕ}
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K)) :
    Tensor3 K n n n ≃ₗ[K] Tensor3 K n n n :=
  (tensorCoordinates n).symm.trans
    ((TensorProduct.congr (TensorProduct.congr eB eA) eC).trans (tensorCoordinates n))

private theorem tensorBasisChange_pure {n : ℕ}
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K)) (u v w : Fin n → K) :
    tensorBasisChange eA eB eC (pureA v w u) = pureA (eB v) (eC w) (eA u) := by
  change tensorCoordinates n ((TensorProduct.congr (TensorProduct.congr eB eA) eC)
    ((tensorCoordinates n).symm (pureA v w u))) = _
  rw [← tensorCoordinates_pure u v w, LinearEquiv.symm_apply_apply,
    TensorProduct.congr_tmul, TensorProduct.congr_tmul, tensorCoordinates_pure]

/-- Independent invertible changes of coordinates and nonzero term scalings. -/
def basisFactors {n r : ℕ} (P : FactorSpace K n n n r)
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K))
    (cA cB cC : Fin r → Kˣ) : FactorSpace K n n n r :=
  (fun t => (cA t : K) • eA (P.1 t),
   fun t => (cB t : K) • eB (P.2.1 t),
   fun t => (cC t : K) • eC (P.2.2 t))

private theorem tangent_basisFactors_le {n r : ℕ} (P : FactorSpace K n n n r)
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K))
    (cA cB cC : Fin r → Kˣ) :
    rdzTangentSubmodule (basisFactors P eA eB eC cA cB cC) ≤
      (rdzTangentSubmodule P).map (tensorBasisChange eA eB eC).toLinearMap := by
  apply tangent_le
  · intro t u
    refine ⟨pureA (P.2.1 t) (P.2.2 t)
      (((cB t : K) * (cC t : K)) • eA.symm u), pureA_mem P t _, ?_⟩
    rw [LinearEquiv.coe_toLinearMap, tensorBasisChange_pure]
    simp only [map_smul, LinearEquiv.apply_symm_apply]
    ext k i j
    dsimp only [LinearMap.smul_apply, Pi.smul_apply, Matrix.smul_apply]
    change ((cB t : K) * (cC t : K)) * (u i * eB (P.2.1 t) j * eC (P.2.2 t) k) =
      u i * ((cB t : K) * eB (P.2.1 t) j) * ((cC t : K) * eC (P.2.2 t) k)
    ring
  · intro t v
    refine ⟨pureB (P.1 t) (P.2.2 t)
      (((cA t : K) * (cC t : K)) • eB.symm v), pureB_mem P t _, ?_⟩
    change tensorBasisChange eA eB eC (pureA _ _ _) = _
    rw [tensorBasisChange_pure]
    ext k i j
    simp only [map_smul, LinearEquiv.apply_symm_apply]
    change eA (P.1 t) i * (((cA t : K) * (cC t : K)) * v j) * eC (P.2.2 t) k =
      ((cA t : K) * eA (P.1 t) i) * v j * ((cC t : K) * eC (P.2.2 t) k)
    ring
  · intro t w
    refine ⟨pureC (P.1 t) (P.2.1 t)
      (((cA t : K) * (cB t : K)) • eC.symm w), pureC_mem P t _, ?_⟩
    change tensorBasisChange eA eB eC (pureA _ _ _) = _
    rw [tensorBasisChange_pure]
    ext k i j
    simp only [map_smul, LinearEquiv.apply_symm_apply]
    change eA (P.1 t) i * eB (P.2.1 t) j * (((cA t : K) * (cB t : K)) * w k) =
      ((cA t : K) * eA (P.1 t) i) * ((cB t : K) * eB (P.2.1 t) j) * w k
    ring

/-- Invertible coordinate changes and unit scalings preserve tangent dimension. -/
theorem finrank_tangent_basisFactors {n r : ℕ} (P : FactorSpace K n n n r)
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K))
    (cA cB cC : Fin r → Kˣ) :
    finrank K (rdzTangentSubmodule (basisFactors P eA eB eC cA cB cC)) =
      finrank K (rdzTangentSubmodule P) := by
  have h₁ := Submodule.finrank_mono (tangent_basisFactors_le P eA eB eC cA cB cC)
  rw [LinearEquiv.finrank_map_eq] at h₁
  have h₂ := Submodule.finrank_mono (tangent_basisFactors_le
    (basisFactors P eA eB eC cA cB cC) eA.symm eB.symm eC.symm
    (fun t => (cA t)⁻¹) (fun t => (cB t)⁻¹) (fun t => (cC t)⁻¹))
  rw [LinearEquiv.finrank_map_eq] at h₂
  have hinv : basisFactors (basisFactors P eA eB eC cA cB cC)
      eA.symm eB.symm eC.symm (fun t => (cA t)⁻¹)
      (fun t => (cB t)⁻¹) (fun t => (cC t)⁻¹) = P := by
    ext t i <;> simp [basisFactors, map_smul, smul_smul]
  rw [hinv] at h₂
  omega

/-- Nonzero factors remain nonzero under coordinate changes and unit scalings. -/
theorem allNonzero_basisFactors {n r : ℕ} (P : FactorSpace K n n n r)
    (hP : AllNonzero P) (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K))
    (cA cB cC : Fin r → Kˣ) : AllNonzero (basisFactors P eA eB eC cA cB cC) := by
  intro t
  exact ⟨smul_ne_zero (Units.ne_zero _) (eA.map_ne_zero_iff.mpr (hP t).1),
    smul_ne_zero (Units.ne_zero _) (eB.map_ne_zero_iff.mpr (hP t).2.1),
    smul_ne_zero (Units.ne_zero _) (eC.map_ne_zero_iff.mpr (hP t).2.2)⟩

/-- Configurations obtained from the diagonal by changes of basis and nonzero splits. -/
inductive SplitReachable (n : ℕ) : (Σ r, FactorSpace K n n n r) → Prop
  | base : SplitReachable n ⟨n, diagonalFactors K n⟩
  | basisChange {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩)
      (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K)) (cA cB cC : Fin r → Kˣ) :
      SplitReachable n ⟨r, basisFactors P eA eB eC cA cB cC⟩
  | splitA {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.1 t) : SplitReachable n ⟨r + 1, splitFactorsA P t a b⟩
  | splitB {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.2.1 t) : SplitReachable n ⟨r + 1, splitFactorsB P t a b⟩
  | splitC {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.2.2 t) : SplitReachable n ⟨r + 1, splitFactorsC P t a b⟩

/-- Every reachable configuration has nonzero factors in every term. -/
theorem SplitReachable.allNonzero {n : ℕ} {x : Σ r, FactorSpace K n n n r}
    (hreach : SplitReachable n x) : AllNonzero x.2 := by
  induction hreach with
  | base =>
    intro t
    have he : (Pi.single t 1 : Fin n → K) ≠ 0 := by
      intro h
      have hh := congrFun h t
      simp at hh
    exact ⟨he, he, he⟩
  | basisChange _ eA eB eC cA cB cC ih =>
    exact allNonzero_basisFactors _ ih eA eB eC cA cB cC
  | splitA _ hP t a b ha hb _ _ =>
    exact allNonzero_splitFactorsA _ hP t a b ha hb
  | @splitB r P _ hP t a b ha hb _ _ =>
    have hp : AllNonzero (P.2.1, P.1, P.2.2) :=
      fun s => ⟨(hP s).2.1, (hP s).1, (hP s).2.2⟩
    have h := allNonzero_splitFactorsA _ hp t a b ha hb
    exact fun s => ⟨(h s).2.1, (h s).1, (h s).2.2⟩
  | @splitC r P _ hP t a b ha hb _ _ =>
    have hp : AllNonzero (P.2.2, P.1, P.2.1) :=
      fun s => ⟨(hP s).2.2, (hP s).1, (hP s).2.1⟩
    have h := allNonzero_splitFactorsA _ hp t a b ha hb
    exact fun s => ⟨(h s).2.1, (h s).2.2, (h s).1⟩

/-- The number of splits controls both length and tangent dimension. -/
theorem SplitReachable.dimension_bound {n : ℕ} (hn : 2 ≤ n)
    {x : Σ r, FactorSpace K n n n r} (hreach : SplitReachable n x) :
    ∃ k, x.1 = n + k ∧ finrank K (rdzTangentSubmodule x.2) ≤
      3 * n ^ 2 - 2 * n + k * (2 * n - 2) := by
  induction hreach with
  | base => exact ⟨0, by simp, by simpa using (finrank_tangent_diagonal (K := K) (n := n))⟩
  | @basisChange r P _ eA eB eC cA cB cC ih =>
    obtain ⟨k, hk, hd⟩ := ih
    exact ⟨k, hk, by simpa only [finrank_tangent_basisFactors] using hd⟩
  | @splitA r P _ hP t a b ha hb hab ih =>
    obtain ⟨k, hk, hd⟩ := ih
    refine ⟨k + 1, by dsimp at hk ⊢; omega, ?_⟩
    have h := finrank_tangent_splitA_le hn P hP t a b ha hb hab
    dsimp at hd ⊢
    rw [Nat.add_mul, one_mul]
    omega
  | @splitB r P _ hP t a b ha hb hab ih =>
    obtain ⟨k, hk, hd⟩ := ih
    refine ⟨k + 1, by dsimp at hk ⊢; omega, ?_⟩
    have h := finrank_tangent_splitB_le hn P hP t a b ha hb hab
    dsimp at hd ⊢
    rw [Nat.add_mul, one_mul]
    omega
  | @splitC r P _ hP t a b ha hb hab ih =>
    obtain ⟨k, hk, hd⟩ := ih
    refine ⟨k + 1, by dsimp at hk ⊢; omega, ?_⟩
    have h := finrank_tangent_splitC_le hn P hP t a b ha hb hab
    dsimp at hd ⊢
    rw [Nat.add_mul, one_mul]
    omega

/-- Theorem 5.1: a full tangent reached by nonzero diagonal splitting
requires at least half the square of the mode size in summands. -/
theorem diagonal_splitting_lower_bound {n r : ℕ} (hn : 2 ≤ n)
    (P : FactorSpace K n n n r) (hreach : SplitReachable n ⟨r, P⟩)
    (hfull : rdzTangentSubmodule P = ⊤) : n ^ 2 ≤ 2 * r := by
  obtain ⟨k, hk, hd⟩ := hreach.dimension_bound hn
  have he : finrank K (rdzTangentSubmodule P) = n ^ 3 := by
    rw [hfull, finrank_top]
    change finrank K (Fin n → Fin n → Fin n → K) = n ^ 3
    simp [Module.finrank_pi_fintype, pow_succ, mul_assoc]
  exact diagonal_splitting_length_bound hn hk (by simpa only [he] using hd)

/-- Rectangular Kronecker factors, with the second spatial index first. -/
def rectKronFactors {a b c r a' b' c' q : ℕ}
    (P : FactorSpace K a b c r) (Q : FactorSpace K a' b' c' q) :
    FactorSpace K (a * a') (b * b') (c * c') (r * q) :=
  (fun t i => Q.1 (finProdFinEquiv.symm t).2
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm a a') i)).1 *
      P.1 (finProdFinEquiv.symm t).1
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm a a') i)).2,
   fun t j => Q.2.1 (finProdFinEquiv.symm t).2
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm b b') j)).1 *
      P.2.1 (finProdFinEquiv.symm t).1
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm b b') j)).2,
   fun t k => Q.2.2 (finProdFinEquiv.symm t).2
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm c c') k)).1 *
      P.2.2 (finProdFinEquiv.symm t).1
      (finProdFinEquiv.symm (Fin.cast (Nat.mul_comm c c') k)).2)

/-- Compatibility uses only the transports between `a*k` and `k*a`. -/
theorem rectKronFactors_eq_kronFactors {a b c r k q : ℕ}
    (P : FactorSpace K a b c r) (Q : FactorSpace K k k k q) :
    rectKronFactors P Q =
      (fun t i => (kronFactors P Q).1 t (Fin.cast (Nat.mul_comm a k) i),
       fun t j => (kronFactors P Q).2.1 t (Fin.cast (Nat.mul_comm b k) j),
       fun t l => (kronFactors P Q).2.2 t (Fin.cast (Nat.mul_comm c k) l)) := rfl

private def splitIndex (a b : ℕ) : Fin (a * b) ≃ Fin b × Fin a :=
  (finCongr (Nat.mul_comm a b)).trans finProdFinEquiv.symm

private def separateCoordinates (a b c a' b' c' : ℕ) :
    Tensor3 K (a * a') (b * b') (c * c') ≃ₗ[K]
      (Fin c' → Fin a' → Fin b' → Tensor3 K a b c) where
  toFun T k' i' j' k i j := T
    ((splitIndex c c').symm (k', k))
    ((splitIndex a a').symm (i', i)) ((splitIndex b b').symm (j', j))
  invFun T k i j := T ((splitIndex c c') k).1 ((splitIndex a a') i).1
    ((splitIndex b b') j).1 ((splitIndex c c') k).2
    ((splitIndex a a') i).2 ((splitIndex b b') j).2
  left_inv T := by funext k i j; simp
  right_inv T := by funext k' i' j' k i j; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def kronCoordinates (a b c a' b' c' : ℕ) :
    Tensor3 K a b c ⊗[K] Tensor3 K a' b' c' ≃ₗ[K]
      Tensor3 K (a * a') (b * b') (c * c') := by
  classical
  exact ((TensorProduct.piRight K K _ _).trans
    ((LinearEquiv.piCongrRight fun _ => TensorProduct.piRight K K _ _).trans
      (LinearEquiv.piCongrRight fun _ => LinearEquiv.piCongrRight fun _ =>
        TensorProduct.piScalarRight K K _ _))).trans
    (separateCoordinates a b c a' b' c').symm

private theorem kronCoordinates_tmul {a b c a' b' c' : ℕ}
    (X : Tensor3 K a b c) (Y : Tensor3 K a' b' c') (k i j) :
    kronCoordinates a b c a' b' c' (X ⊗ₜ[K] Y) k i j =
      Y ((splitIndex c c') k).1 ((splitIndex a a') i).1 ((splitIndex b b') j).1 *
      X ((splitIndex c c') k).2 ((splitIndex a a') i).2 ((splitIndex b b') j).2 := by
  classical
  change (TensorProduct.piScalarRight K K (Tensor3 K a b c) (Fin b'))
    ((TensorProduct.piRight K K (Tensor3 K a b c) (fun _ : Fin a' => Fin b' → K))
      ((TensorProduct.piRight K K (Tensor3 K a b c)
        (fun _ : Fin c' => Fin a' → Fin b' → K)) (X ⊗ₜ[K] Y)
        ((splitIndex c c') k).1) ((splitIndex a a') i).1)
    ((splitIndex b b') j).1 ((splitIndex c c') k).2
    ((splitIndex a a') i).2 ((splitIndex b b') j).2 = _
  simp only [TensorProduct.piRight_apply, TensorProduct.piScalarRight_apply]
  rfl

private def kronVec {a a' : ℕ} (u : Fin a → K) (v : Fin a' → K)
    (i : Fin (a * a')) : K :=
  v ((splitIndex a a') i).1 * u ((splitIndex a a') i).2

private theorem pureA_kron_sum {a b c a' b' c' : ℕ}
    (u : Fin (a * a') → K) (v : Fin b → K) (w : Fin c → K)
    (v' : Fin b' → K) (w' : Fin c' → K) :
    pureA (kronVec v v') (kronVec w w') u =
      ∑ i' : Fin a', kronCoordinates a b c a' b' c'
        (pureA v w (fun i => u ((splitIndex a a').symm (i', i))) ⊗ₜ[K]
          pureA v' w' (Pi.single i' 1)) := by
  classical
  ext k i j
  simp only [Finset.sum_apply, Matrix.sum_apply, kronCoordinates_tmul]
  change u i * kronVec v v' j * kronVec w w' k =
    ∑ x, ((Pi.single x 1 : Fin a' → K) ((splitIndex a a') i).1 *
      v' ((splitIndex b b') j).1 * w' ((splitIndex c c') k).1) *
      (u ((splitIndex a a').symm (x, ((splitIndex a a') i).2)) *
        v ((splitIndex b b') j).2 * w ((splitIndex c c') k).2)
  simp [kronVec, Pi.single_apply, ite_mul]
  ring

private theorem pureB_kron_sum {a b c a' b' c' : ℕ}
    (v : Fin (b * b') → K) (u : Fin a → K) (w : Fin c → K)
    (u' : Fin a' → K) (w' : Fin c' → K) :
    pureB (kronVec u u') (kronVec w w') v =
      ∑ j' : Fin b', kronCoordinates a b c a' b' c'
        (pureB u w (fun j => v ((splitIndex b b').symm (j', j))) ⊗ₜ[K]
          pureB u' w' (Pi.single j' 1)) := by
  classical
  ext k i j
  simp only [Finset.sum_apply, Matrix.sum_apply, kronCoordinates_tmul]
  change kronVec u u' i * v j * kronVec w w' k =
    ∑ x, (u' ((splitIndex a a') i).1 *
      (Pi.single x 1 : Fin b' → K) ((splitIndex b b') j).1 * w' ((splitIndex c c') k).1) *
      (u ((splitIndex a a') i).2 * v ((splitIndex b b').symm (x, ((splitIndex b b') j).2)) *
        w ((splitIndex c c') k).2)
  simp [kronVec, Pi.single_apply, ite_mul, mul_ite]
  ring

private theorem pureC_kron_sum {a b c a' b' c' : ℕ}
    (w : Fin (c * c') → K) (u : Fin a → K) (v : Fin b → K)
    (u' : Fin a' → K) (v' : Fin b' → K) :
    pureC (kronVec u u') (kronVec v v') w =
      ∑ k : Fin c, kronCoordinates a b c a' b' c'
        (pureC u v (Pi.single k 1) ⊗ₜ[K]
          pureC u' v' (fun k' => w ((splitIndex c c').symm (k', k)))) := by
  classical
  ext k i j
  simp only [Finset.sum_apply, Matrix.sum_apply, kronCoordinates_tmul]
  change kronVec u u' i * kronVec v v' j * w k =
    ∑ x, (u' ((splitIndex a a') i).1 * v' ((splitIndex b b') j).1 *
      w ((splitIndex c c').symm (((splitIndex c c') k).1, x))) *
      (u ((splitIndex a a') i).2 * v ((splitIndex b b') j).2 *
        (Pi.single x 1 : Fin c → K) ((splitIndex c c') k).2)
  simp [kronVec, Pi.single_apply, mul_ite]
  ring

private theorem rectKron_quotient_bound {a b c r a' b' c' q : ℕ}
    (P : FactorSpace K a b c r) (Q : FactorSpace K a' b' c' q)
    (S : Submodule K (Tensor3 K a b c)) (T : Submodule K (Tensor3 K a' b' c'))
    (hA : ∀ t u, pureA (P.2.1 t) (P.2.2 t) u ∈ S)
    (hB : ∀ t v, pureB (P.1 t) (P.2.2 t) v ∈ S)
    (hC : ∀ t w, pureC (Q.1 t) (Q.2.1 t) w ∈ T) :
    finrank K (Tensor3 K a b c ⧸ S) * finrank K (Tensor3 K a' b' c' ⧸ T) ≤
      finrank K (Tensor3 K (a * a') (b * b') (c * c') ⧸
        rdzTangentSubmodule (rectKronFactors P Q)) := by
  classical
  let e := kronCoordinates (K := K) a b c a' b' c'
  let f := (TensorProduct.map S.mkQ T.mkQ).comp e.symm.toLinearMap
  have hf : Function.Surjective f :=
    (TensorProduct.map_surjective S.mkQ_surjective T.mkQ_surjective).comp e.symm.surjective
  have hle : rdzTangentSubmodule (rectKronFactors P Q) ≤ LinearMap.ker f := by
    apply tangent_le
    · intro t u
      change f (pureA (kronVec (P.2.1 (finProdFinEquiv.symm t).1)
        (Q.2.1 (finProdFinEquiv.symm t).2))
        (kronVec (P.2.2 (finProdFinEquiv.symm t).1)
          (Q.2.2 (finProdFinEquiv.symm t).2)) u) = 0
      rw [pureA_kron_sum, map_sum]
      apply Finset.sum_eq_zero
      intro i' _
      change TensorProduct.map S.mkQ T.mkQ (e.symm (e _)) = 0
      rw [LinearEquiv.symm_apply_apply, TensorProduct.map_tmul, S.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero S).mpr (hA _ _), TensorProduct.zero_tmul]
    · intro t v
      change f (pureB (kronVec (P.1 (finProdFinEquiv.symm t).1)
        (Q.1 (finProdFinEquiv.symm t).2))
        (kronVec (P.2.2 (finProdFinEquiv.symm t).1)
          (Q.2.2 (finProdFinEquiv.symm t).2)) v) = 0
      rw [pureB_kron_sum, map_sum]
      apply Finset.sum_eq_zero
      intro j' _
      change TensorProduct.map S.mkQ T.mkQ (e.symm (e _)) = 0
      rw [LinearEquiv.symm_apply_apply, TensorProduct.map_tmul, S.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero S).mpr (hB _ _), TensorProduct.zero_tmul]
    · intro t w
      change f (pureC (kronVec (P.1 (finProdFinEquiv.symm t).1)
        (Q.1 (finProdFinEquiv.symm t).2))
        (kronVec (P.2.1 (finProdFinEquiv.symm t).1)
          (Q.2.1 (finProdFinEquiv.symm t).2)) w) = 0
      rw [pureC_kron_sum, map_sum]
      apply Finset.sum_eq_zero
      intro k _
      change TensorProduct.map S.mkQ T.mkQ (e.symm (e _)) = 0
      rw [LinearEquiv.symm_apply_apply, TensorProduct.map_tmul, T.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero T).mpr (hC _ _), TensorProduct.tmul_zero]
  have hdim := Submodule.finrank_mono hle
  have hr := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hf, finrank_top, Module.finrank_tensorProduct] at hr
  have hquot := (rdzTangentSubmodule (rectKronFactors P Q)).finrank_quotient_add_finrank
  omega

private theorem pure_mem_modeA {a b c r : ℕ} (P : FactorSpace K a b c r)
    (t : Fin r) (u : Fin a → K) : pureA (P.2.1 t) (P.2.2 t) u ∈ tangentModeA P := by
  classical
  refine ⟨Pi.single t u, ?_⟩
  ext k i j
  change (∑ l, (((Pi.single t u : Fin r → Fin a → K) l) i * P.2.1 l j * P.2.2 l k +
    P.1 l i * 0 * P.2.2 l k + P.1 l i * P.2.1 l j * 0)) = u i * P.2.1 t j * P.2.2 t k
  simp [Pi.single_apply, ite_apply, ite_mul]

private theorem pure_mem_modeB {a b c r : ℕ} (P : FactorSpace K a b c r)
    (t : Fin r) (v : Fin b → K) : pureB (P.1 t) (P.2.2 t) v ∈ tangentModeB P := by
  refine ⟨_, pure_mem_modeA (P.2.1, P.1, P.2.2) t v, ?_⟩
  ext k i j
  change v j * P.1 t i * P.2.2 t k = P.1 t i * v j * P.2.2 t k
  ring

private theorem pure_mem_modeC {a b c r : ℕ} (P : FactorSpace K a b c r)
    (t : Fin r) (w : Fin c → K) : pureC (P.1 t) (P.2.1 t) w ∈ tangentModeC P := by
  refine ⟨_, pure_mem_modeA (P.2.2, P.1, P.2.1) t w, ?_⟩
  ext k i j
  change w k * P.1 t i * P.2.1 t j = P.1 t i * P.2.1 t j * w k
  ring

private theorem tensor3_finrank (a b c : ℕ) : finrank K (Tensor3 K a b c) = a * b * c := by
  change finrank K (Fin c → Fin a → Fin b → K) = a * b * c
  simp [Module.finrank_pi_fintype, mul_comm, mul_left_comm]

/-- Rectangular annihilator obstruction: two mode annihilators on the left
and the remaining mode annihilator on the right give a corank lower bound. -/
theorem rectKronFactors_corank_lower_bound {a b c r a' b' c' q : ℕ}
    (P : FactorSpace K a b c r) (Q : FactorSpace K a' b' c' q) :
    (a * b * c - finrank K (tangentModeA P) - finrank K (tangentModeB P)) *
      (a' * b' * c' - finrank K (tangentModeC Q)) ≤
      finrank K (Tensor3 K (a * a') (b * b') (c * c') ⧸
        rdzTangentSubmodule (rectKronFactors P Q)) := by
  let S := tangentModeA P ⊔ tangentModeB P
  have h := rectKron_quotient_bound P Q S (tangentModeC Q)
    (fun t u => (le_sup_left : tangentModeA P ≤ S) (pure_mem_modeA P t u))
    (fun t v => (le_sup_right : tangentModeB P ≤ S) (pure_mem_modeB P t v))
    (pure_mem_modeC Q)
  have hs := S.finrank_quotient_add_finrank
  have ht := (tangentModeC Q).finrank_quotient_add_finrank
  have hd : finrank K S + finrank K ↥(tangentModeA P ⊓ tangentModeB P) =
      finrank K (tangentModeA P) + finrank K (tangentModeB P) :=
    Submodule.finrank_sup_add_finrank_inf_eq (tangentModeA P) (tangentModeB P)
  rw [tensor3_finrank] at hs ht
  have h₁ : a * b * c - finrank K (tangentModeA P) - finrank K (tangentModeB P) ≤
      finrank K (Tensor3 K a b c ⧸ S) := by omega
  have h₂ : a' * b' * c' - finrank K (tangentModeC Q) =
      finrank K (Tensor3 K a' b' c' ⧸ tangentModeC Q) := by omega
  exact (Nat.mul_le_mul h₁ h₂.le).trans h

private def castFactors {a b c A B C r : ℕ}
    (ha : a = A) (hb : b = B) (hc : c = C) (P : FactorSpace K a b c r) :
    FactorSpace K A B C r :=
  (fun t i => P.1 t (Fin.cast ha.symm i),
   fun t j => P.2.1 t (Fin.cast hb.symm j),
   fun t k => P.2.2 t (Fin.cast hc.symm k))

private theorem corank_castFactors {a b c A B C r : ℕ}
    (ha : a = A) (hb : b = B) (hc : c = C) (P : FactorSpace K a b c r) :
    finrank K (Tensor3 K A B C ⧸ rdzTangentSubmodule (castFactors ha hb hc P)) =
      finrank K (Tensor3 K a b c ⧸ rdzTangentSubmodule P) := by
  subst A; subst B; subst C; rfl

/-- The same obstruction for the core library's Kronecker construction. -/
theorem kronFactors_corank_lower_bound {a b c r k q : ℕ}
    (P : FactorSpace K a b c r) (Q : FactorSpace K k k k q) :
    (a * b * c - finrank K (tangentModeA P) - finrank K (tangentModeB P)) *
      (k ^ 3 - finrank K (tangentModeC Q)) ≤
      finrank K (Tensor3 K (k * a) (k * b) (k * c) ⧸
        rdzTangentSubmodule (kronFactors P Q)) := by
  have h := rectKronFactors_corank_lower_bound P Q
  have he : rectKronFactors P Q = castFactors
      (Nat.mul_comm k a) (Nat.mul_comm k b) (Nat.mul_comm k c) (kronFactors P Q) :=
    rectKronFactors_eq_kronFactors P Q
  rw [he, corank_castFactors] at h
  simpa only [pow_succ, pow_zero, one_mul] using h

/-- Mode efficiency suffices for non-surjectivity of the Kronecker derivative. -/
theorem kronFactors_not_surjective_of_mode_bounds {n m r q : ℕ}
    (P : FactorSpace K n n n r) (Q : FactorSpace K m m m q)
    (hP : finrank K (tangentModeA P) + finrank K (tangentModeB P) < n ^ 3)
    (hQ : finrank K (tangentModeC Q) < m ^ 3) :
    ¬ Function.Surjective (addMapDerivLin (kronFactors P Q)) := by
  intro hfull
  have h := kronFactors_corank_lower_bound P Q
  have he : rdzTangentSubmodule (kronFactors P Q) = ⊤ :=
    LinearMap.range_eq_top.mpr hfull
  have hz : finrank K (Tensor3 K (m * n) (m * n) (m * n) ⧸
      rdzTangentSubmodule (kronFactors P Q)) = 0 := by
    have hquot := (rdzTangentSubmodule (kronFactors P Q)).finrank_quotient_add_finrank
    rw [he] at hquot ⊢
    rw [finrank_top] at hquot
    omega
  rw [hz] at h
  have hleft : 0 < n * n * n - finrank K (tangentModeA P) -
      finrank K (tangentModeB P) := by
    simp only [pow_succ, pow_zero, one_mul] at hP
    omega
  have hright : 0 < m ^ 3 - finrank K (tangentModeC Q) := Nat.sub_pos_of_lt hQ
  exact (Nat.not_lt_of_ge h) (Nat.mul_pos hleft hright)

private theorem mode_size_bound {a b c r : ℕ} (P : FactorSpace K a b c r) :
    finrank K (tangentModeA P) ≤ a * r ∧
    finrank K (tangentModeB P) ≤ b * r ∧
    finrank K (tangentModeC P) ≤ c * r := by
  have hA := LinearMap.finrank_range_le (modeALin P)
  have hB := LinearMap.finrank_range_le (modeALin (P.2.1, P.1, P.2.2))
  have hC := LinearMap.finrank_range_le (modeALin (P.2.2, P.1, P.2.1))
  change finrank K (tangentModeA P) ≤ _ at hA
  change finrank K (tangentModeA (P.2.1, P.1, P.2.2)) ≤ _ at hB
  change finrank K (tangentModeA (P.2.2, P.1, P.2.1)) ≤ _ at hC
  refine ⟨?_, ?_, ?_⟩
  · simpa [Module.finrank_pi_fintype, mul_comm] using hA
  · change finrank K ((tangentModeA (P.2.1, P.1, P.2.2)).map swapAB.toLinearMap) ≤ _
    rw [LinearEquiv.finrank_map_eq]
    simpa [Module.finrank_pi_fintype, mul_comm] using hB
  · change finrank K ((tangentModeA (P.2.2, P.1, P.2.1)).map rotateCAB.toLinearMap) ≤ _
    rw [LinearEquiv.finrank_map_eq]
    simpa [Module.finrank_pi_fintype, mul_comm] using hC

/-- Corollary 4.2: efficient cubic configurations cannot have a surjective
Kronecker derivative. No zero-sum assumption is needed for these length bounds. -/
theorem kronFactors_not_surjective_of_efficient {n m r q : ℕ}
    (P : FactorSpace K n n n r) (Q : FactorSpace K m m m q)
    (hr : 2 * r < n ^ 2) (hq : q < m ^ 2) :
    ¬ Function.Surjective (addMapDerivLin (kronFactors P Q)) := by
  obtain ⟨hA, hB, _⟩ := mode_size_bound P
  obtain ⟨_, _, hC⟩ := mode_size_bound Q
  apply kronFactors_not_surjective_of_mode_bounds P Q
  · have hn : 0 < n := by nlinarith [hr]
    have h := Nat.mul_lt_mul_of_pos_left hr hn
    nlinarith [hA, hB]
  · have hm : 0 < m := by nlinarith [hq]
    have h := Nat.mul_lt_mul_of_pos_left hq hm
    nlinarith [hC]

end MaxrankRdzAsymptotics
