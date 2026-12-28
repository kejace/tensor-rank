module

public import WaringEsymm4.SexticSevenContractionRank4

/-!
Elementary relations, permutation invariance, dimension reductions and the
scalar contradiction in the third case. The unconditional kernel bound
and the extracted degree-five conclusion are not established here.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenContractionRank4Sealed

open SexticSevenContractionRank4 SexticSevenPinchFinal SexticSevenPinchUnconditional

/-- Fourteen relations annihilating edge coboundaries. -/
def relations (T : Fin 7 → Fin 7 → Fin 7 → ℂ) : Fin 14 → ℂ :=
  ![T 0 2 4 - T 0 2 5 - T 0 3 4 + T 0 3 5 - T 1 2 4 + T 1 2 5 + T 1 3 4 - T 1 3 5,
    T 0 1 4 - T 0 1 5 - T 0 3 4 + T 0 3 5 - T 1 2 4 + T 1 2 5 + T 2 3 4 - T 2 3 5,
    T 0 2 4 - T 0 2 6 - T 0 3 4 + T 0 3 6 - T 1 2 4 + T 1 2 6 + T 1 3 4 - T 1 3 6,
    T 0 1 4 - T 0 1 6 - T 0 3 4 + T 0 3 6 - T 1 2 4 + T 1 2 6 + T 2 3 4 - T 2 3 6,
    T 0 2 5 - T 0 2 6 - T 0 4 5 + T 0 4 6 - T 1 2 5 + T 1 2 6 + T 1 4 5 - T 1 4 6,
    T 0 1 5 - T 0 1 6 - T 0 4 5 + T 0 4 6 - T 1 2 5 + T 1 2 6 + T 2 4 5 - T 2 4 6,
    T 0 1 5 - T 0 1 6 - T 0 4 5 + T 0 4 6 - T 1 3 5 + T 1 3 6 + T 3 4 5 - T 3 4 6,
    2*T 0 1 3 - 2*T 0 1 5 - T 0 2 3 + T 0 2 5 - T 0 3 4 + T 0 4 5 -
      T 1 2 3 + T 1 2 5 - T 1 3 4 + T 1 4 5 + 2*T 2 3 4 - 2*T 2 4 5,
    2*T 0 1 3 - 2*T 0 1 6 - T 0 2 3 + T 0 2 6 - T 0 3 5 + T 0 5 6 -
      T 1 2 3 + T 1 2 6 - T 1 3 5 + T 1 5 6 + 2*T 2 3 5 - 2*T 2 5 6,
    2*T 0 1 2 - 2*T 0 1 5 - T 0 2 3 - T 0 2 4 + T 0 3 5 + T 0 4 5 -
      T 1 2 3 - T 1 2 4 + T 1 3 5 + T 1 4 5 + 2*T 2 3 4 - 2*T 3 4 5,
    2*T 0 1 2 - 2*T 0 1 6 - T 0 2 3 - T 0 2 5 + T 0 3 6 + T 0 5 6 -
      T 1 2 3 - T 1 2 5 + T 1 3 6 + T 1 5 6 + 2*T 2 3 5 - 2*T 3 5 6,
    2*T 0 1 2 - 2*T 0 1 6 - T 0 2 4 - T 0 2 5 + T 0 4 6 + T 0 5 6 -
      T 1 2 4 - T 1 2 5 + T 1 4 6 + T 1 5 6 + 2*T 2 4 5 - 2*T 4 5 6,
    -T 0 1 3 + T 0 1 5 + 2*T 0 2 3 - 2*T 0 2 5 - T 0 3 4 + T 0 4 5 -
      T 1 2 3 + T 1 2 5 + 2*T 1 3 4 - 2*T 1 4 5 - T 2 3 4 + T 2 4 5,
    -T 0 1 3 + T 0 1 6 + 2*T 0 2 3 - 2*T 0 2 6 - T 0 3 5 + T 0 5 6 -
      T 1 2 3 + T 1 2 6 + 2*T 1 3 5 - 2*T 1 5 6 - T 2 3 5 + T 2 5 6]

