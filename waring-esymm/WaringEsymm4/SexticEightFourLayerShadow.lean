module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Fintype.Fin

@[expose] public section

/-!
# W47 finite numerical certificate

This file certifies the finite numerical reduction in REPORT.md, section 6.
It does not identify the kernels or prove the multiplication inequality.
The requested arbitrary-field extension is false in characteristic two.
The audited V is the kernel of Z squared from degree four to degree six,
rather than the kernel of Z from degree four to degree five.

The numerical feasibility predicate below means precisely compatibility with
W47's four-layer expression and the inherited W46 numerical Q-bound. It
makes no assertion about existence of ideals or of compatible coefficients.
-/

namespace WaringEsymm4.SexticEightFourLayerShadow

/-- Audited cubic pivot masks, in increasing integer order. -/
public def pivW : Finset (Fin 64) :=
  {21, 22, 25, 26, 28, 37, 38, 41, 42, 44, 49, 50, 52, 56}

/-- Audited quartic pivot masks for ker(Z² : D₄ → D₆). -/
public def pivV : Finset (Fin 64) :=
  {23, 27, 29, 30, 39, 43, 45, 46, 51, 53, 54, 57, 58, 60}

/-- Add one previously absent variable to a squarefree mask. -/
public def sqShadow (S : Finset (Fin 64)) : Finset (Fin 64) :=
  (S.product (Finset.univ : Finset (Fin 6))).filter
    (fun t => t.1.val &&& (1 <<< t.2.val) = 0) |>.image
      (fun t => ⟨(t.1.val ||| (1 <<< t.2.val)) % 64, Nat.mod_lt _ (by decide)⟩)

/-- W47's cubic shadow table. Values outside the audited range are zero. -/
public def sW (p : ℕ) : ℕ :=
  [0, 3, 5, 6, 6, 8, 9, 9, 10, 10, 12, 13, 13, 14, 14].getD p 0

/-- W47's quartic shadow table. Values outside the audited range are zero. -/
public def sV (d : ℕ) : ℕ :=
  [0, 2, 3, 3, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6].getD d 0

/-- The numerical four-layer expression. -/
public def L (p0 p1 d : ℕ) : ℕ :=
  max p0 p1 + max d (sW p0) + max d (sW p1) + sV d

theorem pivot_cards : pivW.card = 14 ∧ pivV.card = 14 := by
  decide +kernel

/-- The dimension relation used in the audited frontier. -/
public def dimensionRelation (M b4 p0 p1 d : ℕ) : Prop :=
  b4 = M + 4 ∧ p0 + p1 + d = b4

/-- W46's correction term, only used at t = 0,1,2,3. -/
public def delta (t : ℕ) : ℕ := [0, 2, 3, 3].getD t 0

/-- Both necessary numerical bounds, with all dimension ranges explicit. -/
public def admissible (M b5 p0 p1 d : ℕ) : Prop :=
  p0 ≤ 14 ∧ p1 ≤ 14 ∧ d ≤ 14 ∧ p0 + p1 + d = M + 4 ∧
    p0 + delta (32 - M) + 2 * (32 - M) ≤ 58 - b5 ∧ L p0 p1 d ≤ b5

public instance (M b5 p0 p1 d : ℕ) : Decidable (admissible M b5 p0 p1 d) :=
  by unfold admissible; infer_instance

/-- Feasibility under the two numerical necessary bounds. -/
public def numericallySurvives (M b5 : ℕ) : Prop :=
  ∃ p0 p1 : Fin 15, admissible M b5 p0 p1 (M + 4 - p0 - p1)

public instance (M b5 : ℕ) : Decidable (numericallySurvives M b5) :=
  by unfold numericallySurvives; infer_instance

/-- The fifteen inherited W46 numerical possibilities. -/
public def frontier : List (ℕ × ℕ × ℕ) :=
  [(29, 33, 42), (29, 33, 43),
   (30, 34, 43), (30, 34, 44), (30, 34, 45),
   (31, 35, 43), (31, 35, 44), (31, 35, 45), (31, 35, 46), (31, 35, 47),
   (32, 36, 44), (32, 36, 45), (32, 36, 46), (32, 36, 47), (32, 36, 48)]

/-- Exactly seven numerical possibilities survive. -/
public def survivors : List (ℕ × ℕ × ℕ) :=
  [(31, 35, 43), (31, 35, 44),
   (32, 36, 44), (32, 36, 45), (32, 36, 46), (32, 36, 47), (32, 36, 48)]

