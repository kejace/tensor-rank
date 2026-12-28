module

public import TensorRankCore.Combinatorics.KneserDisjointness

/-!
# Invertibility of the Kneser disjointness matrix

Re-exports `KSub`, `card_kSub`, `kneserDisjointMatrix`, and
`kneserDisjointMatrix_mulVec_eq_zero` from `TensorRankCore.Combinatorics.KneserDisjointness`.
-/

@[expose] public section

namespace WaringEsymm4

export TensorRankCore (KSub card_kSub kneserDisjointMatrix kneserDisjointMatrix_mulVec_eq_zero)

end WaringEsymm4
