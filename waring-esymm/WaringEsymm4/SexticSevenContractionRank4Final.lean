module

public import WaringEsymm4.SexticSevenContractionRank4Sealed

/-!
Coordinate forms for the first two normalized contraction cases.
The global kernel bound and the extracted ideal-dimension conclusion are
not established in this module.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenContractionRank4Final

open SexticSevenContractionRank4 SexticSevenContractionRank4Sealed
open SexticSevenPinchFinal SexticSevenPinchUnconditional

set_option maxHeartbeats 2000000

/-- A symmetric normalized weighting, with the fourteen free edges listed. -/
def normalizedWeight (x : Fin 14 → ℂ) : Fin 7 → Fin 7 → ℂ :=
  ![![0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, x 0, x 1, x 2, x 3],
    ![0, 0, 0, x 4, x 5, x 6, x 7],
    ![0, x 0, x 4, 0, x 8, x 9, x 10],
    ![0, x 1, x 5, x 8, 0, x 11, x 12],
    ![0, x 2, x 6, x 9, x 11, 0, x 13],
    ![0, x 3, x 7, x 10, x 12, x 13, 0]]

/-- Extend four coordinates by three zero coordinates. -/
def extendFour (v : Fin 4 → ℂ) : Fin 7 → ℂ :=
  ![v 0, v 1, v 2, v 3, 0, 0, 0]

/-- Restrict the relations to vectors supported on the first four labels. -/
noncomputable def fourRows (x : Fin 14 → ℂ) : Fin 14 → Fin 4 → ℂ :=
  fun r i => relations (tripleEvaluation (normalizedWeight x)
    (extendFour (Pi.single i 1))) r

/-- The free-edge solution in the first case. -/
noncomputable def caseOneEdges (a t s : ℂ) : Fin 14 → ℂ :=
  let b := (2*a*t - (2*a+1)*s)/(a-1)
  let c := (-(a+1)*t + (2*a+1)*s)/(a-1)
  ![(-2*(a+1)*t + (a^2+2*a+3)*s)/(a*(a-1)),
    c, c, c, 2*b, b, b, b, t, t, t, s, s, s]

/-- The free-edge solution when all four opposite coordinates equal one. -/
noncomputable def caseTwoEdges (t p q s : ℂ) : Fin 14 → ℂ :=
  let b := (p+q+s)/2
  ![p+q+s-2*t, b-t, b-t, b-t, 2*t, t, t, t, b, b, b, p, q, s]

/-- Clearing the first case's denominators exposes its first square factor. -/
theorem caseOne_first_minor (a t s : ℂ) (ha : a ≠ 0) (ha1 : a - 1 ≠ 0) :
    (a*(a-1))^2 * minor (fourRows (caseOneEdges a t s)) 7 12 0 2 =
      -3*(a+1)*(2*t-3*s)^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseOneEdges, relations, tripleEvaluation, Pi.single_apply]
  field_simp [ha, ha1]
  ring

/-- The second minor has the complementary parameter factor. -/
theorem caseOne_second_minor (a t s : ℂ) (ha1 : a - 1 ≠ 0) :
    (a-1)^2 * minor (fourRows (caseOneEdges a t s)) 11 12 1 3 =
      2*a*(2*a+1)*(2*t-3*s)^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseOneEdges, relations, tripleEvaluation, Pi.single_apply]
  field_simp [ha1]
  ring

/-- Once the square factor vanishes, a different minor stays nonzero. -/
theorem caseOne_last_minor (a s : ℂ) (ha : a ≠ 0) (ha1 : a - 1 ≠ 0) :
    minor (fourRows (caseOneEdges a (3/2*s) s)) 7 9 0 1 = -2*s^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseOneEdges, relations, tripleEvaluation, Pi.single_apply]
  field_simp [ha, ha1]
  ring

/-- The first normalized case cannot have all its restricted minors zero. -/
theorem caseOne_minor_contradiction (a t s : ℂ)
    (ha : a ≠ 0) (ha1 : a - 1 ≠ 0)
    (hD : 2*((2*a*t-(2*a+1)*s)/(a-1)) ≠ 0)
    (h : ∀ r q i j, minor (fourRows (caseOneEdges a t s)) r q i j = 0) :
    False := by
  have h₁ := caseOne_first_minor a t s ha ha1
  have h₂ := caseOne_second_minor a t s ha1
  rw [h, mul_zero] at h₁ h₂
  have e₁ : (a+1)*(2*t-3*s)^2 = 0 := by
    linear_combination h₁/3
  have e₂ : (2*a+1)*(2*t-3*s)^2 = 0 := by
    have hn : 2*a ≠ 0 := mul_ne_zero (by norm_num) ha
    apply (mul_eq_zero.mp ?_).resolve_left hn
    linear_combination -h₂
  have he : (2*t-3*s)^2 = 0 := by
    linear_combination 2*e₁-e₂
  have ht : t = 3/2*s := by
    have he' := (sq_eq_zero_iff).mp he
    linear_combination he'/2
  subst t
  have hs : s ≠ 0 := by
    intro hs
    apply hD
    simp [hs]
  have h₃ := caseOne_last_minor a s ha ha1
  rw [h] at h₃
  have he' : s^2 = 0 := by
    linear_combination h₃/2
  exact hs (sq_eq_zero_iff.mp he')

/-- The first second-case minor equates the two suspension weights. -/
theorem caseTwo_first_minor (t p q s : ℂ) :
    minor (fourRows (caseTwoEdges t p q s)) 4 5 1 2 = (p-q)^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseTwoEdges, relations, tripleEvaluation, Pi.single_apply]
  ring

