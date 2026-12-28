module

public import WaringEsymm4.SexticSevenPinchUnconditional

/-!
Algebraic identities for the octahedral contraction problem.

The cocycle identities give suspension-coordinate elimination. They do
not by themselves give an injective restriction to the two opposite
coordinate differences. The example at the end records this distinction.
The minimum contraction rank and the refined survivor bound remain open
in this file.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenPinchFinal

open SexticSevenPinchUnconditional

section Cycles
variable {K ι : Type*} [CommRing K]

/-- Splitting a cycle at an opposite vertex uses symmetry of edge weights. -/
theorem cycle_split (w : ι → ι → K)
    (hs : ∀ i j, w i j = w j i) (a b c d k : ι) :
    cycleDifference w k b c d + cycleDifference w a b k d =
      cycleDifference w a b c d := by
  unfold cycleDifference
  rw [hs b k, hs d k]
  ring

/-- The other opposite pair has the same splitting identity. -/
theorem cycle_split_other (w : ι → ι → K)
    (hs : ∀ i j, w i j = w j i) (a b c d k : ι) :
    cycleDifference w a k c d + cycleDifference w a b c k =
      cycleDifference w a b c d := by
  unfold cycleDifference
  rw [hs k c, hs k a]
  ring

/-- A nonzero cycle survives in at least one of the two pieces. -/
theorem cycle_split_nonzero (w : ι → ι → K)
    (hs : ∀ i j, w i j = w j i) (a b c d k : ι)
    (h : cycleDifference w a b c d ≠ 0) :
    cycleDifference w k b c d ≠ 0 ∨ cycleDifference w a b k d ≠ 0 := by
  by_contra hn
  push Not at hn
  exact h (by rw [← cycle_split w hs a b c d k, hn.1, hn.2, add_zero])

/-- Reversing the cycle preserves its value. -/
theorem cycle_reverse (w : ι → ι → K)
    (hs : ∀ i j, w i j = w j i) (a b c d : ι) :
    cycleDifference w d c b a = cycleDifference w a b c d := by
  unfold cycleDifference
  rw [hs d c, hs c b, hs b a, hs a d]
  ring

/-- Rotating the cycle once changes its sign. -/
theorem cycle_rotate (w : ι → ι → K) (a b c d : ι) :
    cycleDifference w b c d a = -cycleDifference w a b c d := by
  unfold cycleDifference
  ring

/-- Rotating twice preserves the cycle value. -/
theorem cycle_rotate_twice (w : ι → ι → K) (a b c d : ι) :
    cycleDifference w c d a b = cycleDifference w a b c d := by
  unfold cycleDifference
  ring

/-- The six-label expression, with the signs of the foundation module. -/
def octahedralEquation (w : ι → ι → K) (v : ι → K)
    (k l a b c d : ι) : K :=
  (v k - v l) * cycleDifference w a b c d +
    (v a - v c) * cycleDifference w k b l d +
    (v b - v d) * cycleDifference w k a l c

/-- Restriction to six labels recovers the tested contraction expression. -/
theorem octahedralEquation_eq_sum (w : Fin 6 → Fin 6 → K)
    (v : Fin 6 → K) :
    octahedralEquation w v 0 1 2 3 4 5 =
      ∑ i, v i * octahedronContractions w i :=
  (octahedron_relation w v).symm

/-- Constant coefficients solve every six-label equation. -/
theorem octahedralEquation_constant (w : ι → ι → K)
    (q : K) (k l a b c d : ι) :
    octahedralEquation w (fun _ => q) k l a b c d = 0 := by
  simp [octahedralEquation]

/-- Translating all coefficients preserves the equation. -/
theorem octahedralEquation_translate (w : ι → ι → K) (v : ι → K)
    (q : K) (k l a b c d : ι) :
    octahedralEquation w (fun i => v i - q) k l a b c d =
      octahedralEquation w v k l a b c d := by
  unfold octahedralEquation
  ring

