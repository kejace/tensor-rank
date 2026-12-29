module

public import OctonionTensorRank.OctonionRank25Data
public import OctonionTensorRank.OctonionRank25Alpha0
public import OctonionTensorRank.OctonionRank25Alpha1
public import OctonionTensorRank.OctonionRank25Alpha2
public import OctonionTensorRank.OctonionRank25Alpha3
public import OctonionTensorRank.OctonionRank25Alpha4
public import OctonionTensorRank.OctonionRank25Alpha5
public import OctonionTensorRank.OctonionRank25Alpha6
public import OctonionTensorRank.OctonionRank25Alpha7
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.Rank25Cert

set_option maxHeartbeats 0

theorem alpha_bounds (q : Fin 128) : alphaRow q ≤ alphaBound := by
  fin_cases q
  · exact alpha_row_0
  · exact alpha_row_1
  · exact alpha_row_2
  · exact alpha_row_3
  · exact alpha_row_4
  · exact alpha_row_5
  · exact alpha_row_6
  · exact alpha_row_7
  · exact alpha_row_8
  · exact alpha_row_9
  · exact alpha_row_10
  · exact alpha_row_11
  · exact alpha_row_12
  · exact alpha_row_13
  · exact alpha_row_14
  · exact alpha_row_15
  · exact alpha_row_16
  · exact alpha_row_17
  · exact alpha_row_18
  · exact alpha_row_19
  · exact alpha_row_20
  · exact alpha_row_21
  · exact alpha_row_22
  · exact alpha_row_23
  · exact alpha_row_24
  · exact alpha_row_25
  · exact alpha_row_26
  · exact alpha_row_27
  · exact alpha_row_28
  · exact alpha_row_29
  · exact alpha_row_30
  · exact alpha_row_31
  · exact alpha_row_32
  · exact alpha_row_33
  · exact alpha_row_34
  · exact alpha_row_35
  · exact alpha_row_36
  · exact alpha_row_37
  · exact alpha_row_38
  · exact alpha_row_39
  · exact alpha_row_40
  · exact alpha_row_41
  · exact alpha_row_42
  · exact alpha_row_43
  · exact alpha_row_44
  · exact alpha_row_45
  · exact alpha_row_46
  · exact alpha_row_47
  · exact alpha_row_48
  · exact alpha_row_49
  · exact alpha_row_50
  · exact alpha_row_51
  · exact alpha_row_52
  · exact alpha_row_53
  · exact alpha_row_54
  · exact alpha_row_55
  · exact alpha_row_56
  · exact alpha_row_57
  · exact alpha_row_58
  · exact alpha_row_59
  · exact alpha_row_60
  · exact alpha_row_61
  · exact alpha_row_62
  · exact alpha_row_63
  · exact alpha_row_64
  · exact alpha_row_65
  · exact alpha_row_66
  · exact alpha_row_67
  · exact alpha_row_68
  · exact alpha_row_69
  · exact alpha_row_70
  · exact alpha_row_71
  · exact alpha_row_72
  · exact alpha_row_73
  · exact alpha_row_74
  · exact alpha_row_75
  · exact alpha_row_76
  · exact alpha_row_77
  · exact alpha_row_78
  · exact alpha_row_79
  · exact alpha_row_80
  · exact alpha_row_81
  · exact alpha_row_82
  · exact alpha_row_83
  · exact alpha_row_84
  · exact alpha_row_85
  · exact alpha_row_86
  · exact alpha_row_87
  · exact alpha_row_88
  · exact alpha_row_89
  · exact alpha_row_90
  · exact alpha_row_91
  · exact alpha_row_92
  · exact alpha_row_93
  · exact alpha_row_94
  · exact alpha_row_95
  · exact alpha_row_96
  · exact alpha_row_97
  · exact alpha_row_98
  · exact alpha_row_99
  · exact alpha_row_100
  · exact alpha_row_101
  · exact alpha_row_102
  · exact alpha_row_103
  · exact alpha_row_104
  · exact alpha_row_105
  · exact alpha_row_106
  · exact alpha_row_107
  · exact alpha_row_108
  · exact alpha_row_109
  · exact alpha_row_110
  · exact alpha_row_111
  · exact alpha_row_112
  · exact alpha_row_113
  · exact alpha_row_114
  · exact alpha_row_115
  · exact alpha_row_116
  · exact alpha_row_117
  · exact alpha_row_118
  · exact alpha_row_119
  · exact alpha_row_120
  · exact alpha_row_121
  · exact alpha_row_122
  · exact alpha_row_123
  · exact alpha_row_124
  · exact alpha_row_125
  · exact alpha_row_126
  · exact alpha_row_127

