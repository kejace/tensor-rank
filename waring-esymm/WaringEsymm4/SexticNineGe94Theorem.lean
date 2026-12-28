module

public import WaringEsymm4.QuadraticMacaulayTheorem
public import WaringEsymm4.InitialIdealAndLocalSaturationBridge

/-!
# The complex border Waring rank of the nine-variable sextic is at least 94

Padding reduces every putative decomposition of length at most 93 to length
93. The unconditional border-apolar extraction then supplies the saturated
Theorem K data. Its Q-module dimensions force one of the two exceptional
nine-row profiles, both excluded by the sealed local saturation bridge.
-/

namespace WaringEsymm4

open MvPolynomial
open SexticNineUnconditional94 InitialIdealAndLocalSaturationBridge
open QModuleMacaulayBridge FormulaFourProfileCapacity

/-- Padding by zero linear forms preserves a border decomposition in positive degree. -/
private theorem borderDecomp_pad {n d r r' : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hd : 0 < d)
    (hb : HasBorderWaringDecompℂ d r F) (hr : r ≤ r') :
    HasBorderWaringDecompℂ d r' F := by
  induction hr with
  | refl => exact hb
  | @step s _ ih =>
    obtain ⟨a, ha⟩ := ih
    refine ⟨fun m => Fin.lastCases 0 (a m), fun γ => ?_⟩
    simpa [Fin.sum_univ_castSucc, Fin.lastCases_castSucc, Fin.lastCases_last,
      zero_pow hd.ne'] using ha γ

/-- Every complex border Waring decomposition of `σ₆,₉` has at least 94 terms.
All geometric and combinatorial inputs are discharged by the imported results. -/
public
theorem esymm_six_nine_borderRank_ge_94
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 9) ℂ 6)) :
    94 ≤ r := by
  by_contra hn
  -- Zero padding reduces the full lower bound to the rank-93 obstruction.
  have hb93 : HasBorderWaringDecompℂ 6 93 (esymm (Fin 9) ℂ 6) :=
    borderDecomp_pad (by decide) hb (by omega)
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide : 2 ≤ 9) hb93
  have hM := sigma69_rank93_M_lower_bounds_unconditional S
  -- The cubic dimension counts all nine surviving row entries.
  have hsum : (rowProfile (initialQExponents S)).sum = 9 := by
    simpa using (initialQ_rowProfile_sum S).trans
      (extracted_cubic_dimension S le_rfl).1
  -- The sieve applies the capacity estimate also exposed as
  -- `extracted_profileCapacity_bound` to the actual survivor counts.
  have hp := rowProfile_exclusion (initialQExponents S)
    (initialQExponents_upperClosed S) hsum
    (by simpa only [initialQ_survivors_eq_moduleDimension] using hM.2.1)
    (by simpa only [initialQ_survivors_eq_moduleDimension] using hM.2.2)
  -- Each exceptional profile contradicts the local saturation transfer.
  exact extracted_exclusion_of_profile_9_or_81 S le_rfl hp


end WaringEsymm4