/-- The equation is linear in the coefficient vector. -/
theorem octahedralEquation_add (w : ι → ι → K) (v u : ι → K)
    (k l a b c d : ι) :
    octahedralEquation w (fun i => v i + u i) k l a b c d =
      octahedralEquation w v k l a b c d +
        octahedralEquation w u k l a b c d := by
  unfold octahedralEquation
  ring

/-- Scaling the coefficient vector scales the equation. -/
theorem octahedralEquation_mul (w : ι → ι → K) (v : ι → K)
    (q : K) (k l a b c d : ι) :
    octahedralEquation w (fun i => q * v i) k l a b c d =
      q * octahedralEquation w v k l a b c d := by
  unfold octahedralEquation
  ring

end Cycles

section Elimination
variable {K ι : Type*} [Field K]

/-- Exact elimination of a suspension-coordinate difference. -/
theorem suspension_difference (w : ι → ι → K) (v : ι → K)
    (k l a b c d : ι)
    (hD : cycleDifference w a b c d ≠ 0)
    (he : octahedralEquation w v k l a b c d = 0) :
    v k - v l =
      -((v a - v c) * cycleDifference w k b l d +
        (v b - v d) * cycleDifference w k a l c) /
          cycleDifference w a b c d := by
  apply (eq_div_iff hD).mpr
  unfold octahedralEquation at he
  linear_combination he

/-- Equal opposite coefficients force equality at suspension vertices. -/
theorem suspension_eq_of_opposite_eq (w : ι → ι → K) (v : ι → K)
    (k l a b c d : ι)
    (hD : cycleDifference w a b c d ≠ 0)
    (he : octahedralEquation w v k l a b c d = 0)
    (hac : v a = v c) (hbd : v b = v d) : v k = v l := by
  have h := suspension_difference w v k l a b c d hD he
  rw [hac, hbd, sub_self, sub_self, zero_mul, zero_mul, add_zero,
    neg_zero, zero_div] at h
  exact sub_eq_zero.mp h

/-- The first two suspension equations eliminate coordinates four and five. -/
theorem outside_coordinates_zero (w : Fin 7 → Fin 7 → K) (v : Fin 7 → K)
    (hD : cycleDifference w 0 1 2 3 ≠ 0)
    (h4 : octahedralEquation w v 4 6 0 1 2 3 = 0)
    (h5 : octahedralEquation w v 5 6 0 1 2 3 = 0)
    (hac : v 0 = v 2) (hbd : v 1 = v 3) (h6 : v 6 = 0) :
    v 4 = 0 ∧ v 5 = 0 := by
  exact ⟨(suspension_eq_of_opposite_eq w v 4 6 0 1 2 3 hD h4 hac hbd).trans h6,
    (suspension_eq_of_opposite_eq w v 5 6 0 1 2 3 hD h5 hac hbd).trans h6⟩

end Elimination

section TripleTests
variable {K ι : Type*} [CommRing K]

/-- Coefficient obtained by differentiating a squarefree cubic. -/
def tripleEvaluation (w : ι → ι → K) (v : ι → K) (i j k : ι) : K :=
  v i * w j k + v j * w i k + v k * w i j

/-- An octahedral equation is an alternating sum of eight cubic tests. -/
theorem octahedralEquation_eq_triples (w : ι → ι → K) (v : ι → K)
    (hs : ∀ i j, w i j = w j i) (k l a b c d : ι) :
    octahedralEquation w v k l a b c d =
      (tripleEvaluation w v k a b - tripleEvaluation w v k b c +
        tripleEvaluation w v k c d - tripleEvaluation w v k d a) -
      (tripleEvaluation w v l a b - tripleEvaluation w v l b c +
        tripleEvaluation w v l c d - tripleEvaluation w v l d a) := by
  unfold octahedralEquation tripleEvaluation cycleDifference
  rw [hs b l, hs d k, hs a l, hs c k]
  ring

end TripleTests

