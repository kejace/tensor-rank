module

public import WaringEsymm4.SexticEightW46QBound
public import WaringEsymm4.SexticEightW47FourLayerAlgebraic
public import WaringEsymm4.SexticEightCubicRigidity
import WaringEsymm4.KruskalKatonaShadowBridge
import WaringEsymm4.SexticSevenGrowthBounds
import WaringEsymm4.QuadraticMacaulayTheorem
import WaringEsymm4.SexticEightGe66
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.Tactic.Linarith

/-!
# W43 / W45: Rank-66 Dimension Balance, `(8,2)` Cubic Chart Extraction, and Unique `M₄ = 32` Chart

Formalizes the audited Astra W43 / W45 rank-66 bookkeeping, cubic profile sieve, full-row
unique `(8,2)` cubic chart extraction, quartic `M₄` range, and unique `M₄ = 32` marked chart
directly on `D : SaturatedTheoremKData 8 66`:
1. Exact Hilbert balance `M_d + dim(S/(I+Q))_d = 66` (`d ≥ 3`), W46/W47 `idealDimension8`
   identification, apolar bounds (`b₃ = 0, b₄ ≤ 42, b₅ ≤ 48, b₆ ≤ 27, b₇ ≤ 8, b₈ ≤ 1`),
   full balance (`M₃ = 10, b₄ = M₄ + 4, ...`), Kruskal–Katona, quadratic Macaulay, and W47+W48 ranges.
2. Unconditional W43 five-profile cover (`58 ≤ M₇ ≤ cap₇`), 8-variable local compression +
   saturation transfer eliminating `(8,1,1)` and all non-line `(8,2)` orbits, and unique `(8,2)`
   cubic chart extraction on every full-row stratum (and unconditionally for `31 ≤ b₄`).
3. Under `IsChart82`: `M₄ ≤ 32` (`29 ≤ M₄ ≤ 32` for `33 ≤ b₄`), zero quartic `Q`-deletions at
   `M₄ = 32` (`SurvQ₄ = stdNMonomials 4`, `(I ∩ Q)₄ = S₁ I₃`, `I ∩ stdNSubspace8 4 = ⊥`), and
   extraction of the unique marked `M₄ = 32` cubic chart `ExtractedM432Chart D`.
-/

@[expose] public section
namespace WaringEsymm4.SexticEightW43CubicCover

open Finset MvPolynomial BorderApolarity QModule QuinticExact78910 LogBorder
open FormulaFourProfileCapacity InitialIdealAndLocalSaturationBridge
open SexticNineUnconditional94 SexticEightW46QBound SexticEightW47FourLayerAlgebraic
open SexticEightCubicRigidity
open scoped BigOperators

/-! ### Section 1: Exact Rank-66 Hilbert Balance, Apolar Bounds & Shadow Ranges -/

section HilbertBalance

/-- Exact split `M_d + dim(S/(I+Q))_d = H(S/I, d)` in eight variables. -/
theorem extracted_dimension_split_eight {r : ℕ} (D : SaturatedTheoremKData 8 r) (d : ℕ) :
    moduleDimension8 D d + squarefreeDimension8 D d =
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ D.fullI d) := by
  have h := sqfreeQuotientDim_add_qQuotientDim (N := d) le_rfl (fun m => D.fullI m.val)
  change squarefreeDimension8 D d + moduleDimension8 D d =
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ D.fullI d) at h; omega

/-- At rank 66, `M_d + dim(S/(I+Q))_d = 66` for all `d ≥ 3`. -/
theorem extracted_rank66_dimension_split (D : SaturatedTheoremKData 8 66)
    {d : ℕ} (hd : 3 ≤ d) : moduleDimension8 D d + squarefreeDimension8 D d = 66 := by
  rw [extracted_dimension_split_eight D d, extracted_hilbert_eq_rank_eight D (by decide) hd]

/-- Exact equality between `SexticEightW46QBound.idealDimension8` and
`SexticEightW47FourLayerAlgebraic.idealDimension8`. -/
theorem idealDimension8_eq_sfProj8_finrank {r : ℕ} (D : SaturatedTheoremKData 8 r) (d : ℕ) :
    SexticEightW46QBound.idealDimension8 D d =
      SexticEightW47FourLayerAlgebraic.idealDimension8 D d := by
  let U : Submodule ℂ (HomogPoly (K := ℂ) 8 d) := D.fullI d ⊔ Q (K := ℂ) 8 d
  have hmap : U.map (sfProj8 d) = (D.fullI d).map (sfProj8 d) :=
    le_antisymm (by
      rintro _ ⟨p, hp, rfl⟩; obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hp
      exact ⟨a, ha, by simp [LinearMap.mem_ker.mp ((ker_sfProj8 d).symm ▸ hb)]⟩)
      (Submodule.map_mono le_sup_left)
  have hker : LinearMap.ker ((sfProj8 d).comp U.subtype) = (Q (K := ℂ) 8 d).comap U.subtype := by
    ext ⟨p, _⟩; change sfProj8 d p = 0 ↔ p ∈ Q (K := ℂ) 8 d; rw [← LinearMap.mem_ker, ker_sfProj8]
  have hrn := ((sfProj8 d).comp U.subtype).finrank_range_add_finrank_ker
  rw [LinearMap.range_comp, Submodule.range_subtype, hmap, hker,
    (Submodule.comapSubtypeEquivOfLe (le_sup_right : Q (K := ℂ) 8 d ≤ U)).finrank_eq] at hrn
  have hQ := (Q (K := ℂ) 8 d).finrank_quotient_add_finrank
  have hU := U.finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ
  have hle := squarefreeDimension8_le_choose D d
  dsimp only [U] at hrn hU
  unfold SexticEightW46QBound.idealDimension8 SexticEightW47FourLayerAlgebraic.idealDimension8
    squarefreeDimension8 at *; omega

/-- Cubic squarefree image vanishes: `b₃ = 0`. -/
theorem extracted_idealDimension8_three {r : ℕ} (D : SaturatedTheoremKData 8 r) :
    SexticEightW46QBound.idealDimension8 D 3 = 0 := by
  have he : squarefreeDimension8 D 3 = Nat.choose 8 3 := by
    unfold squarefreeDimension8
    rw [sup_eq_right.mpr (extracted_cubic_le_Q_eight D), finrank_quotient_Q_eq_choose]
  simp [SexticEightW46QBound.idealDimension8, he]

/-- Catalecticant codimension upper bound on `b_d` for `d ≤ 6`. -/
theorem extracted_idealDimension8_bound {r : ℕ} (D : SaturatedTheoremKData 8 r)
    (d : ℕ) (hd : d ≤ 6) :
    SexticEightW46QBound.idealDimension8 D d + catalecticantRankEsymm 8 6 d ≤ Nat.choose 8 d := by
  have hm := Submodule.finrank_mono (sup_le (fun p hp => (mem_apolarIdeal_iff _ p).mpr (D.apolar d hd p hp))
    (Q_le_apolarIdeal_esymm hd) : D.fullI d ⊔ Q (K := ℂ) 8 d ≤ apolarIdeal 6 (esymm (Fin 8) ℂ 6) d)
  have hsup := (D.fullI d ⊔ Q (K := ℂ) 8 d).finrank_quotient_add_finrank
  have hap := (apolarIdeal 6 (esymm (Fin 8) ℂ 6) d).finrank_quotient_add_finrank
  rw [apolarIdeal_esymm_codim hd (by decide : 6 ≤ 8)] at hap
  have hb := squarefreeDimension8_le_choose D d
  unfold SexticEightW46QBound.idealDimension8 squarefreeDimension8 at *; omega

/-- Exact apolar dimension bounds `b_d ≤ dim E_d` for `d = 3, 4, 5, 6, 7, 8`. -/
theorem extracted_apolar_bounds_eight {r : ℕ} (D : SaturatedTheoremKData 8 r) :
    SexticEightW46QBound.idealDimension8 D 3 = 0 ∧
    SexticEightW46QBound.idealDimension8 D 4 ≤ 42 ∧
    SexticEightW46QBound.idealDimension8 D 5 ≤ 48 ∧
    SexticEightW46QBound.idealDimension8 D 6 ≤ 27 ∧
    SexticEightW46QBound.idealDimension8 D 7 ≤ 8 ∧
    SexticEightW46QBound.idealDimension8 D 8 ≤ 1 := by
  have h4 := extracted_idealDimension8_bound D 4 (by decide)
  have h5 := extracted_idealDimension8_bound D 5 (by decide)
  have h6 := extracted_idealDimension8_bound D 6 le_rfl
  have h7 : SexticEightW46QBound.idealDimension8 D 7 ≤ Nat.choose 8 7 := Nat.sub_le _ _
  have h8 : SexticEightW46QBound.idealDimension8 D 8 ≤ Nat.choose 8 8 := Nat.sub_le _ _
  norm_num [catalecticantRankEsymm, Nat.choose] at h4 h5 h6 h7 h8
  exact ⟨extracted_idealDimension8_three D, by omega, by omega, by omega, h7, h8⟩

/-- Complete rank-66 Hilbert balance in degrees `3` through `8`. -/
theorem extracted_rank66_full_balance (D : SaturatedTheoremKData 8 66) :
    moduleDimension8 D 3 = 10 ∧
    SexticEightW46QBound.idealDimension8 D 4 = moduleDimension8 D 4 + 4 ∧
    moduleDimension8 D 5 = SexticEightW46QBound.idealDimension8 D 5 + 10 ∧
    moduleDimension8 D 6 = SexticEightW46QBound.idealDimension8 D 6 + 38 ∧
    moduleDimension8 D 7 = SexticEightW46QBound.idealDimension8 D 7 + 58 ∧
    moduleDimension8 D 8 = SexticEightW46QBound.idealDimension8 D 8 + 65 := by
  obtain ⟨h3, h4, h5, _, h6⟩ := extracted_rank66_dimensions D
  have h7 := extracted_balance_eight D (by decide) (d := 7) (by decide)
  have h8 := extracted_balance_eight D (by decide) (d := 8) (by decide)
  norm_num [Nat.choose] at h7 h8
  exact ⟨h3, h4, h5, h6, by omega, by omega⟩

private theorem binomialShadow_le_shadow_eight {q : ℕ} (F : Finset (Finset (Fin 8)))
    (hF : (F : Set (Finset (Fin 8))).Sized q) (hq : 1 ≤ q) :
    SexticNineGe94.binomialShadow F.card q ≤ (Finset.shadow F).card := by
  let f : Fin 8 ↪ Fin 9 := ⟨fun i => ⟨i.val, by omega⟩, fun _ _ h => Fin.ext (congrArg (fun k : Fin 9 => k.val) h)⟩
  have h := KruskalKatonaShadowBridge.binomialShadow_le_shadow (F.image (Finset.map f))
    (fun s hs => by obtain ⟨t, ht, rfl⟩ := mem_image.mp hs; simpa using hF ht) hq
  rwa [SexticSevenGrowthBounds.shadow_image_map,
    card_image_of_injective _ (Finset.map_injective f),
    card_image_of_injective _ (Finset.map_injective f)] at h