theorem sparse_correct (q : Fin 128) : sparse q = sparseSpec q := by
  fin_cases q
  · exact sparse_correct_0 ⟨0, by decide⟩
  · exact sparse_correct_0 ⟨1, by decide⟩
  · exact sparse_correct_0 ⟨2, by decide⟩
  · exact sparse_correct_0 ⟨3, by decide⟩
  · exact sparse_correct_0 ⟨4, by decide⟩
  · exact sparse_correct_0 ⟨5, by decide⟩
  · exact sparse_correct_0 ⟨6, by decide⟩
  · exact sparse_correct_0 ⟨7, by decide⟩
  · exact sparse_correct_1 ⟨0, by decide⟩
  · exact sparse_correct_1 ⟨1, by decide⟩
  · exact sparse_correct_1 ⟨2, by decide⟩
  · exact sparse_correct_1 ⟨3, by decide⟩
  · exact sparse_correct_1 ⟨4, by decide⟩
  · exact sparse_correct_1 ⟨5, by decide⟩
  · exact sparse_correct_1 ⟨6, by decide⟩
  · exact sparse_correct_1 ⟨7, by decide⟩
  · exact sparse_correct_2 ⟨0, by decide⟩
  · exact sparse_correct_2 ⟨1, by decide⟩
  · exact sparse_correct_2 ⟨2, by decide⟩
  · exact sparse_correct_2 ⟨3, by decide⟩
  · exact sparse_correct_2 ⟨4, by decide⟩
  · exact sparse_correct_2 ⟨5, by decide⟩
  · exact sparse_correct_2 ⟨6, by decide⟩
  · exact sparse_correct_2 ⟨7, by decide⟩
  · exact sparse_correct_3 ⟨0, by decide⟩
  · exact sparse_correct_3 ⟨1, by decide⟩
  · exact sparse_correct_3 ⟨2, by decide⟩
  · exact sparse_correct_3 ⟨3, by decide⟩
  · exact sparse_correct_3 ⟨4, by decide⟩
  · exact sparse_correct_3 ⟨5, by decide⟩
  · exact sparse_correct_3 ⟨6, by decide⟩
  · exact sparse_correct_3 ⟨7, by decide⟩
  · exact sparse_correct_4 ⟨0, by decide⟩
  · exact sparse_correct_4 ⟨1, by decide⟩
  · exact sparse_correct_4 ⟨2, by decide⟩
  · exact sparse_correct_4 ⟨3, by decide⟩
  · exact sparse_correct_4 ⟨4, by decide⟩
  · exact sparse_correct_4 ⟨5, by decide⟩
  · exact sparse_correct_4 ⟨6, by decide⟩
  · exact sparse_correct_4 ⟨7, by decide⟩
  · exact sparse_correct_5 ⟨0, by decide⟩
  · exact sparse_correct_5 ⟨1, by decide⟩
  · exact sparse_correct_5 ⟨2, by decide⟩
  · exact sparse_correct_5 ⟨3, by decide⟩
  · exact sparse_correct_5 ⟨4, by decide⟩
  · exact sparse_correct_5 ⟨5, by decide⟩
  · exact sparse_correct_5 ⟨6, by decide⟩
  · exact sparse_correct_5 ⟨7, by decide⟩
  · exact sparse_correct_6 ⟨0, by decide⟩
  · exact sparse_correct_6 ⟨1, by decide⟩
  · exact sparse_correct_6 ⟨2, by decide⟩
  · exact sparse_correct_6 ⟨3, by decide⟩
  · exact sparse_correct_6 ⟨4, by decide⟩
  · exact sparse_correct_6 ⟨5, by decide⟩
  · exact sparse_correct_6 ⟨6, by decide⟩
  · exact sparse_correct_6 ⟨7, by decide⟩
  · exact sparse_correct_7 ⟨0, by decide⟩
  · exact sparse_correct_7 ⟨1, by decide⟩
  · exact sparse_correct_7 ⟨2, by decide⟩
  · exact sparse_correct_7 ⟨3, by decide⟩
  · exact sparse_correct_7 ⟨4, by decide⟩
  · exact sparse_correct_7 ⟨5, by decide⟩
  · exact sparse_correct_7 ⟨6, by decide⟩
  · exact sparse_correct_7 ⟨7, by decide⟩
  · exact sparse_correct_8 ⟨0, by decide⟩
  · exact sparse_correct_8 ⟨1, by decide⟩
  · exact sparse_correct_8 ⟨2, by decide⟩
  · exact sparse_correct_8 ⟨3, by decide⟩
  · exact sparse_correct_8 ⟨4, by decide⟩
  · exact sparse_correct_8 ⟨5, by decide⟩
  · exact sparse_correct_8 ⟨6, by decide⟩
  · exact sparse_correct_8 ⟨7, by decide⟩
  · exact sparse_correct_9 ⟨0, by decide⟩
  · exact sparse_correct_9 ⟨1, by decide⟩
  · exact sparse_correct_9 ⟨2, by decide⟩
  · exact sparse_correct_9 ⟨3, by decide⟩
  · exact sparse_correct_9 ⟨4, by decide⟩
  · exact sparse_correct_9 ⟨5, by decide⟩
  · exact sparse_correct_9 ⟨6, by decide⟩
  · exact sparse_correct_9 ⟨7, by decide⟩
  · exact sparse_correct_10 ⟨0, by decide⟩
  · exact sparse_correct_10 ⟨1, by decide⟩
  · exact sparse_correct_10 ⟨2, by decide⟩
  · exact sparse_correct_10 ⟨3, by decide⟩
  · exact sparse_correct_10 ⟨4, by decide⟩
  · exact sparse_correct_10 ⟨5, by decide⟩
  · exact sparse_correct_10 ⟨6, by decide⟩
  · exact sparse_correct_10 ⟨7, by decide⟩
  · exact sparse_correct_11 ⟨0, by decide⟩
  · exact sparse_correct_11 ⟨1, by decide⟩
  · exact sparse_correct_11 ⟨2, by decide⟩
  · exact sparse_correct_11 ⟨3, by decide⟩
  · exact sparse_correct_11 ⟨4, by decide⟩
  · exact sparse_correct_11 ⟨5, by decide⟩
  · exact sparse_correct_11 ⟨6, by decide⟩
  · exact sparse_correct_11 ⟨7, by decide⟩
  · exact sparse_correct_12 ⟨0, by decide⟩
  · exact sparse_correct_12 ⟨1, by decide⟩
  · exact sparse_correct_12 ⟨2, by decide⟩
  · exact sparse_correct_12 ⟨3, by decide⟩
  · exact sparse_correct_12 ⟨4, by decide⟩
  · exact sparse_correct_12 ⟨5, by decide⟩
  · exact sparse_correct_12 ⟨6, by decide⟩
  · exact sparse_correct_12 ⟨7, by decide⟩
  · exact sparse_correct_13 ⟨0, by decide⟩
  · exact sparse_correct_13 ⟨1, by decide⟩
  · exact sparse_correct_13 ⟨2, by decide⟩
  · exact sparse_correct_13 ⟨3, by decide⟩
  · exact sparse_correct_13 ⟨4, by decide⟩
  · exact sparse_correct_13 ⟨5, by decide⟩
  · exact sparse_correct_13 ⟨6, by decide⟩
  · exact sparse_correct_13 ⟨7, by decide⟩
  · exact sparse_correct_14 ⟨0, by decide⟩
  · exact sparse_correct_14 ⟨1, by decide⟩
  · exact sparse_correct_14 ⟨2, by decide⟩
  · exact sparse_correct_14 ⟨3, by decide⟩
  · exact sparse_correct_14 ⟨4, by decide⟩
  · exact sparse_correct_14 ⟨5, by decide⟩
  · exact sparse_correct_14 ⟨6, by decide⟩
  · exact sparse_correct_14 ⟨7, by decide⟩
  · exact sparse_correct_15 ⟨0, by decide⟩
  · exact sparse_correct_15 ⟨1, by decide⟩
  · exact sparse_correct_15 ⟨2, by decide⟩
  · exact sparse_correct_15 ⟨3, by decide⟩
  · exact sparse_correct_15 ⟨4, by decide⟩
  · exact sparse_correct_15 ⟨5, by decide⟩
  · exact sparse_correct_15 ⟨6, by decide⟩
  · exact sparse_correct_15 ⟨7, by decide⟩

