module

public import WaringEsymm4.SexticSevenPinchFinal

/-!
Gauge invariance and exact elimination for the seven-label contraction problem.
These algebraic reductions do not assert the minimum contraction rank or its
application to extracted ideal dimensions.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenContractionRank4

open SexticSevenPinchUnconditional SexticSevenPinchFinal

/-- The edge coboundary evaluated on a triangle. -/
def edgeCoboundary (u : Fin 7 → Fin 7 → ℂ) (i j k : Fin 7) : ℂ :=
  u i j + u i k + u j k

/-- A coefficient vector whose triangle evaluation is an edge coboundary. -/
def HasCoboundary (w : Fin 7 → Fin 7 → ℂ) (v : Fin 7 → ℂ) : Prop :=
  ∃ u : Fin 7 → Fin 7 → ℂ,
    (∀ i j, u i j = u j i) ∧
    ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
      tripleEvaluation w v i j k = edgeCoboundary u i j k

/-- The zero vector has zero coboundary. -/
theorem hasCoboundary_zero (w : Fin 7 → Fin 7 → ℂ) :
    HasCoboundary w 0 := by
  refine ⟨0, ?_, ?_⟩
  · intro i j
    rfl
  · intro i j k _ _ _
    simp [tripleEvaluation, edgeCoboundary]