/-- Eight-variable Kruskal–Katona squarefree shadow bound on `D : SaturatedTheoremKData 8 r`. -/
theorem extracted_idealDimension8_shadow_bound {r d : ℕ}
    (D : SaturatedTheoremKData 8 r) (hd : d < 8) :
    SexticNineGe94.binomialShadow (SexticEightW46QBound.idealDimension8 D d) (8 - d) ≤
      SexticEightW46QBound.idealDimension8 D (d + 1) := by
  classical
  let I := fun m : Fin (d + 2) => D.fullI m.val
  have hI : IsGradedIdeal I := fun m _ i p hp => D.fullGraded m.val i p hp
  let B := KruskalKatonaShadowBridge.idealFaces I d
  let C := KruskalKatonaShadowBridge.idealFaces I (d + 1)
  have hB : (B : Set (Finset (Fin 8))).Sized d := KruskalKatonaShadowBridge.idealFaces_sized I
  let F := B.image fun s => sᶜ
  have hsh := binomialShadow_le_shadow_eight (q := 8 - d) F
    (fun t ht => by obtain ⟨s, hs, rfl⟩ := mem_image.mp ht; simp [card_compl, hB hs]) (by omega)
  have hsub : Finset.shadow F ⊆ C.image fun s => sᶜ := by
    intro v hv
    obtain ⟨t, ht, hvt, _⟩ := mem_shadow_iff_exists_mem_card_add_one.mp hv
    obtain ⟨s, hs, rfl⟩ := mem_image.mp ht
    have hvc : vᶜ.card = d + 1 := by
      have htc : sᶜ.card = 8 - d := by simp [card_compl, hB hs]
      have hsmall := card_le_univ v; simp only [Fintype.card_fin] at hsmall
      rw [card_compl, Fintype.card_fin]; omega
    have hup := KruskalKatonaShadowBridge.idealFaces_upward I hI hs
      (by simpa using compl_subset_compl.mpr hvt)
    exact mem_image.mpr ⟨vᶜ, (by simpa only [hvc] using hup), compl_compl v⟩
  have hle := card_le_card hsub
  rw [KruskalKatonaShadowBridge.card_complementFamily] at hle hsh
  have he0 := KruskalKatonaShadowBridge.idealFaces_card I (⟨d, by omega⟩ : Fin (d + 2))
  have he1 := KruskalKatonaShadowBridge.idealFaces_card I (⟨d + 1, by omega⟩ : Fin (d + 2))
  change B.card = SexticEightW46QBound.idealDimension8 D d at he0
  change C.card = SexticEightW46QBound.idealDimension8 D (d + 1) at he1
  rw [he0] at hsh; rw [he1] at hle; exact hsh.trans hle

/-- Exact `Q`-survivor count in degree `d` for `n = 8`. -/
theorem initialQ_survivors_eq_moduleDimension8 {r : ℕ}
    (D : SaturatedTheoremKData 8 r) (d : ℕ) :
    ((survivors (fullLayer 8 d) (initialQExponents D)).filter
      (fun m => ∃ i, 2 ≤ m i)).card = moduleDimension8 D d :=
  initialQ_survivors_eq_finrank D d

/-- Quadratic Macaulay growth `M₅ ≤ macaulayUp M₄ 2` in eight variables. -/
theorem extracted_macaulay_four_eight {r : ℕ} (D : SaturatedTheoremKData 8 r) :
    moduleDimension8 D 5 ≤ macaulayUp (moduleDimension8 D 4) 2 := by
  have hlayer (e : ℕ) : (survivors (layer 8 e) (initialQExponents D)).card = moduleDimension8 D e := by
    classical
    rw [SexticSevenGrowthBounds.layer_eq_nonSquarefree,
      show survivors ((fullLayer 8 e).filter (fun m => ∃ i, 2 ≤ m i)) (initialQExponents D) =
        (survivors (fullLayer 8 e) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i) by
          ext m; simp only [survivors, mem_filter]; tauto,
      initialQ_survivors_eq_moduleDimension8]
  have h := q_module_macaulayUp_step_of_downset_bound (by decide : 1 ≤ 2)
    ((ordinaryCoShadow_bound_iff_downset_bound 8 2).mp fun A hA => quadratic_macaulay_bound A hA)
    _ (initialQExponents_upperClosed D)
  rwa [hlayer 4, hlayer 5] at h

private theorem w47_b5_lower_cert :
    ∀ p0 p1 d : Fin 15,
      (22 ≤ p0.val + p1.val + d.val → 30 ≤ SexticEightW48ThreeAnnihilator.L_w48 p0.val p1.val d.val) ∧
      (31 ≤ p0.val + p1.val + d.val → 40 ≤ SexticEightW48ThreeAnnihilator.L_w48 p0.val p1.val d.val) := by
  decide +kernel

private theorem low_M4_killed_cert :
    ∀ m : Fin 18, macaulayUp m.val 2 < 10 + SexticNineGe94.binomialShadow (m.val + 4) 4 := by
  decide +kernel

private theorem kk_b5_to_b6_cert :
    ∀ b5 : Fin 49, 30 ≤ b5.val → 20 ≤ SexticNineGe94.binomialShadow b5.val 3 := by
  decide +kernel

private theorem w47_b5_lower_of_b4 {r : ℕ} (D : SaturatedTheoremKData 8 r) {a b : ℕ}
    (hcert : ∀ p0 p1 d : Fin 15, a ≤ p0.val + p1.val + d.val →
      b ≤ SexticEightW48ThreeAnnihilator.L_w48 p0.val p1.val d.val)
    (ha : a ≤ SexticEightW46QBound.idealDimension8 D 4) :
    b ≤ SexticEightW46QBound.idealDimension8 D 5 := by
  rw [idealDimension8_eq_sfProj8_finrank] at ha ⊢
  obtain ⟨hsum, hp0, hp1, hd⟩ := four_layer_dim_sum (saturated_map_sfProj8_le_E4 D)
  have hL := w47_w48_four_layer_bound (saturated_map_sfProj8_le_E4 D)
    ((D.fullI 5).map (sfProj8 5)) (saturated_map_sfProj8_mul D)
  exact (hcert ⟨_, Nat.lt_succ_of_le hp0⟩ ⟨_, Nat.lt_succ_of_le hp1⟩ ⟨_, Nat.lt_succ_of_le hd⟩
    (by dsimp only; rw [hsum]; exact ha)).trans hL

/-- Unconditional W47+W48 lower bound `b₄ ≥ 31 → b₅ ≥ 40` on `D : SaturatedTheoremKData 8 r`. -/
theorem extracted_b5_ge_40_of_b4_ge_31 {r : ℕ} (D : SaturatedTheoremKData 8 r)
    (h31 : 31 ≤ SexticEightW46QBound.idealDimension8 D 4) :
    40 ≤ SexticEightW46QBound.idealDimension8 D 5 :=
  w47_b5_lower_of_b4 D (fun p0 p1 d => (w47_b5_lower_cert p0 p1 d).2) h31

/-- Unconditional rank-66 dimension ranges from exact balance, apolar bounds,
Kruskal–Katona, quadratic Macaulay, and W47+W48 four-layer shadow bounds. -/
theorem extracted_rank66_unconditional_ranges (D : SaturatedTheoremKData 8 66) :
    18 ≤ moduleDimension8 D 4 ∧ moduleDimension8 D 4 ≤ 38 ∧
    22 ≤ SexticEightW46QBound.idealDimension8 D 4 ∧ SexticEightW46QBound.idealDimension8 D 4 ≤ 42 ∧
    30 ≤ SexticEightW46QBound.idealDimension8 D 5 ∧ SexticEightW46QBound.idealDimension8 D 5 ≤ 48 ∧
    40 ≤ moduleDimension8 D 5 ∧ moduleDimension8 D 5 ≤ 58 ∧
    20 ≤ SexticEightW46QBound.idealDimension8 D 6 ∧ SexticEightW46QBound.idealDimension8 D 6 ≤ 27 ∧
    58 ≤ moduleDimension8 D 6 ∧ moduleDimension8 D 6 ≤ 65 ∧
    58 ≤ moduleDimension8 D 7 ∧ moduleDimension8 D 7 ≤ 66 := by
  obtain ⟨_, h4, h5, h6, h7, _⟩ := extracted_rank66_full_balance D
  obtain ⟨_, hb4, hb5, hb6, hb7, _⟩ := extracted_apolar_bounds_eight D
  have hM4_ge : 18 ≤ moduleDimension8 D 4 := by
    by_contra hlt
    have hkk := extracted_idealDimension8_shadow_bound D (d := 4) (by decide)
    have hmac := extracted_macaulay_four_eight D
    have hkill := low_M4_killed_cert ⟨moduleDimension8 D 4, by omega⟩
    dsimp only at hkill; norm_num at hkk; rw [h4] at hkk; omega
  have hb5_ge : 30 ≤ SexticEightW46QBound.idealDimension8 D 5 :=
    w47_b5_lower_of_b4 D (fun p0 p1 d => (w47_b5_lower_cert p0 p1 d).1) (by omega)
  have hb6_ge : 20 ≤ SexticEightW46QBound.idealDimension8 D 6 :=
    (kk_b5_to_b6_cert ⟨SexticEightW46QBound.idealDimension8 D 5, by omega⟩ hb5_ge).trans
      (extracted_idealDimension8_shadow_bound D (d := 5) (by decide))
  omega

end HilbertBalance

/-! ### Section 2: Unconditional W43 Five-Profile Cover & Unique `(8,2)` Cubic Chart -/

section CubicProfileCover

/-- Formula (4) profile capacity upper bound for `D : SaturatedTheoremKData 8 r`. -/
theorem extracted_profile_capacity_eight {r : ℕ} (D : SaturatedTheoremKData 8 r) (d : ℕ) :
    moduleDimension8 D d ≤ generalProfileCapacity 8 d (rowProfile (initialQExponents D)) := by
  rw [← initialQ_survivors_eq_moduleDimension8 D d]
  exact card_nonSquarefree_survivors_le_generalProfileCapacity _ (initialQExponents_upperClosed D)

/-- The cubic row profile of any rank-66 border-apolar ideal sums to `10`. -/
theorem extracted_rank66_profile_sum (D : SaturatedTheoremKData 8 66) :
    (rowProfile (initialQExponents D)).sum = 10 := by
  rw [rowProfile_sum_eq_cubic_survivors, initialQ_survivors_eq_moduleDimension8]
  exact (extracted_rank66_full_balance D).1

/-- All nonincreasing length-`n` lists with entries `≤ maxv` summing to `s`. -/
def sortedLists : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, _, 0 => [[]]
  | 0, _, _ + 1 => []
  | n + 1, maxv, s =>
    (List.range (min maxv s + 1)).flatMap fun x => (sortedLists n x (s - x)).map (x :: ·)

