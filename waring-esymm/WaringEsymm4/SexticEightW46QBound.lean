module

public import WaringEsymm4.SexticEightW48ThreeAnnihilator
public import WaringEsymm4.InitialIdealAndLocalSaturationBridge
import WaringEsymm4.SexticEightGe66
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.Tactic.Linarith

/-!
# W46: Binary Monomial Exclusion (deg ≤ 7) and All-Coefficient Quintic Q-Bound

Formalizes audited Astra W46 §§2 & 4 (`Audit #67` PASS) for `σ_{6,8}`:

1. **Binary monomial exclusion through degree 7 (W46 §2):**
   In the `(8,2)` cubic chart `C` (standard nonsquarefree cubics `y₀² y_j`, `y₀ y₁²`, `y₁³`),
   no binary monomial `y₀ᵃ y₁ᵇ` with `a + b ≤ 7` belongs to `in(I)` or `in(I ∩ Q)` for any
   border-apolar ideal `S : SaturatedTheoremKData 8 r` with `r ≤ 71` (in particular `r = 66`).
2. **All-coefficient quintic Q-bound (W46 §4):**
   Over any `[Field K] [CharZero K]` (in particular `ℂ`), proves bijectivity of `Z² : D₂ → D₄`,
   the initial-shadow bound `delta (dim H) ≤ dim (D₁ H)`, rank-nullity on `W = ker(Z² : D₃ → D₅)`,
   and the weight-layer bound `dim Pi0 + delta (dim F) + 2 * dim F ≤ dim U` (and
   `p₀ + delta (32 - M₄) + 2 * (32 - M₄) ≤ 58 - b₅`).
3. **Numerical & algebraic consequences:**
   Excludes `(31, 35, 48)`, `(30, 34, 46)`, `(30, 34, 47)` directly from the W46 Q-bound, and
   supplies the `hQ` hypothesis of `SexticEightFourLayerShadow.admissible` and
   `SexticEightW48ThreeAnnihilator.admissible_w48`.
-/

@[expose] public section
namespace WaringEsymm4.SexticEightW46QBound

open Finset MvPolynomial BorderApolarity QModule QuinticExact78910
open FormulaFourProfileCapacity SexticNineUnconditional94
open InitialIdealAndLocalSaturationBridge
open SexticEightFourLayerShadow SexticEightW48ThreeAnnihilator
open scoped BigOperators

/-! ### Section 1: Exact Hilbert Bookkeeping & Binary Exclusion Through Degree 7 (W46 §2) -/

section BinaryExclusion

/-- The six `z`-coordinates inside `Fin 8`, disjoint from `y₀ = 0` and `y₁ = 1`. -/
def zCoord (i : Fin 6) : Fin 8 := ⟨i.val + 2, by omega⟩

/-- The `(8,2)` cubic chart: every nonsquarefree cubic other than `y₀² y_j`, `y₀ y₁²`, `y₁³`
lies in the initial ideal `L`. -/
def IsChart82 (L : Set (Monomial 8)) : Prop :=
  ∀ i j : Fin 8, (2 ≤ i.val ∨ (i = 1 ∧ 2 ≤ j.val)) → rowCubic i j ∈ L

/-- A monomial in `Fin 8 → ℕ` is binary if it involves only `y₀` and `y₁`. -/
def IsBinary8 (b : Monomial 8) : Prop :=
  ∀ i : Fin 8, 2 ≤ i.val → b i = 0

/-- The exact Hilbert plateau begins in degree 3 for `n = 8` and `r ≤ 71`. -/
theorem extracted_hilbert_eq_rank_eight {r : ℕ} (S : SaturatedTheoremKData 8 r)
    (hr : r ≤ 71) {d : ℕ} (hd : 3 ≤ d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ S.fullI d) = r := by
  rw [S.hilbert, min_eq_left]
  have hc : 71 ≤ Fintype.card (OrderedExp 8 3) := by
    have h := cubic_card_lower 8; norm_num [Nat.choose] at h; omega
  exact hr.trans (hc.trans (orderedExp_card_mono (by decide) hd))

/-- Dimensions of `Q/(I ∩ Q)`, `S/(I + Q)`, and `(I + Q)/Q` in degree `d` for `n = 8`. -/
noncomputable def moduleDimension8 {r : ℕ} (S : SaturatedTheoremKData 8 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (Q (K := ℂ) 8 d ⧸ (S.fullI d).comap (Q (K := ℂ) 8 d).subtype)

noncomputable def squarefreeDimension8 {r : ℕ} (S : SaturatedTheoremKData 8 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ (S.fullI d ⊔ Q (K := ℂ) 8 d))

noncomputable def idealDimension8 {r : ℕ} (S : SaturatedTheoremKData 8 r) (d : ℕ) : ℕ :=
  Nat.choose 8 d - squarefreeDimension8 S d

theorem squarefreeDimension8_le_choose {r : ℕ} (S : SaturatedTheoremKData 8 r) (d : ℕ) :
    squarefreeDimension8 S d ≤ Nat.choose 8 d := by
  have h := Submodule.finrank_mono
    (show Q (K := ℂ) 8 d ≤ S.fullI d ⊔ Q (K := ℂ) 8 d from le_sup_right)
  have hQ := (Q (K := ℂ) 8 d).finrank_quotient_add_finrank
  have hS := (S.fullI d ⊔ Q (K := ℂ) 8 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ; unfold squarefreeDimension8; omega

theorem extracted_balance_eight {r : ℕ} (S : SaturatedTheoremKData 8 r)
    (hr : r ≤ 71) {d : ℕ} (hd : 3 ≤ d) :
    r + idealDimension8 S d = Nat.choose 8 d + moduleDimension8 S d := by
  have h := sqfreeQuotientDim_add_qQuotientDim (N := d) le_rfl (fun m => S.fullI m.val)
  change squarefreeDimension8 S d + moduleDimension8 S d =
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 d ⧸ S.fullI d) at h
  rw [extracted_hilbert_eq_rank_eight S hr hd] at h
  have hb := Nat.sub_add_cancel (squarefreeDimension8_le_choose S d)
  change idealDimension8 S d + squarefreeDimension8 S d = Nat.choose 8 d at hb; omega

theorem extracted_cubic_le_Q_eight {r : ℕ} (S : SaturatedTheoremKData 8 r) :
    S.fullI 3 ≤ Q (K := ℂ) 8 3 := by
  rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (by decide) (by decide)]
  exact fun p hp => (mem_apolarIdeal_iff _ p).mpr (S.apolar 3 (by decide) p hp)

/-- Exact rank-66 Hilbert relations: `M₃ = 10`, `b₄ = M₄ + 4`, `M₅ = b₅ + 10`
(hence `68 - M₅ = 58 - b₅`), and `M₆ = b₆ + 38`. -/
theorem extracted_rank66_dimensions (S : SaturatedTheoremKData 8 66) :
    moduleDimension8 S 3 = 10 ∧
    idealDimension8 S 4 = moduleDimension8 S 4 + 4 ∧
    moduleDimension8 S 5 = idealDimension8 S 5 + 10 ∧
    68 - moduleDimension8 S 5 = 58 - idealDimension8 S 5 ∧
    moduleDimension8 S 6 = idealDimension8 S 6 + 38 := by
  have h3 := extracted_balance_eight S (by decide) (d := 3) le_rfl
  have h4 := extracted_balance_eight S (by decide) (d := 4) (by decide)
  have h5 := extracted_balance_eight S (by decide) (d := 5) (by decide)
  have h6 := extracted_balance_eight S (by decide) (d := 6) (by decide)
  have hi3 : idealDimension8 S 3 = 0 := by
    have he : squarefreeDimension8 S 3 = Nat.choose 8 3 := by
      unfold squarefreeDimension8
      rw [sup_eq_right.mpr (extracted_cubic_le_Q_eight S), finrank_quotient_Q_eq_choose]
    simp [idealDimension8, he]
  rw [hi3] at h3; norm_num [Nat.choose] at h3 h4 h5 h6; omega

