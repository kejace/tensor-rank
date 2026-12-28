module

public import WaringEsymm4.SexticSevenFullRowPinchCore

/-!
# Raw canonical W18 chart data

The coefficient ordering is the original ordering in `tangent.json`.
No solved parameter expressions occur in this module.
The scalar functional interface records exactly the recurrence obtained
by applying a coordinate of a linear normal form to a generator multiple.
Constructing that interface for an extracted ideal is a separate obligation.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18ChartData

abbrev Exponent := Fin 7 → ℕ

/-- The ten standard cubics, in decreasing ordinary lexicographic order. -/
def standardCubic : Fin 10 → Exponent := ![
  ![3, 0, 0, 0, 0, 0, 0],
  ![2, 1, 0, 0, 0, 0, 0],
  ![2, 0, 1, 0, 0, 0, 0],
  ![2, 0, 0, 1, 0, 0, 0],
  ![2, 0, 0, 0, 1, 0, 0],
  ![2, 0, 0, 0, 0, 1, 0],
  ![1, 2, 0, 0, 0, 0, 0],
  ![0, 3, 0, 0, 0, 0, 0],
  ![0, 2, 1, 0, 0, 0, 0],
  ![0, 2, 0, 1, 0, 0, 0]
]

/-- The 39 leading cubics, in the source coordinate order. -/
def leadingCubic : Fin 39 → Exponent := ![
  ![2, 0, 0, 0, 0, 0, 1],
  ![1, 0, 2, 0, 0, 0, 0],
  ![1, 0, 0, 2, 0, 0, 0],
  ![1, 0, 0, 0, 2, 0, 0],
  ![1, 0, 0, 0, 0, 2, 0],
  ![1, 0, 0, 0, 0, 0, 2],
  ![0, 2, 0, 0, 1, 0, 0],
  ![0, 2, 0, 0, 0, 1, 0],
  ![0, 2, 0, 0, 0, 0, 1],
  ![0, 1, 2, 0, 0, 0, 0],
  ![0, 1, 0, 2, 0, 0, 0],
  ![0, 1, 0, 0, 2, 0, 0],
  ![0, 1, 0, 0, 0, 2, 0],
  ![0, 1, 0, 0, 0, 0, 2],
  ![0, 0, 3, 0, 0, 0, 0],
  ![0, 0, 2, 1, 0, 0, 0],
  ![0, 0, 2, 0, 1, 0, 0],
  ![0, 0, 2, 0, 0, 1, 0],
  ![0, 0, 2, 0, 0, 0, 1],
  ![0, 0, 1, 2, 0, 0, 0],
  ![0, 0, 1, 0, 2, 0, 0],
  ![0, 0, 1, 0, 0, 2, 0],
  ![0, 0, 1, 0, 0, 0, 2],
  ![0, 0, 0, 3, 0, 0, 0],
  ![0, 0, 0, 2, 1, 0, 0],
  ![0, 0, 0, 2, 0, 1, 0],
  ![0, 0, 0, 2, 0, 0, 1],
  ![0, 0, 0, 1, 2, 0, 0],
  ![0, 0, 0, 1, 0, 2, 0],
  ![0, 0, 0, 1, 0, 0, 2],
  ![0, 0, 0, 0, 3, 0, 0],
  ![0, 0, 0, 0, 2, 1, 0],
  ![0, 0, 0, 0, 2, 0, 1],
  ![0, 0, 0, 0, 1, 2, 0],
  ![0, 0, 0, 0, 1, 0, 2],
  ![0, 0, 0, 0, 0, 3, 0],
  ![0, 0, 0, 0, 0, 2, 1],
  ![0, 0, 0, 0, 0, 1, 2],
  ![0, 0, 0, 0, 0, 0, 3]
]

/-- The complete list of 24 canonical quartic representatives. -/
def standardQuartic : Fin 24 → Exponent := ![
  ![0, 2, 1, 1, 0, 0, 0],
  ![0, 3, 0, 1, 0, 0, 0],
  ![0, 3, 1, 0, 0, 0, 0],
  ![0, 4, 0, 0, 0, 0, 0],
  ![1, 2, 0, 1, 0, 0, 0],
  ![1, 2, 1, 0, 0, 0, 0],
  ![1, 3, 0, 0, 0, 0, 0],
  ![2, 0, 0, 0, 1, 1, 0],
  ![2, 0, 0, 1, 0, 1, 0],
  ![2, 0, 0, 1, 1, 0, 0],
  ![2, 0, 1, 0, 0, 1, 0],
  ![2, 0, 1, 0, 1, 0, 0],
  ![2, 0, 1, 1, 0, 0, 0],
  ![2, 1, 0, 0, 0, 1, 0],
  ![2, 1, 0, 0, 1, 0, 0],
  ![2, 1, 0, 1, 0, 0, 0],
  ![2, 1, 1, 0, 0, 0, 0],
  ![2, 2, 0, 0, 0, 0, 0],
  ![3, 0, 0, 0, 0, 1, 0],
  ![3, 0, 0, 0, 1, 0, 0],
  ![3, 0, 0, 1, 0, 0, 0],
  ![3, 0, 1, 0, 0, 0, 0],
  ![3, 1, 0, 0, 0, 0, 0],
  ![4, 0, 0, 0, 0, 0, 0]
]

/-- Addition written coordinatewise to keep reflected reductions shallow. -/
def shift (u v : Exponent) : Exponent :=
  ![u 0 + v 0, u 1 + v 1, u 2 + v 2, u 3 + v 3,
    u 4 + v 4, u 5 + v 5, u 6 + v 6]

/-- The exponent of a coordinate variable. -/
def variableExponent (i : Fin 7) : Exponent := fun k => if k = i then 1 else 0