theorem relations_edgeCoboundary (u : Fin 7 → Fin 7 → ℂ) (r : Fin 14) :
    relations (edgeCoboundary u) r = 0 := by
  fin_cases r <;> norm_num [relations, edgeCoboundary] <;> ring

/-- Coboundary coefficient vectors satisfy all fourteen relations. -/
theorem HasCoboundary.relations_zero {w : Fin 7 → Fin 7 → ℂ} {v : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (r : Fin 14) :
    relations (tripleEvaluation w v) r = 0 := by
  obtain ⟨u, _, h⟩ := hv
  fin_cases r <;> norm_num [relations] <;>
    simp (disch := norm_num) only [h] <;> unfold edgeCoboundary <;> ring

/-- Two forms annihilating a subspace of codimension at most one have zero minors. -/
theorem minor_zero_of_codimension_le_one {n : ℕ}
    (U : Submodule ℂ (Fin n → ℂ))
    (hd : n ≤ Module.finrank ℂ U + 1)
    (l m : (Fin n → ℂ) →ₗ[ℂ] ℂ)
    (hl : ∀ u ∈ U, l u = 0) (hm : ∀ u ∈ U, m u = 0)
    (i j : Fin n) :
    l (Pi.single i 1) * m (Pi.single j 1) -
      l (Pi.single j 1) * m (Pi.single i 1) = 0 := by
  classical
  by_contra hn
  let x : Fin n → ℂ := Pi.single i 1
  let y : Fin n → ℂ := Pi.single j 1
  let d := l x * m y - l y * m x
  have hd0 : d ≠ 0 := hn
  let f := l.prod m
  have hf : Function.Surjective f := by
    intro z
    refine ⟨((m y * z.1 - l y * z.2) / d) • x +
      ((l x * z.2 - m x * z.1) / d) • y, ?_⟩
    apply Prod.ext
    · change l _ = z.1
      simp only [map_add, map_smul, smul_eq_mul]
      field_simp [hd0]
      dsimp [d]
      ring
    · change m _ = z.2
      simp only [map_add, map_smul, smul_eq_mul]
      field_simp [hd0]
      dsimp [d]
      ring
  have hle : U ≤ LinearMap.ker f := by
    intro u hu
    change (l u, m u) = 0
    rw [hl u hu, hm u hu]
    rfl
  have hmono := Submodule.finrank_mono hle
  have hr := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hf, finrank_top, Module.finrank_prod,
    Module.finrank_self, Module.finrank_pi, Fintype.card_fin] at hr
  omega

/-- Eliminate coordinates four and five without division. -/
def eliminatedRow (D z y x c₁ c₂ c₃ c₄ c₅ : ℂ) : Fin 3 → ℂ :=
  ![D*c₁ + 2*(z-x)*c₄ + 2*(z-y)*c₅, D*c₂,
    D*c₃ - 2*(z-x)*c₄ - 2*(z-y)*c₅]

/-- Rows zero, four, five, seven, eleven and twelve in the third case. -/
noncomputable def caseThreeRows (t z y x s : ℂ) : Fin 6 → Fin 3 → ℂ :=
  let D := 2*t + 2*z - 2*y - 2*x + s
  ![eliminatedRow D z y x (-y+x) (-y+x) (y-x) ((2*t-s)/2) ((-2*t+s)/2),
    eliminatedRow D z y x (-z+y) (-z+y) 0 (z-y) ((2*y-s)/2),
    eliminatedRow D z y x (-2*(z-y)) 0 0 (2*(z-y)) (2*z-2*x+s),
    eliminatedRow D z y x (-3*(t-x)) (t-x) ((8*z-2*y-8*x+5*s)/2)
      (3*(t-x)) (-(8*z-2*y-8*x+5*s)/2),
    eliminatedRow D z y x (-4*z+3*y+3*x-2*s) (2*z-y-x+s) 0
      ((6*z-6*y-2*x+3*s)/2) ((6*z-2*y-6*x+3*s)/2),
    eliminatedRow D z y x 0 (-2*(t-x)) (-2*(z-y-x+s)) 0 (2*(z-y-x+s))]

