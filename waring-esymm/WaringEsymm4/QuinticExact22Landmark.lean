module

public import WaringEsymm4.QuinticGraphP6Count
public import WaringEsymm4.QuinticColonHilbert
public import WaringEsymm4.UpperBounds22And49

namespace WaringEsymm4
open MvPolynomial QuinticEndpoint

/-- The complex border Waring rank of the elementary quintic in six variables is at least 22. -/
public theorem esymm_five_six_borderRank_ge_22 :
    ∀ r < 22, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5) := by
  exact fun r hr hb =>
    (exists_initial_graph_data_twelve hr hb).elim fun E hE =>
      (other_rows_removed_of_P6 E.toExactExtractedData (by decide)
        (hE.2.trans (graphSextics_card_le_P6 _))).elim fun a ha =>
          false_of_other_rows_removed E a ha

/-- The complex border Waring rank of the elementary quintic in six variables is exactly 22. -/
public theorem esymm_five_six_borderRank_exact_22 :
    HasBorderWaringDecompℂ 5 22 (esymm (Fin 6) ℂ 5) ∧
      ∀ r < 22, ¬ HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5) := by
  exact ⟨hasBorderWaringDecompℂ_esymm_five_six_22,
    esymm_five_six_borderRank_ge_22⟩


end WaringEsymm4