section CoordinateExample

/-- Indicator of a single undirected edge. -/
def edgeIndicator (a b i j : Fin 7) : ℂ :=
  if (i = a ∧ j = b) ∨ (i = b ∧ j = a) then 1 else 0

theorem edgeIndicator_symm (a b i j : Fin 7) :
    edgeIndicator a b i j = edgeIndicator a b j i := by
  simp [edgeIndicator, and_comm, or_comm]

/-- Two edges sharing vertex one, with opposite weights. -/
def exampleWeight (i j : Fin 7) : ℂ :=
  -edgeIndicator 0 1 i j + edgeIndicator 1 2 i j

/-- The two outer vertices have coefficient one. -/
def exampleVector (i : Fin 7) : ℂ :=
  if i = 0 ∨ i = 2 then 1 else 0

theorem exampleWeight_symm (i j : Fin 7) :
    exampleWeight i j = exampleWeight j i := by
  unfold exampleWeight
  rw [edgeIndicator_symm 0 1 i j, edgeIndicator_symm 1 2 i j]

theorem example_cycle : cycleDifference exampleWeight 0 1 2 3 = -2 := by
  norm_num [cycleDifference, exampleWeight, edgeIndicator]

theorem example_cycle_ne_zero : cycleDifference exampleWeight 0 1 2 3 ≠ 0 := by
  rw [example_cycle]
  norm_num

/-- The obstruction is nontrivial even after quotienting by potentials. -/
theorem example_no_potential :
    ¬ ∃ p : Fin 7 → ℂ, ∀ i j, i ≠ j → exampleWeight i j = p i + p j := by
  rintro ⟨p, hp⟩
  apply example_cycle_ne_zero
  unfold cycleDifference
  rw [hp 0 1 (by decide), hp 1 2 (by decide),
    hp 2 3 (by decide), hp 3 0 (by decide)]
  ring

set_option maxHeartbeats 1000000 in
/-- This vector already annihilates every squarefree cubic test. -/
theorem example_triple_zero (i j k : Fin 7)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    tripleEvaluation exampleWeight exampleVector i j k = 0 := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [tripleEvaluation, exampleWeight, edgeIndicator, exampleVector] at *

/-- Every distinct-label octahedral equation vanishes on this example. -/
theorem example_octahedral_zero (f : Fin 6 ↪ Fin 7) :
    octahedralEquation exampleWeight exampleVector
      (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) = 0 := by
  have hT (i j k : Fin 6) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
      tripleEvaluation exampleWeight exampleVector (f i) (f j) (f k) = 0 :=
    example_triple_zero _ _ _ (f.injective.ne hij) (f.injective.ne hik)
      (f.injective.ne hjk)
  rw [octahedralEquation_eq_triples _ _ exampleWeight_symm]
  rw [hT 0 2 3 (by decide) (by decide) (by decide),
    hT 0 3 4 (by decide) (by decide) (by decide),
    hT 0 4 5 (by decide) (by decide) (by decide),
    hT 0 5 2 (by decide) (by decide) (by decide),
    hT 1 2 3 (by decide) (by decide) (by decide),
    hT 1 3 4 (by decide) (by decide) (by decide),
    hT 1 4 5 (by decide) (by decide) (by decide),
    hT 1 5 2 (by decide) (by decide) (by decide)]
  ring

/-- Normalizing at vertex six does not repair the opposite-difference map. -/
theorem example_normalized_data :
    exampleVector 6 = 0 ∧
    exampleVector 0 - exampleVector 2 = 0 ∧
    exampleVector 1 - exampleVector 3 = 0 ∧ exampleVector ≠ 0 := by
  refine ⟨by norm_num [exampleVector], by norm_num [exampleVector],
    by norm_num [exampleVector], ?_⟩
  intro h
  have he := congrFun h 0
  norm_num [exampleVector] at he

end CoordinateExample

end WaringEsymm4.SexticSevenPinchFinal