theorem residual_bounds (q : Fin 128) : (residual q).natAbs ≤ epsBound := by
  fin_cases q
  · exact residual_bound_0 ⟨0, by decide⟩
  · exact residual_bound_0 ⟨1, by decide⟩
  · exact residual_bound_0 ⟨2, by decide⟩
  · exact residual_bound_0 ⟨3, by decide⟩
  · exact residual_bound_0 ⟨4, by decide⟩
  · exact residual_bound_0 ⟨5, by decide⟩
  · exact residual_bound_0 ⟨6, by decide⟩
  · exact residual_bound_0 ⟨7, by decide⟩
  · exact residual_bound_1 ⟨0, by decide⟩
  · exact residual_bound_1 ⟨1, by decide⟩
  · exact residual_bound_1 ⟨2, by decide⟩
  · exact residual_bound_1 ⟨3, by decide⟩
  · exact residual_bound_1 ⟨4, by decide⟩
  · exact residual_bound_1 ⟨5, by decide⟩
  · exact residual_bound_1 ⟨6, by decide⟩
  · exact residual_bound_1 ⟨7, by decide⟩
  · exact residual_bound_2 ⟨0, by decide⟩
  · exact residual_bound_2 ⟨1, by decide⟩
  · exact residual_bound_2 ⟨2, by decide⟩
  · exact residual_bound_2 ⟨3, by decide⟩
  · exact residual_bound_2 ⟨4, by decide⟩
  · exact residual_bound_2 ⟨5, by decide⟩
  · exact residual_bound_2 ⟨6, by decide⟩
  · exact residual_bound_2 ⟨7, by decide⟩
  · exact residual_bound_3 ⟨0, by decide⟩
  · exact residual_bound_3 ⟨1, by decide⟩
  · exact residual_bound_3 ⟨2, by decide⟩
  · exact residual_bound_3 ⟨3, by decide⟩
  · exact residual_bound_3 ⟨4, by decide⟩
  · exact residual_bound_3 ⟨5, by decide⟩
  · exact residual_bound_3 ⟨6, by decide⟩
  · exact residual_bound_3 ⟨7, by decide⟩
  · exact residual_bound_4 ⟨0, by decide⟩
  · exact residual_bound_4 ⟨1, by decide⟩
  · exact residual_bound_4 ⟨2, by decide⟩
  · exact residual_bound_4 ⟨3, by decide⟩
  · exact residual_bound_4 ⟨4, by decide⟩
  · exact residual_bound_4 ⟨5, by decide⟩
  · exact residual_bound_4 ⟨6, by decide⟩
  · exact residual_bound_4 ⟨7, by decide⟩
  · exact residual_bound_5 ⟨0, by decide⟩
  · exact residual_bound_5 ⟨1, by decide⟩
  · exact residual_bound_5 ⟨2, by decide⟩
  · exact residual_bound_5 ⟨3, by decide⟩
  · exact residual_bound_5 ⟨4, by decide⟩
  · exact residual_bound_5 ⟨5, by decide⟩
  · exact residual_bound_5 ⟨6, by decide⟩
  · exact residual_bound_5 ⟨7, by decide⟩
  · exact residual_bound_6 ⟨0, by decide⟩
  · exact residual_bound_6 ⟨1, by decide⟩
  · exact residual_bound_6 ⟨2, by decide⟩
  · exact residual_bound_6 ⟨3, by decide⟩
  · exact residual_bound_6 ⟨4, by decide⟩
  · exact residual_bound_6 ⟨5, by decide⟩
  · exact residual_bound_6 ⟨6, by decide⟩
  · exact residual_bound_6 ⟨7, by decide⟩
  · exact residual_bound_7 ⟨0, by decide⟩
  · exact residual_bound_7 ⟨1, by decide⟩
  · exact residual_bound_7 ⟨2, by decide⟩
  · exact residual_bound_7 ⟨3, by decide⟩
  · exact residual_bound_7 ⟨4, by decide⟩
  · exact residual_bound_7 ⟨5, by decide⟩
  · exact residual_bound_7 ⟨6, by decide⟩
  · exact residual_bound_7 ⟨7, by decide⟩
  · exact residual_bound_8 ⟨0, by decide⟩
  · exact residual_bound_8 ⟨1, by decide⟩
  · exact residual_bound_8 ⟨2, by decide⟩
  · exact residual_bound_8 ⟨3, by decide⟩
  · exact residual_bound_8 ⟨4, by decide⟩
  · exact residual_bound_8 ⟨5, by decide⟩
  · exact residual_bound_8 ⟨6, by decide⟩
  · exact residual_bound_8 ⟨7, by decide⟩
  · exact residual_bound_9 ⟨0, by decide⟩
  · exact residual_bound_9 ⟨1, by decide⟩
  · exact residual_bound_9 ⟨2, by decide⟩
  · exact residual_bound_9 ⟨3, by decide⟩
  · exact residual_bound_9 ⟨4, by decide⟩
  · exact residual_bound_9 ⟨5, by decide⟩
  · exact residual_bound_9 ⟨6, by decide⟩
  · exact residual_bound_9 ⟨7, by decide⟩
  · exact residual_bound_10 ⟨0, by decide⟩
  · exact residual_bound_10 ⟨1, by decide⟩
  · exact residual_bound_10 ⟨2, by decide⟩
  · exact residual_bound_10 ⟨3, by decide⟩
  · exact residual_bound_10 ⟨4, by decide⟩
  · exact residual_bound_10 ⟨5, by decide⟩
  · exact residual_bound_10 ⟨6, by decide⟩
  · exact residual_bound_10 ⟨7, by decide⟩
  · exact residual_bound_11 ⟨0, by decide⟩
  · exact residual_bound_11 ⟨1, by decide⟩
  · exact residual_bound_11 ⟨2, by decide⟩
  · exact residual_bound_11 ⟨3, by decide⟩
  · exact residual_bound_11 ⟨4, by decide⟩
  · exact residual_bound_11 ⟨5, by decide⟩
  · exact residual_bound_11 ⟨6, by decide⟩
  · exact residual_bound_11 ⟨7, by decide⟩
  · exact residual_bound_12 ⟨0, by decide⟩
  · exact residual_bound_12 ⟨1, by decide⟩
  · exact residual_bound_12 ⟨2, by decide⟩
  · exact residual_bound_12 ⟨3, by decide⟩
  · exact residual_bound_12 ⟨4, by decide⟩
  · exact residual_bound_12 ⟨5, by decide⟩
  · exact residual_bound_12 ⟨6, by decide⟩
  · exact residual_bound_12 ⟨7, by decide⟩
  · exact residual_bound_13 ⟨0, by decide⟩
  · exact residual_bound_13 ⟨1, by decide⟩
  · exact residual_bound_13 ⟨2, by decide⟩
  · exact residual_bound_13 ⟨3, by decide⟩
  · exact residual_bound_13 ⟨4, by decide⟩
  · exact residual_bound_13 ⟨5, by decide⟩
  · exact residual_bound_13 ⟨6, by decide⟩
  · exact residual_bound_13 ⟨7, by decide⟩
  · exact residual_bound_14 ⟨0, by decide⟩
  · exact residual_bound_14 ⟨1, by decide⟩
  · exact residual_bound_14 ⟨2, by decide⟩
  · exact residual_bound_14 ⟨3, by decide⟩
  · exact residual_bound_14 ⟨4, by decide⟩
  · exact residual_bound_14 ⟨5, by decide⟩
  · exact residual_bound_14 ⟨6, by decide⟩
  · exact residual_bound_14 ⟨7, by decide⟩
  · exact residual_bound_15 ⟨0, by decide⟩
  · exact residual_bound_15 ⟨1, by decide⟩
  · exact residual_bound_15 ⟨2, by decide⟩
  · exact residual_bound_15 ⟨3, by decide⟩
  · exact residual_bound_15 ⟨4, by decide⟩
  · exact residual_bound_15 ⟨5, by decide⟩
  · exact residual_bound_15 ⟨6, by decide⟩
  · exact residual_bound_15 ⟨7, by decide⟩