/-- An ordered two by two minor. -/
def minor {m n : ℕ} (A : Fin m → Fin n → ℂ) (r s : Fin m) (i j : Fin n) : ℂ :=
  A r i * A s j - A r j * A s i

/-- The third case cannot have all its two by two minors zero. -/
theorem caseThree_minor_contradiction (t z y x s : ℂ)
    (hD : 2*t + 2*z - 2*y - 2*x + s ≠ 0)
    (h : ∀ r q i j, minor (caseThreeRows t z y x s) r q i j = 0) : False := by
  by_cases hzy : z = y
  · subst y
    by_cases hzx : z = x
    · subst x
      have hs : s = z := by
        have h₁ := h 4 5 0 2
        have he : 4*(s-z)^2*(2*t-2*z+s)^2 = 0 := by
          norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
          linear_combination h₁
        have hd : 2*t-2*z+s ≠ 0 := by
          convert hD using 1; ring
        have he' : s-z = 0 := by
          simpa [mul_eq_zero, hd] using he
        exact sub_eq_zero.mp he'
      subst s
      have hz : z = 0 := by
        have h₁ := h 4 3 1 2
        have he : 3/2*z^2*(2*t-z)^2 = 0 := by
          norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
          linear_combination h₁
        have hd : 2*t-z ≠ 0 := by
          convert hD using 1; ring
        have hn : (3/2 : ℂ) ≠ 0 := by norm_num
        simpa [mul_eq_zero, hd, hn] using he
      subst z
      have ht : t ≠ 0 := by
        intro ht
        apply hD
        simp [ht]
      have h₁ := h 3 5 0 1
      have he : 24*t^4 = 0 := by
        norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
        linear_combination h₁
      simp [mul_eq_zero, ht] at he
    · have hs : s = x := by
        have h₁ := h 0 5 0 2
        have he : 4*(z-x)*(s-x)^2*(2*t-2*x+s) = 0 := by
          norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
          linear_combination h₁
        have hd : 2*t-2*x+s ≠ 0 := by
          convert hD using 1; ring
        have he' : s-x = 0 := by
          simpa [mul_eq_zero, sub_ne_zero.mpr hzx, hd] using he
        exact sub_eq_zero.mp he'
      subst s
      have hx : x = 0 := by
        have h₁ := h 0 4 1 2
        have he : (z-x)^2*x*(2*t-x) = 0 := by
          norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
          linear_combination h₁
        have hd : 2*t-x ≠ 0 := by
          convert hD using 1; ring
        simpa [mul_eq_zero, sub_ne_zero.mpr hzx, hd] using he
      subst x
      have hz : z ≠ 0 := hzx
      have ht : t ≠ 0 := by
        intro ht
        apply hD
        simp [ht]
      have h₁ := h 0 4 1 0
      have he : 4*t^2*z^2 = 0 := by
        norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
        linear_combination h₁
      simp [mul_eq_zero, ht, hz] at he
  · have ht : t-z-y+x = 0 := by
      have h₁ := h 1 2 1 0
      have he : 4*(z-y)^2*(t-z-y+x)*(2*t+2*z-2*y-2*x+s) = 0 := by
        norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
        linear_combination h₁
      simpa [mul_eq_zero, sub_ne_zero.mpr hzy, hD] using he
    have hs : 4*z-4*x+s = 0 := by
      have h₁ := h 1 2 1 2
      have he : 2*(z-y)^2*(4*z-4*x+s)*(2*t+2*z-2*y-2*x+s) = 0 := by
        norm_num only [minor, caseThreeRows, eliminatedRow, Matrix.cons_val] at h₁
        linear_combination h₁
      simpa [mul_eq_zero, sub_ne_zero.mpr hzy, hD] using he
    apply hD
    linear_combination 2*ht + hs