/-- The original coefficient number of a generator tail entry. -/
def chartIndex (j : Fin 39) (s : Fin 10) : Fin 390 :=
  ⟨10 * j.val + s.val, by omega⟩

/-- The canonical standard predicate on layers of degree at least three.
Rows zero and one are occupied; all other repeated labels are forbidden. -/
def IsStandard (m : Exponent) : Prop :=
  m 2 ≤ 1 ∧ m 3 ≤ 1 ∧ m 4 ≤ 1 ∧ m 5 ≤ 1 ∧ m 6 ≤ 1 ∧
  (2 ≤ m 0 → m 6 = 0) ∧
  (2 ≤ m 1 → m 4 = 0 ∧ m 5 = 0 ∧ m 6 = 0)

instance (m : Exponent) : Decidable (IsStandard m) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ _))

/-- The explicit coordinate addition agrees with ordinary function addition. -/
theorem shift_apply (u v : Exponent) (i : Fin 7) :
    shift u v i = u i + v i := by
  fin_cases i <;> rfl

/-- The chart coordinate lies in the original block of ten coefficients. -/
theorem chartIndex_val (j : Fin 39) (s : Fin 10) :
    (chartIndex j s).val = 10 * j.val + s.val := rfl

/-- The zeroth coordinate is a unit vector. -/
theorem variableExponent_zero :
    variableExponent 0 = ![1, 0, 0, 0, 0, 0, 0] := by
  funext i
  fin_cases i <;> rfl

section Scalar
variable {R : Type*} [CommRing R]

/-- Apply a scalar functional to the tail of one generator multiple.
The ten summands are explicit; computations never traverse a large layer. -/
def tailEval (c : Fin 390 → R) (j : Fin 39) (u : Exponent)
    (f : Exponent → R) : R :=
  c (chartIndex j 0) * f (shift u (standardCubic 0)) +
  c (chartIndex j 1) * f (shift u (standardCubic 1)) +
  c (chartIndex j 2) * f (shift u (standardCubic 2)) +
  c (chartIndex j 3) * f (shift u (standardCubic 3)) +
  c (chartIndex j 4) * f (shift u (standardCubic 4)) +
  c (chartIndex j 5) * f (shift u (standardCubic 5)) +
  c (chartIndex j 6) * f (shift u (standardCubic 6)) +
  c (chartIndex j 7) * f (shift u (standardCubic 7)) +
  c (chartIndex j 8) * f (shift u (standardCubic 8)) +
  c (chartIndex j 9) * f (shift u (standardCubic 9))

/-- A coordinate of a normal form fixes standards and kills all marked
relations. This is an interface, with no existence assertion. -/
def ReductionFunctional (c : Fin 390 → R) (target : Exponent)
    (f : Exponent → R) : Prop :=
  (∀ m, IsStandard m → f m = if m = target then 1 else 0) ∧
  (∀ j u, f (shift u (leadingCubic j)) + tailEval c j u f = 0)

/-- The quartic coordinate used by all three small syzygies. -/
def quarticTarget : Exponent := ![2, 0, 0, 0, 1, 1, 0]

/-- The first quintic coordinate, detecting the coefficient numbered four. -/
def targetA : Exponent := ![2, 0, 1, 1, 1, 0, 0]

/-- The second quintic coordinate, detecting the coefficient numbered five. -/
def targetB : Exponent := ![2, 0, 1, 1, 0, 1, 0]

/-- Scalar evaluation of `y₀²(y₂-y₁)(y₅-y₃)(y₆-y₄)`. -/
def obstructionA (f : Exponent → R) : R :=
  f ![2, 0, 1, 0, 0, 1, 1] - f ![2, 0, 1, 0, 1, 1, 0] - f ![2, 0, 1, 1, 0, 0, 1] + f ![2, 0, 1, 1, 1, 0, 0] - f ![2, 1, 0, 0, 0, 1, 1] + f ![2, 1, 0, 0, 1, 1, 0] + f ![2, 1, 0, 1, 0, 0, 1] - f ![2, 1, 0, 1, 1, 0, 0]

/-- Scalar evaluation of `y₀²(y₂-y₁)(y₄-y₃)(y₆-y₅)`. -/
def obstructionB (f : Exponent → R) : R :=
  f ![2, 0, 1, 0, 1, 0, 1] - f ![2, 0, 1, 0, 1, 1, 0] - f ![2, 0, 1, 1, 0, 0, 1] + f ![2, 0, 1, 1, 0, 1, 0] - f ![2, 1, 0, 0, 1, 0, 1] + f ![2, 1, 0, 0, 1, 1, 0] + f ![2, 1, 0, 1, 0, 0, 1] - f ![2, 1, 0, 1, 0, 1, 0]

/-- The scalar value of a quartic correction column after multiplication
by the zeroth coordinate. -/
def correctionColumn (f : Exponent → R) (i : Fin 24) : R :=
  f (shift (variableExponent 0) (standardQuartic i))

/-- A vanishing marked relation can be solved without division. -/
theorem reduction_step (c : Fin 390 → R) (target : Exponent)
    (f : Exponent → R) (h : ReductionFunctional c target f)
    (j : Fin 39) (u : Exponent) :
    f (shift u (leadingCubic j)) = -tailEval c j u f :=
  eq_neg_of_add_eq_zero_left (h.2 j u)

/-- A standard coordinate has exactly its prescribed Kronecker value. -/
theorem standard_value (c : Fin 390 → R) (target : Exponent)
    (f : Exponent → R) (h : ReductionFunctional c target f)
    (m : Exponent) (hm : IsStandard m) :
    f m = if m = target then 1 else 0 := h.1 m hm

end Scalar
end WaringEsymm4.SexticSevenW18ChartData
