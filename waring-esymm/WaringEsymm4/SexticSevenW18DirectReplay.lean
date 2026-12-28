module

public import WaringEsymm4.SexticSevenW18ChartData

/-!
# Three raw syzygies suffice for the W18 scalar obstruction

These computations use the unrestricted original 390 chart coordinates.
They use neither the normalized parameter formulas nor an elimination basis.
Each reflected standardness check concerns one monomial and seven labels.

This module proves the scalar replay for a canonical marked chart.
The construction of that chart from an extracted ideal remains open here.
In particular it does not assert the unconditional extracted exclusion.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18DirectReplay
open SexticSevenW18ChartData

set_option maxHeartbeats 0

section Scalar
variable {R : Type*} [CommRing R]

/-- Three quartic differences detect precisely the three needed equations. -/
theorem three_quartic_syzygies (c : Fin 390 → R) (f : Exponent → R)
    (h : ReductionFunctional c quarticTarget f) :
    (tailEval c 0 (variableExponent 6) f -
      tailEval c 5 (variableExponent 0) f = -(2 * c 4 * c 5)) ∧
    (tailEval c 6 (variableExponent 4) f -
      tailEval c 11 (variableExponent 1) f = c 65) ∧
    (tailEval c 7 (variableExponent 5) f -
      tailEval c 12 (variableExponent 1) f = c 74) := by
  let target := quarticTarget
  have e0 : f ![4, 0, 0, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![4, 0, 0, 0, 0, 0, 0] (by decide +kernel)
  have e1 : f ![3, 1, 0, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![3, 1, 0, 0, 0, 0, 0] (by decide +kernel)
  have e2 : f ![2, 2, 0, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 2, 0, 0, 0, 0, 0] (by decide +kernel)
  have e3 : f ![1, 3, 0, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![1, 3, 0, 0, 0, 0, 0] (by decide +kernel)
  have e4 : f ![3, 0, 0, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![3, 0, 0, 1, 0, 0, 0] (by decide +kernel)
  have e5 : f ![3, 0, 1, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![3, 0, 1, 0, 0, 0, 0] (by decide +kernel)
  have e6 : f ![0, 4, 0, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![0, 4, 0, 0, 0, 0, 0] (by decide +kernel)
  have e7 : f ![2, 1, 0, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 1, 0, 1, 0, 0, 0] (by decide +kernel)
  have e8 : f ![2, 1, 1, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 1, 1, 0, 0, 0, 0] (by decide +kernel)
  have e9 : f ![1, 2, 0, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![1, 2, 0, 1, 0, 0, 0] (by decide +kernel)
  have e10 : f ![1, 2, 1, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![1, 2, 1, 0, 0, 0, 0] (by decide +kernel)
  have e11 : f ![3, 0, 0, 0, 0, 1, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![3, 0, 0, 0, 0, 1, 0] (by decide +kernel)
  have e12 : f ![3, 0, 0, 0, 1, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![3, 0, 0, 0, 1, 0, 0] (by decide +kernel)
  have e13 : f ![0, 3, 0, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![0, 3, 0, 1, 0, 0, 0] (by decide +kernel)
  have e14 : f ![0, 3, 1, 0, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![0, 3, 1, 0, 0, 0, 0] (by decide +kernel)
  have e15 : f ![2, 0, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e16 : f ![2, 0, 1, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 0, 1, 1, 0, 0, 0] (by decide +kernel)
  have e17 : f ![2, 0, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e18 : f ![2, 1, 0, 0, 0, 1, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 1, 0, 0, 0, 1, 0] (by decide +kernel)
  have e19 : f ![2, 1, 0, 0, 1, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 1, 0, 0, 1, 0, 0] (by decide +kernel)
  have e20 : f ![1, 2, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e21 : f ![1, 2, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e22 : f ![0, 2, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 10 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e23 : f ![0, 2, 1, 1, 0, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![0, 2, 1, 1, 0, 0, 0] (by decide +kernel)
  have e24 : f ![0, 2, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e25 : f ![0, 3, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e26 : f ![0, 3, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e27 : f ![2, 0, 0, 1, 0, 1, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 0, 0, 1, 0, 1, 0] (by decide +kernel)
  have e28 : f ![2, 0, 0, 1, 1, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 0, 0, 1, 1, 0, 0] (by decide +kernel)
  have e29 : f ![2, 0, 1, 0, 0, 1, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 0, 1, 0, 0, 1, 0] (by decide +kernel)
  have e30 : f ![2, 0, 1, 0, 1, 0, 0] = 0 := by
    simpa [quarticTarget] using h.1 ![2, 0, 1, 0, 1, 0, 0] (by decide +kernel)
  have e31 : f ![3, 0, 0, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e32 : f ![2, 1, 0, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e33 : f ![0, 2, 0, 1, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e16, e15, e28, e27, e9, e13, e23, e22] at he
    linear_combination he
  have e34 : f ![0, 2, 0, 1, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e16, e15, e28, e27, e9, e13, e23, e22] at he
    linear_combination he
  have e35 : f ![0, 2, 1, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e17, e16, e30, e29, e10, e14, e24, e23] at he
    linear_combination he
  have e36 : f ![0, 2, 1, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e17, e16, e30, e29, e10, e14, e24, e23] at he
    linear_combination he
  have e37 : f ![1, 2, 0, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 8 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e38 : f ![2, 0, 0, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e39 : f ![2, 0, 0, 0, 1, 1, 0] = 1 := by
    simpa [quarticTarget] using h.1 ![2, 0, 0, 0, 1, 1, 0] (by decide +kernel)
  have e40 : f ![2, 0, 0, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![1, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9] at he
    linear_combination he
  have e41 : f ![0, 3, 0, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 8 ![0, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e19, e18, e3, e6, e14, e13] at he
    linear_combination he
  have e42 : f ![2, 0, 0, 1, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e16, e15, e28, e27, e9, e13, e23, e22] at he
    linear_combination he
  have e43 : f ![2, 0, 1, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e17, e16, e30, e29, e10, e14, e24, e23] at he
    linear_combination he
  have e44 : f ![0, 2, 0, 1, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 8 ![0, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e16, e15, e28, e27, e9, e13, e23, e22] at he
    linear_combination he
  have e45 : f ![0, 2, 1, 0, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 8 ![0, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e17, e16, e30, e29, e10, e14, e24, e23] at he
    linear_combination he
  have e46 : f ![2, 0, 0, 0, 0, 1, 1] = - c 4 := by
    have he := reduction_step c target f h 0 ![0, 0, 0, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e11, e18, e29, e27, e39, e38, e20, e25, e35, e33] at he
    linear_combination he
  have e47 : f ![2, 0, 0, 0, 1, 0, 1] = - c 5 := by
    have he := reduction_step c target f h 0 ![0, 0, 0, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e12, e19, e30, e28, e40, e39, e21, e26, e36, e34] at he
    linear_combination he
  constructor
  · simp [tailEval, variableExponent, shift, standardCubic, chartIndex, e31, e32, e43, e42, e47, e46, e37, e41, e45, e44, e0, e1, e5, e4, e12, e11, e2, e3, e10, e9]; ring
  constructor
  · simp [tailEval, variableExponent, shift, standardCubic, chartIndex, e12, e19, e30, e28, e40, e39, e21, e26, e36, e34, e1, e2, e8, e7, e18, e3, e6, e14, e13]
  · simp [tailEval, variableExponent, shift, standardCubic, chartIndex, e11, e18, e29, e27, e39, e38, e20, e25, e35, e33, e1, e2, e8, e7, e19, e3, e6, e14, e13]

/-- Raw quintic reduction for the A coordinate, including all corrections. -/
theorem quintic_A_values (c : Fin 390 → R) (f : Exponent → R)
    (h : ReductionFunctional c targetA f) :
    obstructionA f = 1 + c 4 + c 9 * c 74 ∧
    ∀ i : Fin 24, correctionColumn f i = 0 := by
  let target := targetA
  have e0 : f ![5, 0, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![5, 0, 0, 0, 0, 0, 0] (by decide +kernel)
  have e1 : f ![4, 1, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![4, 1, 0, 0, 0, 0, 0] (by decide +kernel)
  have e2 : f ![3, 2, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 2, 0, 0, 0, 0, 0] (by decide +kernel)
  have e3 : f ![2, 3, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 3, 0, 0, 0, 0, 0] (by decide +kernel)
  have e4 : f ![4, 0, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![4, 0, 0, 1, 0, 0, 0] (by decide +kernel)
  have e5 : f ![4, 0, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![4, 0, 1, 0, 0, 0, 0] (by decide +kernel)
  have e6 : f ![1, 4, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![1, 4, 0, 0, 0, 0, 0] (by decide +kernel)
  have e7 : f ![3, 1, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 1, 0, 1, 0, 0, 0] (by decide +kernel)
  have e8 : f ![3, 1, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 1, 1, 0, 0, 0, 0] (by decide +kernel)
  have e9 : f ![0, 5, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![0, 5, 0, 0, 0, 0, 0] (by decide +kernel)
  have e10 : f ![2, 2, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 2, 0, 1, 0, 0, 0] (by decide +kernel)
  have e11 : f ![2, 2, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 2, 1, 0, 0, 0, 0] (by decide +kernel)
  have e12 : f ![4, 0, 0, 0, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![4, 0, 0, 0, 0, 1, 0] (by decide +kernel)
  have e13 : f ![4, 0, 0, 0, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![4, 0, 0, 0, 1, 0, 0] (by decide +kernel)
  have e14 : f ![1, 3, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![1, 3, 0, 1, 0, 0, 0] (by decide +kernel)
  have e15 : f ![1, 3, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![1, 3, 1, 0, 0, 0, 0] (by decide +kernel)
  have e16 : f ![3, 0, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e17 : f ![3, 0, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 1, 1, 0, 0, 0] (by decide +kernel)
  have e18 : f ![3, 0, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e19 : f ![3, 1, 0, 0, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 1, 0, 0, 0, 1, 0] (by decide +kernel)
  have e20 : f ![3, 1, 0, 0, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 1, 0, 0, 1, 0, 0] (by decide +kernel)
  have e21 : f ![0, 4, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![0, 4, 0, 1, 0, 0, 0] (by decide +kernel)
  have e22 : f ![0, 4, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![0, 4, 1, 0, 0, 0, 0] (by decide +kernel)
  have e23 : f ![2, 1, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e24 : f ![2, 1, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 1, 1, 0, 0, 0] (by decide +kernel)
  have e25 : f ![2, 1, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e26 : f ![2, 2, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e27 : f ![2, 2, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e28 : f ![1, 2, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e29 : f ![1, 2, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![1, 2, 1, 1, 0, 0, 0] (by decide +kernel)
  have e30 : f ![1, 2, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e31 : f ![1, 3, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e32 : f ![1, 3, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e33 : f ![3, 0, 0, 1, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 0, 1, 0, 1, 0] (by decide +kernel)
  have e34 : f ![3, 0, 0, 1, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 0, 1, 1, 0, 0] (by decide +kernel)
  have e35 : f ![3, 0, 1, 0, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 1, 0, 0, 1, 0] (by decide +kernel)
  have e36 : f ![3, 0, 1, 0, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 1, 0, 1, 0, 0] (by decide +kernel)
  have e37 : f ![0, 3, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 10 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e38 : f ![0, 3, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![0, 3, 1, 1, 0, 0, 0] (by decide +kernel)
  have e39 : f ![0, 3, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e40 : f ![0, 4, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e41 : f ![0, 4, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e42 : f ![2, 0, 1, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e43 : f ![2, 0, 2, 1, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e44 : f ![2, 0, 3, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e45 : f ![2, 1, 0, 1, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 0, 1, 0, 1, 0] (by decide +kernel)
  have e46 : f ![2, 1, 0, 1, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 0, 1, 1, 0, 0] (by decide +kernel)
  have e47 : f ![2, 1, 1, 0, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 1, 0, 0, 1, 0] (by decide +kernel)
  have e48 : f ![2, 1, 1, 0, 1, 0, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 1, 0, 1, 0, 0] (by decide +kernel)
  have e49 : f ![1, 2, 0, 1, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e50 : f ![1, 2, 0, 1, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e51 : f ![1, 2, 1, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e52 : f ![1, 2, 1, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e53 : f ![3, 0, 0, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e54 : f ![3, 0, 0, 0, 1, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![3, 0, 0, 0, 1, 1, 0] (by decide +kernel)
  have e55 : f ![3, 0, 0, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e56 : f ![0, 2, 1, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 10 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e57 : f ![0, 2, 2, 1, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e58 : f ![0, 2, 3, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e59 : f ![0, 3, 0, 1, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e60 : f ![0, 3, 0, 1, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e61 : f ![0, 3, 1, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e62 : f ![0, 3, 1, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e63 : f ![2, 0, 1, 1, 0, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 0, 1, 1, 0, 1, 0] (by decide +kernel)
  have e64 : f ![2, 0, 1, 1, 1, 0, 0] = 1 := by
    simpa [targetA] using h.1 ![2, 0, 1, 1, 1, 0, 0] (by decide +kernel)
  have e65 : f ![2, 0, 2, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e12, e19, e35, e33, e54, e53, e26, e31, e51, e49] at he
    linear_combination he
  have e66 : f ![2, 0, 2, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e13, e20, e36, e34, e55, e54, e27, e32, e52, e50] at he
    linear_combination he
  have e67 : f ![2, 1, 0, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e68 : f ![2, 1, 0, 0, 1, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 1, 0, 0, 1, 1, 0] (by decide +kernel)
  have e69 : f ![2, 1, 0, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e70 : f ![2, 1, 0, 1, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e71 : f ![0, 2, 1, 1, 0, 1, 0] = - c 74 := by
    have he := reduction_step c target f h 7 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e72 : f ![0, 2, 1, 1, 1, 0, 0] = - c 64 := by
    have he := reduction_step c target f h 6 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e73 : f ![0, 2, 2, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 0, 2, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e18, e25, e44, e43, e66, e65, e30, e39, e58, e57] at he
    linear_combination he
  have e74 : f ![0, 2, 2, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 0, 2, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e18, e25, e44, e43, e66, e65, e30, e39, e58, e57] at he
    linear_combination he
  have e75 : f ![2, 0, 1, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e76 : f ![2, 0, 1, 0, 1, 1, 0] = 0 := by
    simpa [targetA] using h.1 ![2, 0, 1, 0, 1, 1, 0] (by decide +kernel)
  have e77 : f ![2, 0, 1, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e78 : f ![2, 0, 1, 1, 0, 0, 1] = - c 4 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e79 : f ![2, 1, 0, 0, 0, 1, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e19, e26, e47, e45, e68, e67, e31, e40, e61, e59] at he
    linear_combination he
  have e80 : f ![2, 1, 0, 0, 1, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e20, e27, e48, e46, e69, e68, e32, e41, e62, e60] at he
    linear_combination he
  have e81 : f ![2, 0, 1, 0, 0, 1, 1] = c 9 * c 74 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e35, e47, e65, e63, e76, e75, e51, e61, e73, e71] at he
    linear_combination he
  have e82 : f ![2, 0, 1, 0, 1, 0, 1] = - c 3 + c 9 * c 64 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e36, e48, e66, e64, e77, e76, e52, e62, e74, e72] at he
    linear_combination he
  constructor
  · simp [obstructionA, e81, e76, e78, e64, e79, e68, e70, e46]; ring
  intro i
  fin_cases i
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e29
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e14
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e15
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e6
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e10
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e11
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e3
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e54
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e33
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e34
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e35
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e36
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e17
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e19
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e20
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e7
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e8
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e2
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e12
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e13
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e4
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e5
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e1
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e0

/-- Raw quintic reduction for the B coordinate, including all corrections. -/
theorem quintic_B_values (c : Fin 390 → R) (f : Exponent → R)
    (h : ReductionFunctional c targetB f) :
    obstructionB f = 1 + c 5 + c 9 * c 65 ∧
    ∀ i : Fin 24, correctionColumn f i = 0 := by
  let target := targetB
  have e0 : f ![5, 0, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![5, 0, 0, 0, 0, 0, 0] (by decide +kernel)
  have e1 : f ![4, 1, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![4, 1, 0, 0, 0, 0, 0] (by decide +kernel)
  have e2 : f ![3, 2, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 2, 0, 0, 0, 0, 0] (by decide +kernel)
  have e3 : f ![2, 3, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 3, 0, 0, 0, 0, 0] (by decide +kernel)
  have e4 : f ![4, 0, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![4, 0, 0, 1, 0, 0, 0] (by decide +kernel)
  have e5 : f ![4, 0, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![4, 0, 1, 0, 0, 0, 0] (by decide +kernel)
  have e6 : f ![1, 4, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![1, 4, 0, 0, 0, 0, 0] (by decide +kernel)
  have e7 : f ![3, 1, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 1, 0, 1, 0, 0, 0] (by decide +kernel)
  have e8 : f ![3, 1, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 1, 1, 0, 0, 0, 0] (by decide +kernel)
  have e9 : f ![0, 5, 0, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![0, 5, 0, 0, 0, 0, 0] (by decide +kernel)
  have e10 : f ![2, 2, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 2, 0, 1, 0, 0, 0] (by decide +kernel)
  have e11 : f ![2, 2, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 2, 1, 0, 0, 0, 0] (by decide +kernel)
  have e12 : f ![4, 0, 0, 0, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![4, 0, 0, 0, 0, 1, 0] (by decide +kernel)
  have e13 : f ![4, 0, 0, 0, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![4, 0, 0, 0, 1, 0, 0] (by decide +kernel)
  have e14 : f ![1, 3, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![1, 3, 0, 1, 0, 0, 0] (by decide +kernel)
  have e15 : f ![1, 3, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![1, 3, 1, 0, 0, 0, 0] (by decide +kernel)
  have e16 : f ![3, 0, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e17 : f ![3, 0, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 1, 1, 0, 0, 0] (by decide +kernel)
  have e18 : f ![3, 0, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e19 : f ![3, 1, 0, 0, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 1, 0, 0, 0, 1, 0] (by decide +kernel)
  have e20 : f ![3, 1, 0, 0, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 1, 0, 0, 1, 0, 0] (by decide +kernel)
  have e21 : f ![0, 4, 0, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![0, 4, 0, 1, 0, 0, 0] (by decide +kernel)
  have e22 : f ![0, 4, 1, 0, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![0, 4, 1, 0, 0, 0, 0] (by decide +kernel)
  have e23 : f ![2, 1, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e24 : f ![2, 1, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 1, 1, 0, 0, 0] (by decide +kernel)
  have e25 : f ![2, 1, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e26 : f ![2, 2, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e27 : f ![2, 2, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e28 : f ![1, 2, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e29 : f ![1, 2, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![1, 2, 1, 1, 0, 0, 0] (by decide +kernel)
  have e30 : f ![1, 2, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e31 : f ![1, 3, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e32 : f ![1, 3, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e33 : f ![3, 0, 0, 1, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 0, 1, 0, 1, 0] (by decide +kernel)
  have e34 : f ![3, 0, 0, 1, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 0, 1, 1, 0, 0] (by decide +kernel)
  have e35 : f ![3, 0, 1, 0, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 1, 0, 0, 1, 0] (by decide +kernel)
  have e36 : f ![3, 0, 1, 0, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 1, 0, 1, 0, 0] (by decide +kernel)
  have e37 : f ![0, 3, 0, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 10 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e38 : f ![0, 3, 1, 1, 0, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![0, 3, 1, 1, 0, 0, 0] (by decide +kernel)
  have e39 : f ![0, 3, 2, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e40 : f ![0, 4, 0, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e41 : f ![0, 4, 0, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 2, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e2, e3, e11, e10, e27, e26, e6, e9, e22, e21] at he
    linear_combination he
  have e42 : f ![2, 0, 1, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 2 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e43 : f ![2, 0, 2, 1, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e44 : f ![2, 0, 3, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e45 : f ![2, 1, 0, 1, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 0, 1, 0, 1, 0] (by decide +kernel)
  have e46 : f ![2, 1, 0, 1, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 0, 1, 1, 0, 0] (by decide +kernel)
  have e47 : f ![2, 1, 1, 0, 0, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 1, 0, 0, 1, 0] (by decide +kernel)
  have e48 : f ![2, 1, 1, 0, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 1, 0, 1, 0, 0] (by decide +kernel)
  have e49 : f ![1, 2, 0, 1, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e50 : f ![1, 2, 0, 1, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 0, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e4, e7, e17, e16, e34, e33, e10, e14, e29, e28] at he
    linear_combination he
  have e51 : f ![1, 2, 1, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e52 : f ![1, 2, 1, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e53 : f ![3, 0, 0, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e54 : f ![3, 0, 0, 0, 1, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![3, 0, 0, 0, 1, 1, 0] (by decide +kernel)
  have e55 : f ![3, 0, 0, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![2, 0, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e0, e1, e5, e4, e13, e12, e2, e3, e11, e10] at he
    linear_combination he
  have e56 : f ![0, 2, 1, 2, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 10 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e57 : f ![0, 2, 2, 1, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e58 : f ![0, 2, 3, 0, 0, 0, 0] = 0 := by
    have he := reduction_step c target f h 9 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e59 : f ![0, 3, 0, 1, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e60 : f ![0, 3, 0, 1, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e61 : f ![0, 3, 1, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e62 : f ![0, 3, 1, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 1, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e8, e11, e25, e24, e48, e47, e15, e22, e39, e38] at he
    linear_combination he
  have e63 : f ![2, 0, 1, 1, 0, 1, 0] = 1 := by
    simpa [targetB] using h.1 ![2, 0, 1, 1, 0, 1, 0] (by decide +kernel)
  have e64 : f ![2, 0, 1, 1, 1, 0, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 0, 1, 1, 1, 0, 0] (by decide +kernel)
  have e65 : f ![2, 0, 2, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e12, e19, e35, e33, e54, e53, e26, e31, e51, e49] at he
    linear_combination he
  have e66 : f ![2, 0, 2, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 1 ![1, 0, 0, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e13, e20, e36, e34, e55, e54, e27, e32, e52, e50] at he
    linear_combination he
  have e67 : f ![2, 1, 0, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e68 : f ![2, 1, 0, 0, 1, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 1, 0, 0, 1, 1, 0] (by decide +kernel)
  have e69 : f ![2, 1, 0, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![1, 1, 0, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e1, e2, e8, e7, e20, e19, e3, e6, e15, e14] at he
    linear_combination he
  have e70 : f ![2, 1, 0, 1, 0, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e7, e10, e24, e23, e46, e45, e14, e21, e38, e37] at he
    linear_combination he
  have e71 : f ![0, 2, 1, 1, 0, 1, 0] = - c 75 := by
    have he := reduction_step c target f h 7 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e72 : f ![0, 2, 1, 1, 1, 0, 0] = - c 65 := by
    have he := reduction_step c target f h 6 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e73 : f ![0, 2, 2, 0, 0, 1, 0] = 0 := by
    have he := reduction_step c target f h 7 ![0, 0, 2, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e18, e25, e44, e43, e66, e65, e30, e39, e58, e57] at he
    linear_combination he
  have e74 : f ![0, 2, 2, 0, 1, 0, 0] = 0 := by
    have he := reduction_step c target f h 6 ![0, 0, 2, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e18, e25, e44, e43, e66, e65, e30, e39, e58, e57] at he
    linear_combination he
  have e75 : f ![2, 0, 1, 0, 0, 2, 0] = 0 := by
    have he := reduction_step c target f h 4 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e76 : f ![2, 0, 1, 0, 1, 1, 0] = 0 := by
    simpa [targetB] using h.1 ![2, 0, 1, 0, 1, 1, 0] (by decide +kernel)
  have e77 : f ![2, 0, 1, 0, 2, 0, 0] = 0 := by
    have he := reduction_step c target f h 3 ![1, 0, 1, 0, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e5, e8, e18, e17, e36, e35, e11, e15, e30, e29] at he
    linear_combination he
  have e78 : f ![2, 0, 1, 1, 0, 0, 1] = - c 5 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 1, 0, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e17, e24, e43, e42, e64, e63, e29, e38, e57, e56] at he
    linear_combination he
  have e79 : f ![2, 1, 0, 0, 0, 1, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e19, e26, e47, e45, e68, e67, e31, e40, e61, e59] at he
    linear_combination he
  have e80 : f ![2, 1, 0, 0, 1, 0, 1] = 0 := by
    have he := reduction_step c target f h 0 ![0, 1, 0, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e20, e27, e48, e46, e69, e68, e32, e41, e62, e60] at he
    linear_combination he
  have e81 : f ![2, 0, 1, 0, 0, 1, 1] = - c 3 + c 9 * c 75 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 0, 0, 1, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e35, e47, e65, e63, e76, e75, e51, e61, e73, e71] at he
    linear_combination he
  have e82 : f ![2, 0, 1, 0, 1, 0, 1] = c 9 * c 65 := by
    have he := reduction_step c target f h 0 ![0, 0, 1, 0, 1, 0, 0]
    simp [tailEval, shift, standardCubic, leadingCubic, chartIndex, e36, e48, e66, e64, e77, e76, e52, e62, e74, e72] at he
    linear_combination he
  constructor
  · simp [obstructionB, e82, e76, e78, e63, e80, e68, e70, e45]; ring
  intro i
  fin_cases i
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e29
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e14
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e15
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e6
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e10
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e11
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e3
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e54
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e33
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e34
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e35
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e36
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e17
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e19
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e20
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e7
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e8
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e2
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e12
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e13
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e4
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e5
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e1
  · simpa [correctionColumn, variableExponent, shift, standardQuartic] using e0

/-- Cancelling the common leading monomial gives the three scalar equations.
No parameter substitutions are needed. -/
theorem quartic_equations (c : Fin 390 → R) (f : Exponent → R)
    (h : ReductionFunctional c quarticTarget f) :
    2 * c 4 * c 5 = 0 ∧ c 65 = 0 ∧ c 74 = 0 := by
  have same (j k : Fin 39) (u v : Exponent)
      (he : shift u (leadingCubic j) = shift v (leadingCubic k)) :
      tailEval c j u f - tailEval c k v f = 0 := by
    have hj := h.2 j u
    have hk := h.2 k v
    rw [he] at hj
    linear_combination hj - hk
  obtain ⟨ha, hb, hc⟩ := three_quartic_syzygies c f h
  have hz := same 0 5 (variableExponent 6) (variableExponent 0) (by decide +kernel)
  have hu := same 6 11 (variableExponent 4) (variableExponent 1) (by decide +kernel)
  have hv := same 7 12 (variableExponent 5) (variableExponent 1) (by decide +kernel)
  exact ⟨neg_eq_zero.mp (ha.symm.trans hz), hb.symm.trans hu, hc.symm.trans hv⟩

/-- The entire scalar obstruction needs three raw quartic syzygies and two
lift evaluations. Existence of the canonical functionals is explicit. -/
theorem canonical_chart_inconsistent [IsDomain R] [CharZero R]
    (c : Fin 390 → R) (f4 fa fb : Exponent → R)
    (h4 : ReductionFunctional c quarticTarget f4)
    (ha : ReductionFunctional c targetA fa)
    (hb : ReductionFunctional c targetB fb)
    (hla : obstructionA fa = 0) (hlb : obstructionB fb = 0) : False := by
  obtain ⟨hab2, h65, h74⟩ := quartic_equations c f4 h4
  have hab : c 4 * c 5 = 0 := by
    have hz : (2 : R) * (c 4 * c 5) = 0 := by
      linear_combination hab2
    exact (mul_eq_zero.mp hz).resolve_left (by norm_num)
  have hva := (quintic_A_values c fa ha).1
  have hvb := (quintic_B_values c fb hb).1
  rw [h74, mul_zero, add_zero, hla] at hva
  rw [h65, mul_zero, add_zero, hlb] at hvb
  exact one_ne_zero (SexticSevenFullRowPinchCore.w18_unit_certificate
    (c 4) (c 5) hab hva.symm hvb.symm)

end Scalar

end WaringEsymm4.SexticSevenW18DirectReplay
