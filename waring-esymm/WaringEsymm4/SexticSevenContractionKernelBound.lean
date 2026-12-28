module

public import WaringEsymm4.SexticSevenContractionRank4Final

@[expose] public section
namespace WaringEsymm4.SexticSevenContractionKernelBound

open SexticSevenContractionRank4 SexticSevenContractionRank4Sealed
open SexticSevenContractionRank4Final SexticSevenPinchFinal SexticSevenPinchUnconditional

set_option maxHeartbeats 4000000

noncomputable def caseThreeEdges (t z y x s : ℂ) : Fin 14 → ℂ :=
  ![t-s/2, y-s/2, x-s/2, -z+y+x-s/2,
    2*t+2*z-2*y-2*x+s, 2*z-2*x+s, 2*z-2*y+s, s,
    t+z-x, t+z-y, t, z, y, x]

private theorem eliminate1 (x : Fin 14 → ℂ) (a : ℂ) (ha : a ≠ 0) (ha1 : a-1 ≠ 0)
    (h : ∀ r, relations (tripleEvaluation (normalizedWeight x) ![a, 1, a, 1, 0, 0, 0]) r = 0) :
    x = caseOneEdges a (x 10) (x 13) := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  have h6 := h 6
  have h7 := h 7
  have h8 := h 8
  have h9 := h 9
  have h10 := h 10
  have h11 := h 11
  have h12 := h 12
  have h13 := h 13
  norm_num [relations, tripleEvaluation, normalizedWeight] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13
  ext i
  fin_cases i <;> norm_num [caseOneEdges, Matrix.cons_val]
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(a^4 + 8*a^3 - 8*a^2 - 8*a + 3)/4)*h0 + ((a^4 + 8*a^3 - 4*a^2 - 4*a + 3)/4)*h2 + (-(a - 1)*(a^2 - 2*a - 1)/2)*h4 + (a*(a - 1)*(a^2 - 3)/2)*h5 + ((a - 1)*(3*a^2 - 1)/2)*h6 + (-a*(a - 1)*(2*a - 1)/3)*h7 + (-(a - 1)*(4*a^4 - a^3 + a^2 - 7*a - 1)/12)*h8 + (a^2*(a - 1))*h9 + (-(a - 1)*(a^3 - a^2 + 3*a + 1)/4)*h10 + (-a*(a - 1)^2)*h11 + (2*a*(a - 1)*(a + 1)/3)*h12 + (-(a - 1)*(a + 1)*(a^3 + a^2 + 3*a - 1)/6)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(7*a^3 - 9*a^2 - a + 1)/4)*h0 + ((2*a^3 - 2*a + 1)/2)*h2 + ((a - 1)/2)*h4 + (a*(a - 1)*(a^2 - a - 1)/2)*h5 + ((a - 1)*(a^2 + a - 1)/2)*h6 + ((a - 1)*(4*a^3 - 11*a^2 + 4*a + 1)/12)*h7 + (-a^2*(a - 1)*(4*a - 5)/6)*h8 + ((a - 1)*(a^2 + 2*a - 1)/4)*h9 + (-a*(a - 1)/2)*h10 + (-a*(a - 1)^2/2)*h11 + ((a - 1)*(a + 1)*(a^2 + 1)/6)*h12 + (-a^2*(a - 1)*(a + 1)/3)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(5*a^3 - 5*a^2 - 3*a + 1)/4)*h0 + ((5*a^3 - 3*a^2 - a + 1)/4)*h2 + (-a*(a - 2)*(a - 1)/2)*h4 + (a*(a - 2)*(a - 1)/2)*h5 + (a*(a - 1)*(2*a - 1)/2)*h6 + (-a*(a - 1)*(2*a - 1)/6)*h7 + (-(a - 1)*(4*a^3 - 3*a^2 - 2*a - 1)/12)*h8 + (a^2*(a - 1)/2)*h9 + (-(a - 1)*(a^2 + 1)/4)*h10 + (-a*(a - 1)^2/2)*h11 + (a*(a - 1)*(a + 1)/3)*h12 + (-(a - 1)*(a + 1)*(a^2 + 2*a - 1)/6)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(5*a^3 - 3*a^2 - 7*a + 3)/4)*h0 + ((5*a^3 - a^2 - 5*a + 3)/4)*h2 + ((a - 1)/2)*h4 + (a*(a - 1)*(a^2 - a - 1)/2)*h5 + ((a - 1)*(a^2 + a - 1)/2)*h6 + (-a*(a - 1)*(2*a - 1)/6)*h7 + (-(a - 1)*(4*a^3 - 3*a^2 - 2*a - 1)/12)*h8 + (a^2*(a - 1)/2)*h9 + (-(a - 1)*(a^2 + 1)/4)*h10 + (-a*(a - 1)^2/2)*h11 + (a*(a - 1)*(a + 1)/3)*h12 + (-(a - 1)*(a + 1)*(a^2 + 2*a - 1)/6)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination (4*a^2 - 6*a + 1)*h0 + (-4*a^2 + 5*a - 2)*h2 + ((a - 2)*(a - 1))*h4 + (-(a - 1)*(a^2 - a - 1))*h5 + (-(a - 1)*(2*a - 1))*h6 + ((a - 1)*(2*a - 1)/3)*h7 + ((a - 1)*(2*a^2 - a - 2)/3)*h8 + (-a*(a - 1))*h9 + (a - 1)*h10 + ((a - 1)^2)*h11 + (-2*(a - 1)*(a + 1)/3)*h12 + ((a - 1)*(a^2 + 4*a - 1)/3)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination ((4*a^2 - 6*a + 1)/2)*h0 + (-(4*a^2 - 5*a + 2)/2)*h2 + ((a - 2)*(a - 1)/2)*h4 + (-(a - 2)*(a - 1)/2)*h5 + (-(a - 1)*(2*a - 1)/2)*h6 + ((a - 1)*(4*a^2 - 6*a + 3)/6)*h7 + ((a - 1)*(3*a - 4)/6)*h8 + (-a*(a - 1)/2)*h9 + ((a - 1)/2)*h10 + ((a - 1)^2/2)*h11 + (a*(a - 3)*(a - 1)/3)*h12 + ((a - 1)*(3*a - 1)/3)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination ((4*a^2 - 6*a + 1)/2)*h0 + (-(4*a^2 - 5*a + 2)/2)*h2 + ((a - 2)*(a - 1)/2)*h4 + (-a*(a - 1)*(2*a - 3)/2)*h5 + (-(a - 1)*(2*a - 1)/2)*h6 + ((a - 1)*(2*a - 1)/6)*h7 + (a*(a - 1)*(4*a - 5)/6)*h8 + (-a*(a - 1)/2)*h9 + ((a - 1)/2)*h10 + ((a - 1)^2/2)*h11 + (-(a - 1)*(a + 1)/3)*h12 + (a*(a - 1)*(a + 1)/3)*h13
  · field_simp [ha, ha1]
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination ((4*a^2 - 6*a + 1)/2)*h0 + (-(4*a^2 - 5*a + 2)/2)*h2 + ((a - 2)*(a - 1)/2)*h4 + (-(a - 2)*(a - 1)/2)*h5 + (-(a - 1)*(2*a - 1)/2)*h6 + ((a - 1)*(2*a - 1)/6)*h7 + (a*(a - 1)*(4*a - 5)/6)*h8 + (-a*(a - 1)/2)*h9 + ((a - 1)/2)*h10 + ((a - 1)^2/2)*h11 + (-(a - 1)*(a + 1)/3)*h12 + (a*(a - 1)*(a + 1)/3)*h13
  · apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 1 ha1))
    linear_combination ((a - 1)/2)*h0 + (-(3*a - 1)/4)*h2 + ((a - 1)*(4*a - 1)/12)*h7 + (-(a - 1)*(4*a - 1)/12)*h8 + ((a - 1)/4)*h9 + (-(a - 1)/4)*h10 + ((a - 1)^2/6)*h12 + (-(a - 1)^2/6)*h13
  · apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 1 ha) (pow_ne_zero 1 ha1))
    linear_combination ((2*a - 1)/2)*h0 + (-(2*a - 1)/2)*h2 + ((a - 1)/2)*h4 + (-a*(a - 1)/2)*h5 + (-(a - 1)/2)*h6
  · apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(a - 1)/2)*h0 + ((a + 1)/4)*h2 + ((a - 1)*(4*a - 5)/12)*h7 + (-(a - 1)*(4*a - 5)/12)*h8 + ((a - 1)/4)*h9 + (-(a - 1)/4)*h10 + ((a - 1)*(a + 1)/6)*h12 + (-(a - 1)*(a + 1)/6)*h13
  · apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 0 ha) (pow_ne_zero 2 ha1))
    linear_combination (-(a - 2)/2)*h0 + ((a - 1)/4)*h2 + ((a - 1)/2)*h4 + ((a - 2)*(a - 1)/2)*h5 + ((a - 1)/2)*h6 + ((a - 1)*(4*a - 5)/12)*h7 + (-(a - 1)*(4*a - 5)/12)*h8 + ((a - 1)/4)*h9 + (-(a - 1)/4)*h10 + ((a - 1)*(a + 1)/6)*h12 + (-(a - 1)*(a + 1)/6)*h13