/-- Coboundary coefficient vectors are closed under addition. -/
theorem HasCoboundary.add {w : Fin 7 → Fin 7 → ℂ} {v z : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (hz : HasCoboundary w z) :
    HasCoboundary w (v + z) := by
  obtain ⟨u, hu, h⟩ := hv
  obtain ⟨t, ht, g⟩ := hz
  refine ⟨fun i j => u i j + t i j, ?_, ?_⟩
  · intro i j
    exact congrArg₂ (· + ·) (hu i j) (ht i j)
  · intro i j k hij hik hjk
    have h₁ := h i j k hij hik hjk
    have h₂ := g i j k hij hik hjk
    simp only [tripleEvaluation, edgeCoboundary, Pi.add_apply] at *
    linear_combination h₁ + h₂

/-- Coboundary coefficient vectors are closed under scalar multiplication. -/
theorem HasCoboundary.smul {w : Fin 7 → Fin 7 → ℂ} {v : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (c : ℂ) : HasCoboundary w (c • v) := by
  obtain ⟨u, hu, h⟩ := hv
  refine ⟨fun i j => c * u i j, ?_, ?_⟩
  · intro i j
    exact congrArg (c * ·) (hu i j)
  · intro i j k hij hik hjk
    have h₁ := h i j k hij hik hjk
    simp only [tripleEvaluation, edgeCoboundary, Pi.smul_apply, smul_eq_mul] at *
    linear_combination c * h₁

/-- The coefficient space defined by the triangle coboundary condition. -/
def coboundaryKernel (w : Fin 7 → Fin 7 → ℂ) : Submodule ℂ (Fin 7 → ℂ) where
  carrier := {v | HasCoboundary w v}
  zero_mem' := hasCoboundary_zero w
  add_mem' := fun hv hz => hv.add hz
  smul_mem' := fun c _ hv => hv.smul c

/-- Subtract a vertex potential from an edge weighting. -/
def gaugeWeight (w : Fin 7 → Fin 7 → ℂ) (p : Fin 7 → ℂ) :
    Fin 7 → Fin 7 → ℂ := fun i j => w i j - (p i + p j)

/-- The explicit coboundary accounting for a change of potential. -/
def potentialCorrection (p v : Fin 7 → ℂ) (i j : Fin 7) : ℂ :=
  p i * v j + p j * v i

/-- The potential correction is symmetric. -/
theorem potentialCorrection_symm (p v : Fin 7 → ℂ) (i j : Fin 7) :
    potentialCorrection p v i j = potentialCorrection p v j i := by
  unfold potentialCorrection
  ring

/-- A gauge change subtracts an edge coboundary from every triangle test. -/
theorem tripleEvaluation_gauge (w : Fin 7 → Fin 7 → ℂ) (p v : Fin 7 → ℂ)
    (i j k : Fin 7) :
    tripleEvaluation (gaugeWeight w p) v i j k =
      tripleEvaluation w v i j k - edgeCoboundary (potentialCorrection p v) i j k := by
  unfold tripleEvaluation gaugeWeight edgeCoboundary potentialCorrection
  ring

/-- Gauge changes preserve the coboundary condition. -/
theorem HasCoboundary.gauge {w : Fin 7 → Fin 7 → ℂ} {v : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (p : Fin 7 → ℂ) :
    HasCoboundary (gaugeWeight w p) v := by
  obtain ⟨u, hu, h⟩ := hv
  refine ⟨fun i j => u i j - potentialCorrection p v i j, ?_, ?_⟩
  · intro i j
    exact congrArg₂ (· - ·) (hu i j) (potentialCorrection_symm p v i j)
  · intro i j k hij hik hjk
    rw [tripleEvaluation_gauge, h i j k hij hik hjk]
    unfold edgeCoboundary
    ring

/-- Applying the opposite gauge recovers the original weighting. -/
theorem gaugeWeight_neg (w : Fin 7 → Fin 7 → ℂ) (p : Fin 7 → ℂ) :
    gaugeWeight (gaugeWeight w p) (-p) = w := by
  funext i j
  simp only [gaugeWeight, Pi.neg_apply]
  ring

/-- The full coefficient submodule is invariant under vertex potentials. -/
theorem coboundaryKernel_gauge (w : Fin 7 → Fin 7 → ℂ) (p : Fin 7 → ℂ) :
    coboundaryKernel (gaugeWeight w p) = coboundaryKernel w := by
  ext v
  change HasCoboundary (gaugeWeight w p) v ↔ HasCoboundary w v
  constructor
  · intro h
    simpa only [gaugeWeight_neg] using h.gauge (-p)
  · intro h
    exact h.gauge p

/-- The potential fixing the edges from zero and the edge one--two. -/
noncomputable def normalizingPotential (w : Fin 7 → Fin 7 → ℂ) (i : Fin 7) : ℂ :=
  let q := (w 0 1 + w 0 2 - w 1 2) / 2
  if i = 0 then q else w 0 i - q

/-- Every off-diagonal edge from zero vanishes in the normalized gauge. -/
theorem normalized_zero_edge (w : Fin 7 → Fin 7 → ℂ) (i : Fin 7)
    (hi : i ≠ 0) : gaugeWeight w (normalizingPotential w) 0 i = 0 := by
  simp [gaugeWeight, normalizingPotential, hi]

/-- The remaining anchor edge also vanishes. -/
theorem normalized_anchor_edge (w : Fin 7 → Fin 7 → ℂ) :
    gaugeWeight w (normalizingPotential w) 1 2 = 0 := by
  norm_num [gaugeWeight, normalizingPotential]
  ring

/-- Gauge changes preserve symmetry. -/
theorem gaugeWeight_symm (w : Fin 7 → Fin 7 → ℂ)
    (hs : ∀ i j, w i j = w j i) (p : Fin 7 → ℂ) (i j : Fin 7) :
    gaugeWeight w p i j = gaugeWeight w p j i := by
  simp only [gaugeWeight, hs i j, add_comm]

/-- Vanishing of all off-diagonal gauge weights gives a potential. -/
theorem potential_of_gauge_zero (w : Fin 7 → Fin 7 → ℂ) (p : Fin 7 → ℂ)
    (hz : ∀ i j, i ≠ j → gaugeWeight w p i j = 0) :
    ∃ q : Fin 7 → ℂ, ∀ i j, i ≠ j → w i j = q i + q j := by
  refine ⟨p, ?_⟩
  intro i j hij
  exact sub_eq_zero.mp (hz i j hij)

/-- The four anchor equations have a unique solution for the three new edges. -/
theorem anchor_elimination (u : Fin 7 → Fin 7 → ℂ) (k : Fin 7)
    (h012 : edgeCoboundary u 0 1 2 = 0)
    (h01k : edgeCoboundary u 0 1 k = 0)
    (h02k : edgeCoboundary u 0 2 k = 0)
    (h12k : edgeCoboundary u 1 2 k = 0) :
    u 0 k = u 1 2 ∧ u 1 k = u 0 2 ∧ u 2 k = u 0 1 := by
  unfold edgeCoboundary at *
  constructor
  · linear_combination (h01k + h02k - h12k - h012) / 2
  constructor
  · linear_combination (h01k + h12k - h02k - h012) / 2
  · linear_combination (h02k + h12k - h01k - h012) / 2

/-- Exact elimination for vectors vanishing at the three anchor labels. -/
theorem three_anchor_elimination
    (w u : Fin 7 → Fin 7 → ℂ) (v : Fin 7 → ℂ)
    (hT : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
      tripleEvaluation w v i j k = edgeCoboundary u i j k)
    (hw0 : ∀ k, k ≠ 0 → w 0 k = 0) (hw12 : w 1 2 = 0)
    (hv0 : v 0 = 0) (hv1 : v 1 = 0) (hv2 : v 2 = 0) :
    (∀ k, k ≠ 0 → k ≠ 1 → k ≠ 2 →
      u 0 k = u 1 2 ∧ u 1 k = u 0 2 ∧ u 2 k = u 0 1) ∧
    (∀ j k, j ≠ 0 → j ≠ 1 → j ≠ 2 →
      k ≠ 0 → k ≠ 1 → k ≠ 2 → j ≠ k → u j k = -2 * u 1 2) ∧
    (∀ j k, j ≠ 0 → j ≠ 1 → j ≠ 2 →
      k ≠ 0 → k ≠ 1 → k ≠ 2 → j ≠ k →
      v j * w 1 k + v k * w 1 j = 2 * (u 0 2 - u 1 2) ∧
      v j * w 2 k + v k * w 2 j = 2 * (u 0 1 - u 1 2)) ∧
    (∀ i j k, i ≠ 0 → i ≠ 1 → i ≠ 2 →
      j ≠ 0 → j ≠ 1 → j ≠ 2 → k ≠ 0 → k ≠ 1 → k ≠ 2 →
      i ≠ j → i ≠ k → j ≠ k → tripleEvaluation w v i j k = -6 * u 1 2) := by
  have h012 : edgeCoboundary u 0 1 2 = 0 := by
    rw [← hT 0 1 2 (by decide) (by decide) (by decide)]
    simp [tripleEvaluation, hv0, hv1, hv2]
  have hA (k : Fin 7) (hk0 : k ≠ 0) (hk1 : k ≠ 1) (hk2 : k ≠ 2) :
      u 0 k = u 1 2 ∧ u 1 k = u 0 2 ∧ u 2 k = u 0 1 := by
    apply anchor_elimination u k h012
    · rw [← hT 0 1 k (by decide) hk0.symm hk1.symm]
      simp [tripleEvaluation, hv0, hv1, hw0 1 (by decide)]
    · rw [← hT 0 2 k (by decide) hk0.symm hk2.symm]
      simp [tripleEvaluation, hv0, hv2, hw0 2 (by decide)]
    · rw [← hT 1 2 k (by decide) hk1.symm hk2.symm]
      simp [tripleEvaluation, hv1, hv2, hw12]
  have hB (j k : Fin 7) (hj0 : j ≠ 0) (hj1 : j ≠ 1) (hj2 : j ≠ 2)
      (hk0 : k ≠ 0) (hk1 : k ≠ 1) (hk2 : k ≠ 2) (hjk : j ≠ k) :
      u j k = -2 * u 1 2 := by
    have h := hT 0 j k hj0.symm hk0.symm hjk
    simp only [tripleEvaluation, hv0, hw0 j hj0, hw0 k hk0,
      zero_mul, mul_zero, add_zero, edgeCoboundary] at h
    rw [(hA j hj0 hj1 hj2).1, (hA k hk0 hk1 hk2).1] at h
    linear_combination -h
  refine ⟨hA, hB, ?_, ?_⟩
  · intro j k hj0 hj1 hj2 hk0 hk1 hk2 hjk
    have h₁ := hT 1 j k hj1.symm hk1.symm hjk
    have h₂ := hT 2 j k hj2.symm hk2.symm hjk
    simp only [tripleEvaluation, edgeCoboundary, hv1, hv2, zero_mul, zero_add] at h₁ h₂
    rw [(hA j hj0 hj1 hj2).2.1, (hA k hk0 hk1 hk2).2.1,
      hB j k hj0 hj1 hj2 hk0 hk1 hk2 hjk] at h₁
    rw [(hA j hj0 hj1 hj2).2.2, (hA k hk0 hk1 hk2).2.2,
      hB j k hj0 hj1 hj2 hk0 hk1 hk2 hjk] at h₂
    constructor
    · linear_combination h₁
    · linear_combination h₂
  · intro i j k hi0 hi1 hi2 hj0 hj1 hj2 hk0 hk1 hk2 hij hik hjk
    rw [hT i j k hij hik hjk]
    unfold edgeCoboundary
    rw [hB i j hi0 hi1 hi2 hj0 hj1 hj2 hij,
      hB i k hi0 hi1 hi2 hk0 hk1 hk2 hik,
      hB j k hj0 hj1 hj2 hk0 hk1 hk2 hjk]
    ring

/-- Constant coefficient vectors are always coboundaries for symmetric weights. -/
theorem hasCoboundary_constant (w : Fin 7 → Fin 7 → ℂ)
    (hs : ∀ i j, w i j = w j i) (c : ℂ) :
    HasCoboundary w (fun _ => c) := by
  refine ⟨fun i j => c * w i j, ?_, ?_⟩
  · intro i j
    exact congrArg (c * ·) (hs i j)
  · intro i j k _ _ _
    unfold tripleEvaluation edgeCoboundary
    ring

/-- A nonpotential weighting remains nonpotential in every gauge. -/
theorem gaugeWeight_no_potential (w : Fin 7 → Fin 7 → ℂ)
    (hn : ¬ ∃ p : Fin 7 → ℂ, ∀ i j, i ≠ j → w i j = p i + p j)
    (p : Fin 7 → ℂ) :
    ¬ ∃ q : Fin 7 → ℂ, ∀ i j, i ≠ j → gaugeWeight w p i j = q i + q j := by
  rintro ⟨q, hq⟩
  apply hn
  refine ⟨fun i => p i + q i, ?_⟩
  intro i j hij
  have h := hq i j hij
  unfold gaugeWeight at h
  linear_combination h

/-- Coboundary vectors satisfy every distinct-label octahedral equation. -/
theorem HasCoboundary.octahedral {w : Fin 7 → Fin 7 → ℂ} {v : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (hs : ∀ i j, w i j = w j i)
    (f : Fin 6 ↪ Fin 7) :
    octahedralEquation w v (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) = 0 := by
  obtain ⟨u, _, h⟩ := hv
  have hT (i j k : Fin 6) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
      tripleEvaluation w v (f i) (f j) (f k) =
        edgeCoboundary u (f i) (f j) (f k) :=
    h _ _ _ (f.injective.ne hij) (f.injective.ne hik) (f.injective.ne hjk)
  rw [octahedralEquation_eq_triples w v hs,
    hT 0 2 3 (by decide) (by decide) (by decide),
    hT 0 3 4 (by decide) (by decide) (by decide),
    hT 0 4 5 (by decide) (by decide) (by decide),
    hT 0 5 2 (by decide) (by decide) (by decide),
    hT 1 2 3 (by decide) (by decide) (by decide),
    hT 1 3 4 (by decide) (by decide) (by decide),
    hT 1 4 5 (by decide) (by decide) (by decide),
    hT 1 5 2 (by decide) (by decide) (by decide)]
  unfold edgeCoboundary
  ring

end WaringEsymm4.SexticSevenContractionRank4
