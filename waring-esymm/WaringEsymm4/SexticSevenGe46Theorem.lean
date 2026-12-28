module

public import WaringEsymm4.SexticNineUnconditional94
public import WaringEsymm4.SexticSevenProfile64Kill
import WaringEsymm4.SexticSevenFiveCellsKill
import WaringEsymm4.QuinticExact22Final

/-!
# Seven-variable sextic: exact extraction and the cactus clash

This module proves exact Hilbert bookkeeping and the `49 > 45` saturation
contradiction. The final rank reduction is conditional on exclusion of the
extracted length-45 ideal. The unconditional rank-46 theorem is not asserted:
the elimination and restricted-cell certificate bridges remain to be proved.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenGe46Theorem
open MvPolynomial BorderApolarity QModule SexticEightAndNineBridge
open SexticNineUnconditional94

/-- The exact Hilbert plateau begins by degree three. -/
theorem extracted_hilbert_eq_rank {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (hr : r ≤ 45) {d : ℕ} (hd : 3 ≤ d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ S.fullI d) = r := by
  rw [S.hilbert, min_eq_left]
  have hc : 45 ≤ Fintype.card (OrderedExp 7 3) := by
    have h := cubic_card_lower 7
    norm_num [Nat.choose] at h
    omega
  exact hr.trans (hc.trans (orderedExp_card_mono (by decide) hd))

/-- Dimension of `Q/(I ∩ Q)` in degree `d`. -/
noncomputable def moduleDimension {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) : ℕ :=
  Module.finrank ℂ (Q (K := ℂ) 7 d ⧸ (S.fullI d).comap (Q (K := ℂ) 7 d).subtype)

/-- Dimension of `S/(I+Q)` in degree `d`. -/
noncomputable def squarefreeDimension {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) : ℕ :=
  Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ (S.fullI d ⊔ Q (K := ℂ) 7 d))

/-- Dimension of the squarefree image `(I+Q)/Q`. -/
noncomputable def idealDimension {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) : ℕ := Nat.choose 7 d - squarefreeDimension S d