private theorem eliminate2 (x : Fin 14 → ℂ) 
    (h : ∀ r, relations (tripleEvaluation (normalizedWeight x) ![1, 1, 1, 1, 0, 0, 0]) r = 0) :
    x = caseTwoEdges (x 7) (x 11) (x 12) (x 13) := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  have h6 := h 6
  have h7 := h 7
  have h8 := h 8
  have h9 := h 9
  have h10 := h 10
  have h11 := h 11
  have h12 := h 12
  have h13 := h 13
  norm_num [relations, tripleEvaluation, normalizedWeight] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13
  ext i
  fin_cases i <;> norm_num [caseTwoEdges, Matrix.cons_val]
  · linear_combination (-1/2)*h4 + (1)*h5 + (-5/6)*h7 + (1/2)*h8 + (-1/2)*h11 + (-2/3)*h12
  · linear_combination (1/4)*h4 + (1/2)*h5 + (-1/12)*h7 + (1/12)*h8 + (-1/4)*h11 + (1/3)*h12 + (-1/3)*h13
  · linear_combination (-3/4)*h4 + (1/2)*h5 + (-5/12)*h7 + (5/12)*h8 + (-1/4)*h11 + (-1/3)*h12 + (1/3)*h13
  · linear_combination (1/4)*h4 + (1/2)*h5 + (-5/12)*h7 + (5/12)*h8 + (-1/4)*h11 + (-1/3)*h12 + (1/3)*h13
  · linear_combination (-1)*h5 + (-2/3)*h8 + (-1/3)*h13
  · linear_combination (2/3)*h7 + (-2/3)*h8 + (1/3)*h12 + (-1/3)*h13
  · linear_combination (-1)*h5
  · linear_combination (-1/4)*h4 + (1/2)*h6 + (-1/4)*h7 + (-1/6)*h8 + (1/2)*h9 + (-1/4)*h10 + (-1/4)*h11 + (-1/3)*h13
  · linear_combination (-1/4)*h4 + (-1/2)*h6 + (-5/12)*h7 + (1/4)*h10 + (-1/4)*h11 + (-1/3)*h12
  · linear_combination (-1/4)*h4 + (1/2)*h6 + (-5/12)*h7 + (1/4)*h10 + (-1/4)*h11 + (-1/3)*h12