private theorem mem_sortedLists {n maxv s : ℕ} {a : List ℕ}
    (hlen : a.length = n) (hsort : a.Pairwise (· ≥ ·))
    (hsum : a.sum = s) (hmax : ∀ x ∈ a, x ≤ maxv) : a ∈ sortedLists n maxv s := by
  induction n generalizing maxv s a with
  | zero => cases a with | nil => subst hsum; simp [sortedLists] | cons _ _ => simp at hlen
  | succ n ih =>
    cases a with
    | nil => simp at hlen
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq, List.pairwise_cons, List.sum_cons] at hlen hsort hsum
      have hx_le : x ≤ maxv := hmax x List.mem_cons_self
      simp only [sortedLists, List.mem_flatMap, List.mem_range, List.mem_map]
      exact ⟨x, by omega, xs, ih hlen hsort.2 (by omega) hsort.1, rfl⟩

/-- The exact five surviving W43 cubic profiles at rank 66. -/
def w43FiveProfiles : List (List ℕ) :=
  [[8, 2, 0, 0, 0, 0, 0, 0], [8, 1, 1, 0, 0, 0, 0, 0],
   [7, 3, 0, 0, 0, 0, 0, 0], [7, 2, 1, 0, 0, 0, 0, 0], [7, 1, 1, 1, 0, 0, 0, 0]]

private theorem w43_five_profile_sieve_cert :
    (sortedLists 8 8 10).all (fun a =>
      if 58 ≤ generalProfileCapacity 8 7 a then decide (a ∈ w43FiveProfiles) else true) = true := by
  decide +kernel

private theorem w43_nonfull_deg5_cap_cert :
    generalProfileCapacity 8 5 [7, 3, 0, 0, 0, 0, 0, 0] ≤ 49 ∧
    generalProfileCapacity 8 5 [7, 2, 1, 0, 0, 0, 0, 0] ≤ 49 ∧
    generalProfileCapacity 8 5 [7, 1, 1, 1, 0, 0, 0, 0] ≤ 49 := by
  decide +kernel

/-- **Unconditional W43 Five-Profile Cover:** All 33 profiles with max row size `≤ 6` fail
`58 ≤ M₇ ≤ cap₇`, leaving only `(8,2)`, `(8,1,1)`, `(7,3)`, `(7,2,1)`, `(7,1,1,1)`. -/
theorem extracted_rank66_five_profiles (D : SaturatedTheoremKData 8 66) :
    rowProfile (initialQExponents D) ∈ w43FiveProfiles := by
  have hmem : rowProfile (initialQExponents D) ∈ sortedLists 8 8 10 :=
    mem_sortedLists (rowProfile_length _) (rowProfile_sorted _) (extracted_rank66_profile_sum D)
      fun x hx => by obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx; exact (card_le_univ _).trans_eq (by simp)
  have hcap : 58 ≤ generalProfileCapacity 8 7 (rowProfile (initialQExponents D)) :=
    (extracted_rank66_unconditional_ranges D).2.2.2.2.2.2.2.2.2.2.2.2.1.trans
      (extracted_profile_capacity_eight D 7)
  simpa [hcap] using List.all_eq_true.mp w43_five_profile_sieve_cert _ hmem

/-- Whenever `50 ≤ M₅`, the three non-full-row profiles fail `M₅ ≤ cap₅ ≤ 49`, forcing a full row. -/
theorem extracted_rank66_full_row_of_M5_ge_50 (D : SaturatedTheoremKData 8 66)
    (h50 : 50 ≤ moduleDimension8 D 5) : 8 ∈ rowProfile (initialQExponents D) := by
  have hfive := extracted_rank66_five_profiles D
  have hcap5 := h50.trans (extracted_profile_capacity_eight D 5)
  obtain ⟨c1, c2, c3⟩ := w43_nonfull_deg5_cap_cert
  simp only [w43FiveProfiles, List.mem_cons, List.not_mem_nil, or_false] at hfive
  rcases hfive with h | h | h | h | h
  · rw [h]; decide
  · rw [h]; decide
  · rw [h] at hcap5; omega
  · rw [h] at hcap5; omega
  · rw [h] at hcap5; omega

/-- Whenever `31 ≤ b₄` (equiv. `27 ≤ M₄`), W47+W48 forces `50 ≤ M₅`, hence a full row `8`. -/
theorem extracted_rank66_full_row_of_b4_ge_31 (D : SaturatedTheoremKData 8 66)
    (h31 : 31 ≤ SexticEightW46QBound.idealDimension8 D 4) : 8 ∈ rowProfile (initialQExponents D) := by
  have hb5 := extracted_b5_ge_40_of_b4_ge_31 D h31
  have hM5 := (extracted_rank66_full_balance D).2.2.1
  exact extracted_rank66_full_row_of_M5_ge_50 D (by omega)

/-! #### 8-Variable Local Compression: Full-Row Exclusion of `(8,1,1)` and Non-Line `(8,2)` Orbits -/

abbrev Arc8 := Fin 8 × Fin 8
def fullRow8 (o : Fin 8) : Finset Arc8 := univ.image fun j => (o, j)
def canonicalChart82Graph : Finset Arc8 := fullRow8 0 ∪ {(1, 0), (1, 1)}
noncomputable def cubicGraph8 (D : SaturatedTheoremKData 8 66) : Finset Arc8 :=
  univ.filter fun e => e.2 ∈ rowSet (initialQExponents D) e.1

private def extras8 (G : Finset Arc8) (o : Fin 8) : Finset Arc8 := G.filter fun e => e.1 ≠ o
private def HasLine8 (G : Finset Arc8) (a b : Fin 8) : Prop :=
  a ≠ b ∧ (a, a) ∈ G ∧ (a, b) ∈ G ∧ (b, a) ∈ G ∧ (b, b) ∈ G
private def localCubic8 (a i j : Fin 8) : Monomial 8 :=
  fun k => if k = a then 0 else (if k = i then 2 else 0) + if k = j then 1 else 0
private def LocalStandard8 (G : Finset Arc8) (a : Fin 8) (u : Monomial 8) : Prop :=
  u a = 0 ∧ ∀ i j, localCubic8 a i j ≤ u → (i, j) ∈ G
private def localSupport8 (u : Monomial 8) : Finset (Fin 8) := univ.filter fun j => 0 < u j
private def dehom8 (a : Fin 8) (u : Monomial 8) : Monomial 8 := fun i => if i = a then 0 else u i

private theorem cubic_initialQ_iff_eight (D : SaturatedTheoremKData 8 66)
    (u : Monomial 8) (hd : degree u = 3) : u ∈ initialQExponents D ↔ u ∈ initialExponents D.fullI := by
  have he : qIntersection D.fullI 3 = D.fullI 3 := inf_eq_left.mpr (extracted_cubic_le_Q_eight D)
  exact ⟨fun ⟨d, a, ha, h⟩ => ⟨d, a, leadingIndices_mono inf_le_left ha, h⟩,
    fun ⟨d, a, ha, h⟩ => by
      have hd' : d = 3 := (exponentVector_degree a).symm.trans (h ▸ hd); subst d; exact ⟨3, a, he.symm ▸ ha, h⟩⟩

theorem mem_cubicGraph8 (D : SaturatedTheoremKData 8 66) (i j : Fin 8) :
    (i, j) ∈ cubicGraph8 D ↔ rowCubic i j ∉ initialExponents D.fullI := by
  classical simp only [cubicGraph8, mem_filter, mem_univ, true_and, rowSet,
    cubic_initialQ_iff_eight D _ (rowCubic_degree i j)]

theorem cubicGraph8_card (D : SaturatedTheoremKData 8 66) : (cubicGraph8 D).card = 10 := by
  classical
  have he : (cubicGraph8 D).card = (univ.sigma (rowSet (initialQExponents D))).card :=
    card_bij (fun e _ => ⟨e.1, e.2⟩) (fun e he => by simpa [cubicGraph8] using he)
      (fun e _ f _ he => Prod.ext (congrArg Sigma.fst he) (by cases e; cases f; cases he; rfl))
      (fun e he => ⟨(e.1, e.2), by simpa [cubicGraph8] using he, rfl⟩)
  rw [he, card_sigma]; change (∑ i, rowSize (initialQExponents D) i) = 10
  rw [← rowProfile_sum_eq]; exact extracted_rank66_profile_sum D

private theorem extras8_card_of_full_row (G : Finset Arc8) (o : Fin 8)
    (hcard : G.card = 10) (hrow : ∀ j, (o, j) ∈ G) : (extras8 G o).card = 2 := by
  have he : G.filter (fun e => e.1 = o) = fullRow8 o := by
    ext e; simp only [mem_filter, fullRow8, mem_image, mem_univ, true_and]
    exact ⟨fun ⟨_, h⟩ => ⟨e.2, Prod.ext h.symm rfl⟩, fun ⟨j, hj⟩ => hj ▸ ⟨hrow j, rfl⟩⟩
  have hc := card_filter_add_card_filter_not (s := G) (fun e : Arc8 => e.1 = o)
  rw [he, fullRow8, card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h),
    card_univ, Fintype.card_fin] at hc
  change 8 + (extras8 G o).card = G.card at hc; omega

private theorem no_line8_of_no_return_loop (G : Finset Arc8) (o : Fin 8)
    (htwo : (extras8 G o).card = 2) (hno : ∀ a, a ≠ o → ¬ ((a, o) ∈ G ∧ (a, a) ∈ G)) :
    ∀ a b, ¬ HasLine8 G a b := by
  intro a b hl
  have hmeet : a = o ∨ b = o := by
    by_contra! hn
    have hc := card_le_card (show ({(a, a), (a, b), (b, a), (b, b)} : Finset Arc8) ⊆ extras8 G o by
      intro e he; simp only [mem_insert, mem_singleton] at he
      rcases he with rfl | rfl | rfl | rfl <;>
        simp [extras8, hn, hl.2.1, hl.2.2.1, hl.2.2.2.1, hl.2.2.2.2])
    have hf : ({(a, a), (a, b), (b, a), (b, b)} : Finset Arc8).card = 4 := by simp [hl.1, Ne.symm hl.1]
    omega
  rcases hmeet with rfl | rfl
  · exact hno b hl.1.symm ⟨hl.2.2.2.1, hl.2.2.2.2⟩
  · exact hno a hl.1 ⟨hl.2.2.1, hl.2.1⟩

