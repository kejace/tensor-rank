module

public import OctonionTensorRank.QuaternionDirectSum15Algebra
public import OctonionTensorRank.QuaternionDirectSum15Data

/-!
# The 144-coordinate equivariant polynomial system

Coordinates follow the supplied certificate: U, P, Q are consecutive blocks
of sixty coordinates; each block is term-major. Equations are PQ (64),
upper-triangular PP (40), and upper-triangular QQ (40), in that order.
-/

@[expose] public section
namespace OctonionTensorRank
open TensorRankCore

/-- Decode the U block. -/
def quatXU (x : Fin 180 → ℝ) (t : Fin 15) (i : Fin 4) : ℝ :=
  x ⟨4 * t.val + i.val, by omega⟩

/-- Decode the P block. -/
def quatXP (x : Fin 180 → ℝ) (t : Fin 15) (i : Fin 4) : ℝ :=
  x ⟨60 + 4 * t.val + i.val, by omega⟩

/-- Decode the Q block. -/
def quatXQ (x : Fin 180 → ℝ) (t : Fin 15) (i : Fin 4) : ℝ :=
  x ⟨120 + 4 * t.val + i.val, by omega⟩

/-- Row-major ordering of the upper triangle. -/
def quatUpperTri : Fin 10 → Fin 4 × Fin 4 :=
  ![(0, 0), (0, 1), (0, 2), (0, 3), (1, 1),
    (1, 2), (1, 3), (2, 2), (2, 3), (3, 3)]

/-- The exact cubic system represented by the numerical certificate. -/
def quatSymF (x : Fin 180 → ℝ) (q : Fin 144) : ℝ :=
  if h : q.val < 64 then
    let i : Fin 4 := ⟨q.val / 16, by omega⟩
    let j : Fin 4 := ⟨q.val / 4 % 4, Nat.mod_lt _ (by decide)⟩
    let k : Fin 4 := ⟨q.val % 4, Nat.mod_lt _ (by decide)⟩
    (∑ t, quatXU x t i * quatXP x t j * quatXQ x t k) -
      quatMulTensor i j k * quatSign k
  else if hh : q.val < 104 then
    let i : Fin 4 := ⟨(q.val - 64) / 10, by omega⟩
    let jk := quatUpperTri ⟨(q.val - 64) % 10, Nat.mod_lt _ (by decide)⟩
    ∑ t, quatXU x t i * quatXP x t jk.1 * quatXP x t jk.2
  else
    let i : Fin 4 := ⟨(q.val - 104) / 10, by omega⟩
    let jk := quatUpperTri ⟨(q.val - 104) % 10, Nat.mod_lt _ (by decide)⟩
    ∑ t, quatXU x t i * quatXQ x t jk.1 * quatXQ x t jk.2

/-- Every root provides the structured equations used by the block proof. -/
theorem quatSymEquations_of_root (x : Fin 180 → ℝ) (hx : quatSymF x = 0) :
    QuatSymEquations (quatXU x) (quatXP x) (quatXQ x) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i j k
    fin_cases i <;> fin_cases j <;> fin_cases k
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (0 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (1 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (2 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (3 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (4 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (5 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (6 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (7 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (8 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (9 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (10 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (11 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (12 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (13 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (14 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (15 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (16 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (17 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (18 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (19 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (20 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (21 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (22 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (23 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (24 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (25 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (26 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (27 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (28 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (29 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (30 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (31 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (32 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (33 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (34 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (35 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (36 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (37 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (38 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (39 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (40 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (41 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (42 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (43 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (44 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (45 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (46 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (47 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (48 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (49 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (50 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (51 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (52 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (53 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (54 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (55 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (56 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (57 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (58 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (59 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (60 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (61 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (62 : Fin 144))
    · exact sub_eq_zero.mp (by simpa [quatSymF] using congrFun hx (63 : Fin 144))
  · intro i j k hjk
    fin_cases i <;> fin_cases j <;> fin_cases k
    · simpa [quatSymF, quatUpperTri] using congrFun hx (64 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (65 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (66 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (67 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (68 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (69 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (70 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (71 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (72 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (73 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (74 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (75 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (76 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (77 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (78 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (79 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (80 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (81 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (82 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (83 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (84 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (85 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (86 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (87 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (88 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (89 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (90 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (91 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (92 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (93 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (94 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (95 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (96 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (97 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (98 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (99 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (100 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (101 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (102 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (103 : Fin 144)
  · intro i j k hjk
    fin_cases i <;> fin_cases j <;> fin_cases k
    · simpa [quatSymF, quatUpperTri] using congrFun hx (104 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (105 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (106 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (107 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (108 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (109 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (110 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (111 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (112 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (113 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (114 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (115 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (116 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (117 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (118 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (119 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (120 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (121 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (122 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (123 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (124 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (125 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (126 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (127 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (128 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (129 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (130 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (131 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (132 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (133 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (134 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (135 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (136 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (137 : Fin 144)
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (138 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (139 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (140 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (141 : Fin 144)
    · simpa [quatSymF, quatUpperTri] using congrFun hx (142 : Fin 144)
    · norm_num at hjk
    · norm_num at hjk
    · norm_num at hjk
    · simpa [quatSymF, quatUpperTri] using congrFun hx (143 : Fin 144)

/-- A root of the 144-equation system is enough for the desired upper bound. -/
theorem quatDirectSumTensor_hasRankLe_of_root
    (x : Fin 180 → ℝ) (hx : quatSymF x = 0) :
    HasRankLe quatDirectSumTensor 15 :=
  quatDirectSumTensor_hasRankLe_of_symEquations _ _ _ (quatSymEquations_of_root x hx)

/-- All five claims follow from a root of the explicit cubic system. -/
theorem real_quaternion_directSum_nonadditive_of_root
    (x : Fin 180 → ℝ) (hx : quatSymF x = 0) :
    HasRankLe quatDirectSumTensor 15 ∧
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 ∧
    HasRankLe quatMulTensorOp 8 ∧ ¬ HasRankLe quatMulTensorOp 7 :=
  real_quaternion_directSum_nonadditive_of_symEquations _ _ _
    (quatSymEquations_of_root x hx)

end OctonionTensorRank