private theorem eliminate3 (x : Fin 14 → ℂ) 
    (h : ∀ r, relations (tripleEvaluation (normalizedWeight x) ![1, 0, 1, 0, 0, 0, 0]) r = 0) :
    x = caseThreeEdges (x 10) (x 11) (x 12) (x 13) (x 7) := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  have h6 := h 6
  have h7 := h 7
  have h8 := h 8
  have h9 := h 9
  have h10 := h 10
  have h11 := h 11
  have h12 := h 12
  have h13 := h 13
  norm_num [relations, tripleEvaluation, normalizedWeight] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13
  ext i
  fin_cases i <;> norm_num [caseThreeEdges, Matrix.cons_val]
  · linear_combination (3/4)*h0 + (-3/4)*h2 + (1/4)*h4 + (-1/2)*h6 + (1/2)*h7 + (-1/4)*h9 + (-1/4)*h10 + (1/4)*h11
  · linear_combination (-1/4)*h0 + (-1/4)*h2 + (-1/4)*h4 + (-1/2)*h6 + (-1/4)*h9 + (1/4)*h10 + (-1/4)*h11
  · linear_combination (-1/4)*h0 + (1/4)*h2 + (-1/4)*h4 + (1/2)*h6 + (-1/2)*h7 + (1/2)*h8 + (1/4)*h9 + (-1/4)*h10 + (-1/4)*h11
  · linear_combination (-1/4)*h0 + (1/4)*h2 + (-1/4)*h4 + (-1/2)*h6 + (-1/2)*h7 + (1/2)*h8 + (1/4)*h9 + (-1/4)*h10 + (-1/4)*h11
  · linear_combination (2)*h0 + (-2)*h2 + (3/2)*h4 + (1)*h7 + (-3/2)*h8 + (-1/2)*h9 + (1/2)*h11
  · linear_combination (1)*h0 + (-1/2)*h2 + (3/2)*h7 + (-3/2)*h8 + (-1/2)*h9 + (1/2)*h10
  · linear_combination (1)*h4 + (1)*h6
  · linear_combination (1)*h0 + (-1)*h2 + (1)*h7 + (-1)*h8
  · linear_combination (1)*h0 + (-1)*h2 + (1)*h4