private theorem local_arcs8 (G : Finset Arc8) (a : Fin 8) (u : Monomial 8)
    (hu : LocalStandard8 G a u) :
    (a, a) ∈ G ∧ (∀ j, 0 < u j → (a, j) ∈ G) ∧
    (∀ j, 2 ≤ u j → (j, a) ∈ G) ∧ (∀ j, 3 ≤ u j → (j, j) ∈ G) := by
  refine ⟨hu.2 a a (fun k => by by_cases hk : k = a <;> simp [localCubic8, hk]),
    fun j hj => hu.2 a j fun k => ?_, fun j hj => hu.2 j a fun k => ?_, fun j hj => hu.2 j j fun k => ?_⟩ <;>
  · by_cases hk : k = a; · simp [localCubic8, hk]
    · by_cases hkj : k = j; · subst hkj; simp [localCubic8, hk]; omega
      · simp [localCubic8, hk, hkj]

private theorem local_exponent_le_two8 (G : Finset Arc8) (hno : ∀ a b, ¬ HasLine8 G a b)
    (a : Fin 8) (u : Monomial 8) (hu : LocalStandard8 G a u) : ∀ j, u j ≤ 2 := fun j => by
  by_contra! hj; have hja : j ≠ a := fun h => by subst h; have := hu.1; omega
  obtain ⟨haa, hsupp, hret, hcube⟩ := local_arcs8 G a u hu
  exact hno a j ⟨hja.symm, haa, hsupp j (by omega), hret j (by omega), hcube j hj⟩

private theorem local_degree_le_one_off_full_row8 (G : Finset Arc8) (o a : Fin 8)
    (htwo : (extras8 G o).card = 2) (hrow : ∀ j, (o, j) ∈ G)
    (hno : ∀ x y, ¬ HasLine8 G x y) (ha : a ≠ o)
    (u : Monomial 8) (hu : LocalStandard8 G a u) : degree u ≤ 1 := by
  obtain ⟨haa_G, hsupp, hret, _⟩ := local_arcs8 G a u hu
  let T := (localSupport8 u).image fun j => (a, j)
  have hT : T ⊆ extras8 G o := fun e he => by
    obtain ⟨j, hj, rfl⟩ := mem_image.mp he; exact mem_filter.mpr ⟨hsupp j (mem_filter.mp hj).2, ha⟩
  have hcT : T.card = (localSupport8 u).card := card_image_of_injective _ fun _ _ h => congrArg Prod.snd h
  have haa : (a, a) ∉ T := fun h => by
    obtain ⟨j, hj, he⟩ := mem_image.mp h; have hja : j = a := congrArg Prod.snd he
    subst hja; have := (mem_filter.mp hj).2; have := hu.1; omega
  have hin : insert (a, a) T ⊆ extras8 G o := insert_subset (mem_filter.mpr ⟨haa_G, ha⟩) hT
  have hc1 : (localSupport8 u).card ≤ 1 := by
    have h := card_le_card hin; rw [card_insert_of_notMem haa, hcT, htwo] at h; omega
  have huo : u o = 0 := by
    by_contra hpos; exact hno o a ⟨ha.symm, hrow o, hrow a, hsupp o (Nat.pos_of_ne_zero hpos), haa_G⟩
  have hle1 : ∀ j, u j ≤ 1 := fun j => by
    by_contra! h2
    have hja : j ≠ a := fun h => by subst h; have := hu.1; omega
    have hjo : j ≠ o := fun h => by subst h; omega
    have hpos_card : 1 ≤ (localSupport8 u).card := card_pos.mpr ⟨j, mem_filter.mpr ⟨mem_univ _, by omega⟩⟩
    have hnot : (j, a) ∉ insert (a, a) T := by
      simp only [mem_insert, Prod.mk.injEq, and_true]; rintro (h | h)
      · exact hja h
      · obtain ⟨k, _, he⟩ := mem_image.mp h; exact hja (congrArg Prod.fst he).symm
    have hsub : (insert (j, a) (insert (a, a) T)).card ≤ (extras8 G o).card :=
      card_le_card (insert_subset (mem_filter.mpr ⟨hret j h2, hjo⟩) hin)
    rw [card_insert_of_notMem hnot, card_insert_of_notMem haa, hcT, htwo] at hsub; omega
  have hsum : degree u = ∑ j ∈ localSupport8 u, u j :=
    (sum_subset (subset_univ _) fun j _ hj => by
      simp only [localSupport8, mem_filter, mem_univ, true_and, not_lt] at hj; omega).symm
  have hle := hsum ▸ sum_le_sum fun j (_ : j ∈ localSupport8 u) => hle1 j
  simp only [sum_const, smul_eq_mul, mul_one] at hle; omega

private theorem local_degree_le_six_at_full_row8 (L : Set (Monomial 8)) (hL : UpperClosed L)
    (G : Finset Arc8) (o : Fin 8) (htwo : (extras8 G o).card = 2)
    (hno : ∀ x y, ¬ HasLine8 G x y) (hsmall : (survivors (fullLayer 8 7) L).card < 128)
    (u : Monomial 8) (hu : u ∉ L) (h7 : 7 ≤ u o)
    (hloc : LocalStandard8 G o (dehom8 o u)) : degree (dehom8 o u) ≤ 6 := by
  have ht := local_exponent_le_two8 G hno o (dehom8 o u) hloc
  by_cases hsf : ∀ j, dehom8 o u j ≤ 1
  · have hc := SexticEightGe66.otherSupport_card_le_six L hL o u hu h7 hsmall
    have hle : degree (dehom8 o u) ≤ ∑ i : Fin 8, if i ∈ otherSupport o u then 1 else 0 :=
      sum_le_sum fun i _ => by
        by_cases hi : i = o; · subst hi; simp [dehom8]
        · have hi1 := hsf i; simp only [dehom8, hi, ite_false] at hi1 ⊢
          by_cases h1 : 1 ≤ u i <;> simp [otherSupport, hi, h1] <;> omega
    simp only [sum_boole, Nat.cast_id, filter_mem_eq_inter, univ_inter] at hle; omega
  · push Not at hsf; obtain ⟨j, hj⟩ := hsf
    have hjo : j ≠ o := fun h => by subst h; have := hloc.1; omega
    let f : Fin 8 → Arc8 := fun k => if k = j then (j, o) else (j, k)
    have hf : Set.InjOn f (localSupport8 (dehom8 o u)) := fun x hx y hy he => by
      have hxo : x ≠ o := fun h => by subst h; have := (mem_filter.mp hx).2; have := hloc.1; omega
      have hyo : y ≠ o := fun h => by subst h; have := (mem_filter.mp hy).2; have := hloc.1; omega
      dsimp [f] at he; split_ifs at he with hxj hyj hyj
      · exact hxj.trans hyj.symm
      · exact (hyo (congrArg Prod.snd he).symm).elim
      · exact (hxo (congrArg Prod.snd he)).elim
      · exact congrArg Prod.snd he
    have hs : (localSupport8 (dehom8 o u)).image f ⊆ extras8 G o := fun e he => by
      obtain ⟨k, hk, rfl⟩ := mem_image.mp he
      have hko : k ≠ o := fun h => by subst h; have := (mem_filter.mp hk).2; have := hloc.1; omega
      simp only [extras8, mem_filter]
      by_cases hkj : k = j
      · simp only [f, hkj, ite_true, ne_eq, hjo, not_false_eq_true, and_true]
        exact (local_arcs8 G o _ hloc).2.2.1 j hj
      · simp only [f, hkj, ite_false, ne_eq, hjo, not_false_eq_true, and_true]
        refine hloc.2 j k fun l => ?_
        by_cases hlo : l = o; · simp [localCubic8, hlo]
        · simp only [localCubic8, hlo, ite_false]
          by_cases hlj : l = j; · subst l; simp [Ne.symm hkj]; omega
          · by_cases hlk : l = k
            · subst l; have := (mem_filter.mp hk).2; simp [hkj]; omega
            · simp [hlj, hlk]
    have hc := card_le_card hs; rw [card_image_of_injOn hf, htwo] at hc
    have hd : degree (dehom8 o u) = ∑ k ∈ localSupport8 (dehom8 o u), dehom8 o u k :=
      (sum_subset (subset_univ _) fun k _ hk => by
        simp only [localSupport8, mem_filter, mem_univ, true_and, not_lt] at hk; omega).symm
    have hd2 := hd ▸ sum_le_sum fun k (_ : k ∈ localSupport8 (dehom8 o u)) => ht k
    simp only [sum_const, smul_eq_mul] at hd2; omega

private theorem degree_dehom8 (a : Fin 8) (u : Monomial 8) : degree (dehom8 a u) + u a = degree u := by
  have he : u = fun i => dehom8 a u i + if i = a then u a else 0 :=
    funext fun i => by by_cases hi : i = a <;> simp [dehom8, hi]
  conv_rhs => rw [he]
  simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]

private theorem dehom8_localStandard (L : Set (Monomial 8)) (hL : UpperClosed L)
    (G : Finset Arc8) (hG : ∀ i j, (i, j) ∈ G ↔ rowCubic i j ∉ L)
    (a : Fin 8) (u : Monomial 8) (hu : u ∉ L) (ha : 3 ≤ u a) :
    LocalStandard8 G a (dehom8 a u) := by
  refine ⟨by simp [dehom8], fun i j hdiv => (hG i j).mpr fun hc => hu (hL hc fun k => ?_)⟩
  by_cases hk : k = a; · subst k; dsimp [rowCubic]; split_ifs <;> omega
  · simpa [rowCubic, localCubic8, dehom8, hk] using hdiv k

private noncomputable def ray8 (u : Monomial 8) : Fin 8 :=
  if h : ∃ a : Fin 8, 7 ≤ u a then Classical.choose h else 0

private theorem ray8_long (u : Monomial 8) (hu : 48 < degree u) : 7 ≤ u (ray8 u) := by
  have hex : ∃ a : Fin 8, 7 ≤ u a := by
    by_contra! hn
    have hd : degree u ≤ 48 := (sum_le_sum fun i _ => show u i ≤ 6 by have := hn i; omega).trans (by simp)
    omega
  simp only [ray8, dite_eq_left hex]; exact Classical.choose_spec hex

private noncomputable def compress8 (u : Monomial 8) : Monomial 8 :=
  fun i => if i = ray8 u then 6 - degree (dehom8 (ray8 u) u) else u i