theorem r_bounds (q : Fin 150) : rRow q ≤ rBound := by
  fin_cases q
  · exact r_bound_0 ⟨0, by decide⟩
  · exact r_bound_0 ⟨1, by decide⟩
  · exact r_bound_0 ⟨2, by decide⟩
  · exact r_bound_0 ⟨3, by decide⟩
  · exact r_bound_0 ⟨4, by decide⟩
  · exact r_bound_0 ⟨5, by decide⟩
  · exact r_bound_0 ⟨6, by decide⟩
  · exact r_bound_0 ⟨7, by decide⟩
  · exact r_bound_1 ⟨0, by decide⟩
  · exact r_bound_1 ⟨1, by decide⟩
  · exact r_bound_1 ⟨2, by decide⟩
  · exact r_bound_1 ⟨3, by decide⟩
  · exact r_bound_1 ⟨4, by decide⟩
  · exact r_bound_1 ⟨5, by decide⟩
  · exact r_bound_1 ⟨6, by decide⟩
  · exact r_bound_1 ⟨7, by decide⟩
  · exact r_bound_2 ⟨0, by decide⟩
  · exact r_bound_2 ⟨1, by decide⟩
  · exact r_bound_2 ⟨2, by decide⟩
  · exact r_bound_2 ⟨3, by decide⟩
  · exact r_bound_2 ⟨4, by decide⟩
  · exact r_bound_2 ⟨5, by decide⟩
  · exact r_bound_2 ⟨6, by decide⟩
  · exact r_bound_2 ⟨7, by decide⟩
  · exact r_bound_3 ⟨0, by decide⟩
  · exact r_bound_3 ⟨1, by decide⟩
  · exact r_bound_3 ⟨2, by decide⟩
  · exact r_bound_3 ⟨3, by decide⟩
  · exact r_bound_3 ⟨4, by decide⟩
  · exact r_bound_3 ⟨5, by decide⟩
  · exact r_bound_3 ⟨6, by decide⟩
  · exact r_bound_3 ⟨7, by decide⟩
  · exact r_bound_4 ⟨0, by decide⟩
  · exact r_bound_4 ⟨1, by decide⟩
  · exact r_bound_4 ⟨2, by decide⟩
  · exact r_bound_4 ⟨3, by decide⟩
  · exact r_bound_4 ⟨4, by decide⟩
  · exact r_bound_4 ⟨5, by decide⟩
  · exact r_bound_4 ⟨6, by decide⟩
  · exact r_bound_4 ⟨7, by decide⟩
  · exact r_bound_5 ⟨0, by decide⟩
  · exact r_bound_5 ⟨1, by decide⟩
  · exact r_bound_5 ⟨2, by decide⟩
  · exact r_bound_5 ⟨3, by decide⟩
  · exact r_bound_5 ⟨4, by decide⟩
  · exact r_bound_5 ⟨5, by decide⟩
  · exact r_bound_5 ⟨6, by decide⟩
  · exact r_bound_5 ⟨7, by decide⟩
  · exact r_bound_6 ⟨0, by decide⟩
  · exact r_bound_6 ⟨1, by decide⟩
  · exact r_bound_6 ⟨2, by decide⟩
  · exact r_bound_6 ⟨3, by decide⟩
  · exact r_bound_6 ⟨4, by decide⟩
  · exact r_bound_6 ⟨5, by decide⟩
  · exact r_bound_6 ⟨6, by decide⟩
  · exact r_bound_6 ⟨7, by decide⟩
  · exact r_bound_7 ⟨0, by decide⟩
  · exact r_bound_7 ⟨1, by decide⟩
  · exact r_bound_7 ⟨2, by decide⟩
  · exact r_bound_7 ⟨3, by decide⟩
  · exact r_bound_7 ⟨4, by decide⟩
  · exact r_bound_7 ⟨5, by decide⟩
  · exact r_bound_7 ⟨6, by decide⟩
  · exact r_bound_7 ⟨7, by decide⟩
  · exact r_bound_8 ⟨0, by decide⟩
  · exact r_bound_8 ⟨1, by decide⟩
  · exact r_bound_8 ⟨2, by decide⟩
  · exact r_bound_8 ⟨3, by decide⟩
  · exact r_bound_8 ⟨4, by decide⟩
  · exact r_bound_8 ⟨5, by decide⟩
  · exact r_bound_8 ⟨6, by decide⟩
  · exact r_bound_8 ⟨7, by decide⟩
  · exact r_bound_9 ⟨0, by decide⟩
  · exact r_bound_9 ⟨1, by decide⟩
  · exact r_bound_9 ⟨2, by decide⟩
  · exact r_bound_9 ⟨3, by decide⟩
  · exact r_bound_9 ⟨4, by decide⟩
  · exact r_bound_9 ⟨5, by decide⟩
  · exact r_bound_9 ⟨6, by decide⟩
  · exact r_bound_9 ⟨7, by decide⟩
  · exact r_bound_10 ⟨0, by decide⟩
  · exact r_bound_10 ⟨1, by decide⟩
  · exact r_bound_10 ⟨2, by decide⟩
  · exact r_bound_10 ⟨3, by decide⟩
  · exact r_bound_10 ⟨4, by decide⟩
  · exact r_bound_10 ⟨5, by decide⟩
  · exact r_bound_10 ⟨6, by decide⟩
  · exact r_bound_10 ⟨7, by decide⟩
  · exact r_bound_11 ⟨0, by decide⟩
  · exact r_bound_11 ⟨1, by decide⟩
  · exact r_bound_11 ⟨2, by decide⟩
  · exact r_bound_11 ⟨3, by decide⟩
  · exact r_bound_11 ⟨4, by decide⟩
  · exact r_bound_11 ⟨5, by decide⟩
  · exact r_bound_11 ⟨6, by decide⟩
  · exact r_bound_11 ⟨7, by decide⟩
  · exact r_bound_12 ⟨0, by decide⟩
  · exact r_bound_12 ⟨1, by decide⟩
  · exact r_bound_12 ⟨2, by decide⟩
  · exact r_bound_12 ⟨3, by decide⟩
  · exact r_bound_12 ⟨4, by decide⟩
  · exact r_bound_12 ⟨5, by decide⟩
  · exact r_bound_12 ⟨6, by decide⟩
  · exact r_bound_12 ⟨7, by decide⟩
  · exact r_bound_13 ⟨0, by decide⟩
  · exact r_bound_13 ⟨1, by decide⟩
  · exact r_bound_13 ⟨2, by decide⟩
  · exact r_bound_13 ⟨3, by decide⟩
  · exact r_bound_13 ⟨4, by decide⟩
  · exact r_bound_13 ⟨5, by decide⟩
  · exact r_bound_13 ⟨6, by decide⟩
  · exact r_bound_13 ⟨7, by decide⟩
  · exact r_bound_14 ⟨0, by decide⟩
  · exact r_bound_14 ⟨1, by decide⟩
  · exact r_bound_14 ⟨2, by decide⟩
  · exact r_bound_14 ⟨3, by decide⟩
  · exact r_bound_14 ⟨4, by decide⟩
  · exact r_bound_14 ⟨5, by decide⟩
  · exact r_bound_14 ⟨6, by decide⟩
  · exact r_bound_14 ⟨7, by decide⟩
  · exact r_bound_15 ⟨0, by decide⟩
  · exact r_bound_15 ⟨1, by decide⟩
  · exact r_bound_15 ⟨2, by decide⟩
  · exact r_bound_15 ⟨3, by decide⟩
  · exact r_bound_15 ⟨4, by decide⟩
  · exact r_bound_15 ⟨5, by decide⟩
  · exact r_bound_15 ⟨6, by decide⟩
  · exact r_bound_15 ⟨7, by decide⟩
  · exact r_bound_16 ⟨0, by decide⟩
  · exact r_bound_16 ⟨1, by decide⟩
  · exact r_bound_16 ⟨2, by decide⟩
  · exact r_bound_16 ⟨3, by decide⟩
  · exact r_bound_16 ⟨4, by decide⟩
  · exact r_bound_16 ⟨5, by decide⟩
  · exact r_bound_16 ⟨6, by decide⟩
  · exact r_bound_16 ⟨7, by decide⟩
  · exact r_bound_17 ⟨0, by decide⟩
  · exact r_bound_17 ⟨1, by decide⟩
  · exact r_bound_17 ⟨2, by decide⟩
  · exact r_bound_17 ⟨3, by decide⟩
  · exact r_bound_17 ⟨4, by decide⟩
  · exact r_bound_17 ⟨5, by decide⟩
  · exact r_bound_17 ⟨6, by decide⟩
  · exact r_bound_17 ⟨7, by decide⟩
  · exact r_bound_18 ⟨0, by decide⟩
  · exact r_bound_18 ⟨1, by decide⟩
  · exact r_bound_18 ⟨2, by decide⟩
  · exact r_bound_18 ⟨3, by decide⟩
  · exact r_bound_18 ⟨4, by decide⟩
  · exact r_bound_18 ⟨5, by decide⟩

end OctonionTensorRank.Rank25Cert