private noncomputable def row (w : Fin 7 → Fin 7 → ℂ) (r : Fin 14) :
    (Fin 7 → ℂ) →ₗ[ℂ] ℂ where
  toFun u := relations (tripleEvaluation w u) r
  map_add' u v := by
    fin_cases r <;> norm_num [relations, tripleEvaluation] <;> ring
  map_smul' c u := by
    fin_cases r <;> norm_num [relations, tripleEvaluation, smul_eq_mul] <;> ring

private theorem dimension_minors {n k m : ℕ} (w : Fin 7 → Fin 7 → ℂ)
    (F : coboundaryKernel w →ₗ[ℂ] (Fin k → ℂ))
    (G : (Fin 7 → ℂ) →ₗ[ℂ] (Fin n → ℂ))
    (E : (Fin n → ℂ) →ₗ[ℂ] (Fin 7 → ℂ)) (d : ℂ) (hd : d ≠ 0)
    (hE : ∀ u : coboundaryKernel w, F u = 0 → E (G u) = d • (u : Fin 7 → ℂ))
    (hrank : n+k ≤ Module.finrank ℂ (coboundaryKernel w) + 1)
    (s : Fin m → Fin 14) :
    ∀ r q i j, minor (fun r i => row w (s r) (E (Pi.single i 1))) r q i j = 0 := by
  let g := G.comp ((coboundaryKernel w).subtype.comp (LinearMap.ker F).subtype)
  have hg : Function.Injective g := by
    intro u v huv
    apply Subtype.ext
    apply Subtype.ext
    have he := congrArg E huv
    change E (G u.val.val) = E (G v.val.val) at he
    rw [hE u.val u.property, hE v.val v.property] at he
    ext i
    exact mul_left_cancel₀ hd (congrFun he i)
  have heq := g.finrank_range_of_inj hg
  have hr := F.finrank_range_add_finrank_ker
  have hle := Submodule.finrank_le (LinearMap.range F)
  simp only [Module.finrank_pi, Fintype.card_fin] at hle
  have hdim : n ≤ Module.finrank ℂ (LinearMap.range g) + 1 := by omega
  have hz (r) : ∀ u ∈ LinearMap.range g, (row w (s r)).comp E u = 0 := by
    rintro _ ⟨u, rfl⟩
    change row w (s r) (E (G u.val.val)) = 0
    rw [hE u.val u.property, map_smul]
    change d * relations (tripleEvaluation w u.val.val) (s r) = 0
    rw [HasCoboundary.relations_zero u.val.property, mul_zero]
  intro r q i j
  exact minor_zero_of_codimension_le_one _ hdim
    ((row w (s r)).comp E) ((row w (s q)).comp E) (hz r) (hz q) i j