private theorem extracted_exclusion_of_no_line8 (D : SaturatedTheoremKData 8 66)
    (o : Fin 8) (htwo : (extras8 (cubicGraph8 D) o).card = 2)
    (hrow : ∀ j, (o, j) ∈ cubicGraph8 D) (hno : ∀ a b, ¬ HasLine8 (cubicGraph8 D) a b) : False := by
  classical
  let L := initialExponents D.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ D.fullGraded
  have hsmall : (survivors (fullLayer 8 7) L).card < 128 := by
    rw [initial_survivors_eq_hilbert, extracted_hilbert_eq_rank_eight D (by decide) (by decide)]; omega
  let Deg := D.N + 64; let T := survivors (fullLayer 8 Deg) L
  have hDeg : 48 < Deg := by dsimp [Deg]; omega
  have hloc6 : ∀ u ∈ T, degree (dehom8 (ray8 u) u) ≤ 6 := fun u hu => by
    have hd : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hnot : u ∉ L := (mem_filter.mp hu).2; have h7 := ray8_long u (by omega)
    have hls := dehom8_localStandard L hL (cubicGraph8 D) (mem_cubicGraph8 D) (ray8 u) u hnot (by omega)
    by_cases hro : ray8 u = o
    · rw [hro] at h7 hls ⊢; exact local_degree_le_six_at_full_row8 L hL _ o htwo hno hsmall u hnot h7 hls
    · exact (local_degree_le_one_off_full_row8 _ o (ray8 u) htwo hrow hno hro _ hls).trans (by omega)
  have hspec : ∀ u ∈ T, degree (compress8 u) = 6 ∧
      ∀ i, u i = compress8 u i + if i = ray8 u then Deg - 6 else 0 := fun u hu => by
    have hd : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have h6 := hloc6 u hu; have hde := degree_dehom8 (ray8 u) u
    have heq : compress8 u = fun i => dehom8 (ray8 u) u i +
        if i = ray8 u then 6 - degree (dehom8 (ray8 u) u) else 0 :=
      funext fun i => by by_cases hi : i = ray8 u <;> simp [compress8, dehom8, hi]
    refine ⟨?_, fun i => by by_cases hi : i = ray8 u <;> simp [compress8, hi]; omega⟩
    rw [heq]; simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
    change degree (dehom8 (ray8 u) u) + (6 - degree (dehom8 (ray8 u) u)) = 6; omega
  have hinj : Set.InjOn compress8 T := fun u hu v hv he => by
    have hdu : degree u = Deg := mem_fullLayer.mp (mem_filter.mp hu).1
    have hdv : degree v = Deg := mem_fullLayer.mp (mem_filter.mp hv).1
    have hlu := dehom8_localStandard L hL (cubicGraph8 D) (mem_cubicGraph8 D) (ray8 u) u
      (mem_filter.mp hu).2 (by have := ray8_long u (by omega); omega)
    have hlv := dehom8_localStandard L hL (cubicGraph8 D) (mem_cubicGraph8 D) (ray8 v) v
      (mem_filter.mp hv).2 (by have := ray8_long v (by omega); omega)
    have hruv : ray8 u = ray8 v := by
      by_contra hn
      have hcross (x y : Monomial 8)
          (hx : LocalStandard8 (cubicGraph8 D) (ray8 x) (dehom8 (ray8 x) x))
          (hy : LocalStandard8 (cubicGraph8 D) (ray8 y) (dehom8 (ray8 y) y))
          (heq : compress8 x = compress8 y) (hxy : ray8 x ≠ ray8 y) (hyo : ray8 y ≠ o) : False := by
        have h1 := local_degree_le_one_off_full_row8 _ o (ray8 y) htwo hrow hno hyo _ hy
        have hx2 := local_exponent_le_two8 _ hno (ray8 x) _ hx (ray8 y)
        have hh := congrFun heq (ray8 y)
        simp only [compress8, hxy.symm, ite_false, ite_true] at hh
        simp only [dehom8, hxy.symm, ite_false] at hx2; omega
      by_cases hvo : ray8 v = o
      · exact hcross v u hlv hlu he.symm (Ne.symm hn) (fun h => hn (h.trans hvo.symm))
      · exact hcross u v hlu hlv he hn hvo
    funext i; have hu' := (hspec u hu).2 i; have hv' := (hspec v hv).2 i
    rw [hruv] at hu'; have hh := congrFun he i; omega
  have hc := card_le_card (compression_image_subset D.hN (show D.N ≤ Deg by dsimp [Deg]; omega)
    (leadingIndices (degPiece D.I D.N le_rfl)) T compress8 (fun u hu => ⟨ray8 u, hspec u hu⟩)
    (fun u hu v hdiv hv => (mem_filter.mp hu).2 (hL ⟨D.N, v, hv, rfl⟩ hdiv)))
  rw [card_image_of_injOn hinj, card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = 66 := by
    rw [initial_survivors_eq_hilbert]; exact extracted_hilbert_eq_rank_eight D (by decide) (by dsimp [Deg]; omega)
  change T.card ≤ _ at hc; rw [ht] at hc
  have hsat := hilbert_monomSatAt_le_satAt D.I ⟨6, by have := D.hN; omega⟩
  rw [extracted_satAt_eq D] at hsat
  exact extracted_exclusion_of_saturated_six_bound_eight D (by decide) (hc.trans hsat)

/-- **Unconditional Full-Row Uniqueness (W43 §8):** Any rank-66 border-apolar ideal with a full
cubic row (`8 ∈ rowProfile`, covering both `(8,2)` and `(8,1,1)`) excludes `(8,1,1)` and all three
non-line `(8,2)` orbits, forcing `rowProfile = [8,2,0,0,0,0,0,0]` and the unique `(8,2)` cubic graph
up to coordinate permutation. -/
theorem fullRow_forces_unique_chart82_graph (D : SaturatedTheoremKData 8 66)
    (hfull : 8 ∈ rowProfile (initialQExponents D)) :
    rowProfile (initialQExponents D) = [8, 2, 0, 0, 0, 0, 0, 0] ∧
      ∃ p : Equiv.Perm (Fin 8),
        cubicGraph8 D = canonicalChart82Graph.image (fun e => (p e.1, p e.2)) := by
  obtain ⟨o, _, ho⟩ := List.mem_map.mp hfull
  have hfr : rowSet (initialQExponents D) o = univ :=
    eq_of_subset_of_card_le (subset_univ _) (by simpa [rowSize] using ho.ge)
  have hrow : ∀ j, (o, j) ∈ cubicGraph8 D := by simp [cubicGraph8, hfr]
  have htwo := extras8_card_of_full_row _ o (cubicGraph8_card D) hrow
  have hret : ∃ a : Fin 8, a ≠ o ∧ (a, o) ∈ cubicGraph8 D ∧ (a, a) ∈ cubicGraph8 D := by
    by_contra! hn; exact extracted_exclusion_of_no_line8 D o htwo hrow
      (no_line8_of_no_return_loop _ o htwo fun a ha h => hn a ha h.1 h.2)
  obtain ⟨a, hao, ha_o, ha_a⟩ := hret
  have hpair : extras8 (cubicGraph8 D) o = {(a, o), (a, a)} :=
    (eq_of_subset_of_card_le (fun e he => by
      simp only [mem_insert, mem_singleton] at he
      rcases he with rfl | rfl <;> exact mem_filter.mpr ⟨by assumption, hao⟩)
      (by rw [htwo, card_pair (fun h => hao (congrArg Prod.snd h).symm)])).symm
  have hG : cubicGraph8 D = fullRow8 o ∪ {(a, o), (a, a)} := by
    ext e; simp only [mem_union, fullRow8, mem_image, mem_univ, true_and, ← hpair, extras8, mem_filter]
    exact ⟨fun he => if h1 : e.1 = o then Or.inl ⟨e.2, Prod.ext h1.symm rfl⟩ else Or.inr ⟨he, h1⟩,
      fun h => h.elim (fun ⟨j, hj⟩ => hj ▸ hrow j) And.left⟩
  have hrow_a : rowSize (initialQExponents D) a = 2 := by
    have hset : rowSet (initialQExponents D) a = {o, a} := by
      ext j; have hm : (a, j) ∈ cubicGraph8 D ↔ j ∈ rowSet (initialQExponents D) a := by simp [cubicGraph8]
      rw [← hm, hG]; simp only [mem_union, fullRow8, mem_image, mem_univ, true_and, mem_insert,
        mem_singleton, Prod.mk.injEq, true_and]
      exact ⟨fun h => h.elim (fun ⟨_, h1, _⟩ => (hao h1.symm).elim) id, Or.inr⟩
    rw [rowSize, hset, card_pair hao.symm]
  have hprof : rowProfile (initialQExponents D) = [8, 2, 0, 0, 0, 0, 0, 0] := by
    have hfive := extracted_rank66_five_profiles D
    have ha_mem : 2 ∈ rowProfile (initialQExponents D) :=
      List.mem_map.mpr ⟨a, (List.mergeSort_perm _ _).mem_iff.mpr (List.mem_finRange a), hrow_a⟩
    simp only [w43FiveProfiles, List.mem_cons, List.not_mem_nil, or_false] at hfive
    rcases hfive with h | h | h | h | h
    · exact h
    · rw [h] at ha_mem; simp at ha_mem
    · rw [h] at hfull; simp at hfull
    · rw [h] at hfull; simp at hfull
    · rw [h] at hfull; simp at hfull
  obtain ⟨p, hp⟩ := Equiv.Perm.exists_extending_pair (![0, 1] : Fin 2 → Fin 8) (![o, a] : Fin 2 → Fin 8)
    (by decide) (fun i j h => by fin_cases i <;> fin_cases j <;> simp_all [hao.symm])
  have hp0 : p 0 = o := hp 0; have hp1 : p 1 = a := hp 1
  refine ⟨hprof, p, ?_⟩
  rw [hG, canonicalChart82Graph, image_union]
  have h1 : fullRow8 o = (fullRow8 0).image (fun e => (p e.1, p e.2)) := by
    ext e; simp only [fullRow8, image_image, mem_image, mem_univ, true_and]
    exact ⟨fun ⟨j, hj⟩ => ⟨p.symm j, by simp [hp0, hj]⟩, fun ⟨j, hj⟩ => ⟨p j, by simpa [hp0] using hj⟩⟩
  have h2 : ({(a, o), (a, a)} : Finset Arc8) = ({(1, 0), (1, 1)} : Finset Arc8).image (fun e => (p e.1, p e.2)) := by
    ext e; simp only [mem_image, mem_insert, mem_singleton]
    exact ⟨fun h => h.elim (fun h => ⟨(1, 0), Or.inl rfl, by simp [h, hp0, hp1]⟩)
        (fun h => ⟨(1, 1), Or.inr rfl, by simp [h, hp1]⟩),
      fun ⟨x, hx, h⟩ => hx.elim (fun hx => Or.inl (by simp [← h, hx, hp0, hp1]))
        (fun hx => Or.inr (by simp [← h, hx, hp1]))⟩
  rw [h1, h2]

/-- **Unconditional `(8,2)` Cubic Chart Extraction for `b₄ ≥ 31` (`M₄ ≥ 27`).** -/
theorem extracted_rank66_unique_chart82_of_b4_ge_31 (D : SaturatedTheoremKData 8 66)
    (h31 : 31 ≤ SexticEightW46QBound.idealDimension8 D 4) :
    rowProfile (initialQExponents D) = [8, 2, 0, 0, 0, 0, 0, 0] ∧
      ∃ p : Equiv.Perm (Fin 8),
        cubicGraph8 D = canonicalChart82Graph.image (fun e => (p e.1, p e.2)) :=
  fullRow_forces_unique_chart82_graph D (extracted_rank66_full_row_of_b4_ge_31 D h31)

end CubicProfileCover

/-! ### Section 3: Quartic `M₄` Range (`29 ≤ M₄ ≤ 32`) & Unique `M₄ = 32` Marked Chart -/

section UniqueM432Chart

private def isStdN (d : ℕ) (u : Monomial 8) : Prop := degree u = d ∧ standard u ∧ nonsquarefree u

/-- The standard nonsquarefree monomials of degree `d` as a `Finset (Monomial 8)`. -/
noncomputable def stdNMonomials (d : ℕ) : Finset (Monomial 8) := by
  classical exact (fullLayer 8 d).filter fun u => standard u ∧ nonsquarefree u

private theorem mem_stdNMonomials_iff (d : ℕ) {u : Monomial 8} : u ∈ stdNMonomials d ↔ isStdN d u := by
  classical simp only [stdNMonomials, mem_filter, mem_fullLayer, isStdN]

private theorem mem_N_iff_isStdN {d : ℕ} {u : Exponent} : u ∈ N d ↔ isStdN d u := by
  rw [N, mem_filter]; exact and_congr Finset.Nat.mem_antidiagonalTuple Iff.rfl

private theorem mem_survivors_gen {n : ℕ} {s : Finset (Monomial n)} {L : Set (Monomial n)}
    {u : Monomial n} : u ∈ survivors s L ↔ u ∈ s ∧ u ∉ L := by
  classical exact mem_filter

private theorem mem_Q_monoms_gen {n d : ℕ} {α : OrderedExp n d} :
    α ∈ Q_monoms n d ↔ ¬ isSquarefreeExp α := by
  classical simp [Q_monoms]

theorem card_stdNMonomials_eq_N (d : ℕ) : (stdNMonomials d).card = (N d).card :=
  card_bij (fun u _ => (u : Exponent))
    (fun _ hu => mem_N_iff_isStdN.mpr ((mem_stdNMonomials_iff d).mp hu)) (fun _ _ _ _ h => h)
    (fun u hu => ⟨u, (mem_stdNMonomials_iff d).mpr (mem_N_iff_isStdN.mp hu), rfl⟩)

private theorem nonstandard_cubic_mem_initialQ (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) {u : Monomial 8}
    (hdeg : degree u = 3) (hns : nonsquarefree u) (hnot : ¬ standard u) :
    u ∈ initialQExponents D := by
  obtain ⟨i, hi⟩ := hns; obtain ⟨j, hj⟩ := exists_arc_divisor u (by omega) i hi
  have heq : rowCubic i j = u := eq_of_le_of_degree_eq hj ((rowCubic_degree i j).trans hdeg.symm)
  rw [← heq]; apply hC i j
  by_cases hi2 : 2 ≤ i.val
  · exact Or.inl hi2
  · right; have hi01 : i = 0 ∨ i = 1 := by omega
    rcases hi01 with rfl | rfl
    · exfalso; apply hnot; refine ⟨fun k => ?_, fun h1 => ?_⟩
      · rw [← heq]; simp [rowCubic, zIndex_ne_zero k]; split_ifs <;> omega
      · rw [← heq] at h1; simp [rowCubic] at h1; split_ifs at h1 <;> omega
    · refine ⟨rfl, ?_⟩; by_contra hj2; apply hnot; refine ⟨fun k => ?_, fun _ k => ?_⟩
      · rw [← heq]; simp only [rowCubic, zIndex_ne_one k, ite_false, zero_add]; split_ifs <;> omega
      · rw [← heq]; simp only [rowCubic, zIndex_ne_one k, ite_false, zero_add]
        have hne : zIndex k ≠ j := fun h => by have := congrArg Fin.val h; simp [zIndex] at this; omega
        simp [hne]

private theorem exists_chart82_cubic_divisor {u : Monomial 8} (hdeg : degree u = 4)
    (hnot : ¬ standard u) :
    ∃ i j : Fin 8, (2 ≤ i.val ∨ (i = 1 ∧ 2 ≤ j.val)) ∧ rowCubic i j ≤ u := by
  unfold standard at hnot; push Not at hnot
  by_cases hz : ∃ i : Fin 6, 2 ≤ u (zIndex i)
  · obtain ⟨i, hi⟩ := hz; obtain ⟨j, hj⟩ := exists_arc_divisor u (by omega) (zIndex i) hi
    exact ⟨zIndex i, j, Or.inl (by simp [zIndex]), hj⟩
  · push Not at hz; obtain ⟨h1, i, hi⟩ := hnot (fun i => by have := hz i; omega)
    refine ⟨1, zIndex i, Or.inr ⟨rfl, by simp [zIndex]⟩, fun k => ?_⟩
    by_cases hk1 : k = 1; · subst hk1; simp [rowCubic, (zIndex_ne_one i).symm]; omega
    · by_cases hkz : k = zIndex i; · subst hkz; simp [rowCubic, zIndex_ne_one i]; omega
      · simp [rowCubic, hk1, hkz]

private theorem nonstandard_quartic_mem_initialQ (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) {u : Monomial 8}
    (hdeg : degree u = 4) (hnot : ¬ standard u) : u ∈ initialQExponents D := by
  obtain ⟨i, j, hij, hle⟩ := exists_chart82_cubic_divisor hdeg hnot
  exact initialQExponents_upperClosed D (hC i j hij) hle

/-- Under the `(8,2)` cubic chart, every surviving nonsquarefree quartic lies in `stdNMonomials 4`. -/
theorem chart82_survivors_deg4_subset_N4 (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) :
    ((survivors (fullLayer 8 4) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i)) ⊆
      stdNMonomials 4 := fun u hu => by
  rw [mem_filter, mem_survivors_gen, mem_fullLayer] at hu
  exact (mem_stdNMonomials_iff 4).mpr ⟨hu.1.1, by_contra fun hn => hu.1.2 (nonstandard_quartic_mem_initialQ D hC hu.1.1 hn), hu.2⟩

/-- Under the `(8,2)` cubic chart, the surviving nonsquarefree cubics equal `stdNMonomials 3`. -/
theorem chart82_survivors_deg3_eq_N3 (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) :
    ((survivors (fullLayer 8 3) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i)) =
      stdNMonomials 3 :=
  eq_of_subset_of_card_le (fun u hu => by
    rw [mem_filter, mem_survivors_gen, mem_fullLayer] at hu
    exact (mem_stdNMonomials_iff 3).mpr ⟨hu.1.1, by_contra fun hn => hu.1.2 (nonstandard_cubic_mem_initialQ D hC hu.1.1 hu.2 hn), hu.2⟩)
    (by rw [initialQ_survivors_eq_moduleDimension8, (extracted_rank66_full_balance D).1,
      card_stdNMonomials_eq_N, w49_standard_counts.1])

private theorem chart82_deg3_notMem_initialQ (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) {u : Monomial 8} (hu : isStdN 3 u) :
    u ∉ initialQExponents D := by
  have hmem : u ∈ (survivors (fullLayer 8 3) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i) := by
    rw [chart82_survivors_deg3_eq_N3 D hC]; exact (mem_stdNMonomials_iff 3).mpr hu
  rw [mem_filter, mem_survivors_gen] at hmem; exact hmem.1.2

/-- **Upper Bound `M₄ ≤ 32` (`b₄ ≤ 36`):** Immediate under the `(8,2)` cubic chart (`|N 4| = 32`). -/
theorem chart82_M4_le_32 (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) :
    moduleDimension8 D 4 ≤ 32 ∧ SexticEightW46QBound.idealDimension8 D 4 ≤ 36 := by
  have hM4 : moduleDimension8 D 4 ≤ 32 := by
    rw [← initialQ_survivors_eq_moduleDimension8 D 4, ← w49_standard_counts.2.1, ← card_stdNMonomials_eq_N]
    exact card_le_card (chart82_survivors_deg4_subset_N4 D hC)
  have hb4 := (extracted_rank66_full_balance D).2.1; exact ⟨hM4, by omega⟩

/-- **Quartic Range `29 ≤ M₄ ≤ 32` (`33 ≤ b₄ ≤ 36`):** Under `IsChart82` and `33 ≤ b₄`. -/
theorem chart82_M4_range_of_b4_ge_33 (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (h33 : 33 ≤ SexticEightW46QBound.idealDimension8 D 4) :
    29 ≤ moduleDimension8 D 4 ∧ moduleDimension8 D 4 ≤ 32 ∧
    33 ≤ SexticEightW46QBound.idealDimension8 D 4 ∧ SexticEightW46QBound.idealDimension8 D 4 ≤ 36 := by
  obtain ⟨hM4, hb4⟩ := chart82_M4_le_32 D hC; have hbal := (extracted_rank66_full_balance D).2.1; omega

/-- **`M₄ = 32` Forces Zero Extra Quartic `Q`-Deletions:** Every standard nonsquarefree quartic
in `stdNMonomials 4` survives modulo `in(I ∩ Q)`. -/
theorem chart82_M4_eq_32_survivors_eq_N4 (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (hM4 : moduleDimension8 D 4 = 32) :
    ((survivors (fullLayer 8 4) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i)) =
      stdNMonomials 4 :=
  eq_of_subset_of_card_le (chart82_survivors_deg4_subset_N4 D hC)
    (by rw [initialQ_survivors_eq_moduleDimension8, hM4, card_stdNMonomials_eq_N, w49_standard_counts.2.1])

private theorem chart82_M4_eq_32_notMem_initialQ (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (hM4 : moduleDimension8 D 4 = 32)
    {u : Monomial 8} (hu : isStdN 4 u) : u ∉ initialQExponents D := by
  have hmem : u ∈ (survivors (fullLayer 8 4) (initialQExponents D)).filter (fun m => ∃ i, 2 ≤ m i) := by
    rw [chart82_M4_eq_32_survivors_eq_N4 D hC hM4]; exact (mem_stdNMonomials_iff 4).mpr hu
  rw [mem_filter, mem_survivors_gen] at hmem; exact hmem.1.2

private theorem exists_step_of_rowCubic_le {u : Monomial 8} (hu : degree u = 4) {i j : Fin 8}
    (hle : rowCubic i j ≤ u) : ∃ k : Fin 8, u = fun t => rowCubic i j t + if t = k then 1 else 0 := by
  have hdiff : ∑ t : Fin 8, (u t - rowCubic i j t) = 1 := by
    have hadd := sum_congr rfl fun t (_ : t ∈ univ) => Nat.sub_add_cancel (hle t)
    rw [sum_add_distrib] at hadd; change _ + degree (rowCubic i j) = degree u at hadd
    rw [rowCubic_degree, hu] at hadd; omega
  obtain ⟨k, _, hk⟩ : ∃ k ∈ (univ : Finset (Fin 8)), u k - rowCubic i j k ≠ 0 := by
    by_contra hall; push Not at hall; rw [sum_eq_zero hall] at hdiff; omega
  have hk1 : u k - rowCubic i j k = 1 := by
    have := single_le_sum (f := fun t => u t - rowCubic i j t) (fun _ _ => Nat.zero_le _) (mem_univ k); omega
  refine ⟨k, funext fun t => ?_⟩
  by_cases htk : t = k
  · subst htk; simp only [ite_true]; have hlet : rowCubic i j t ≤ u t := hle t; omega
  · rw [← add_sum_erase _ _ (mem_univ k)] at hdiff
    have h0 := single_le_sum (f := fun x => u x - rowCubic i j x) (fun _ _ => Nat.zero_le _)
      (mem_erase.mpr ⟨htk, mem_univ t⟩)
    have hlet : rowCubic i j t ≤ u t := hle t; simp only [htk, ite_false, add_zero]; omega

/-- **`M₄ = 32` Exact Quartic `Q`-Ideal Identity (`(I ∩ Q)₄ = C₄`):**
When `moduleDimension8 D 4 = 32`, the degree-4 piece of `I ∩ Q` equals the degree-1 prolongation
of the cubic piece `I₃` — zero extra quartic `Q`-generators! -/
theorem chart82_M4_eq_32_quartic_Q_eq_cubic_prolongation (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (hM4 : moduleDimension8 D 4 = 32) :
    (⨆ j : Fin 8, (D.fullI 3).map (mulCoordinate j)) = D.fullI 4 ⊓ Q (K := ℂ) 8 4 := by
  let C4 : Submodule ℂ (HomogPoly (K := ℂ) 8 4) := ⨆ j : Fin 8, (D.fullI 3).map (mulCoordinate j)
  have hle : C4 ≤ D.fullI 4 ⊓ Q (K := ℂ) 8 4 :=
    iSup_le fun j => Submodule.map_le_iff_le_comap.mpr fun p hp =>
      ⟨D.fullGraded 3 j p hp, Q_mulCoordinate j p (extracted_cubic_le_Q_eight D hp)⟩
  have hlead_sub : leadingIndices (D.fullI 4 ⊓ Q (K := ℂ) 8 4) ⊆ leadingIndices C4 := fun α hα => by
    have hαQ : α ∈ Q_monoms 8 4 := by
      have := leadingIndices_mono (inf_le_right : D.fullI 4 ⊓ Q (K := ℂ) 8 4 ≤ Q (K := ℂ) 8 4) hα
      rwa [Q, leadingIndices_coordinateSpace] at this
    have hnotstd : ¬ standard (exponentVector α) := fun hs =>
      chart82_M4_eq_32_notMem_initialQ D hC hM4
        ⟨exponentVector_degree α, hs, (exponentVector_inQ α).mpr ((mem_Q_monoms_gen (n := 8) (d := 4)).mp hαQ)⟩
        ⟨4, α, hα, rfl⟩
    obtain ⟨i, j, hij, hrc⟩ := exists_chart82_cubic_divisor (exponentVector_degree α) hnotstd
    obtain ⟨k, heq⟩ := exists_step_of_rowCubic_le (exponentVector_degree α) hrc
    let β : OrderedExp 8 3 :=
      ⟨fun t => ⟨rowCubic i j t, by dsimp [rowCubic]; split_ifs <;> omega⟩, rowCubic_degree i j⟩
    have hmul_eq : mulExponent k β = α :=
      exponentVector_injective (funext fun t => by simpa [exponentVector, mulExponent, β] using (congrFun heq t).symm)
    obtain ⟨p, hp, hpβ, hmax⟩ := (mem_leadingIndices (D.fullI 3) β).mp
      (leadingIndices_mono inf_le_left ((exponentVector_mem_initialExponents _ β).mp (hC i j hij)))
    refine (mem_leadingIndices C4 α).mpr ⟨mulCoordinate k p, Submodule.mem_iSup_of_mem k ⟨p, hp, rfl⟩, ?_, ?_⟩
    · rw [← hmul_eq]; change (∑ γ : OrderedExp 8 3, if mulExponent k γ = mulExponent k β then p γ else 0) ≠ 0
      rw [sum_eq_single β (fun γ _ hne => by simp [(mulExponent_strictMono k).injective.ne hne]) (by simp)]
      simpa using hpβ
    · intro δ hδ; change (∑ γ : OrderedExp 8 3, if mulExponent k γ = δ then p γ else 0) = 0
      refine sum_eq_zero fun γ _ => ?_; split_ifs with hm
      · apply hmax γ; rw [← hmul_eq, ← hm] at hδ; exact (mulExponent_strictMono k).lt_iff_lt.mp hδ
      · rfl
  exact Submodule.eq_of_le_of_finrank_le hle (by
    rw [← leadingMonomials_card_eq_finrank, ← leadingMonomials_card_eq_finrank]; exact card_le_card hlead_sub)

/-- The `ℂ`-linear span of the standard nonsquarefree monomials `N d` inside `MvPolynomial (Fin 8) ℂ`. -/
noncomputable def stdNSubspace8 (d : ℕ) : Submodule ℂ (MvPolynomial (Fin 8) ℂ) :=
  Submodule.span ℂ ((fun a => monomial (Finsupp.equivFunOnFinite.symm a) (1 : ℂ)) '' (N d : Set Exponent))

/-- Degree-1 prolongation `S₁ K₃` inside `MvPolynomial (Fin 8) ℂ`. -/
noncomputable def deg1Mul8 (K3 : Submodule ℂ (MvPolynomial (Fin 8) ℂ)) :
    Submodule ℂ (MvPolynomial (Fin 8) ℂ) :=
  ⨆ j : Fin 8, K3.map (LinearMap.mulLeft ℂ (X j))

/-- The unique marked `M₄ = 32` cubic chart extracted from `D : SaturatedTheoremKData 8 66`. -/
structure ExtractedM432Chart (D : SaturatedTheoremKData 8 66) where
  tail0 : Fin 6 → MvPolynomial (Fin 8) ℂ
  tail1 : Fin 6 → MvPolynomial (Fin 8) ℂ
  tailZ : Fin 6 → Fin 6 → MvPolynomial (Fin 8) ℂ
  tailH : Fin 6 → MvPolynomial (Fin 8) ℂ
  tail0_mem : ∀ i, tail0 i ∈ stdNSubspace8 3
  tail1_mem : ∀ i, tail1 i ∈ stdNSubspace8 3
  tailZ_mem : ∀ j i, tailZ j i ∈ stdNSubspace8 3
  tailH_mem : ∀ i, tailH i ∈ stdNSubspace8 3
  f0_mem_ideal : ∀ i, y0 * z i ^ 2 - tail0 i ∈ fullPolyIdeal D.fullI D.fullGraded
  f1_mem_ideal : ∀ i, y1 * z i ^ 2 - tail1 i ∈ fullPolyIdeal D.fullI D.fullGraded
  fz_mem_ideal : ∀ j i, z j * z i ^ 2 - tailZ j i ∈ fullPolyIdeal D.fullI D.fullGraded
  h_mem_ideal : ∀ i, y1 ^ 2 * z i - tailH i ∈ fullPolyIdeal D.fullI D.fullGraded
  no_quartic_deletion :
    ∀ p : MvPolynomial (Fin 8) ℂ,
      p ∈ deg1Mul8 (Submodule.span ℂ
        (Set.range (fun i => y0 * z i ^ 2 - tail0 i) ∪
         Set.range (fun i => y1 * z i ^ 2 - tail1 i) ∪
         Set.range (fun ji : Fin 6 × Fin 6 => z ji.1 * z ji.2 ^ 2 - tailZ ji.1 ji.2) ∪
         Set.range (fun i => y1 ^ 2 * z i - tailH i))) →
      p ∈ stdNSubspace8 4 → p = 0

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem decode_mem_stdNSubspace8 {d : ℕ} (v : HomogPoly (K := ℂ) 8 d)
    (hv : ∀ α, v α ≠ 0 → isStdN d (exponentVector α)) :
    homogeneousDecode 8 d v ∈ stdNSubspace8 d := by
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
  refine Submodule.sum_mem _ fun α _ => ?_
  by_cases h0 : v α = 0; · simp [h0]
  · rw [show expDegToFinsupp α = Finsupp.equivFunOnFinite.symm (exponentVector α) from
      Finsupp.ext fun i => by simp [expDegToFinsupp, exponentVector],
      show monomial (Finsupp.equivFunOnFinite.symm (exponentVector α)) (v α) =
        v α • monomial (Finsupp.equivFunOnFinite.symm (exponentVector α)) (1 : ℂ) by
          rw [smul_monomial, smul_eq_mul, mul_one]]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨exponentVector α, mem_N_iff_isStdN.mpr (hv α h0), rfl⟩)

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem stdNSubspace8_eq_decode {d : ℕ} {p : MvPolynomial (Fin 8) ℂ}
    (hp : p ∈ stdNSubspace8 d) :
    ∃ v : HomogPoly (K := ℂ) 8 d, homogeneousDecode 8 d v = p ∧ v ∈ Q (K := ℂ) 8 d ∧
      ∀ α, v α ≠ 0 → isStdN d (exponentVector α) := by
  refine Submodule.span_induction ?_ ⟨0, map_zero _, Submodule.zero_mem _, fun _ h => (h rfl).elim⟩
    (by rintro _ _ _ _ ⟨v1, rfl, hq1, hn1⟩ ⟨v2, rfl, hq2, hn2⟩
        exact ⟨v1 + v2, map_add _ _ _, (Q (K := ℂ) 8 d).add_mem hq1 hq2, fun α hα =>
          if h1 : v1 α = 0 then hn2 α (by simpa [h1] using hα) else hn1 α h1⟩)
    (by rintro c _ _ ⟨v, rfl, hq, hn⟩
        exact ⟨c • v, map_smul _ _ _, (Q (K := ℂ) 8 d).smul_mem c hq, fun α hα => hn α (right_ne_zero_of_mul hα)⟩) hp
  rintro _ ⟨a, ha, rfl⟩
  have ha' : isStdN d a := mem_N_iff_isStdN.mp (Finset.mem_coe.mp ha)
  let α : OrderedExp 8 d := ⟨fun i => ⟨a i, by
    have := single_le_sum (f := a) (fun _ _ => Nat.zero_le _) (mem_univ i)
    have hd : ∑ j, a j = d := ha'.1; omega⟩, ha'.1⟩
  refine ⟨Pi.single α (1 : ℂ), ?_, fun β hβ => Pi.single_eq_of_ne (fun h : β = α => hβ
      ((mem_Q_monoms_gen (n := 8) (d := d)).mpr ((exponentVector_inQ _).mp (h ▸ ha'.2.2)))) 1,
    fun β hβ => by have : β = α := by_contra fun hne => hβ (Pi.single_eq_of_ne hne 1); exact this ▸ ha'⟩
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sum_eq_single α (fun β _ hne => by simp [Pi.single_eq_of_ne hne]) (by simp), Pi.single_eq_same]
  exact congrArg (fun e => monomial e (1 : ℂ)) (Finsupp.ext fun i => by simp [expDegToFinsupp, α])

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp in
private theorem decode_single_sub_mem {D : SaturatedTheoremKData 8 66} (i j : Fin 8)
    (α : OrderedExp 8 3) (hα : exponentVector α = rowCubic i j) (v p t : HomogPoly (K := ℂ) 8 3)
    (hv : ∀ β, v β = if β = α then 1 else 0) (hp : p ∈ D.fullI 3) (hpt : p + t = v) :
    (X j : MvPolynomial (Fin 8) ℂ) * X i ^ 2 - homogeneousDecode 8 3 t ∈
      fullPolyIdeal D.fullI D.fullGraded := by
  classical
  have hdec : homogeneousDecode 8 3 v = (X j : MvPolynomial (Fin 8) ℂ) * X i ^ 2 := by
    simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk]
    rw [sum_eq_single α (fun β _ hne => by rw [hv β, ite_eq_right hne, map_zero]) (by simp),
      hv α, ite_eq_left rfl, X_pow_eq_monomial, X, monomial_mul_monomial, one_mul]
    refine congrArg (fun e => monomial e (1 : ℂ)) (Finsupp.ext fun k => ?_)
    change exponentVector α k = ((Finsupp.single j 1 + Finsupp.single i 2 : Fin 8 →₀ ℕ) k)
    rw [congrFun hα k, rowCubic, Finsupp.add_apply, Finsupp.single_apply, Finsupp.single_apply, add_comm]
    simp only [eq_comm]
  rw [← hdec, ← map_sub, fullPolyIdeal_realizes, show v - t = p by rw [← hpt, add_sub_cancel_right]]
  exact hp

private noncomputable def stdN3Ordered : Finset (OrderedExp 8 3) := by
  classical exact (Q_monoms 8 3).filter fun α => isStdN 3 (exponentVector α)

private theorem mem_stdN3Ordered {α : OrderedExp 8 3} :
    α ∈ stdN3Ordered ↔ α ∈ Q_monoms 8 3 ∧ isStdN 3 (exponentVector α) := by
  classical exact mem_filter

private theorem stdN3Ordered_card : stdN3Ordered.card = 10 := by
  classical
  have himg : stdN3Ordered.image exponentVector = stdNMonomials 3 := by
    ext u; simp only [mem_image, mem_stdN3Ordered, mem_stdNMonomials_iff]
    refine ⟨fun ⟨_, ⟨_, hN⟩, h⟩ => h ▸ hN, fun hu => ?_⟩
    let α : OrderedExp 8 3 := ⟨fun i => ⟨u i, by
      have := single_le_sum (f := u) (fun _ _ => Nat.zero_le _) (mem_univ i)
      have hd : ∑ j, u j = 3 := hu.1; omega⟩, hu.1⟩
    exact ⟨α, ⟨(mem_Q_monoms_gen (n := 8) (d := 3)).mpr ((exponentVector_inQ α).mp hu.2.2), hu⟩, rfl⟩
  rw [← card_image_of_injective stdN3Ordered exponentVector_injective, himg,
    card_stdNMonomials_eq_N, w49_standard_counts.1]

/-- **Zero Quartic Deletions in `MvPolynomial (Fin 8) ℂ`:** When `M₄ = 32` on the `(8,2)` chart,
no nonzero element of `fullPolyIdeal D.fullI D.fullGraded` lies in `stdNSubspace8 4`. -/
theorem chart82_M4_eq_32_no_quartic_deletion (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (hM4 : moduleDimension8 D 4 = 32)
    {p : MvPolynomial (Fin 8) ℂ} (hpI : p ∈ fullPolyIdeal D.fullI D.fullGraded)
    (hpN : p ∈ stdNSubspace8 4) : p = 0 := by
  obtain ⟨v, rfl, hvQ, hvN⟩ := stdNSubspace8_eq_decode hpN
  have hvI : v ∈ D.fullI 4 := (fullPolyIdeal_realizes D.fullI D.fullGraded 4 v).mp hpI
  by_contra hne
  obtain ⟨α, hα0, hmax⟩ := exists_leading_coordinate v (fun h => hne (by subst h; exact map_zero _))
  exact chart82_M4_eq_32_notMem_initialQ D hC hM4 (hvN α hα0)
    ⟨4, α, (mem_leadingIndices _ _).mpr ⟨v, ⟨hvI, hvQ⟩, hα0, hmax⟩, rfl⟩

/-- **Unique `M₄ = 32` Marked Chart Extraction:** Every `D : SaturatedTheoremKData 8 66` on the
`(8,2)` cubic chart with `moduleDimension8 D 4 = 32` yields an `ExtractedM432Chart D`. -/
theorem exists_extracted_m4_32_chart (D : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents D)) (hM4 : moduleDimension8 D 4 = 32) :
    Nonempty (ExtractedM432Chart D) := by
  have hstd3_le : coordinateSpace (K := ℂ) stdN3Ordered ≤ Q (K := ℂ) 8 3 :=
    fun _ hv α hα => hv α fun hmem => hα (mem_stdN3Ordered.mp hmem).1
  have hdisj : Disjoint (D.fullI 3) (coordinateSpace (K := ℂ) stdN3Ordered) := by
    rw [disjoint_iff]; apply le_antisymm ?_ bot_le; intro v hv; change v = 0; by_contra hv0
    obtain ⟨α, hα0, hmax⟩ := exists_leading_coordinate v hv0
    exact chart82_deg3_notMem_initialQ D hC
      (mem_stdN3Ordered.mp (by by_contra hn; exact hα0 (hv.2 α hn))).2
      ⟨3, α, (mem_leadingIndices _ _).mpr ⟨v, ⟨hv.1, hstd3_le hv.2⟩, hα0, hmax⟩, rfl⟩
  have hsplit : D.fullI 3 ⊔ coordinateSpace (K := ℂ) stdN3Ordered = Q (K := ℂ) 8 3 := by
    apply Submodule.eq_of_le_of_finrank_le (sup_le (extracted_cubic_le_Q_eight D) hstd3_le)
    have hsup := Submodule.finrank_sup_add_finrank_inf_eq (D.fullI 3) (coordinateSpace (K := ℂ) stdN3Ordered)
    have hstd3_dim : Module.finrank ℂ (coordinateSpace (K := ℂ) stdN3Ordered) = 10 := by
      rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace, stdN3Ordered_card]
    have hquot := ((D.fullI 3).comap (Q (K := ℂ) 8 3).subtype).finrank_quotient_add_finrank
    have hI3_eq : Module.finrank ℂ ((D.fullI 3).comap (Q (K := ℂ) 8 3).subtype) =
        Module.finrank ℂ (D.fullI 3) :=
      (Submodule.comapSubtypeEquivOfLe (extracted_cubic_le_Q_eight D)).finrank_eq
    have hM3 : Module.finrank ℂ (Q (K := ℂ) 8 3 ⧸ (D.fullI 3).comap (Q (K := ℂ) 8 3).subtype) = 10 :=
      (extracted_rank66_full_balance D).1
    rw [hdisj.eq_bot, finrank_bot, add_zero, hstd3_dim] at hsup
    rw [hI3_eq, hM3] at hquot; omega
  have hex_tail : ∀ i j : Fin 8, ∃ t : MvPolynomial (Fin 8) ℂ, t ∈ stdNSubspace8 3 ∧
      (X j : MvPolynomial (Fin 8) ℂ) * X i ^ 2 - t ∈ fullPolyIdeal D.fullI D.fullGraded := fun i j => by
    let α : OrderedExp 8 3 :=
      ⟨fun k => ⟨rowCubic i j k, by dsimp [rowCubic]; split_ifs <;> omega⟩, rowCubic_degree i j⟩
    have hvQ : (Pi.single α (1 : ℂ) : HomogPoly (K := ℂ) 8 3) ∈ Q (K := ℂ) 8 3 := fun β hβ =>
      Pi.single_eq_of_ne (fun h => hβ ((mem_Q_monoms_gen (n := 8) (d := 3)).mpr
        ((exponentVector_inQ _).mp ⟨i, by rw [h]; simp [exponentVector, α, rowCubic]⟩))) 1
    rw [← hsplit, Submodule.mem_sup] at hvQ; obtain ⟨p, hp, t, ht, hpt⟩ := hvQ
    exact ⟨homogeneousDecode 8 3 t,
      decode_mem_stdNSubspace8 t fun β hβ => (mem_stdN3Ordered.mp (by by_contra hn; exact hβ (ht β hn))).2,
      decode_single_sub_mem i j α rfl (Pi.single α (1 : ℂ)) p t
        (fun β => by by_cases h : β = α <;> simp [h]) hp hpt⟩
  choose tail0 htail0_mem htail0_I using fun i : Fin 6 => hex_tail (zIndex i) 0
  choose tail1 htail1_mem htail1_I using fun i : Fin 6 => hex_tail (zIndex i) 1
  choose tailZ htailZ_mem htailZ_I using fun j i : Fin 6 => hex_tail (zIndex i) (zIndex j)
  choose tailH htailH_mem htailH_I using fun i : Fin 6 => hex_tail 1 (zIndex i)
  refine ⟨⟨tail0, tail1, tailZ, tailH, htail0_mem, htail1_mem, htailZ_mem, htailH_mem,
    htail0_I, htail1_I, htailZ_I, fun i => by simpa [y1, z, mul_comm] using htailH_I i, fun p hp_deg1 hpN4 => ?_⟩⟩
  have hK3_le : Submodule.span ℂ
      (Set.range (fun i => y0 * z i ^ 2 - tail0 i) ∪ Set.range (fun i => y1 * z i ^ 2 - tail1 i) ∪
       Set.range (fun ji : Fin 6 × Fin 6 => z ji.1 * z ji.2 ^ 2 - tailZ ji.1 ji.2) ∪
       Set.range (fun i => y1 ^ 2 * z i - tailH i)) ≤
      (fullPolyIdeal D.fullI D.fullGraded).restrictScalars ℂ := Submodule.span_le.mpr fun _ hx => by
    rcases hx with (((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨⟨j, i⟩, rfl⟩) | ⟨i, rfl⟩)
    · exact htail0_I i
    · exact htail1_I i
    · exact htailZ_I j i
    · simpa [y1, z, mul_comm] using htailH_I i
  exact chart82_M4_eq_32_no_quartic_deletion D hC hM4
    ((iSup_le fun j => Submodule.map_le_iff_le_comap.mpr fun q hq =>
      (fullPolyIdeal D.fullI D.fullGraded).mul_mem_left (X j) (hK3_le hq) :
      deg1Mul8 _ ≤ (fullPolyIdeal D.fullI D.fullGraded).restrictScalars ℂ) hp_deg1) hpN4

end UniqueM432Chart

end WaringEsymm4.SexticEightW43CubicCover