/-- Bilinearity expresses the minor of two row differences using four minors. -/
theorem caseTwo_difference_minor (t p q s : ℂ) :
    minor (fourRows (caseTwoEdges t p q s)) 7 9 2 3 -
      minor (fourRows (caseTwoEdges t p q s)) 7 10 2 3 -
      minor (fourRows (caseTwoEdges t p q s)) 8 9 2 3 +
      minor (fourRows (caseTwoEdges t p q s)) 8 10 2 3 =
        4*(p-s)^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseTwoEdges, relations, tripleEvaluation, Pi.single_apply]
  ring

/-- Equal suspension weights leave one final square constraint. -/
theorem caseTwo_third_minor (t p : ℂ) :
    minor (fourRows (caseTwoEdges t p p p)) 7 12 0 1 =
      3/2*(2*t-p)^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseTwoEdges, relations, tripleEvaluation, Pi.single_apply]
  ring

/-- The second case's last minor contradicts a nonzero cycle weight. -/
theorem caseTwo_last_minor (t : ℂ) :
    minor (fourRows (caseTwoEdges t (2*t) (2*t) (2*t))) 11 12 0 2 = 6*t^2 := by
  norm_num [minor, fourRows, extendFour, normalizedWeight,
    caseTwoEdges, relations, tripleEvaluation, Pi.single_apply]
  ring

/-- The second normalized case cannot have all its restricted minors zero. -/
theorem caseTwo_minor_contradiction (t p q s : ℂ) (ht : t ≠ 0)
    (h : ∀ r k i j, minor (fourRows (caseTwoEdges t p q s)) r k i j = 0) :
    False := by
  have h₁ := caseTwo_first_minor t p q s
  rw [h] at h₁
  have hq : q = p := (sub_eq_zero.mp (sq_eq_zero_iff.mp h₁.symm)).symm
  subst q
  have h₂ := caseTwo_difference_minor t p p s
  simp only [h, sub_zero, add_zero] at h₂
  have hs : (p-s)^2 = 0 := by
    linear_combination -h₂/4
  have hs' : s = p := (sub_eq_zero.mp (sq_eq_zero_iff.mp hs)).symm
  subst s
  have h₃ := caseTwo_third_minor t p
  rw [h] at h₃
  have hp : (2*t-p)^2 = 0 := by
    linear_combination -2*h₃/3
  have hp' : p = 2*t := (sub_eq_zero.mp (sq_eq_zero_iff.mp hp)).symm
  subst p
  have h₄ := caseTwo_last_minor t
  rw [h] at h₄
  have he : t^2 = 0 := by
    linear_combination -h₄/6
  exact ht (sq_eq_zero_iff.mp he)

/-- Two rows eliminate the three outside coordinates in the first case. -/
theorem caseOne_support_relations (a t s : ℂ) (u : Fin 7 → ℂ) :
    relations (tripleEvaluation (normalizedWeight (caseOneEdges a t s)) u) 1 =
        2*((2*a*t-(2*a+1)*s)/(a-1))*(u 4-u 5) ∧
    relations (tripleEvaluation (normalizedWeight (caseOneEdges a t s)) u) 3 =
        2*((2*a*t-(2*a+1)*s)/(a-1))*(u 4-u 6) := by
  constructor <;>
    norm_num [relations, tripleEvaluation, normalizedWeight, caseOneEdges] <;> ring

/-- The same outside-coordinate elimination holds in the second case. -/
theorem caseTwo_support_relations (t p q s : ℂ) (u : Fin 7 → ℂ) :
    relations (tripleEvaluation (normalizedWeight (caseTwoEdges t p q s)) u) 1 =
        2*t*(u 4-u 5) ∧
    relations (tripleEvaluation (normalizedWeight (caseTwoEdges t p q s)) u) 3 =
        2*t*(u 4-u 6) := by
  constructor <;>
    norm_num [relations, tripleEvaluation, normalizedWeight, caseTwoEdges] <;> ring