/-- Relabeling preserves the edge-coboundary condition. -/
theorem hasCoboundary_relabel {w : Fin 7 → Fin 7 → ℂ} {v : Fin 7 → ℂ}
    (hv : HasCoboundary w v) (e : Equiv.Perm (Fin 7)) :
    HasCoboundary (fun i j => w (e i) (e j)) (fun i => v (e i)) := by
  obtain ⟨u, hu, h⟩ := hv
  refine ⟨fun i j => u (e i) (e j), fun i j => hu _ _, ?_⟩
  intro i j k hij hik hjk
  exact h _ _ _ (e.injective.ne hij) (e.injective.ne hik) (e.injective.ne hjk)

/-- Coordinate permutations give an equivalence of the coefficient kernels. -/
noncomputable def coboundaryKernelRelabelEquiv
    (w : Fin 7 → Fin 7 → ℂ) (e : Equiv.Perm (Fin 7)) :
    coboundaryKernel w ≃ₗ[ℂ] coboundaryKernel (fun i j => w (e i) (e j)) where
  toFun v := ⟨fun i => v.val (e i), hasCoboundary_relabel v.property e⟩
  invFun v := ⟨fun i => v.val (e.symm i), by
    change HasCoboundary w (fun i => v.val (e.symm i))
    have h := hasCoboundary_relabel v.property e.symm
    simpa only [Equiv.apply_symm_apply] using h⟩
  left_inv v := by
    ext i
    exact congrArg v.val (e.apply_symm_apply i)
  right_inv v := by
    ext i
    exact congrArg v.val (e.symm_apply_apply i)
  map_add' v u := by
    rfl
  map_smul' c v := by
    rfl

/-- Relabeling preserves kernel dimension. -/
theorem coboundaryKernel_finrank_relabel
    (w : Fin 7 → Fin 7 → ℂ) (e : Equiv.Perm (Fin 7)) :
    Module.finrank ℂ (coboundaryKernel (fun i j => w (e i) (e j))) =
      Module.finrank ℂ (coboundaryKernel w) :=
  (coboundaryKernelRelabelEquiv w e).finrank_eq.symm

/-- Four independent kernel vectors force a nonzero vector with the three
specified coordinate constraints. -/
theorem exists_opposite_equal_vector
    (w : Fin 7 → Fin 7 → ℂ)
    (hd : 4 ≤ Module.finrank ℂ (coboundaryKernel w)) :
    ∃ v : Fin 7 → ℂ, HasCoboundary w v ∧ v ≠ 0 ∧
      v 6 = 0 ∧ v 0 = v 2 ∧ v 1 = v 3 := by
  let f : coboundaryKernel w →ₗ[ℂ] (Fin 3 → ℂ) :=
    { toFun := fun v => ![v.val 6, v.val 0 - v.val 2, v.val 1 - v.val 3]
      map_add' := by
        intro u v
        ext i
        fin_cases i <;> norm_num <;> ring
      map_smul' := by
        intro c v
        ext i
        fin_cases i <;> norm_num [smul_eq_mul] <;> ring }
  have hdim : Module.finrank ℂ (Fin 3 → ℂ) <
      Module.finrank ℂ (coboundaryKernel w) := by
    simp only [Module.finrank_pi, Fintype.card_fin]
    omega
  obtain ⟨v, hv, hn⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (LinearMap.ker_ne_bot_of_finrank_lt (f := f) hdim)
  change f v = 0 at hv
  have h₀ := congrFun hv 0
  have h₁ := congrFun hv 1
  have h₂ := congrFun hv 2
  change v.val 6 = 0 at h₀
  change v.val 0 - v.val 2 = 0 at h₁
  change v.val 1 - v.val 3 = 0 at h₂
  refine ⟨v, v.property, ?_, h₀, sub_eq_zero.mp h₁, sub_eq_zero.mp h₂⟩
  intro he
  exact hn (Subtype.ext he)


end WaringEsymm4.SexticSevenContractionRank4Sealed