/-- Saturation-transfer contradiction for `σ_{6,8}`: `H(S/J, 6) ≥ r` with `r ≤ 71` forces `72 ≤ r`. -/
theorem extracted_exclusion_of_saturated_six_bound_eight {r : ℕ}
    (S : SaturatedTheoremKData 8 r) (hr : r ≤ 71)
    (hlower : r ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece S.J 6 S.hN)) : False := by
  have hle : degPiece S.I 6 S.hN ≤ degPiece S.J 6 S.hN := fun p hp =>
    le_coordinateSaturation _ ((fullPolyIdeal_realizes S.fullI S.fullGraded 6 p).mpr hp)
  have hI := (degPiece S.I 6 S.hN).finrank_quotient_add_finrank
  have hJ := (degPiece S.J 6 S.hN).finrank_quotient_add_finrank
  have h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece S.I 6 S.hN) = r :=
    extracted_hilbert_eq_rank_eight S hr (by decide)
  have he : degPiece S.I 6 S.hN = degPiece S.J 6 S.hN :=
    Submodule.eq_of_le_of_finrank_le hle (by omega)
  have hap : ∀ p ∈ degPiece S.J 6 S.hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0 := by rw [← he]; exact S.apolar 6 le_rfl
  have h72 := even_apolar_saturated_lower_bound_sigma68 S.hN S.J
    (polyIdealPiece_graded (saturatedIdeal S)) hap S.c S.quadric
  have hbound := extracted_saturated_hilbert_le S ⟨5, by have := S.hN; omega⟩
  change Module.finrank ℂ
    (HomogPoly (K := ℂ) 8 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ≤ r at hbound
  have : 72 ≤ r := h72.trans hbound; omega

private def dehom8 (a : Fin 8) (u : Monomial 8) : Monomial 8 :=
  fun i => if i = a then 0 else u i

private theorem degree_dehom8 (a : Fin 8) (u : Monomial 8) :
    degree (dehom8 a u) + u a = degree u := by
  classical
  have he : u = fun i => dehom8 a u i + if i = a then u a else 0 := by
    funext i; by_cases hi : i = a <;> simp [dehom8, hi]
  conv_rhs => rw [he]
  simp [degree, Finset.sum_add_distrib]

private def homog6 (c : Fin 8) (u : Monomial 8) : Monomial 8 :=
  fun i => if i = c then 6 - degree (dehom8 c u) else u i

private theorem homog6_spec (c : Fin 8) {D : ℕ} (hD : 6 ≤ D) (u : Monomial 8)
    (hdu : degree u = D) (hloc : degree (dehom8 c u) ≤ 6) :
    degree (homog6 c u) = 6 ∧ ∀ i, u i = homog6 c u i + if i = c then D - 6 else 0 := by
  classical
  have hde := degree_dehom8 c u
  refine ⟨?_, fun i => ?_⟩
  · have heq : homog6 c u = fun i => dehom8 c u i + if i = c then 6 - degree (dehom8 c u) else 0 := by
      funext i; by_cases hi : i = c <;> simp [homog6, dehom8, hi]
    rw [heq]; simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
    change degree (dehom8 c u) + (6 - degree (dehom8 c u)) = 6; omega
  · by_cases hi : i = c
    · subst hi; simp only [homog6, ite_true]; omega
    · simp [homog6, hi]

private def compress82 (u : Monomial 8) : Monomial 8 :=
  if 8 ≤ u 0 then homog6 0 u else homog6 1 u

private theorem binary_deg_eq_add {b : Monomial 8} (hb : IsBinary8 b) : b 0 + b 1 = degree b := by
  change b 0 + b 1 = ∑ i : Fin 8, b i; rw [Fin.sum_univ_eight]
  simp [hb 2 (by decide), hb 3 (by decide), hb 4 (by decide),
    hb 5 (by decide), hb 6 (by decide), hb 7 (by decide)]

private theorem chart82_ray_dichotomy (L : Set (Monomial 8)) (hL : UpperClosed L)
    (hC : IsChart82 L) {u : Monomial 8} (hu : u ∉ L) (hdeg : 56 < degree u) :
    8 ≤ u 0 ∨ 8 ≤ u 1 := by
  obtain ⟨c, hc⟩ : ∃ c : Fin 8, 8 ≤ u c := by
    by_contra hn
    have hle : degree u ≤ 8 * 7 :=
      (Finset.sum_le_sum (g := fun _ : Fin 8 => 7) fun i _ => by
        have := not_exists.mp hn i; omega).trans (by simp)
    omega
  by_cases hc2 : 2 ≤ c.val
  · exfalso; apply hu (hL (hC c c (Or.inl hc2)) fun k => ?_)
    by_cases hk : k = c <;> simp [rowCubic, hk]; omega
  · have : c = 0 ∨ c = 1 := by omega
    rcases this with rfl | rfl <;> [exact Or.inl hc; exact Or.inr hc]

private theorem chart82_not_both_rays (L : Set (Monomial 8)) (hL : UpperClosed L)
    {b : Monomial 8} (hb : IsBinary8 b) (hbd : degree b ≤ 7) (hbL : b ∈ L)
    {u : Monomial 8} (hu : u ∉ L) (h0 : 8 ≤ u 0) (h1 : 8 ≤ u 1) : False := by
  have hsum := binary_deg_eq_add hb
  apply hu (hL hbL ?_); intro i
  by_cases hi2 : 2 ≤ i.val
  · rw [hb i hi2]; exact Nat.zero_le _
  · have : i = 0 ∨ i = 1 := by omega
    rcases this with rfl | rfl
    · exact le_trans (by omega : b 0 ≤ 8) h0
    · exact le_trans (by omega : b 1 ≤ 8) h1

private theorem chart82_ray1_local (L : Set (Monomial 8)) (hL : UpperClosed L)
    (hC : IsChart82 L) {b : Monomial 8} (hb : IsBinary8 b) (hbd : degree b ≤ 7) (hbL : b ∈ L)
    {u : Monomial 8} (hu : u ∉ L) (h1 : 8 ≤ u 1) :
    (∀ j : Fin 8, 2 ≤ j.val → u j = 0) ∧ u 0 < b 0 ∧ degree (dehom8 1 u) = u 0 := by
  have hz : ∀ j : Fin 8, 2 ≤ j.val → u j = 0 := fun j hj => by
    have h1j : (1 : Fin 8) ≠ j := by intro h; subst h; omega
    by_contra hne; apply hu (hL (hC 1 j (Or.inr ⟨rfl, hj⟩)) fun k => ?_)
    by_cases hk1 : k = 1
    · subst hk1; simp [rowCubic, h1j]; omega
    · by_cases hkj : k = j
      · subst hkj; simp [rowCubic, h1j.symm]; omega
      · simp [rowCubic, hk1, hkj]
  have hsum := binary_deg_eq_add hb
  have hu0 : u 0 < b 0 := by
    by_contra hle; apply hu (hL hbL ?_); intro k
    by_cases hk2 : 2 ≤ k.val
    · rw [hb k hk2]; exact Nat.zero_le _
    · have : k = 0 ∨ k = 1 := by omega
      rcases this with rfl | rfl
      · exact Nat.le_of_not_lt hle
      · exact le_trans (by omega : b 1 ≤ 8) h1
  have hdeg : degree (dehom8 1 u) = u 0 := by
    change ∑ i : Fin 8, dehom8 1 u i = u 0; rw [Fin.sum_univ_eight]
    simp [dehom8, hz 2 (by decide), hz 3 (by decide), hz 4 (by decide),
      hz 5 (by decide), hz 6 (by decide), hz 7 (by decide)]
  exact ⟨hz, hu0, hdeg⟩

private theorem chart82_ray0_local (L : Set (Monomial 8)) (hL : UpperClosed L)
    (hC : IsChart82 L) (hsmall : (survivors (fullLayer 8 7) L).card < 128)
    {b : Monomial 8} (hb : IsBinary8 b) (hbd : degree b ≤ 7) (hbL : b ∈ L)
    {u : Monomial 8} (hu : u ∉ L) (h0 : 8 ≤ u 0) :
    degree (dehom8 0 u) ≤ 6 ∧
      ((∀ j : Fin 8, 2 ≤ j.val → u j = 0) → u 1 < b 1 ∧ degree (dehom8 0 u) = u 1) := by
  have hzle1 : ∀ j : Fin 8, 2 ≤ j.val → u j ≤ 1 := fun j hj => by
    have hj0 : j ≠ 0 := by intro h; subst h; omega
    by_contra hge; apply hu (hL (hC j 0 (Or.inl hj)) fun k => ?_)
    by_cases hkj : k = j
    · subst hkj; simp [rowCubic, hj0]; omega
    · by_cases hk0 : k = 0
      · subst hk0; simp [rowCubic, hj0.symm]; omega
      · simp [rowCubic, hkj, hk0]
  have hbin_part : (∀ j : Fin 8, 2 ≤ j.val → u j = 0) →
      u 1 < b 1 ∧ degree (dehom8 0 u) = u 1 := fun hz => by
    have hsum := binary_deg_eq_add hb
    have hu1 : u 1 < b 1 := by
      by_contra hle; apply hu (hL hbL ?_); intro k
      by_cases hk2 : 2 ≤ k.val
      · rw [hb k hk2]; exact Nat.zero_le _
      · have : k = 0 ∨ k = 1 := by omega
        rcases this with rfl | rfl
        · exact le_trans (by omega : b 0 ≤ 8) h0
        · exact Nat.le_of_not_lt hle
    have hdeg : degree (dehom8 0 u) = u 1 := by
      change ∑ i : Fin 8, dehom8 0 u i = u 1; rw [Fin.sum_univ_eight]
      simp [dehom8, hz 2 (by decide), hz 3 (by decide), hz 4 (by decide),
        hz 5 (by decide), hz 6 (by decide), hz 7 (by decide)]
    exact ⟨hu1, hdeg⟩
  refine ⟨?_, hbin_part⟩
  by_cases hz : ∀ j : Fin 8, 2 ≤ j.val → u j = 0
  · obtain ⟨hu1, hdeg⟩ := hbin_part hz; have hsum := binary_deg_eq_add hb; omega
  · push Not at hz; obtain ⟨j₀, hj₀, hpos⟩ := hz
    have h1j0 : (1 : Fin 8) ≠ j₀ := by intro h; subst h; omega
    have hu1 : u 1 ≤ 1 := by
      by_contra hge; apply hu (hL (hC 1 j₀ (Or.inr ⟨rfl, hj₀⟩)) fun k => ?_)
      by_cases hk1 : k = 1
      · subst hk1; simp [rowCubic, h1j0]; omega
      · by_cases hkj : k = j₀
        · subst hkj; simp [rowCubic, h1j0.symm]; omega
        · simp [rowCubic, hk1, hkj]
    have hall : ∀ i : Fin 8, i ≠ 0 → u i ≤ 1 := fun i hi => by
      by_cases hi2 : 2 ≤ i.val
      · exact hzle1 i hi2
      · have : i = 1 := by omega
        subst this; exact hu1
    have hcard := SexticEightGe66.otherSupport_card_le_six L hL 0 u hu (by omega) hsmall
    have hle : degree (dehom8 0 u) ≤ (otherSupport 0 u).card := by
      calc ∑ i : Fin 8, dehom8 0 u i
          ≤ ∑ i : Fin 8, if i ∈ otherSupport 0 u then 1 else 0 := Finset.sum_le_sum fun i _ => by
            by_cases hi0 : i = 0
            · subst hi0; simp [dehom8]
            · have hle1 := hall i hi0
              by_cases h1 : 1 ≤ u i <;> simp [dehom8, otherSupport, hi0, h1] <;> omega
        _ = (otherSupport 0 u).card := by simp
    omega

/-- **W46 §2 (Full Initial Ideal):** In the `(8,2)` cubic chart, no binary monomial `y₀ᵃ y₁ᵇ`
with `a + b ≤ 7` belongs to `in(I)` for any `S : SaturatedTheoremKData 8 r` (`r ≤ 71`). -/
theorem binary_exclusion_deg_le_seven {r : ℕ} (S : SaturatedTheoremKData 8 r)
    (hr : r ≤ 71) (hC : IsChart82 (initialExponents S.fullI))
    (b : Monomial 8) (hb : IsBinary8 b) (hbd : degree b ≤ 7)
    (hbL : b ∈ initialExponents S.fullI) : False := by
  classical
  let L := initialExponents S.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ S.fullGraded
  have hsmall : (survivors (fullLayer 8 7) L).card < 128 := by
    rw [initial_survivors_eq_hilbert, extracted_hilbert_eq_rank_eight S hr (by decide)]; omega
  let D := S.N + 64; let T := survivors (fullLayer 8 D) L
  have hD6 : 6 ≤ D := by dsimp [D]; omega
  have hD56 : 56 < D := by dsimp [D]; omega
  have hdata : ∀ u ∈ T, ∃ c : Fin 8, degree (compress82 u) = 6 ∧
      ∀ i, u i = compress82 u i + if i = c then D - 6 else 0 := fun u hu => by
    have hd : degree u = D := mem_fullLayer.mp (mem_filter.mp hu).1
    have hnot : u ∉ L := (mem_filter.mp hu).2
    rcases chart82_ray_dichotomy L hL hC hnot (by omega) with h0 | h1
    · have hloc := (chart82_ray0_local L hL hC hsmall hb hbd hbL hnot h0).1
      exact ⟨0, by simpa [compress82, h0] using homog6_spec 0 hD6 u hd hloc⟩
    · have hn0 : ¬ 8 ≤ u 0 := fun h0 => chart82_not_both_rays L hL hb hbd hbL hnot h0 h1
      obtain ⟨_, hu0, hdeg1⟩ := chart82_ray1_local L hL hC hb hbd hbL hnot h1
      have hsum := binary_deg_eq_add hb
      exact ⟨1, by simpa [compress82, hn0] using homog6_spec 1 hD6 u hd (by omega)⟩
  have hinj : Set.InjOn compress82 T := fun u hu v hv heq => by
    have hdu : degree u = D := mem_fullLayer.mp (mem_filter.mp hu).1
    have hdv : degree v = D := mem_fullLayer.mp (mem_filter.mp hv).1
    have hnu : u ∉ L := (mem_filter.mp hu).2; have hnv : v ∉ L := (mem_filter.mp hv).2
    have hsum := binary_deg_eq_add hb
    have hsame : ∀ c : Fin 8, homog6 c u = homog6 c v → u = v := fun c h => by
      have hdeu := degree_dehom8 c u; have hdev := degree_dehom8 c v
      have hde : dehom8 c u = dehom8 c v := by
        funext i; by_cases hi : i = c <;> simp [dehom8, hi]
        simpa [homog6, hi] using congrFun h i
      funext i; by_cases hi : i = c
      · subst hi; rw [hde] at hdeu; omega
      · simpa [dehom8, hi] using congrFun hde i
    have hcross : ∀ x y : Monomial 8, x ∉ L → y ∉ L → 8 ≤ x 0 → 8 ≤ y 1 →
        compress82 x = compress82 y → False := fun x y hnx hny hx0 hy1 hxy => by
      have hny0 : ¬ 8 ≤ y 0 := fun hy0 => chart82_not_both_rays L hL hb hbd hbL hny hy0 hy1
      obtain ⟨hyz, hy0lt, _⟩ := chart82_ray1_local L hL hC hb hbd hbL hny hy1
      have hxz : ∀ j : Fin 8, 2 ≤ j.val → x j = 0 := fun j hj => by
        have hj0 : j ≠ 0 := by intro h; subst h; omega
        have hj1 : j ≠ 1 := by intro h; subst h; omega
        have hc := congrFun hxy j
        simp only [compress82, homog6, hx0, hny0, ite_true, ite_false, hj0, hj1] at hc
        exact hc.trans (hyz j hj)
      obtain ⟨hx1lt, hdegx⟩ := (chart82_ray0_local L hL hC hsmall hb hbd hbL hnx hx0).2 hxz
      have hc0 := congrFun hxy 0
      simp only [compress82, homog6, hx0, hny0, ite_true, ite_false, show (0 : Fin 8) ≠ 1 by decide] at hc0
      rw [hdegx] at hc0; omega
    rcases chart82_ray_dichotomy L hL hC hnu (by omega) with hu0 | hu1 <;>
      rcases chart82_ray_dichotomy L hL hC hnv (by omega) with hv0 | hv1
    · exact hsame 0 (by simpa [compress82, hu0, hv0] using heq)
    · exact (hcross u v hnu hnv hu0 hv1 heq).elim
    · exact (hcross v u hnv hnu hv0 hu1 heq.symm).elim
    · have hnu0 : ¬ 8 ≤ u 0 := fun h0 => chart82_not_both_rays L hL hb hbd hbL hnu h0 hu1
      have hnv0 : ¬ 8 ≤ v 0 := fun h0 => chart82_not_both_rays L hL hb hbd hbL hnv h0 hv1
      exact hsame 1 (by simpa [compress82, hnu0, hnv0] using heq)
  have hsub := compression_image_subset S.hN (show S.N ≤ D by dsimp [D]; omega)
    (leadingIndices (degPiece S.I S.N le_rfl)) T compress82 hdata
    (fun u hu v hdiv hv => (mem_filter.mp hu).2 (hL ⟨S.N, v, hv, rfl⟩ hdiv))
  have hc := card_le_card hsub
  rw [card_image_of_injOn hinj, card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = r := by
    rw [initial_survivors_eq_hilbert]; exact extracted_hilbert_eq_rank_eight S hr (by dsimp [D]; omega)
  change T.card ≤ _ at hc; rw [ht] at hc
  have hsat := hilbert_monomSatAt_le_satAt S.I ⟨6, by have := S.hN; omega⟩
  rw [extracted_satAt_eq S] at hsat
  exact extracted_exclusion_of_saturated_six_bound_eight S hr (hc.trans hsat)

/-- Monotonicity: `in(I ∩ Q) ⊆ in(I)`. -/
theorem initialQExponents_subset_initialExponents {n r : ℕ} (S : SaturatedTheoremKData n r) :
    initialQExponents S ⊆ initialExponents S.fullI := by
  rintro u ⟨d, a, ha, rfl⟩; exact ⟨d, a, leadingIndices_mono inf_le_left ha, rfl⟩

/-- **W46 §2 (Q-Ideal Form, Rank 66):** In the `(8,2)` cubic chart, no binary monomial `y₀ᵃ y₁ᵇ`
with `a + b ≤ 7` belongs to `in(I ∩ Q)` for any `S : SaturatedTheoremKData 8 66`. -/
theorem binary_exclusion_deg_le_seven_Q (S : SaturatedTheoremKData 8 66)
    (hC : IsChart82 (initialQExponents S))
    (b : Monomial 8) (hb : IsBinary8 b) (hbd : degree b ≤ 7)
    (hbK : b ∈ initialQExponents S) : False :=
  binary_exclusion_deg_le_seven S (by decide)
    (fun i j hij => initialQExponents_subset_initialExponents S (hC i j hij))
    b hb hbd (initialQExponents_subset_initialExponents S hbK)

end BinaryExclusion

/-! ### Section 2: All-Coefficient Quintic Q-Bound (W46 §4) -/

section QuinticQBound

variable {K : Type*} [Field K]

/-- Multiplication shadow `D₁ F = ∑ j, z_j F ⊂ D_{k+1}` of a degree-`k` subspace of `D`. -/
def shadowD {k : ℕ} (F : Submodule K (SqFree6 K k)) : Submodule K (SqFree6 K (k + 1)) :=
  ⨆ j : Fin 6, F.map (mulVar6 j)

/-! #### 2.1 Bijectivity of `Z² : D₂ → D₄` -/

private lemma card_erase_pairs_eq_two :
    ∀ (T : Mon6 2) (S : Mon6 4),
      ((Finset.univ : Finset (Fin 6 × Fin 6)).filter
        fun p => p.1 ∈ S.1 ∧ p.2 ∈ S.1.erase p.1 ∧ (S.1.erase p.1).erase p.2 = T.1).card =
      if T.1 ⊆ S.1 then 2 else 0 := by decide +kernel

private lemma card_disjoint_pairs_eq_six :
    ∀ T : Mon6 2, (Finset.univ.filter fun P : Mon6 2 => Disjoint T.1 P.1).card = 6 := by decide +kernel

private lemma card_disjoint_pairs_through_eq_three :
    ∀ (a : Fin 6) (T : Mon6 2), a ∉ T.1 →
      ((Finset.univ.filter fun P : Mon6 2 => a ∈ P.1).filter
        fun P : Mon6 2 => Disjoint T.1 P.1).card = 3 := by decide +kernel

private lemma Z6sq_apply_deg2 (f : SqFree6 K 2) (S : Mon6 4) :
    Z6sq f S = 2 * ∑ T : Mon6 2, if T.1 ⊆ S.1 then f T else 0 := by
  have hexp : Z6sq f S = ∑ p : Fin 6 × Fin 6,
      if h : p.1 ∈ S.1 ∧ p.2 ∈ S.1.erase p.1 then
        f ⟨(S.1.erase p.1).erase p.2, by rw [card_erase_of_mem h.2, card_erase_of_mem h.1, S.2]⟩
      else 0 := by
    simp only [Z6sq, Z6, LinearMap.comp_apply, LinearMap.sum_apply, map_sum,
      Finset.sum_apply, mulVar6, LinearMap.coe_mk, AddHom.coe_mk, Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    by_cases hi : i ∈ S.1
    · by_cases hj : j ∈ S.1.erase i
      · simp only [hi, hj, and_self, ↓reduceDIte]
      · simp [hi, hj]
    · simp [hi]
  rw [hexp]
  have hre : (∑ p : Fin 6 × Fin 6, if h : p.1 ∈ S.1 ∧ p.2 ∈ S.1.erase p.1 then
        f ⟨(S.1.erase p.1).erase p.2, by rw [card_erase_of_mem h.2, card_erase_of_mem h.1, S.2]⟩
      else 0) = ∑ T : Mon6 2, ∑ p : Fin 6 × Fin 6,
        if p.1 ∈ S.1 ∧ p.2 ∈ S.1.erase p.1 ∧ (S.1.erase p.1).erase p.2 = T.1 then f T else 0 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun p _ => ?_
    by_cases hp : p.1 ∈ S.1 ∧ p.2 ∈ S.1.erase p.1
    · simp only [hp, true_and, ↓reduceDIte]
      let T₀ : Mon6 2 := ⟨(S.1.erase p.1).erase p.2, by rw [card_erase_of_mem hp.2, card_erase_of_mem hp.1, S.2]⟩
      rw [Finset.sum_eq_single T₀]
      · simp [T₀]
      · intro T _ hne; exact ite_eq_right fun h => hne (Subtype.ext h.symm)
      · intro h; exact (h (mem_univ T₀)).elim
    · simp only [hp, ↓reduceDIte]
      exact (Finset.sum_eq_zero fun T _ => ite_eq_right fun h => hp ⟨h.1, h.2.1⟩).symm
  rw [hre, Finset.mul_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul, card_erase_pairs_eq_two T S]; split_ifs <;> norm_num

/-- **W46 §4:** The Lefschetz square `Z² : D₂ → D₄` is injective over any `[Field K] [CharZero K]`. -/
theorem Z6sq_deg2_injective [CharZero K] : Function.Injective (Z6sq (K := K) (k := 2)) := by
  suffices hker : ∀ f : SqFree6 K 2, Z6sq f = 0 → f = 0 by
    intro f g h; exact sub_eq_zero.mp (hker (f - g) (by rw [map_sub, h, sub_self]))
  intro f hf
  let M : Mon6 2 → K := fun P => ∑ T : Mon6 2, if Disjoint T.1 P.1 then f T else 0
  have hM : ∀ P : Mon6 2, M P = 0 := fun P => by
    let S : Mon6 4 := ⟨Finset.univ \ P.1, by
      rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, P.2]⟩
    have h0 : Z6sq f S = 0 := by rw [hf]; rfl
    rw [Z6sq_apply_deg2] at h0
    have hsum : (∑ T : Mon6 2, if T.1 ⊆ S.1 then f T else 0) = M P :=
      Finset.sum_congr rfl fun T _ => by
        have : T.1 ⊆ S.1 ↔ Disjoint T.1 P.1 := by simp [S, Finset.subset_sdiff, Finset.disjoint_left]
        simp [this]
    rw [hsum] at h0; exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  let tot : K := ∑ T : Mon6 2, f T
  have htot : tot = 0 := by
    have h0 : ∑ P : Mon6 2, M P = 0 := Finset.sum_eq_zero fun P _ => hM P
    simp only [M] at h0; rw [Finset.sum_comm] at h0
    have hcnt : ∀ T : Mon6 2, (∑ P : Mon6 2, if Disjoint T.1 P.1 then f T else 0) = 6 * f T :=
      fun T => by rw [← sum_filter, sum_const, nsmul_eq_mul, card_disjoint_pairs_eq_six T]; norm_num
    simp_rw [hcnt, ← Finset.mul_sum] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  let s : Fin 6 → K := fun a => ∑ T : Mon6 2, if a ∈ T.1 then f T else 0
  have hs : ∀ a : Fin 6, s a = 0 := fun a => by
    have h0 : ∑ P ∈ Finset.univ.filter (fun P : Mon6 2 => a ∈ P.1), M P = 0 :=
      Finset.sum_eq_zero fun P _ => hM P
    simp only [M] at h0; rw [Finset.sum_comm] at h0
    have hcnt : ∀ T : Mon6 2, (∑ P ∈ Finset.univ.filter (fun P : Mon6 2 => a ∈ P.1),
        if Disjoint T.1 P.1 then f T else 0) = if a ∈ T.1 then 0 else 3 * f T := fun T => by
      by_cases haT : a ∈ T.1
      · simp only [haT, ↓reduceIte]
        exact Finset.sum_eq_zero fun P hP =>
          ite_eq_right fun hd => (Finset.disjoint_left.mp hd) haT (mem_filter.mp hP).2
      · simp only [haT, ↓reduceIte, ← sum_filter, sum_const, nsmul_eq_mul,
          card_disjoint_pairs_through_eq_three a T haT]; norm_num
    simp_rw [hcnt] at h0
    have hsplit : (∑ T : Mon6 2, if a ∈ T.1 then (0 : K) else 3 * f T) = 3 * (tot - s a) := by
      simp only [tot, s, Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun T _ => by split_ifs <;> ring
    rw [hsplit, htot, zero_sub] at h0
    exact neg_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left (by norm_num))
  ext P; obtain ⟨a, b, hab, hP⟩ := card_eq_two.mp P.2
  have hpoint : ∀ T : Mon6 2, (if Disjoint T.1 P.1 then f T else 0) =
      f T - (if a ∈ T.1 then f T else 0) - (if b ∈ T.1 then f T else 0) +
        (if T = P then f T else 0) := fun T => by
    by_cases ha : a ∈ T.1 <;> by_cases hb : b ∈ T.1
    · have hTP : T = P := Subtype.ext (eq_of_subset_of_card_le
        (fun x hx => by rw [hP] at hx; rcases mem_insert.mp hx with rfl | hx'; exact ha; exact mem_singleton.mp hx' ▸ hb)
        (by rw [T.2, P.2])).symm
      rw [ite_eq_right fun hd => (Finset.disjoint_left.mp hd) ha (by rw [hP]; simp),
        ite_eq_left ha, ite_eq_left hb, ite_eq_left hTP]; ring
    · rw [ite_eq_right fun hd => (Finset.disjoint_left.mp hd) ha (by rw [hP]; simp),
        ite_eq_left ha, ite_eq_right hb, ite_eq_right fun h => hb (by rw [h, hP]; simp)]; ring
    · rw [ite_eq_right fun hd => (Finset.disjoint_left.mp hd) hb (by rw [hP]; simp),
        ite_eq_right ha, ite_eq_left hb, ite_eq_right fun h => ha (by rw [h, hP]; simp)]; ring
    · have hd : Disjoint T.1 P.1 := Finset.disjoint_left.mpr fun x hxT hxP => by
        rw [hP] at hxP; rcases mem_insert.mp hxP with rfl | hx'
        · exact ha hxT
        · exact hb (mem_singleton.mp hx' ▸ hxT)
      rw [ite_eq_left hd, ite_eq_right ha, ite_eq_right hb,
        ite_eq_right fun h => ha (by rw [h, hP]; simp)]; ring
  have hsum := hM P
  change (∑ T : Mon6 2, if Disjoint T.1 P.1 then f T else 0) = 0 at hsum
  simp_rw [hpoint, Finset.sum_add_distrib, Finset.sum_sub_distrib] at hsum
  change tot - s a - s b + (∑ T : Mon6 2, if T = P then f T else 0) = 0 at hsum
  rw [htot, hs a, hs b] at hsum; simpa using hsum

/-- **W46 §4:** `Z² : D₂ → D₄` is a linear bijection over any `[Field K] [CharZero K]`. -/
theorem Z6sq_deg2_bijective [CharZero K] : Function.Bijective (Z6sq (K := K) (k := 2)) := by
  have hinj := Z6sq_deg2_injective (K := K)
  have hfin : Module.finrank K (SqFree6 K 2) = Module.finrank K (SqFree6 K 4) := by
    rw [finrank_SqFree6, finrank_SqFree6]; decide
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hfin).mp hinj⟩

/-! #### 2.2 Initial-Monomial Shadow Bound `delta (dim H) ≤ dim (D₁ H)` -/

/-- Generic leading-index set of a subspace of `α → K` with respect to a linear order on `α`. -/
noncomputable def leadSet {α : Type*} [Fintype α] [LinearOrder α]
    (H : Submodule K (α → K)) : Finset α := by
  classical exact Finset.univ.filter fun a => ∃ f ∈ H, f a ≠ 0 ∧ ∀ b, a < b → f b = 0

/-- The number of leading indices equals the dimension of the subspace over any field `K`. -/
theorem leadSet_card_eq_finrank {α : Type*} [Fintype α] [LinearOrder α]
    (H : Submodule K (α → K)) : (leadSet H).card = Module.finrank K H := by
  classical
  apply le_antisymm
  · have hex : ∀ a : leadSet H, ∃ f : H, f.1 a.1 ≠ 0 ∧ ∀ b, a.1 < b → f.1 b = 0 := fun a => by
      obtain ⟨f, hf, hne, hmax⟩ := (mem_filter.mp a.2).2; exact ⟨⟨f, hf⟩, hne, hmax⟩
    choose g hg_ne hg_max using hex
    have hli : LinearIndependent K g := by
      rw [Fintype.linearIndependent_iff]; intro c hc; by_contra hnot; push Not at hnot
      let S := Finset.univ.filter fun a : leadSet H => c a ≠ 0
      have hS : S.Nonempty := let ⟨a, ha⟩ := hnot; ⟨a, mem_filter.mpr ⟨mem_univ _, ha⟩⟩
      let a₀ := S.max' hS
      have ha₀_ne : c a₀ ≠ 0 := (mem_filter.mp (Finset.max'_mem S hS)).2
      have heval := congrFun (congrArg Subtype.val hc) a₀.1
      simp only [Submodule.coe_sum, SetLike.val_smul, ZeroMemClass.coe_zero,
        Finset.sum_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at heval
      rw [Finset.sum_eq_single a₀] at heval
      · exact mul_ne_zero ha₀_ne (hg_ne a₀) heval
      · intro a _ haa₀
        by_cases hca : c a = 0
        · simp [hca]
        · have hle := Finset.le_max' S a (mem_filter.mpr ⟨mem_univ _, hca⟩)
          rw [hg_max a a₀.1 (lt_of_le_of_ne hle fun h => haa₀ (Subtype.ext h)), mul_zero]
      · intro h; exact (h (mem_univ a₀)).elim
    simpa [Fintype.card_coe] using hli.fintype_card_le_finrank
  · let res : H →ₗ[K] (leadSet H → K) :=
      { toFun := fun f a => f.1 a.1, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have hinj : Function.Injective res := by
      rw [injective_iff_map_eq_zero]; intro f hf; by_contra hne
      have hf1 : f.1 ≠ 0 := fun h => hne (Subtype.ext h)
      let S := Finset.univ.filter fun b : α => f.1 b ≠ 0
      have hS : S.Nonempty := by
        by_contra hempty; rw [Finset.not_nonempty_iff_eq_empty] at hempty
        apply hf1; ext b; by_contra hb
        have : b ∈ S := mem_filter.mpr ⟨mem_univ _, hb⟩; rw [hempty] at this; exact notMem_empty _ this
      let a₀ := S.max' hS
      have ha₀_ne : f.1 a₀ ≠ 0 := (mem_filter.mp (Finset.max'_mem S hS)).2
      exact ha₀_ne (congrFun hf ⟨a₀, mem_filter.mpr ⟨mem_univ _, f.1, f.2, ha₀_ne, fun b hlt => by
        by_contra hb; exact not_lt_of_ge (Finset.le_max' S b (mem_filter.mpr ⟨mem_univ _, hb⟩)) hlt⟩⟩)
    simpa [Module.finrank_pi, Fintype.card_coe] using LinearMap.finrank_le_finrank_of_injective hinj

/-- Bitmask order on `Mon6 k`, strictly preserved by adjoining an absent variable. -/
def bitmask6 {k : ℕ} (S : Mon6 k) : ℕ := ∑ i ∈ S.1, 2 ^ i.val

private lemma bitmask6_finset_inj :
    ∀ A B : Finset (Fin 6), (∑ i ∈ A, 2 ^ i.val) = (∑ i ∈ B, 2 ^ i.val) → A = B := by decide +kernel

@[instance_reducible] private noncomputable def mon6Order (k : ℕ) : LinearOrder (Mon6 k) :=
  LinearOrder.lift' bitmask6 fun _ _ h => Subtype.ext (bitmask6_finset_inj _ _ h)

/-- Upper shadow in `Mon6 5` of a finite family of 4-subsets of `Fin 6`. -/
def upperShadow4 (A : Finset (Mon6 4)) : Finset (Mon6 5) :=
  Finset.univ.filter fun U : Mon6 5 => ∃ S ∈ A, S.1 ⊆ U.1

/-- **Combinatorial edge-shadow bound:** `delta A.card ≤ (upperShadow4 A).card`. -/
theorem delta_le_upperShadow4_card (A : Finset (Mon6 4)) :
    delta A.card ≤ (upperShadow4 A).card := by
  classical
  let V : Finset (Fin 6) := Finset.univ.filter fun x => ∃ S ∈ A, x ∉ S.1
  have hV_eq : V.card = (upperShadow4 A).card := by
    apply Finset.card_bij (fun x _ => ⟨Finset.univ.erase x, by
      rw [card_erase_of_mem (mem_univ x), card_univ, Fintype.card_fin]⟩)
    · intro x hx; obtain ⟨S, hSA, hxS⟩ := (mem_filter.mp hx).2
      exact mem_filter.mpr ⟨mem_univ _, S, hSA, fun y hy =>
        mem_erase.mpr ⟨fun hyx => hxS (hyx ▸ hy), mem_univ _⟩⟩
    · intro x _ y _ hxy
      have hsub : Finset.univ.erase x = Finset.univ.erase y := congrArg Subtype.val hxy
      by_contra hne
      have hx : x ∈ Finset.univ.erase y := mem_erase.mpr ⟨hne, mem_univ _⟩
      rw [← hsub] at hx; exact (mem_erase.mp hx).1 rfl
    · intro U hU; obtain ⟨S, hSA, hSU⟩ := (mem_filter.mp hU).2
      obtain ⟨x, hx⟩ := card_eq_one.mp (by rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, U.2] : (Finset.univ \ U.1).card = 1)
      have hxU : x ∉ U.1 := (mem_sdiff.mp (hx ▸ mem_singleton_self x)).2
      refine ⟨x, mem_filter.mpr ⟨mem_univ _, S, hSA, fun h => hxU (hSU h)⟩, Subtype.ext ?_⟩
      ext y; simp only [mem_erase, mem_univ, and_true]
      have hy : y ∈ Finset.univ \ U.1 ↔ y = x := by rw [hx, mem_singleton]
      rw [ne_eq, ← hy, mem_sdiff]; simp
  have hA_le : A.card ≤ V.card.choose 2 := by
    rw [← card_powersetCard]
    refine Finset.card_le_card_of_injOn (fun S => Finset.univ \ S.1)
      (fun S hS => mem_powersetCard.mpr ⟨fun x hx => mem_filter.mpr ⟨mem_univ _, S, hS, (mem_sdiff.mp hx).2⟩,
        by rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, S.2]⟩)
      (fun S _ T _ hST => by
        dsimp only at hST; apply Subtype.ext
        rw [← Finset.sdiff_sdiff_eq_self (subset_univ S.1),
          ← Finset.sdiff_sdiff_eq_self (subset_univ T.1), hST])
  rw [← hV_eq]
  rcases hA : A.card with _ | _ | _ | _ | n
  · change 0 ≤ V.card; exact Nat.zero_le _
  · change 2 ≤ V.card; by_contra hlt; have : V.card.choose 2 = 0 := by interval_cases V.card <;> decide
    omega
  · change 3 ≤ V.card; by_contra hlt; have : V.card.choose 2 ≤ 1 := by interval_cases V.card <;> decide
    omega
  · change 3 ≤ V.card; by_contra hlt; have : V.card.choose 2 ≤ 1 := by interval_cases V.card <;> decide
    omega
  · change ([0, 2, 3, 3].getD (n + 4) 0) ≤ V.card; simp

/-- **W46 §4 (Linear-Algebraic Shadow Bound):** Every subspace `H ≤ D₄` has
`delta (dim H) ≤ dim (D₁ H)`. -/
theorem delta_le_finrank_shadowD4 (H : Submodule K (SqFree6 K 4)) :
    delta (Module.finrank K H) ≤ Module.finrank K (shadowD H) := by
  classical
  let _ := mon6Order 4; let _ := mon6Order 5
  have hsub : upperShadow4 (leadSet H) ⊆ leadSet (shadowD H) := fun U hU => by
    obtain ⟨S, hSlead, hSU⟩ := (mem_filter.mp hU).2
    obtain ⟨f, hfH, hfS, hfmax⟩ := (mem_filter.mp hSlead).2
    obtain ⟨j, hj⟩ := card_eq_one.mp (by rw [card_sdiff_of_subset hSU, U.2, S.2] : (U.1 \ S.1).card = 1)
    have hjU : j ∈ U.1 := (mem_sdiff.mp (hj ▸ mem_singleton_self j)).1
    have hjS : j ∉ S.1 := (mem_sdiff.mp (hj ▸ mem_singleton_self j)).2
    have hUer : U.1.erase j = S.1 := by
      ext x; have hx : x ∈ U.1 \ S.1 ↔ x = j := by rw [hj, mem_singleton]
      exact ⟨fun h => by obtain ⟨hne, hxU⟩ := mem_erase.mp h; by_contra hxS; exact hne (hx.mp (mem_sdiff.mpr ⟨hxU, hxS⟩)),
        fun hxS => mem_erase.mpr ⟨fun hxj => hjS (hxj ▸ hxS), hSU hxS⟩⟩
    refine mem_filter.mpr ⟨mem_univ _, mulVar6 j f, Submodule.mem_iSup_of_mem j ⟨f, hfH, rfl⟩, ?_, ?_⟩
    · simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk, hjU, ↓reduceDIte]
      have hsubeq : (⟨U.1.erase j, by rw [card_erase_of_mem hjU, U.2]⟩ : Mon6 4) = S := Subtype.ext hUer
      rwa [hsubeq]
    · intro V hlt; simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
      split_ifs with hjV
      · apply hfmax; change bitmask6 S < bitmask6 ⟨V.1.erase j, _⟩
        have hlt' : bitmask6 U < bitmask6 V := hlt
        have hbU : bitmask6 U = bitmask6 S + 2 ^ j.val := by
          change ∑ i ∈ U.1, 2 ^ i.val = (∑ i ∈ S.1, 2 ^ i.val) + 2 ^ j.val
          rw [← hUer, ← Finset.sum_erase_add U.1 (fun i : Fin 6 => 2 ^ i.val) hjU]
        have hbV : bitmask6 V = bitmask6 ⟨V.1.erase j, by rw [card_erase_of_mem hjV, V.2]⟩ + 2 ^ j.val := by
          change ∑ i ∈ V.1, 2 ^ i.val = (∑ i ∈ V.1.erase j, 2 ^ i.val) + 2 ^ j.val
          rw [Finset.sum_erase_add V.1 (fun i : Fin 6 => 2 ^ i.val) hjV]
        omega
      · rfl
  rw [← leadSet_card_eq_finrank H, ← leadSet_card_eq_finrank (shadowD H)]
  exact (delta_le_upperShadow4_card (leadSet H)).trans (Finset.card_le_card hsub)

/-! #### 2.3 Rank-Nullity on the Weight-14 Layer `P` -/

/-- Commutation of `Z²` with the multiplication shadow: `D₁ (Z² F) = Z² (D₁ F)`. -/
theorem shadowD_map_Z6sq (F : Submodule K (SqFree6 K 2)) :
    shadowD (F.map (Z6sq (K := K) (k := 2))) = (shadowD F).map (Z6sq (K := K) (k := 3)) := by
  simp only [shadowD, Submodule.map_iSup]
  refine iSup_congr fun j => ?_
  rw [← Submodule.map_comp, ← Submodule.map_comp]
  rw [show (mulVar6 j).comp (Z6sq (K := K) (k := 2)) = (Z6sq (K := K) (k := 3)).comp (mulVar6 j) from
    LinearMap.ext fun f => (Z6sq_mulVar6 j f).symm]

/-- **W46 §4 (Weight-14 Layer Bound):** For `Pi0 ≤ W₆`, `F ≤ D₂`, `P ≤ D₃` with
`Pi0 ≤ P` and `D₁ F ≤ P`, rank-nullity for `Z²` on `P` gives `dim Pi0 + delta (dim F) ≤ dim P`. -/
theorem weight14_layer_bound [CharZero K]
    (Pi0 P : Submodule K (SqFree6 K 3)) (F : Submodule K (SqFree6 K 2))
    (hPi0W : Pi0 ≤ W6 K) (hPi0P : Pi0 ≤ P) (hFP : shadowD F ≤ P) :
    Module.finrank K Pi0 + delta (Module.finrank K F) ≤ Module.finrank K P := by
  let H : Submodule K (SqFree6 K 4) := F.map (Z6sq (K := K) (k := 2))
  have hHF : Module.finrank K H = Module.finrank K F := by
    let ψ : F →ₗ[K] SqFree6 K 4 := (Z6sq (K := K) (k := 2)).domRestrict F
    have hrange : LinearMap.range ψ = H := by ext y; simp [ψ, H, Submodule.mem_map]
    rw [← hrange]; exact (LinearEquiv.ofInjective ψ fun _ _ h => Subtype.ext (Z6sq_deg2_injective h)).finrank_eq.symm
  have hsh_le : shadowD H ≤ P.map (Z6sq (K := K) (k := 3)) := by
    rw [show shadowD H = (shadowD F).map (Z6sq (K := K) (k := 3)) from shadowD_map_Z6sq F]
    exact Submodule.map_mono hFP
  have hdel : delta (Module.finrank K F) ≤ Module.finrank K (P.map (Z6sq (K := K) (k := 3))) := by
    rw [← hHF]; exact (delta_le_finrank_shadowD4 H).trans (Submodule.finrank_mono hsh_le)
  let φ : P →ₗ[K] SqFree6 K 5 := (Z6sq (K := K) (k := 3)).domRestrict P
  have hrn := LinearMap.finrank_range_add_finrank_ker φ
  have hrange : LinearMap.range φ = P.map (Z6sq (K := K) (k := 3)) := by ext y; simp [φ, Submodule.mem_map]
  have hker_ge : Module.finrank K Pi0 ≤ Module.finrank K (LinearMap.ker φ) := by
    let incl : Pi0 →ₗ[K] LinearMap.ker φ :=
      { toFun := fun x => ⟨⟨x.1, hPi0P x.2⟩, hPi0W x.2⟩, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    exact LinearMap.finrank_le_finrank_of_injective (f := incl)
      fun _ _ h => Subtype.ext (congrArg (fun z => z.1.1) h)
  calc Module.finrank K Pi0 + delta (Module.finrank K F)
      ≤ Module.finrank K (LinearMap.ker φ) + Module.finrank K (P.map (Z6sq (K := K) (k := 3))) :=
        Nat.add_le_add hker_ge hdel
    _ = Module.finrank K (LinearMap.range φ) + Module.finrank K (LinearMap.ker φ) := by rw [hrange, add_comm]
    _ = Module.finrank K P := hrn

/-! #### 2.4 Weight-Graded Associated-Graded Decomposition on Standard Quintic Q-Monomials -/

/-- Separating weight `(1, 2, 4, 4, 4, 4, 4, 4)` and standardness modulo `C = (z_i², y₁² z_i)`. -/
def weight8 (u : Monomial 8) : ℕ := u 0 + 2 * u 1 + 4 * ∑ i : Fin 6, u (zCoord i)
def IsStandard8 (u : Monomial 8) : Prop :=
  (∀ i : Fin 6, u (zCoord i) ≤ 1) ∧ (2 ≤ u 1 → ∀ i : Fin 6, u (zCoord i) = 0)

/-- The 68 standard nonsquarefree quintic exponents modulo `C`. -/
abbrev StdQ5 := {u : OrderedExp 8 5 // IsStandard8 (exponentVector u) ∧ ¬ isSquarefreeExp u}

private lemma stdQ5_weight_le_14 (u : StdQ5) : weight8 (exponentVector u.1) ≤ 14 := by
  have hsum : exponentVector u.1 0 + exponentVector u.1 1 +
      ∑ i : Fin 6, exponentVector u.1 (zCoord i) = 5 := by
    have hd : degree (exponentVector u.1) = 5 := exponentVector_degree u.1
    change ∑ i : Fin 8, exponentVector u.1 i = 5 at hd
    rw [Fin.sum_univ_eight] at hd; rw [Fin.sum_univ_six]
    change exponentVector u.1 0 + exponentVector u.1 1 +
      (exponentVector u.1 2 + exponentVector u.1 3 + exponentVector u.1 4 +
        exponentVector u.1 5 + exponentVector u.1 6 + exponentVector u.1 7) = 5
    omega
  by_cases h1 : 2 ≤ exponentVector u.1 1
  · have hz : ∑ i : Fin 6, exponentVector u.1 (zCoord i) = 0 := Finset.sum_eq_zero fun i _ => u.2.1.2 h1 i
    simp only [weight8, hz, mul_zero, add_zero]; omega
  · have hns : 2 ≤ exponentVector u.1 0 := by
      obtain ⟨j, hj⟩ := (exponentVector_inQ u.1).mpr u.2.2
      by_cases hj2 : 2 ≤ j.val
      · have hle := u.2.1.1 ⟨j.val - 2, by omega⟩
        have hzc : zCoord ⟨j.val - 2, by omega⟩ = j := by apply Fin.ext; simp [zCoord]; omega
        rw [hzc] at hle; omega
      · have : j = 0 ∨ j = 1 := by omega
        rcases this with rfl | rfl <;> omega
    simp only [weight8]; omega

/-- Weight-`≤ m` filtration, coordinate restriction, and weight-`m` associated-graded layer. -/
def weightFil {ι : Type*} (w : ι → ℕ) (U : Submodule K (ι → K)) (m : ℕ) : Submodule K (ι → K) where
  carrier := {f ∈ U | ∀ i, m < w i → f i = 0}
  zero_mem' := ⟨U.zero_mem, fun _ _ => rfl⟩
  add_mem' := fun ⟨ha1, ha2⟩ ⟨hb1, hb2⟩ => ⟨U.add_mem ha1 hb1, fun i hi => by simp [ha2 i hi, hb2 i hi]⟩
  smul_mem' := fun c _ ⟨ha1, ha2⟩ => ⟨U.smul_mem c ha1, fun i hi => by simp [ha2 i hi]⟩

def restrictLinear {ι β : Type*} (g : β → ι) : (ι → K) →ₗ[K] (β → K) where
  toFun f b := f (g b)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def weightLayer {ι : Type*} (w : ι → ℕ) (U : Submodule K (ι → K)) (m : ℕ) :
    Submodule K ({i : ι // w i = m} → K) :=
  (weightFil w U m).map (restrictLinear (K := K) Subtype.val)

/-- Exact associated-graded dimension formula for a bounded weight filtration. -/
theorem finrank_weightFil_eq_sum {ι : Type*} [Fintype ι] (w : ι → ℕ) (U : Submodule K (ι → K)) :
    ∀ M, Module.finrank K (weightFil w U M) =
      ∑ m ∈ Finset.range (M + 1), Module.finrank K (weightLayer w U m)
  | 0 => by
    rw [Finset.sum_range_one]
    let res := (restrictLinear (K := K) (Subtype.val : {i : ι // w i = 0} → ι)).domRestrict (weightFil w U 0)
    have hinj : Function.Injective res := by
      rw [injective_iff_map_eq_zero]; intro f hf; apply Subtype.ext; ext i
      by_cases hi : w i = 0
      · exact congrFun hf ⟨i, hi⟩
      · exact f.2.2 i (by omega)
    have hrange : LinearMap.range res = weightLayer w U 0 := by ext g; simp [res, weightLayer, restrictLinear, Submodule.mem_map]
    rw [← hrange]; exact LinearEquiv.finrank_eq (LinearEquiv.ofInjective res hinj)
  | M + 1 => by
    rw [Finset.sum_range_succ, ← finrank_weightFil_eq_sum w U M]
    let res := (restrictLinear (K := K) (Subtype.val : {i : ι // w i = M + 1} → ι)).domRestrict (weightFil w U (M + 1))
    have hrn := LinearMap.finrank_range_add_finrank_ker res
    have hrange : LinearMap.range res = weightLayer w U (M + 1) := by ext g; simp [res, weightLayer, restrictLinear, Submodule.mem_map]
    have hker : Module.finrank K (LinearMap.ker res) = Module.finrank K (weightFil w U M) :=
      LinearEquiv.finrank_eq
        { toFun := fun f => ⟨f.1.1, f.1.2.1, fun i hi => by
            by_cases heq : w i = M + 1
            · exact congrFun f.2 ⟨i, heq⟩
            · exact f.1.2.2 i (by omega)⟩
          invFun := fun f => ⟨⟨f.1, f.2.1, fun i hi => f.2.2 i (by omega)⟩, by ext i; exact f.2.2 i.1 (by omega)⟩
          map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl
          left_inv := fun _ => rfl, right_inv := fun _ => rfl }
    rw [hrange, hker] at hrn; omega

/-- Construct a `StdQ5` exponent `y₀^a y₁^b z_S` with `a ≥ 2`, `b ≤ 1`, `a + b + k = 5`. -/
def mkStdQ5 {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1) (habk : a + b + k = 5) (S : Mon6 k) : StdQ5 :=
  let v : Fin 8 → ℕ := fun j =>
    if j.val = 0 then a else if j.val = 1 then b else
      if h : j.val - 2 < 6 then if (⟨j.val - 2, h⟩ : Fin 6) ∈ S.1 then 1 else 0 else 0
  have hv_sum : ∑ j : Fin 8, v j = 5 := by
    rw [Fin.sum_univ_eight]
    have hS : (∑ i : Fin 6, if i ∈ S.1 then 1 else 0) = k := by simp [S.2]
    rw [Fin.sum_univ_six] at hS; simp only [v, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
    have hsub : (if (⟨2 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) +
        (if (⟨3 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) + (if (⟨4 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) +
        (if (⟨5 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) + (if (⟨6 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) +
        (if (⟨7 - 2, by omega⟩ : Fin 6) ∈ S.1 then 1 else 0) = k := hS
    norm_num at hsub ⊢; omega
  ⟨⟨fun j => ⟨v j, by have := Finset.single_le_sum (f := v) (fun _ _ => Nat.zero_le _) (mem_univ j); omega⟩, hv_sum⟩,
   ⟨⟨fun i => by
        change v (zCoord i) ≤ 1
        have h0 : (zCoord i).val ≠ 0 := by simp [zCoord]
        have h1 : (zCoord i).val ≠ 1 := by simp [zCoord]
        simp only [v, h0, h1, ite_false]; split_ifs <;> omega,
     fun h => by change 2 ≤ v 1 at h; simp only [v, Fin.val_one, one_ne_zero, ite_false, ite_true] at h; omega⟩,
    fun h => by have h0 := h 0; change v 0 ≤ 1 at h0; simp only [v, Fin.val_zero, ite_true] at h0; omega⟩⟩

private lemma weight8_mkStdQ5 {k : ℕ} (a b : ℕ) (ha : 2 ≤ a) (hb : b ≤ 1)
    (habk : a + b + k = 5) (S : Mon6 k) :
    weight8 (exponentVector (mkStdQ5 a b ha hb habk S).1) = a + 2 * b + 4 * k := by
  have hz : (∑ i : Fin 6, exponentVector (mkStdQ5 a b ha hb habk S).1 (zCoord i)) = k := by
    calc (∑ i : Fin 6, exponentVector (mkStdQ5 a b ha hb habk S).1 (zCoord i))
        = ∑ i : Fin 6, if i ∈ S.1 then 1 else 0 := Finset.sum_congr rfl fun i _ => by
            change (if (zCoord i).val = 0 then a else if (zCoord i).val = 1 then b else
              if h : (zCoord i).val - 2 < 6 then if (⟨(zCoord i).val - 2, h⟩ : Fin 6) ∈ S.1 then 1 else 0 else 0) = _
            have h0 : (zCoord i).val ≠ 0 := by simp [zCoord]
            have h1 : (zCoord i).val ≠ 1 := by simp [zCoord]
            have hlt : (zCoord i).val - 2 < 6 := by simp [zCoord]
            simp only [h0, h1, hlt, ite_false, ↓reduceDIte]
            rw [show (⟨(zCoord i).val - 2, hlt⟩ : Fin 6) = i from Fin.ext (by simp [zCoord])]
      _ = k := by simp [S.2]
  have h0 : exponentVector (mkStdQ5 a b ha hb habk S).1 0 = a := by simp [mkStdQ5, exponentVector]
  have h1 : exponentVector (mkStdQ5 a b ha hb habk S).1 1 = b := by simp [mkStdQ5, exponentVector]
  simp [weight8, h0, h1, hz]

/-- Embeddings and initial layers for weights 14 (`y₀² D₃`), 12 (`y₀² y₁ D₂`), and 11 (`y₀³ D₂`). -/
def embed14 (S : Mon6 3) : StdQ5 := mkStdQ5 2 0 (by decide) (by decide) rfl S
def embed12 (S : Mon6 2) : StdQ5 := mkStdQ5 2 1 (by decide) (by decide) rfl S
def embed11 (S : Mon6 2) : StdQ5 := mkStdQ5 3 0 (by decide) (by decide) rfl S

def layer14 (U : Submodule K (StdQ5 → K)) : Submodule K (SqFree6 K 3) :=
  (weightFil (fun u : StdQ5 => weight8 (exponentVector u.1)) U 14).map (restrictLinear (K := K) embed14)
def layer12 (U : Submodule K (StdQ5 → K)) : Submodule K (SqFree6 K 2) :=
  (weightFil (fun u : StdQ5 => weight8 (exponentVector u.1)) U 12).map (restrictLinear (K := K) embed12)
def layer11 (U : Submodule K (StdQ5 → K)) : Submodule K (SqFree6 K 2) :=
  (weightFil (fun u : StdQ5 => weight8 (exponentVector u.1)) U 11).map (restrictLinear (K := K) embed11)

private lemma finrank_layer_le_weightLayer {k : ℕ} (m : ℕ)
    (emb : Mon6 k → StdQ5) (hemb : ∀ S, weight8 (exponentVector (emb S).1) = m)
    (U : Submodule K (StdQ5 → K)) :
    Module.finrank K
      ((weightFil (fun u : StdQ5 => weight8 (exponentVector u.1)) U m).map (restrictLinear (K := K) emb))
      ≤ Module.finrank K (weightLayer (fun u : StdQ5 => weight8 (exponentVector u.1)) U m) := by
  let pull : ({u : StdQ5 // weight8 (exponentVector u.1) = m} → K) →ₗ[K] (SqFree6 K k) :=
    restrictLinear (K := K) (fun S => ⟨emb S, hemb S⟩)
  have hcomp : ((weightFil (fun u : StdQ5 => weight8 (exponentVector u.1)) U m).map (restrictLinear (K := K) emb)) =
      (weightLayer (fun u : StdQ5 => weight8 (exponentVector u.1)) U m).map pull := by
    ext g; simp [weightLayer, pull, restrictLinear, Submodule.mem_map]
  rw [hcomp]; exact Submodule.finrank_map_le pull _

/-- The three disjoint weight layers (14, 12, 11) sum to at most `dim U`. -/
theorem finrank_layers_14_12_11_le (U : Submodule K (StdQ5 → K)) :
    Module.finrank K (layer14 U) + Module.finrank K (layer12 U) +
      Module.finrank K (layer11 U) ≤ Module.finrank K U := by
  classical
  let w : StdQ5 → ℕ := fun u => weight8 (exponentVector u.1)
  have htop : weightFil w U 14 = U := by
    ext f; exact ⟨fun hf => hf.1, fun hf => ⟨hf, fun u hu => absurd (stdQ5_weight_le_14 u) (not_le.mpr hu)⟩⟩
  have hsum := finrank_weightFil_eq_sum w U 14; rw [htop] at hsum
  change Module.finrank K U = ∑ m ∈ Finset.range 15, Module.finrank K (weightLayer w U m) at hsum
  have h14 : Module.finrank K (layer14 U) ≤ Module.finrank K (weightLayer w U 14) :=
    finrank_layer_le_weightLayer 14 embed14 (fun S => weight8_mkStdQ5 2 0 (by decide) (by decide) rfl S) U
  have h12 : Module.finrank K (layer12 U) ≤ Module.finrank K (weightLayer w U 12) :=
    finrank_layer_le_weightLayer 12 embed12 (fun S => weight8_mkStdQ5 2 1 (by decide) (by decide) rfl S) U
  have h11 : Module.finrank K (layer11 U) ≤ Module.finrank K (weightLayer w U 11) :=
    finrank_layer_le_weightLayer 11 embed11 (fun S => weight8_mkStdQ5 3 0 (by decide) (by decide) rfl S) U
  have hle := Finset.sum_le_sum_of_subset (f := fun m => Module.finrank K (weightLayer w U m))
    (show ({14, 12, 11} : Finset ℕ) ⊆ Finset.range 15 by decide)
  have htriple : (∑ m ∈ ({14, 12, 11} : Finset ℕ), Module.finrank K (weightLayer w U m)) =
      Module.finrank K (weightLayer w U 14) + Module.finrank K (weightLayer w U 12) +
      Module.finrank K (weightLayer w U 11) := by simp [Finset.sum_insert, add_assoc]
  rw [htriple] at hle; omega

/-- **W46 §4 Main Theorem (All-Coefficient Quintic Q-Bound):**
`dim Pi0 + delta (dim F) + 2 * dim F ≤ dim U`. -/
theorem w46_all_coefficient_quintic_Q_bound [CharZero K]
    (U : Submodule K (StdQ5 → K))
    (Pi0 : Submodule K (SqFree6 K 3)) (F : Submodule K (SqFree6 K 2))
    (hPi0W : Pi0 ≤ W6 K) (hPi014 : Pi0 ≤ layer14 U) (hF14 : shadowD F ≤ layer14 U)
    (hF12 : F ≤ layer12 U) (hF11 : F ≤ layer11 U) :
    Module.finrank K Pi0 + delta (Module.finrank K F) + 2 * Module.finrank K F ≤
      Module.finrank K U := by
  have h14 := weight14_layer_bound Pi0 (layer14 U) F hPi0W hPi014 hF14
  have h12 := Submodule.finrank_mono hF12
  have h11 := Submodule.finrank_mono hF11
  have hall := finrank_layers_14_12_11_le U; omega

/-- **Exact `hQ` form:** `p₀ + delta (32 - M₄) + 2 * (32 - M₄) ≤ 58 - b₅`. -/
theorem w46_quintic_Q_bound_numerical [CharZero K] {M₄ b₅ : ℕ}
    (U : Submodule K (StdQ5 → K))
    (Pi0 : Submodule K (SqFree6 K 3)) (F : Submodule K (SqFree6 K 2))
    (hPi0W : Pi0 ≤ W6 K) (hPi014 : Pi0 ≤ layer14 U) (hF14 : shadowD F ≤ layer14 U)
    (hF12 : F ≤ layer12 U) (hF11 : F ≤ layer11 U)
    (hFdim : Module.finrank K F = 32 - M₄) (hUdim : Module.finrank K U = 58 - b₅) :
    Module.finrank K Pi0 + delta (32 - M₄) + 2 * (32 - M₄) ≤ 58 - b₅ := by
  have h := w46_all_coefficient_quintic_Q_bound U Pi0 F hPi0W hPi014 hF14 hF12 hF11
  rwa [hFdim, hUdim] at h

end QuinticQBound

/-! ### Section 3: Exclusion of `(31,35,48)`, `(30,34,46)`, `(30,34,47)` & Bridge to `admissible` -/

section Consequences

/-- From `p₀ + p₁ + d = M₄ + 4` and `p₁, d ≤ 14`, the low layer satisfies `8 - (32 - M₄) ≤ p₀`. -/
theorem p0_lower_bound_of_layers {M₄ p₀ p₁ d : ℕ}
    (hp₁ : p₁ ≤ 14) (hd : d ≤ 14) (hsum : p₀ + p₁ + d = M₄ + 4) (hM : M₄ ≤ 32) :
    8 - (32 - M₄) ≤ p₀ := by omega

/-- **W46 §4 Table:** `M₄ = 31 → b₅ ≤ 47`, `M₄ = 30 → b₅ ≤ 45`, `M₄ = 29 → b₅ ≤ 44`. -/
theorem w46_b5_upper_bounds {M₄ b₅ p₀ p₁ d : ℕ}
    (hp₁ : p₁ ≤ 14) (hd : d ≤ 14) (hsum : p₀ + p₁ + d = M₄ + 4)
    (hQ : p₀ + delta (32 - M₄) + 2 * (32 - M₄) ≤ 58 - b₅) :
    (M₄ = 31 → b₅ ≤ 47) ∧ (M₄ = 30 → b₅ ≤ 45) ∧ (M₄ = 29 → b₅ ≤ 44) := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro rfl; simp [delta] at hQ; omega)

/-- Direct exclusion of `(31, 35, 48)`, `(30, 34, 46)`, `(30, 34, 47)` purely from `hQ`. -/
theorem w46_excludes_three_triples {p₀ p₁ d : ℕ} (hp₁ : p₁ ≤ 14) (hd : d ≤ 14) :
    ¬ (p₀ + p₁ + d = 35 ∧ p₀ + delta (32 - 31) + 2 * (32 - 31) ≤ 58 - 48) ∧
    ¬ (p₀ + p₁ + d = 34 ∧ p₀ + delta (32 - 30) + 2 * (32 - 30) ≤ 58 - 46) ∧
    ¬ (p₀ + p₁ + d = 34 ∧ p₀ + delta (32 - 30) + 2 * (32 - 30) ≤ 58 - 47) := by
  refine ⟨?_, ?_, ?_⟩ <;> (rintro ⟨hsum, hQ⟩; simp [delta] at hQ; omega)

/-- Exclusion of the three triples in both `admissible` and `admissible_w48`. -/
theorem w46_excludes_three_triples_admissible (p₀ p₁ d : ℕ) :
    ¬ admissible 31 48 p₀ p₁ d ∧ ¬ admissible 30 46 p₀ p₁ d ∧ ¬ admissible 30 47 p₀ p₁ d ∧
    ¬ admissible_w48 31 48 p₀ p₁ d ∧ ¬ admissible_w48 30 46 p₀ p₁ d ∧ ¬ admissible_w48 30 47 p₀ p₁ d := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (intro h; have hQ := h.2.2.2.2.1; have hsum := h.2.2.2.1;
     have hp1 := h.2.1; have hd := h.2.2.1; simp [delta] at hQ; omega)

/-- Supply `SexticEightFourLayerShadow.admissible` directly from the W46 §4 Q-bound. -/
theorem admissible_of_w46_Q_bound {K : Type*} [Field K] [CharZero K] {M₄ b₅ p₁ d : ℕ}
    (U : Submodule K (StdQ5 → K))
    (Pi0 : Submodule K (SqFree6 K 3)) (F : Submodule K (SqFree6 K 2))
    (hPi0W : Pi0 ≤ W6 K) (hPi014 : Pi0 ≤ layer14 U) (hF14 : shadowD F ≤ layer14 U)
    (hF12 : F ≤ layer12 U) (hF11 : F ≤ layer11 U)
    (hFdim : Module.finrank K F = 32 - M₄) (hUdim : Module.finrank K U = 58 - b₅)
    (hp₁ : p₁ ≤ 14) (hd : d ≤ 14) (hsum : Module.finrank K Pi0 + p₁ + d = M₄ + 4)
    (hL : L (Module.finrank K Pi0) p₁ d ≤ b₅) :
    admissible M₄ b₅ (Module.finrank K Pi0) p₁ d := by
  have hp₀ : Module.finrank K Pi0 ≤ 14 := by have := Submodule.finrank_mono hPi0W; rwa [finrank_W6] at this
  exact ⟨hp₀, hp₁, hd, hsum,
    w46_quintic_Q_bound_numerical U Pi0 F hPi0W hPi014 hF14 hF12 hF11 hFdim hUdim, hL⟩

/-- Supply `SexticEightW48ThreeAnnihilator.admissible_w48` directly from the W46 §4 Q-bound. -/
theorem admissible_w48_of_w46_Q_bound {K : Type*} [Field K] [CharZero K] {M₄ b₅ p₁ d : ℕ}
    (U : Submodule K (StdQ5 → K))
    (Pi0 : Submodule K (SqFree6 K 3)) (F : Submodule K (SqFree6 K 2))
    (hPi0W : Pi0 ≤ W6 K) (hPi014 : Pi0 ≤ layer14 U) (hF14 : shadowD F ≤ layer14 U)
    (hF12 : F ≤ layer12 U) (hF11 : F ≤ layer11 U)
    (hFdim : Module.finrank K F = 32 - M₄) (hUdim : Module.finrank K U = 58 - b₅)
    (hp₁ : p₁ ≤ 14) (hd : d ≤ 14) (hsum : Module.finrank K Pi0 + p₁ + d = M₄ + 4)
    (hL : L_w48 (Module.finrank K Pi0) p₁ d ≤ b₅) :
    admissible_w48 M₄ b₅ (Module.finrank K Pi0) p₁ d := by
  have hp₀ : Module.finrank K Pi0 ≤ 14 := by have := Submodule.finrank_mono hPi0W; rwa [finrank_W6] at this
  exact ⟨hp₀, hp₁, hd, hsum,
    w46_quintic_Q_bound_numerical U Pi0 F hPi0W hPi014 hF14 hF12 hF11 hFdim hUdim, hL⟩

end Consequences

end WaringEsymm4.SexticEightW46QBound
