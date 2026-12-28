module

public import WaringEsymm4.SexticSevenGe46Theorem
import WaringEsymm4.SexticSevenApolarContractionBridge
import WaringEsymm4.SexticSevenW44SyzygyClosure

/-!
# The complex border Waring rank of the seven-variable sextic is at least 46

Combines the unconditional rank-45 pinch and full-row forcing
(`SexticSevenApolarContractionBridge`) with the W44 cell-switching
full-row exclusion (`SexticSevenW44SyzygyClosure`) and exact border-apolar
extraction (`SexticSevenGe46Theorem`).
-/

namespace WaringEsymm4

open MvPolynomial
open SexticSevenGe46Theorem
open SexticSevenApolarContractionBridge
open SexticSevenW44SyzygyClosure

/-- No saturated length-45 Theorem K extraction exists for `σ₆,₇`. -/
public theorem no_saturated_rank45_sigma67 (S : SaturatedTheoremKData 7 45) : False :=
  fullRow_excluded_of_three_triple_pinch S
    (extracted_rank45_pinch_unconditional S)
    (extracted_fullRow_unconditional S)

/-- `σ₆,₇` admits no complex border Waring decomposition of rank 45. -/
public theorem not_hasBorderWaringDecomp_six_seven_45 :
    ¬ HasBorderWaringDecompℂ 6 45 (esymm (Fin 7) ℂ 6) :=
  not_rank45_of_extracted_exclusion no_saturated_rank45_sigma67

/-- Every complex border Waring decomposition of `σ₆,₇` has at least 46 terms. -/
public theorem esymm_six_seven_borderRank_ge_46
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 7) ℂ 6)) :
    46 ≤ r :=
  borderRank_ge_46_of_not_rank45 not_hasBorderWaringDecomp_six_seven_45 hb

end WaringEsymm4