theorem squarefreeDimension_le_choose {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) : squarefreeDimension S d ≤ Nat.choose 7 d := by
  have h := Submodule.finrank_mono
    (show Q (K := ℂ) 7 d ≤ S.fullI d ⊔ Q (K := ℂ) 7 d from le_sup_right)
  have hQ := (Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  have hS := (S.fullI d ⊔ Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ
  unfold squarefreeDimension
  omega

theorem extracted_dimension_split {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) : squarefreeDimension S d + moduleDimension S d =
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 d ⧸ S.fullI d) := by
  exact sqfreeQuotientDim_add_qQuotientDim (N := d) le_rfl (fun m => S.fullI m.val)

/-- Exact bookkeeping; in particular `M₄=10+b₄`, `M₅=24+b₅`,
and `M₆=38+b₆` at rank 45. -/
theorem extracted_balance {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (hr : r ≤ 45) {d : ℕ} (hd : 3 ≤ d) :
    r + idealDimension S d = Nat.choose 7 d + moduleDimension S d := by
  have h := extracted_dimension_split S d
  rw [extracted_hilbert_eq_rank S hr hd] at h
  have hb : idealDimension S d + squarefreeDimension S d = Nat.choose 7 d :=
    Nat.sub_add_cancel (squarefreeDimension_le_choose S d)
  omega

/-- The middle catalecticant forces the entire cubic ideal piece into Q. -/
theorem extracted_cubic_le_Q {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    S.fullI 3 ≤ Q (K := ℂ) 7 3 := by
  rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (by decide) (by decide)]
  intro p hp
  exact (mem_apolarIdeal_iff _ p).mpr (S.apolar 3 (by decide) p hp)

theorem extracted_idealDimension_three {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    idealDimension S 3 = 0 := by
  have he : squarefreeDimension S 3 = Nat.choose 7 3 := by
    unfold squarefreeDimension
    rw [sup_eq_right.mpr (extracted_cubic_le_Q S), finrank_quotient_Q_eq_choose]
  simp [idealDimension, he]

/-- The squarefree image is bounded by the actual apolar kernel in each
degree, using exact catalecticant codimension. -/
theorem extracted_idealDimension_bound {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) (hd : d ≤ 6) :
    idealDimension S d + catalecticantRankEsymm 7 6 d ≤ Nat.choose 7 d := by
  have hle : S.fullI d ⊔ Q (K := ℂ) 7 d ≤
      apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := by
    apply sup_le
    · intro p hp
      exact (mem_apolarIdeal_iff _ p).mpr (S.apolar d hd p hp)
    · exact Q_le_apolarIdeal_esymm hd
  have hm := Submodule.finrank_mono hle
  have hsup := (S.fullI d ⊔ Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  have hap := (apolarIdeal 6 (esymm (Fin 7) ℂ 6) d).finrank_quotient_add_finrank
  rw [apolarIdeal_esymm_codim hd (by decide : 6 ≤ 7)] at hap
  have hb := squarefreeDimension_le_choose S d
  unfold idealDimension squarefreeDimension at *
  omega

/-- The three ambient apolar dimensions used by W15 are unconditional
consequences of extraction. -/
theorem extracted_apolar_bounds {r : ℕ} (S : SaturatedTheoremKData 7 r) :
    idealDimension S 4 ≤ 14 ∧ idealDimension S 5 ≤ 14 ∧
      idealDimension S 6 ≤ 6 := by
  have h4 := extracted_idealDimension_bound S 4 (by decide)
  have h5 := extracted_idealDimension_bound S 5 (by decide)
  have h6 := extracted_idealDimension_bound S 6 le_rfl
  norm_num [catalecticantRankEsymm, Nat.choose] at h4 h5 h6
  omega

/-- The ten cubic standards are obtained from the actual extracted ideal. -/
theorem extracted_rank45_dimensions (S : SaturatedTheoremKData 7 45) :
    moduleDimension S 3 = 10 ∧
    moduleDimension S 4 = 10 + idealDimension S 4 ∧
    moduleDimension S 5 = 24 + idealDimension S 5 ∧
    moduleDimension S 6 = 38 + idealDimension S 6 := by
  have h3 := extracted_balance S le_rfl (d := 3) le_rfl
  have h4 := extracted_balance S le_rfl (d := 4) (by decide)
  have h5 := extracted_balance S le_rfl (d := 5) (by decide)
  have h6 := extracted_balance S le_rfl (d := 6) (by decide)
  rw [extracted_idealDimension_three] at h3
  norm_num [Nat.choose] at h3 h4 h5 h6
  omega

/-- Apply the sealed numerical pinch to the actual extracted dimensions.
The four remaining geometric growth inputs are all visible in the type. -/
theorem extracted_three_triple_pinch (S : SaturatedTheoremKData 7 45)
    (hkk : idealDimension S 4 ≤ 10 →
      SexticNineGe94.binomialShadow (idealDimension S 4) 3 ≤ idealDimension S 5)
    (hfull : 11 ≤ idealDimension S 4 → idealDimension S 5 = 14)
    (hshadow : SexticSevenFullRowPinchCore.e5Shadow (idealDimension S 5) ≤
      idealDimension S 6)
    (hgrowth : moduleDimension S 5 ≤
      SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4)) :
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (12, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (13, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (14, 14, 6) := by
  obtain ⟨_, h4, h5, h6⟩ := extracted_rank45_dimensions S
  obtain ⟨hb4, hb5, hb6⟩ := extracted_apolar_bounds S
  exact SexticSevenFullRowPinchCore.sigma67_rank45_three_triple_pinch
    _ _ _ _ _ _ h4 h5 h6 hb4 hb5 hb6 hkk hfull hshadow hgrowth

/-- Degreewise initial degeneration preserves these actual Q dimensions. -/
theorem extracted_initial_survivors {r : ℕ} (S : SaturatedTheoremKData 7 r)
    (d : ℕ) :
    (Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q (K := ℂ) 7 d)).card =
      moduleDimension S d := by
  have he : coordinateIntersection (S.fullI d) (Q_monoms 7 d) =
      (S.fullI d).comap (Q (K := ℂ) 7 d).subtype := by
    change (S.fullI d ⊓ Q (K := ℂ) 7 d).comap (Q (K := ℂ) 7 d).subtype = _
    ext p
    exact and_iff_left p.property
  have h := initial_intersection_survivors (S.fullI d) (Q_monoms 7 d)
  change (Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q (K := ℂ) 7 d)).card =
    Module.finrank ℂ (Q (K := ℂ) 7 d ⧸ coordinateIntersection (S.fullI d)
      (Q_monoms 7 d)) at h
  rw [he] at h
  exact h

/-- If saturation preserves the sextic Hilbert value, its sextic piece is
apolar and the regular-quadric bound gives `49 ≤ r ≤ 45`. -/
theorem extracted_exclusion_of_saturated_six_bound {r : ℕ}
    (S : SaturatedTheoremKData 7 r) (hr : r ≤ 45)
    (hlower : r ≤ Module.finrank ℂ
      (HomogPoly (K := ℂ) 7 6 ⧸ degPiece S.J 6 S.hN)) : False := by
  have hle : degPiece S.I 6 S.hN ≤ degPiece S.J 6 S.hN := by
    intro p hp
    exact le_coordinateSaturation _
      ((fullPolyIdeal_realizes S.fullI S.fullGraded 6 p).mpr hp)
  have hI := (degPiece S.I 6 S.hN).finrank_quotient_add_finrank
  have hJ := (degPiece S.J 6 S.hN).finrank_quotient_add_finrank
  have h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece S.I 6 S.hN) = r :=
    extracted_hilbert_eq_rank S hr (by decide)
  have he : degPiece S.I 6 S.hN = degPiece S.J 6 S.hN :=
    Submodule.eq_of_le_of_finrank_le hle (by omega)
  have hap : ∀ p ∈ degPiece S.J 6 S.hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0 := by
    rw [← he]
    exact S.apolar 6 le_rfl
  have h49 := even_apolar_saturated_lower_bound_sigma67 S.hN S.J
    (polyIdealPiece_graded (saturatedIdeal S)) hap S.c S.quadric
  have hbound := extracted_saturated_hilbert_le S ⟨5, by have := S.hN; omega⟩
  change Module.finrank ℂ
    (HomogPoly (K := ℂ) 7 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ≤ r at hbound
  have : 49 ≤ r := h49.trans hbound
  omega

/-- Exact border-apolar extraction reduces length-45 exclusion to the
remaining ideal-theoretic theorem. -/
theorem not_rank45_of_extracted_exclusion
    (hexclude : ∀ _S : SaturatedTheoremKData 7 45, False) :
    ¬ HasBorderWaringDecompℂ 6 45 (esymm (Fin 7) ℂ 6) := by
  intro hb
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide : 2 ≤ 7) hb
  exact hexclude S

/-- Padding supplies the passage from exclusion at 45 to all smaller ranks.
The length-45 exclusion is still an explicit premise. -/
theorem borderRank_ge_46_of_not_rank45
    (hexclude : ¬ HasBorderWaringDecompℂ 6 45 (esymm (Fin 7) ℂ 6))
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 7) ℂ 6)) : 46 ≤ r := by
  by_contra hn
  exact hexclude (hb.pad (by decide) (by omega))

end WaringEsymm4.SexticSevenGe46Theorem