private theorem four_minors (x : Fin 14 → ℂ)
    (hd : 4 ≤ Module.finrank ℂ (coboundaryKernel (normalizedWeight x)))
    (hs : ∀ u, HasCoboundary (normalizedWeight x) u → u 6 = 0 → u 4 = 0 ∧ u 5 = 0) :
    ∀ r q i j, minor (fourRows x) r q i j = 0 := by
  let F : coboundaryKernel (normalizedWeight x) →ₗ[ℂ] (Fin 1 → ℂ) :=
    { toFun u := fun _ => u.val 6
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  let G : (Fin 7 → ℂ) →ₗ[ℂ] (Fin 4 → ℂ) :=
    { toFun u := fun i => u (i.castAdd 3)
      map_add' := by intros; rfl
      map_smul' := by intros; rfl }
  let E : (Fin 4 → ℂ) →ₗ[ℂ] (Fin 7 → ℂ) :=
    { toFun := extendFour
      map_add' := by intros; ext i; fin_cases i <;> simp [extendFour]
      map_smul' := by intros; ext i; fin_cases i <;> simp [extendFour] }
  apply dimension_minors (normalizedWeight x) F G E 1 one_ne_zero ?_ (by omega) id
  intro u hu
  have h6 : u.val 6 = 0 := congrFun hu 0
  obtain ⟨h4, h5⟩ := hs u u.property h6
  ext i
  fin_cases i <;> simp [E, G, extendFour, h4, h5, h6]


private theorem three_impossible (t z y x s : ℂ)
    (hD : 2*t+2*z-2*y-2*x+s ≠ 0)
    (hd : 4 ≤ Module.finrank ℂ
      (coboundaryKernel (normalizedWeight (caseThreeEdges t z y x s)))) : False := by
  let w := normalizedWeight (caseThreeEdges t z y x s)
  let D := 2*t+2*z-2*y-2*x+s
  change 4 ≤ Module.finrank ℂ (coboundaryKernel w) at hd
  let F : coboundaryKernel w →ₗ[ℂ] (Fin 2 → ℂ) :=
    { toFun u := ![u.val 6, u.val 0]
      map_add' := by intros; ext i; fin_cases i <;> rfl
      map_smul' := by intros; ext i; fin_cases i <;> rfl }
  let G : (Fin 7 → ℂ) →ₗ[ℂ] (Fin 3 → ℂ) :=
    { toFun u := ![u 1, u 2, u 3]
      map_add' := by intros; ext i; fin_cases i <;> rfl
      map_smul' := by intros; ext i; fin_cases i <;> rfl }
  let E : (Fin 3 → ℂ) →ₗ[ℂ] (Fin 7 → ℂ) :=
    { toFun v := ![0, D*v 0, D*v 1, D*v 2,
        2*(z-x)*(v 0-v 2), 2*(z-y)*(v 0-v 2), 0]
      map_add' := by intros; ext i; fin_cases i <;> simp <;> ring
      map_smul' := by intros; ext i; fin_cases i <;> simp [smul_eq_mul] <;> ring }
  have hE (u : coboundaryKernel w) (hu : F u = 0) :
      E (G u) = D • (u : Fin 7 → ℂ) := by
    have h6 : u.val 6 = 0 := congrFun hu 0
    have h0 : u.val 0 = 0 := congrFun hu 1
    have h1 := HasCoboundary.relations_zero u.property 1
    have h3 := HasCoboundary.relations_zero u.property 3
    norm_num [w, relations, tripleEvaluation, normalizedWeight, caseThreeEdges, h6, h0] at h1 h3
    ext i
    fin_cases i <;> simp [E, G, h0, h6, smul_eq_mul]
    · dsimp [D]; linear_combination -h3
    · dsimp [D]; linear_combination h1-h3
  have hrows : (fun r i => row w (![0, 4, 5, 7, 11, 12] r) (E (Pi.single i 1))) =
      caseThreeRows t z y x s := by
    ext r i
    fin_cases r <;> fin_cases i <;>
      norm_num [row, w, E, D, relations, tripleEvaluation, normalizedWeight,
        caseThreeEdges, caseThreeRows, eliminatedRow, Pi.single_apply] <;> ring
  apply caseThree_minor_contradiction t z y x s hD
  rw [← hrows]
  exact dimension_minors w F G E D hD hE (by omega) _

private theorem kernel_congr (w z : Fin 7 → Fin 7 → ℂ)
    (h : ∀ i j, i ≠ j → w i j = z i j) : coboundaryKernel w = coboundaryKernel z := by
  have ht (v : Fin 7 → ℂ) (i j k) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
      tripleEvaluation w v i j k = tripleEvaluation z v i j k := by
    simp only [tripleEvaluation, h j k hjk, h i k hik, h i j hij]
  ext v
  constructor <;> rintro ⟨u, hu, hv⟩ <;> refine ⟨u, hu, ?_⟩
  · intro i j k hij hik hjk
    rw [← ht v i j k hij hik hjk]; exact hv i j k hij hik hjk
  · intro i j k hij hik hjk
    rw [ht v i j k hij hik hjk]; exact hv i j k hij hik hjk

private theorem normalize (w : Fin 7 → Fin 7 → ℂ) (hs : ∀ i j, w i j = w j i) :
    ∃ x : Fin 14 → ℂ, coboundaryKernel w = coboundaryKernel (normalizedWeight x) ∧
      x 4 = cycleDifference w 0 1 2 3 := by
  let z := gaugeWeight w (normalizingPotential w)
  have hz := gaugeWeight_symm w hs (normalizingPotential w)
  have h0 := normalized_zero_edge w
  have h12 := normalized_anchor_edge w
  let x : Fin 14 → ℂ := ![z 1 3, z 1 4, z 1 5, z 1 6, z 2 3, z 2 4, z 2 5,
    z 2 6, z 3 4, z 3 5, z 3 6, z 4 5, z 4 6, z 5 6]
  have he : ∀ i j, i ≠ j → z i j = normalizedWeight x i j := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> norm_num [normalizedWeight, x] at *
    all_goals first | exact hz _ _ | exact h0 _ (by decide) | exact h12 |
      exact (hz _ _).trans (h0 _ (by decide)) | exact (hz _ _).trans h12
  refine ⟨x, (coboundaryKernel_gauge w _).symm.trans (kernel_congr z _ he), ?_⟩
  have hc := cycleDifference_sub_potential w (normalizingPotential w) 0 1 2 3
  change cycleDifference z 0 1 2 3 = _ at hc
  rw [← hc]
  change z 2 3 = z 0 1 - z 1 2 + z 2 3 - z 3 0
  rw [show z 0 1 = 0 from h0 1 (by decide), show z 1 2 = 0 from h12,
    show z 3 0 = 0 from (hz 3 0).trans (h0 3 (by decide))]
  ring

private theorem case_three (w : Fin 7 → Fin 7 → ℂ) (hs : ∀ i j, w i j = w j i)
    (hD : cycleDifference w 0 1 2 3 ≠ 0)
    (hd : 4 ≤ Module.finrank ℂ (coboundaryKernel w))
    (hv : HasCoboundary w ![1, 0, 1, 0, 0, 0, 0]) : False := by
  obtain ⟨x, hK, hx⟩ := normalize w hs
  have hv' : HasCoboundary (normalizedWeight x) ![1, 0, 1, 0, 0, 0, 0] := by
    change _ ∈ coboundaryKernel (normalizedWeight x)
    rw [← hK]; exact hv
  have he := eliminate3 x (HasCoboundary.relations_zero hv')
  have hd' := hd
  rw [hK, he] at hd'
  have hn : (caseThreeEdges (x 10) (x 11) (x 12) (x 13) (x 7)) 4 ≠ 0 := by
    rw [← he, hx]; exact hD
  exact three_impossible _ _ _ _ _ (by simpa [caseThreeEdges] using hn) hd'

private theorem normalized_impossible (x : Fin 14 → ℂ) (hD : x 4 ≠ 0)
    (hd : 4 ≤ Module.finrank ℂ (coboundaryKernel (normalizedWeight x))) : False := by
  let w := normalizedWeight x
  have hs := normalizedWeight_symm x
  have hc : cycleDifference w 0 1 2 3 ≠ 0 := by simpa [w, cycleDifference, normalizedWeight] using hD
  obtain ⟨v, hv, hn, h6, h02, h13⟩ := exists_opposite_equal_vector w hd
  let f4 : Fin 6 ↪ Fin 7 := ⟨![4, 6, 0, 1, 2, 3], by decide⟩
  let f5 : Fin 6 ↪ Fin 7 := ⟨![5, 6, 0, 1, 2, 3], by decide⟩
  obtain ⟨h4, h5⟩ := outside_coordinates_zero w v hc
    (hv.octahedral hs f4) (hv.octahedral hs f5) h02 h13 h6
  have hf : v = ![v 0, v 1, v 0, v 1, 0, 0, 0] := by
    ext i; fin_cases i <;> simp [← h02, ← h13, h4, h5, h6]
  have scale (c : ℂ) : HasCoboundary w ![c*v 0, c*v 1, c*v 0, c*v 1, 0, 0, 0] := by
    convert hv.smul c using 1
    rw [hf]; ext i; fin_cases i <;> simp [smul_eq_mul]
  by_cases hb : v 1 = 0
  · have ha : v 0 ≠ 0 := by
      intro ha; apply hn; rw [hf]; ext i; fin_cases i <;> simp [ha, hb]
    exact case_three w hs hc hd (by simpa [hb, ha] using scale (v 0)⁻¹)
  by_cases ha : v 0 = 0
  · let e : Equiv.Perm (Fin 7) := Equiv.swap 0 1 * Equiv.swap 1 2 * Equiv.swap 2 3
    have he : ∀ i, e i = ![1, 2, 3, 0, 4, 5, 6] i := by
      intro i; fin_cases i <;> decide
    apply case_three (fun i j => w (e i) (e j)) (fun i j => hs _ _)
    · change cycleDifference w 1 2 3 0 ≠ 0
      rw [cycle_rotate w]; exact neg_ne_zero.mpr hc
    · rwa [coboundaryKernel_finrank_relabel]
    · have hh := hasCoboundary_relabel (scale (v 1)⁻¹) e
      convert hh using 1
      ext i; fin_cases i <;> simp [he, ha, hb]
  have hv' : HasCoboundary w ![v 0 / v 1, 1, v 0 / v 1, 1, 0, 0, 0] := by
    simpa [hb, div_eq_mul_inv, mul_comm] using scale (v 1)⁻¹
  by_cases heq : v 0 / v 1 = 1
  · have hh : HasCoboundary w ![1, 1, 1, 1, 0, 0, 0] := by simpa [heq] using hv'
    have he := eliminate2 x (HasCoboundary.relations_zero hh)
    have hn : 2*(x 7) ≠ 0 := by
      have hh := congrFun he 4; norm_num [caseTwoEdges] at hh
      rwa [← hh]
    have ht : x 7 ≠ 0 := fun h => hn (by simp [h])
    have hd' := hd; rw [he] at hd'
    exact caseTwo_minor_contradiction _ _ _ _ ht
      (four_minors _ hd' (fun u hu h6 => caseTwo_outside_zero _ _ _ _ ht hu h6))
  · have he := eliminate1 x (v 0 / v 1) (div_ne_zero ha hb) (sub_ne_zero.mpr heq)
      (HasCoboundary.relations_zero hv')
    have hn : 2*((2*(v 0/v 1)*(x 10)-(2*(v 0/v 1)+1)*(x 13))/((v 0/v 1)-1)) ≠ 0 := by
      have hh := congrFun he 4; norm_num [caseOneEdges] at hh
      rwa [← hh]
    have hd' := hd; rw [he] at hd'
    exact caseOne_minor_contradiction _ _ _ (div_ne_zero ha hb) (sub_ne_zero.mpr heq) hn
      (four_minors _ hd' (fun u hu h6 => caseOne_outside_zero _ _ _ hn hu h6))

public theorem coboundaryKernel_finrank_le_three
    (w : Fin 7 → Fin 7 → ℂ) (hs : ∀ i j, w i j = w j i)
    (hn : ¬ ∃ p : Fin 7 → ℂ, ∀ i j, i ≠ j → w i j = p i + p j) :
    Module.finrank ℂ (coboundaryKernel w) ≤ 3 := by
  classical
  by_contra h
  have hd : 4 ≤ Module.finrank ℂ (coboundaryKernel w) := by omega
  obtain ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, hc⟩ :=
    exists_nonzero_cycle_of_no_potential w hs hn
  let f : Fin 4 → Fin 7 := ![a, b, c, d]
  have hf : Function.Injective f := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [f]
  obtain ⟨e, he⟩ := Equiv.Perm.exists_extending_pair (fun i : Fin 4 => i.castAdd 3) f
    (by intro i j hij; exact Fin.ext (congrArg (fun v : Fin 7 => v.val) hij)) hf
  have h0 := he 0; have h1 := he 1; have h2 := he 2; have h3 := he 3
  norm_num [f] at h0 h1 h2 h3
  obtain ⟨x, hK, hx⟩ := normalize (fun i j => w (e i) (e j)) (fun i j => hs _ _)
  apply normalized_impossible x
  · rw [hx]; simpa only [cycleDifference, h0, h1, h2, h3] using hc
  · rw [← hK, coboundaryKernel_finrank_relabel]; exact hd

end WaringEsymm4.SexticSevenContractionKernelBound