/-- A nonzero common coefficient turns the two relations into support bounds. -/
theorem outside_zero_of_two_relations (w : Fin 7 → Fin 7 → ℂ) (d : ℂ)
    (hd : d ≠ 0)
    (hrows : ∀ u : Fin 7 → ℂ,
      relations (tripleEvaluation w u) 1 = d*(u 4-u 5) ∧
      relations (tripleEvaluation w u) 3 = d*(u 4-u 6))
    {u : Fin 7 → ℂ} (hu : HasCoboundary w u) (h6 : u 6 = 0) :
    u 4 = 0 ∧ u 5 = 0 := by
  have h45 : u 4 = u 5 := sub_eq_zero.mp
    ((mul_eq_zero.mp ((hrows u).1.symm.trans
      (SexticSevenContractionRank4Sealed.HasCoboundary.relations_zero hu 1))).resolve_left hd)
  have h46 : u 4 = u 6 := sub_eq_zero.mp
    ((mul_eq_zero.mp ((hrows u).2.symm.trans
      (SexticSevenContractionRank4Sealed.HasCoboundary.relations_zero hu 3))).resolve_left hd)
  exact ⟨h46.trans h6, h45.symm.trans (h46.trans h6)⟩

/-- A first-case kernel vector vanishing at six is supported on four labels. -/
theorem caseOne_outside_zero (a t s : ℂ)
    (hD : 2*((2*a*t-(2*a+1)*s)/(a-1)) ≠ 0)
    {u : Fin 7 → ℂ}
    (hu : HasCoboundary (normalizedWeight (caseOneEdges a t s)) u)
    (h6 : u 6 = 0) : u 4 = 0 ∧ u 5 = 0 :=
  outside_zero_of_two_relations _ _ hD (caseOne_support_relations a t s) hu h6

/-- The same support conclusion holds for the second-case kernel. -/
theorem caseTwo_outside_zero (t p q s : ℂ) (ht : t ≠ 0)
    {u : Fin 7 → ℂ}
    (hu : HasCoboundary (normalizedWeight (caseTwoEdges t p q s)) u)
    (h6 : u 6 = 0) : u 4 = 0 ∧ u 5 = 0 :=
  outside_zero_of_two_relations _ _ (mul_ne_zero (by norm_num) ht)
    (caseTwo_support_relations t p q s) hu h6

/-- The normalized edge table is symmetric. -/
theorem normalizedWeight_symm (x : Fin 14 → ℂ) (i j : Fin 7) :
    normalizedWeight x i j = normalizedWeight x j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- The first parameterization satisfies every displayed relation on its
opposite-equal coefficient vector. -/
theorem caseOne_relations_zero (a t s : ℂ) (ha : a ≠ 0) (ha1 : a-1 ≠ 0)
    (r : Fin 14) :
    relations (tripleEvaluation (normalizedWeight (caseOneEdges a t s))
      ![a, 1, a, 1, 0, 0, 0]) r = 0 := by
  fin_cases r <;>
    norm_num [relations, tripleEvaluation, normalizedWeight, caseOneEdges] <;>
    field_simp [ha, ha1] <;> ring

/-- The equal-coordinate parameterization also satisfies all fourteen rows. -/
theorem caseTwo_relations_zero (t p q s : ℂ) (r : Fin 14) :
    relations (tripleEvaluation (normalizedWeight (caseTwoEdges t p q s))
      ![1, 1, 1, 1, 0, 0, 0]) r = 0 := by
  fin_cases r <;>
    norm_num [relations, tripleEvaluation, normalizedWeight, caseTwoEdges] <;> ring

/-- A concrete minor obstructs codimension one in the first case. -/
theorem caseOne_exists_nonzero_minor (a t s : ℂ)
    (ha : a ≠ 0) (ha1 : a-1 ≠ 0)
    (hD : 2*((2*a*t-(2*a+1)*s)/(a-1)) ≠ 0) :
    ∃ r q i j, minor (fourRows (caseOneEdges a t s)) r q i j ≠ 0 := by
  classical
  by_contra hn
  push Not at hn
  exact caseOne_minor_contradiction a t s ha ha1 hD hn

/-- A concrete minor also obstructs codimension one in the second case. -/
theorem caseTwo_exists_nonzero_minor (t p q s : ℂ) (ht : t ≠ 0) :
    ∃ r k i j, minor (fourRows (caseTwoEdges t p q s)) r k i j ≠ 0 := by
  classical
  by_contra hn
  push Not at hn
  exact caseTwo_minor_contradiction t p q s ht hn

end WaringEsymm4.SexticSevenContractionRank4Final