/-- Exactly eight inherited numerical possibilities are excluded. -/
public def eliminated : List (ℕ × ℕ × ℕ) :=
  [(29, 33, 42), (29, 33, 43),
   (30, 34, 43), (30, 34, 44), (30, 34, 45),
   (31, 35, 45), (31, 35, 46), (31, 35, 47)]


/-- Kernel enumeration of all fifteen rows and all dimension pairs. -/
theorem w47_surviving_triples_exact :
    frontier.filter (fun t => numericallySurvives t.1 t.2.2) = survivors := by
  decide +kernel

theorem w47_eliminated_triples_exact :
    frontier.filter (fun t => ¬numericallySurvives t.1 t.2.2) = eliminated := by
  decide +kernel

theorem frontier_counts :
    frontier.length = 15 ∧ survivors.length = 7 ∧ eliminated.length = 8 := by
  decide +kernel

/-- The sole ordered dimension pair at (M,b₅) = (31,43). -/
theorem surviving_dimensions_31_43 :
    ∀ p q : Fin 15,
      admissible 31 43 p q (35 - p - q) ↔ p.val = 11 ∧ q.val = 11 := by
  decide +kernel

/-- The Q-bound distinguishes p₀ and p₁, so the surviving pair is ordered. -/
theorem surviving_dimensions_31_44 :
    ∀ p q : Fin 15,
      admissible 31 44 p q (35 - p - q) ↔ p.val = 10 ∧ q.val = 12 := by
  decide +kernel

/-- Every natural-number admissible tuple is included in the finite test. -/
theorem admissible_implies_numericallySurvives {M b p q d : ℕ}
    (h : admissible M b p q d) : numericallySurvives M b := by
  obtain ⟨hp, hq, hd, hsum, hQ, hL⟩ := h
  have he : M + 4 - p - q = d := by omega
  refine ⟨⟨p, by omega⟩, ⟨q, by omega⟩, ?_⟩
  simpa only [he] using (show admissible M b p q d from ⟨hp, hq, hd, hsum, hQ, hL⟩)

/-- Exact unique triple at b₅ = 43, without finite-type arguments in the statement. -/
theorem unique_dimensions_31_43 {p q d : ℕ} (h : admissible 31 43 p q d) :
    p = 11 ∧ q = 11 ∧ d = 13 := by
  have hp : p < 15 := by have := h.1; omega
  have hq : q < 15 := by have := h.2.1; omega
  have he : 35 - p - q = d := by have := h.2.2.2.1; omega
  have hr := (surviving_dimensions_31_43 ⟨p, hp⟩ ⟨q, hq⟩).mp (by simpa [he] using h)
  have hs := h.2.2.2.1
  have hp' : p = 11 := hr.1
  have hq' : q = 11 := hr.2
  have hs' : p + q + d = 35 := hs
  exact ⟨hp', hq', by omega⟩

/-- Exact unique ordered triple at b₅ = 44. -/
theorem unique_dimensions_31_44 {p q d : ℕ} (h : admissible 31 44 p q d) :
    p = 10 ∧ q = 12 ∧ d = 13 := by
  have hp : p < 15 := by have := h.1; omega
  have hq : q < 15 := by have := h.2.1; omega
  have he : 35 - p - q = d := by have := h.2.2.2.1; omega
  have hr := (surviving_dimensions_31_44 ⟨p, hp⟩ ⟨q, hq⟩).mp (by simpa [he] using h)
  have hs := h.2.2.2.1
  have hp' : p = 10 := hr.1
  have hq' : q = 12 := hr.2
  have hs' : p + q + d = 35 := hs
  exact ⟨hp', hq', by omega⟩

/-- Thirteen cubic monomials witnessing the characteristic-two obstruction. -/
public def characteristicTwoFamily : Finset (Fin 64) :=
  {7, 11, 13, 14, 19, 21, 22, 25, 35, 37, 38, 41, 49}

/-- This family's shadow has size thirteen, strictly below sW(13) = 14.
In characteristic two Z² = 0 in the squarefree algebra, so every cubic
monomial belongs to W. Thus the proposed arbitrary-field bound is false. -/
theorem characteristic_two_shadow_obstruction :
    characteristicTwoFamily.card = 13 ∧
    (sqShadow characteristicTwoFamily).card = 13 ∧ sW 13 = 14 := by
  decide +kernel

end WaringEsymm4.SexticEightFourLayerShadow










