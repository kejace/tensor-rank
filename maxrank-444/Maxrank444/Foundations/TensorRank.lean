module

public import TensorRankCore.Tensor3.Basic

@[expose] public section

namespace Maxrank444

export TensorRankCore (
  Tensor3
  rankOne
  HasRankLe
  MaxRankLe
  ExactMaxRank
  hasRankLe_zero
  hasRankLe_rankOne
  hasRankLe_mono
  hasRankLe_add
  hasRankLe_mul_left
  hasRankLe_mul_right
  hasRankLe_slice_map
  hasRankLe_transpose
  modeA
  modeB
  hasRankLe_modeA
  hasRankLe_modeB
  hasRankLe_of_diag
  bm1_sanity_zero_rank_le_8)

end Maxrank444
