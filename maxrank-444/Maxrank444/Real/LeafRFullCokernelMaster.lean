module

public import Maxrank444.Real.LeafRAndLeafCMasterClosure
import Maxrank444.Real.LeafRFullCokernelUnconditional
import Maxrank444.Real.LeafRSkewCongruenceFinal
import Maxrank444.Real.LeafRTransportSealed
import Maxrank444.Real.ClassicalQuarticSurfaceClassification
import Maxrank444.Real.TheoremKBoxToRegimeBridge
import Maxrank444.Real.NonConicalIrredOvaloidBridge
import Maxrank444.Real.OvaloidPointedConeSealed
import Maxrank444.Real.LeafRRankTwoSkewNetClosure
import Maxrank444.Real.QuaternionOvaloidClosure
import Maxrank444.Real.GeneralSkewOvaloidFactorizationSealed
import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

/-!
# Unconditional Assembly of `MasterLeafRTransport.fullCokernel`

Proves `masterLeafRTransport_fullCokernel_of_semidef` unconditionally modulo only
the semidefinite-determinant rank-≤-8 hypothesis `hSemidef`:
- `H.rank = 4`: reduces the definite skew three-space via
  `definite_skew_threeSpace_congruent_quatR` and `SO(4)` diagonalization to
  quaternion models `(3,1)`, `(2,2)`, and `(2,1,0)`, closing `(2,1,0)` via
  `nonSymmetric_cone_VB_hasRankLe_eight`, reducible `(3,1)` via
  `generalSkew_reducible_hasRankLe_eight`, and irreducible `(3,1)` / `(2,2)` via
  the explicit division triple `![1, (-R_i) R_j, (-R_i) R_k, (-R_i) B]` and
  `boxNet_to_hasRankLe_eight`.
- `H.rank = 2`: reduces the rank-two PSD skew three-space via
  `rankTwo_psd_skew_threeSpace_congruent_canonical` to `rankTwoNetTensor Q' E'`,
  closing singular `G` via `master_singular_net_hasRankLe_eight` and nonsingular
  `G` via `real_quartic_exhaustion_dispatch`, `modeSwitched_quadratic_factors_indefinite`,
  `leafC_master_hasRankLe_eight`, and the finite-singular-ray ovaloid closure
  combining `nonConical_irred_no4R_has_elliptic_point_unconditional` with
  `ovaloid_irred_finite_exterior_zeros_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix AxisOvaloid OvaloidPointedCone Set Filter Topology
open scoped BigOperators

/-! ### Section 1: Core Shared Ovaloid Closure for Finite Real Singular Rays -/

private theorem irreducible_neg_local {R : Type*} [CommRing R] {x : R} (hx : Irreducible x) :
    Irreducible (-x) :=
  (Associated.irreducible_iff ⟨(-1 : Rˣ), by simp⟩).mp hx

private theorem arc_nonneg_of_no_proper4R_local {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f)
    {a b : Space} (ha : 0 < f a) (hb : 0 < f b) (hab : LinearIndependent ℝ ![a, b]) :
    (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b t)) ∨ (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a (-b) t)) := by
  by_contra hn; push Not at hn; obtain ⟨⟨t, ht, hnt⟩, u, hu, hnu⟩ := hn
  have hc (d : Space) : Continuous (fun s : ℝ => f (arc a d s)) := hcont.comp (by unfold arc; fun_prop)
  obtain ⟨r, s, hr, hrs, hs, hfr, hfs⟩ :=
    two_roots_of_negative (hc b) (by simpa [arc] using ha) (by simpa [arc] using hb) ht hnt
  obtain ⟨v, w, hv, hvw, hw, hfv, hfw⟩ :=
    two_roots_of_negative (hc (-b)) (by simpa [arc] using ha)
      (by simpa [arc, value_neg hf] using hb) hu hnu
  have h12 : -(w / (1 - w)) < -(v / (1 - v)) := by
    have : v / (1 - v) < w / (1 - w) := (div_lt_div_iff₀ (by linarith) (by linarith)).2 (by nlinarith)
    linarith
  have h23 : -(v / (1 - v)) < r / (1 - r) := by
    linarith [div_pos hv (by linarith : 0 < 1 - v), div_pos hr (by linarith : 0 < 1 - r)]
  have h34 : r / (1 - r) < s / (1 - s) := (div_lt_div_iff₀ (by linarith) (by linarith)).2 (by nlinarith)
  apply hno
  refine ⟨a, b, hab, ⟨1, 0, by simpa using ha.ne'⟩, fun _ => 1,
    ![-(w / (1 - w)), -(v / (1 - v)), r / (1 - r), s / (1 - s)],
    fun i j hij => by fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> linarith, fun i => ?_⟩
  fin_cases i
  · simpa [neg_smul, smul_neg] using chart_root hf hw hfw
  · simpa [neg_smul, smul_neg] using chart_root hf (hvw.trans hw) hfv
  · simpa using chart_root hf (hrs.trans hs) hfr
  · simpa using chart_root hf hs hfs

private theorem positive_eq_union_of_no_proper4R_local {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a) :
    {b | 0 < f b} = ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
  ext b; constructor
  · intro hb; by_cases hab : LinearIndependent ℝ ![a, b]
    · rcases arc_nonneg_of_no_proper4R_local hcont hf hno ha hb hab with hp | hn
      · exact Or.inl ((mem_iff_of_independent hab).2 ⟨hb, hp⟩)
      · exact Or.inr ((mem_iff_of_independent (LinearIndependent.pair_neg_right_iff.mpr hab)).2
          ⟨by rw [value_neg hf]; exact hb, hn⟩)
    · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab; push Not at hab
      obtain ⟨d, hd⟩ := hab
      have hd₀ : d ≠ 0 := by rintro rfl; simp at hd; exact positive_ne_zero hf hb hd.symm
      rcases lt_or_gt_of_ne hd₀ with hneg | hpos
      · exact Or.inr (by
          change -b ∈ ConeCandidate f a
          rw [show -b = (-d) • a by rw [← hd, neg_smul]]
          exact positive_smul_base_mem hf ha (neg_pos.mpr hneg))
      · exact Or.inl (hd ▸ positive_smul_base_mem hf ha hpos)
  · rintro (h | h)
    · exact h.1
    · change 0 < f b; rw [← value_neg hf b]; exact h.1

private theorem exterior_nonpos_of_no_proper4R_local {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a)
    {x : Space} (hx : x ∉ ClosedCone f a) (hnx : -x ∉ ClosedCone f a) : f x ≤ 0 := by
  by_contra hn
  have hm : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union_of_no_proper4R_local hcont hf hno ha]; exact lt_of_not_ge hn
  exact hm.elim (fun h => hx (subset_closure h)) (fun h => hnx (subset_closure h))

private theorem pointed_closedCone_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) :
    ∀ x ∈ ClosedCone f a, -x ∈ ClosedCone f a → x = 0 := by
  have hopen : IsOpen (ConeCandidate f a) := by
    apply isOpen_iff_mem_nhds.mpr; intro b hb
    have hpos : ∀ᶠ c in 𝓝 b, 0 < f c := (isOpen_lt continuous_const hcont).mem_nhds hb.1
    by_cases hab : LinearIndependent ℝ ![a, b]
    · obtain ⟨t, ht, hneg⟩ : ∃ t ∈ Icc (0 : ℝ) 1, f (arc a (-b) t) < 0 := by
        by_contra hn; push Not at hn
        have hz := hplane a b hab (nonneg_plane_of_two_arcs hf
          (fun t ht => (hb.2 t ht).2) hn) 1 0
        simp at hz; linarith
      have hn := (isOpen_lt (hcont.comp
        (by unfold arc; fun_prop : Continuous fun c : Space => arc a (-c) t))
        continuous_const).mem_nhds hneg
      filter_upwards [hpos, hn] with c hc hn
      have hu : c ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
        rw [← positive_eq_union_of_no_proper4R_local hcont hf hno ha]; exact hc
      exact hu.resolve_right fun h => not_lt_of_ge (h.2 t ht).2 hn
    · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab; push Not at hab
      obtain ⟨d, hd⟩ := hab; have hdpos := scalar_pos_of_mem (hd ▸ hb)
      have harc : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc a b t) := fun t ht => by
        have hp : 0 < 1 - t + t * d := by
          by_cases he : t = 1
          · simpa [he] using hdpos
          · have := lt_of_le_of_ne ht.2 he; nlinarith [mul_nonneg ht.1 hdpos.le]
        rw [← hd, show arc a (d • a) t = (1 - t + t * d) • a by simp [arc, smul_smul, add_smul], hf]
        exact mul_pos (pow_pos hp 4) ha
      filter_upwards [hpos, eventually_positive_arc hcont harc] with c hc harc
      exact ⟨hc, fun t ht => ⟨positive_ne_zero hf (harc t ht), (harc t ht).le⟩⟩
  have hopen_anti : IsOpen (Antipodal (ConeCandidate f a)) := hopen.preimage continuous_neg
  have hpos_arc {b c : Space} (hb : b ∈ ConeCandidate f a)
      (hp : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc b c t)) :
      ∀ t ∈ Icc (0 : ℝ) 1, arc b c t ∈ ConeCandidate f a := by
    have hi : IsPreconnected (arc b c '' Icc (0 : ℝ) 1) :=
      isPreconnected_Icc.image _ (by unfold arc; fun_prop)
    have hs : arc b c '' Icc (0 : ℝ) 1 ⊆ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
      rw [← positive_eq_union_of_no_proper4R_local hcont hf hno ha]
      rintro _ ⟨u, hu, rfl⟩; exact hp u hu
    have hm : (arc b c '' Icc (0 : ℝ) 1 ∩ ConeCandidate f a).Nonempty :=
      ⟨b, ⟨0, by norm_num, by simp [arc]⟩, hb⟩
    exact fun t ht => hi.subset_left_of_subset_union hopen hopen_anti
      (disjoint_antipodal hf hplane ha) hs hm ⟨t, ht, rfl⟩
  have hnonneg_arc {b c : Space} (hb : b ∈ ConeCandidate f a) (hc : c ∈ ConeCandidate f a) :
      ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc b c t) := fun t ht => by
    by_contra hn
    obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ := isOpen_prod_iff.mp ((hopen.prod hopen).inter
      (isOpen_lt (hcont.comp (by unfold arc; fun_prop : Continuous fun p : Space × Space => arc p.1 p.2 t))
        continuous_const)) b c ⟨⟨hb, hc⟩, lt_of_not_ge hn⟩
    obtain ⟨d, hd, e, he, hde, hg⟩ := hgeneric U V hU ⟨b, hbU⟩ hV ⟨c, hcV⟩
    have hpair := hUV (show (d, e) ∈ U ×ˢ V from ⟨hd, he⟩)
    have hp : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc d (-e) u) :=
      (arc_nonneg_of_no_proper4R_local hcont hf hno hpair.1.1.1 hpair.1.2.1 hde).resolve_left fun h =>
        not_lt_of_ge (h t ht) hpair.2
    have hne : -e ∈ ConeCandidate f a := by
      simpa [arc] using hpos_arc hpair.1.1
        (hg hp hpair.1.1.1 (by rw [value_neg hf]; exact hpair.1.2.1)) 1 (by norm_num)
    exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) hpair.1.2 hne
  have hconv : Convex ℝ (ClosedCone f a) := fun x hx y hy s t hs ht hst => by
    have harc_cl (b : Space) (hb : b ∈ ConeCandidate f a) (c : Space) (hc : c ∈ ConeCandidate f a) :
        arc b c t ∈ ClosedCone f a := by
      apply mem_closure_iff.mpr; intro O hO hxO
      obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ := isOpen_prod_iff.mp
        ((hopen.prod hopen).inter
          (hO.preimage (by unfold arc; fun_prop : Continuous fun p : Space × Space => arc p.1 p.2 t)))
        b c ⟨⟨hb, hc⟩, hxO⟩
      obtain ⟨d, hd, e, he, _, hg⟩ := hgeneric U (Antipodal V)
        hU ⟨b, hbU⟩ (hV.preimage continuous_neg) ⟨-c, by simpa [Antipodal] using hcV⟩
      have hpair := hUV (show (d, -e) ∈ U ×ˢ V from ⟨hd, he⟩)
      have hp := hnonneg_arc hpair.1.1 hpair.1.2
      exact ⟨arc d (-e) t, hpair.2,
        hpos_arc hpair.1.1 (hg hp hpair.1.1.1 hpair.1.2.1) t ⟨ht, by linarith⟩⟩
    have hF : Continuous (fun p : Space × Space => arc p.1 p.2 t) := by unfold arc; fun_prop
    have hm := map_mem_closure₂ hF hx hy harc_cl
    have he : 1 - t = s := by linarith
    simpa only [arc, he, ClosedCone, closure_closure] using hm
  have hpos_mem {x : Space} (hx : x ∈ ClosedCone f a) (hp : 0 < f x) : x ∈ ConeCandidate f a := by
    have hd := (disjoint_antipodal hf hplane ha).closure_left hopen_anti
    have hu : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
      rw [← positive_eq_union_of_no_proper4R_local hcont hf hno ha]; exact hp
    exact hu.resolve_right (fun hn => Set.disjoint_left.mp hd hx hn)
  intro x hx hnx; by_contra hzero
  have hab : LinearIndependent ℝ ![a, x] := by
    by_contra hn
    rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hn; push Not at hn
    obtain ⟨d, hd⟩ := hn
    have hd0 : d ≠ 0 := by rintro rfl; simp only [zero_smul] at hd; exact hzero hd.symm
    have hp : 0 < f x := by
      rw [← hd, hf]; exact mul_pos ((show Even 4 from ⟨2, rfl⟩).pow_pos hd0) ha
    exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha)
      (hpos_mem hx hp) (hpos_mem hnx (by rw [value_neg hf]; exact hp))
  have hhalf : ∀ s t : ℝ, 0 ≤ s → 0 ≤ f (s • a + t • x) := fun s t hs => by
    have haK := nonnegative_smul_mem_closedCone hf ha (subset_closure (base_mem hf ha)) hs
    have htK : t • x ∈ ClosedCone f a := by
      by_cases ht : 0 ≤ t
      · exact nonnegative_smul_mem_closedCone hf ha hx ht
      · simpa using nonnegative_smul_mem_closedCone hf ha hnx (neg_nonneg.mpr (le_of_not_ge ht))
    exact closedCone_nonneg hcont (add_mem_closedCone hf ha hconv haK htK)
  have hfull : ∀ s t : ℝ, 0 ≤ f (s • a + t • x) := fun s t => by
    by_cases hs : 0 ≤ s
    · exact hhalf s t hs
    · simpa only [neg_smul, ← neg_add, value_neg hf] using
        hhalf (-s) (-t) (neg_nonneg.mpr (le_of_not_ge hs))
  have hz := hplane a x hab hfull 1 0
  simp only [one_smul, zero_smul, add_zero] at hz; linarith

private theorem exterior_zero_is_leafModeSingular
    (U : Tensor3 ℝ 4 4 4) (hno : ¬ TheoremQ.HasProper4RLine (fun x => -(leafMatrix U x).det))
    {b : Space} (hb : (leafMatrix U b).det < 0)
    {x : Space} (hxK : x ∉ ClosedCone (fun y => -(leafMatrix U y).det) b)
    (hnxK : -x ∉ ClosedCone (fun y => -(leafMatrix U y).det) b)
    (hfx : -(leafMatrix U x).det = 0) : LeafModeSingular U x := by
  let f : Space → ℝ := fun y => -(leafMatrix U y).det
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det U).neg
  have hf_scale : QuarticScaling f := fun c y => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det U c y; dsimp only at h; dsimp only [f]; linarith
  have hmax : IsLocalMax f x := by
    have hU := (closedCone_isClosed f b).isOpen_compl.mem_nhds hxK
    have hV := ((closedCone_isClosed f b).preimage continuous_neg).isOpen_compl.mem_nhds hnxK
    filter_upwards [hU, hV] with y hy hny
    change f y ≤ -(leafMatrix U x).det
    rw [hfx]
    exact exterior_nonpos_of_no_proper4R_local hf_cont hf_scale hno (by dsimp [f]; linarith) hy hny
  refine ⟨by linarith, fun z => ?_⟩
  have hlin (t : ℝ) : leafMatrix U (x + t • z) = leafMatrix U x + t • leafMatrix U z := by
    simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_smul, mul_smul,
      Finset.sum_add_distrib, Finset.smul_sum]
  have hd : HasDerivAt (fun t : ℝ => (leafMatrix U (x + t • z)).det)
      (leafDetDifferential (leafMatrix U x) (leafMatrix U z)) 0 := by
    simpa only [hlin] using leaf_hasDerivAt_det (leafMatrix U x) (leafMatrix U z)
  have hcont_line : Continuous (fun t : ℝ => x + t • z) :=
    continuous_const.add (continuous_id.smul continuous_const)
  have hmax1 : IsLocalMax (fun t : ℝ => f (x + t • z)) 0 := by
    have htend : Tendsto (fun t : ℝ => x + t • z) (𝓝 (0 : ℝ)) (𝓝 x) := by
      simpa using (hcont_line.continuousAt (x := (0 : ℝ))).tendsto
    have hev := htend.eventually hmax
    simpa [IsLocalMax, IsMaxFilter] using hev
  have hd0 : deriv (fun t : ℝ => f (x + t • z)) 0 = 0 := hmax1.deriv_eq_zero
  have hdneg : HasDerivAt (fun t : ℝ => f (x + t • z))
      (-leafDetDifferential (leafMatrix U x) (leafMatrix U z)) 0 := hd.neg
  have hdiff0 : leafDetDifferential (leafMatrix U x) (leafMatrix U z) = 0 := by
    have h := hdneg.deriv; linarith
  rwa [hdiff0] at hd

private theorem nonConical_irred_finiteSingularRays_of_elliptic_neg
    (U : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet U)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hL : L ≠ 0)
    (hell : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix U x).det) z L)
    (S : Finset Space)
    (hS : ∀ p : Space, p ≠ 0 → LeafModeSingular U p → ∃ q ∈ S, ∃ c : ℝ, p = c • q) :
    HasRankLe U 8 := by
  let f : Space → ℝ := fun x => -(leafMatrix U x).det
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det U).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det U c x; dsimp only at h; dsimp only [f]; linarith
  have hf_poly : QuarticOnLines f := fun u v => by
    obtain ⟨p, hdeg, hev⟩ := TheoremQ.quarticOnLines_leafMatrix_det U u v
    exact ⟨-p, by simpa using hdeg, fun t => by simp [f, hev t]⟩
  have hno_prop : ¬ TheoremQ.HasProper4RLine f := by
    rw [show f = fun x => -(leafMatrix U x).det from rfl, TheoremQ.hasProper4RLine_neg_iff]
    exact hnc.2.2.2.1
  have hplane : NoNonnegativePositiveLine f :=
    TheoremQ.lemmaE'_no_nonnegative_positive_line_of_elliptic_point hf_cont hf_scale hf_poly hno_prop hell hL
  have hgeneric : HasGenericTransversalLine f := by
    simpa [f, eval_detPoly] using
      hasGenericTransversalLine_of_irreducible (-detPoly U) (irreducible_neg_local hnc.1)
  obtain ⟨_, b, _, hb⟩ := hnc.2.2.1
  have hb_pos : 0 < f b := by dsimp [f]; linarith
  have hCov : CoversExteriorZeroRays f b S := fun x hx0 hxK hnxK hfx =>
    hS x hx0 (exterior_zero_is_leafModeSingular U hno_prop hb hxK hnxK hfx)
  have hpointed := pointed_closedCone_of_no_proper4R hf_cont hf_scale hno_prop hplane hgeneric hb_pos
  have hnoline : ∀ u v : Space, LinearIndependent ℝ ![u, v] → ∃ s t : ℝ, f (s • u + t • v) ≠ 0 := by
    intro u v huv; by_contra hline; push Not at hline
    have hpt_ne (t : ℝ) : u + t • v ≠ 0 := fun h0 =>
      one_ne_zero (LinearIndependent.pair_iff.mp huv 1 t (by simpa using h0)).1
    have hv_ne : v ≠ 0 := fun h0 =>
      one_ne_zero (LinearIndependent.pair_iff.mp huv 0 1 (by simp [h0])).2
    by_cases hex : ∃ t₀ : ℝ, u + t₀ • v ∉ ClosedCone f b ∧ -(u + t₀ • v) ∉ ClosedCone f b
    · obtain ⟨t₀, ht₀1, ht₀2⟩ := hex
      have hopenE : IsOpen ((ClosedCone f b)ᶜ ∩ {x : Space | -x ∉ ClosedCone f b}) :=
        (closedCone_isClosed f b).isOpen_compl.inter
          ((closedCone_isClosed f b).preimage continuous_neg).isOpen_compl
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
        (hopenE.preimage (by fun_prop : Continuous fun t : ℝ => u + t • v)) t₀ ⟨ht₀1, ht₀2⟩
      have hray_uniq (p : Space) (t₁ t₂ : ℝ) (h1 : ∃ c : ℝ, u + t₁ • v = c • p)
          (h2 : ∃ c : ℝ, u + t₂ • v = c • p) : t₁ = t₂ := by
        obtain ⟨c₁, hc₁⟩ := h1; obtain ⟨c₂, hc₂⟩ := h2
        have hc1_ne : c₁ ≠ 0 := by rintro rfl; simp at hc₁; exact hpt_ne t₁ hc₁
        have h0 := LinearIndependent.pair_iff.mp huv (c₂ - c₁) (c₂ * t₁ - c₁ * t₂) (by
          have : c₂ • (u + t₁ • v) - c₁ • (u + t₂ • v) = 0 := by
            rw [hc₁, hc₂, smul_smul, smul_smul, mul_comm, sub_self]
          convert this using 1; module)
        have hc12 : c₂ = c₁ := sub_eq_zero.mp h0.1; rw [hc12] at h0
        exact sub_eq_zero.mp ((mul_eq_zero.mp (show c₁ * (t₁ - t₂) = 0 by linarith [h0.2])).resolve_left hc1_ne)
      have hsub : Ioo (t₀ - δ) (t₀ + δ) ⊆ ⋃ p ∈ S, {t : ℝ | ∃ c : ℝ, u + t • v = c • p} := by
        intro t ht
        have hE := hball (show t ∈ Metric.ball t₀ δ by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          exact ⟨by linarith [ht.1], by linarith [ht.2]⟩)
        obtain ⟨p, hpS, c, hc⟩ := hCov (u + t • v) (hpt_ne t) hE.1 hE.2 (by simpa using hline 1 t)
        exact Set.mem_biUnion hpS ⟨c, hc⟩
      have hfin : (Ioo (t₀ - δ) (t₀ + δ)).Finite :=
        (S.finite_toSet.biUnion fun p _ =>
          Set.Subsingleton.finite fun t₁ h1 t₂ h2 => hray_uniq p t₁ t₂ h1 h2).subset hsub
      exact (Set.Ioo_infinite (by linarith : t₀ - δ < t₀ + δ)) hfin
    · push Not at hex
      let A : Set ℝ := {t : ℝ | u + t • v ∈ ClosedCone f b}
      let B : Set ℝ := {t : ℝ | -(u + t • v) ∈ ClosedCone f b}
      have hA_cl : IsClosed A := (closedCone_isClosed f b).preimage (by fun_prop)
      have hB_cl : IsClosed B := (closedCone_isClosed f b).preimage (by fun_prop)
      have hAB_univ : A ∪ B = Set.univ := Set.ext fun t => by
        simp only [Set.mem_union, Set.mem_univ, iff_true, A, B, Set.mem_ofPred_eq]
        by_cases hA : u + t • v ∈ ClosedCone f b
        · exact Or.inl hA
        · exact Or.inr (hex t hA)
      have hAB_disj : Disjoint A B := Set.disjoint_left.mpr fun t htA htB =>
        hpt_ne t (hpointed (u + t • v) htA htB)
      have hA_open : IsOpen A := by
        have hEq : A = Bᶜ := Set.ext fun t => by
          constructor
          · exact fun htA htB => Set.disjoint_left.mp hAB_disj htA htB
          · intro htB
            have : t ∈ A ∪ B := by rw [hAB_univ]; trivial
            exact this.resolve_right htB
        rw [hEq]; exact hB_cl.isOpen_compl
      have hB_open : IsOpen B := by
        have hEq : B = Aᶜ := Set.ext fun t => by
          constructor
          · exact fun htB htA => Set.disjoint_left.mp hAB_disj htA htB
          · intro htA
            have : t ∈ A ∪ B := by rw [hAB_univ]; trivial
            exact this.resolve_left htA
        rw [hEq]; exact hA_cl.isOpen_compl
      have hA_or_B : A = Set.univ ∨ B = Set.univ := by
        by_cases hAne : A.Nonempty
        · left
          have hB_empty : B = ∅ := by
            by_contra hBne
            have hconn := isPreconnected_univ (α := ℝ)
            have hne := hconn A B hA_open hB_open (by rw [hAB_univ])
              (by simpa using hAne) (by simpa using Set.nonempty_iff_ne_empty.mpr hBne)
            obtain ⟨t, _, htA, htB⟩ := hne
            exact Set.disjoint_left.mp hAB_disj htA htB
          rw [hB_empty, Set.union_empty] at hAB_univ; exact hAB_univ
        · right
          rw [Set.not_nonempty_iff_eq_empty.mp hAne, Set.empty_union] at hAB_univ; exact hAB_univ
      have hlimit (u' v' : Space) (hv' : v' ≠ 0) (hall : ∀ t : ℝ, u' + t • v' ∈ ClosedCone f b) : False := by
        have hpos_v : v' ∈ ClosedCone f b := by
          have htend : Tendsto (fun n : ℕ => ((n : ℝ) + 1)⁻¹ • u' + v') atTop (𝓝 v') := by
            have h0 : Tendsto (fun n : ℕ => ((n : ℝ) + 1)⁻¹) atTop (𝓝 (0 : ℝ)) :=
              tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
            simpa using (h0.smul (tendsto_const_nhds (x := u'))).add (tendsto_const_nhds (x := v'))
          refine (closedCone_isClosed f b).mem_of_tendsto htend (Eventually.of_forall fun n => ?_)
          have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
          have heq : ((n : ℝ) + 1)⁻¹ • u' + v' = ((n : ℝ) + 1)⁻¹ • (u' + ((n : ℝ) + 1) • v') := by
            rw [smul_add, smul_smul, inv_mul_cancel₀ hn.ne', one_smul]
          rw [heq]; exact nonnegative_smul_mem_closedCone hf_scale hb_pos (hall _) (inv_nonneg.mpr hn.le)
        have hneg_v : -v' ∈ ClosedCone f b := by
          have htend : Tendsto (fun n : ℕ => ((n : ℝ) + 1)⁻¹ • u' + (-v')) atTop (𝓝 (-v')) := by
            have h0 : Tendsto (fun n : ℕ => ((n : ℝ) + 1)⁻¹) atTop (𝓝 (0 : ℝ)) :=
              tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
            simpa using (h0.smul (tendsto_const_nhds (x := u'))).add (tendsto_const_nhds (x := -v'))
          refine (closedCone_isClosed f b).mem_of_tendsto htend (Eventually.of_forall fun n => ?_)
          have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
          have heq : ((n : ℝ) + 1)⁻¹ • u' + (-v') = ((n : ℝ) + 1)⁻¹ • (u' + (-((n : ℝ) + 1)) • v') := by
            rw [smul_add, smul_smul, mul_neg, inv_mul_cancel₀ hn.ne', neg_smul, one_smul]
          rw [heq]; exact nonnegative_smul_mem_closedCone hf_scale hb_pos (hall _) (inv_nonneg.mpr hn.le)
        exact hv' (hpointed v' hpos_v hneg_v)
      rcases hA_or_B with hA | hB
      · exact hlimit u v hv_ne fun t => by
          have : t ∈ A := by rw [hA]; trivial
          exact this
      · exact hlimit (-u) (-v) (neg_ne_zero.mpr hv_ne) fun t => by
          have : t ∈ B := by rw [hB]; trivial
          simpa [B, neg_add, smul_neg, add_comm] using this
  have hno4r : ¬ Has4RLine f := by
    rw [TheoremQ.has4RLine_iff_hasProper4RLine_of_no_real_line hf_scale hnoline]
    exact hno_prop
  exact ovaloid_irred_finite_exterior_zeros_hasRankLe_eight U hnc.1 hno4r hplane hgeneric hb hCov

private theorem nonConical_irred_finiteSingularRays_hasRankLe_eight
    (U : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet U)
    (S : Finset Space)
    (hS : ∀ p : Space, p ≠ 0 → LeafModeSingular U p → ∃ q ∈ S, ∃ c : ℝ, p = c • q) :
    HasRankLe U 8 := by
  obtain ⟨z, L, hL, hell_neg | hell_pos⟩ :=
    nonConical_irred_no4R_has_elliptic_point_unconditional U hnc
  · exact nonConical_irred_finiteSingularRays_of_elliptic_neg U hnc hL hell_neg S hS
  · let U' := signFlipTensor U
    have hdet' (x : Space) : (leafMatrix U' x).det = -(leafMatrix U x).det := by
      have h : leafMatrix U' x = Matrix.diagonal ![-1, 1, 1, 1] * leafMatrix U x := by
        simp [U', signFlipTensor, leafMatrix, Matrix.mul_sum]
      rw [h, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four]; simp
    have hpoly' : detPoly U' = -detPoly U := by
      apply MvPolynomial.funext; intro x
      rw [eval_detPoly, map_neg, eval_detPoly, hdet']
    have hnc' : IsNonConicalIrredNo4RDet U' := by
      obtain ⟨hirr, hirrC, ⟨a, b, ha, hb⟩, hno4r, hnotcone⟩ := hnc
      refine ⟨by rw [hpoly']; exact irreducible_neg_local hirr,
        by rw [hpoly', map_neg]; exact irreducible_neg_local hirrC,
        ⟨b, a, by rw [hdet']; linarith, by rw [hdet']; linarith⟩,
        fun h => hno4r ((TheoremQ.hasProper4RLine_neg_iff _).mp (by simpa only [hdet'] using h)),
        fun ⟨v, hv, hinv⟩ => hnotcone ⟨v, hv, fun x s => by
          have := hinv x s; simp only [hdet'] at this; linarith⟩⟩
    have hell' : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix U' x).det) z L := by
      simpa only [hdet', neg_neg] using hell_pos
    have hS' : ∀ p : Space, p ≠ 0 → LeafModeSingular U' p → ∃ q ∈ S, ∃ c : ℝ, p = c • q := by
      intro p hp ⟨h0, hd⟩
      refine hS p hp ⟨by rw [hdet'] at h0; linarith, fun w => ?_⟩
      convert (hd w).neg using 1
      · funext t; simp [hdet']
      · simp
    have h8' := nonConical_irred_finiteSingularRays_of_elliptic_neg U' hnc' hL hell' S hS'
    have hsq : Matrix.diagonal (![-1, 1, 1, 1] : Fin 4 → ℝ) * Matrix.diagonal ![-1, 1, 1, 1] = 1 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
    convert hasRankLe_mul_left (Matrix.diagonal ![-1, 1, 1, 1]) h8' using 1
    funext k; simp [U', signFlipTensor, ← Matrix.mul_assoc, hsq]

/-! ### Section 2: Case A — Definite Skew Three-Spaces (`H.rank = 4`) & Quaternion Models -/

private theorem neg_quaternionRi_mul_self :
    (-quaternionRi) * quaternionRi = (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [quaternionRi, Matrix.mul_apply, Fin.sum_univ_four]

private theorem neg_quaternionRi_det : (-quaternionRi).det = 1 := by
  rw [Matrix.det_succ_row_zero]
  simp [quaternionRi, Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]

private theorem quatModel_division_hasRankLe_eight (B : Matrix (Fin 4) (Fin 4) ℝ)
    (hirr : Irreducible (detPoly ![B, quaternionRi, quaternionRj, quaternionRk]))
    (hneg : ∃ b : Fin 4 → ℝ,
      (leafMatrix ![B, quaternionRi, quaternionRj, quaternionRk] b).det < 0) :
    HasRankLe (quatModelGeneral B) 8 := by
  let T : Tensor3 ℝ 4 4 4 := ![B, quaternionRi, quaternionRj, quaternionRk]
  let L : Matrix (Fin 4) (Fin 4) ℝ := -quaternionRi
  let M₀ : Matrix (Fin 4) (Fin 4) ℝ := L * quaternionRj
  let A₀ : Matrix (Fin 4) (Fin 4) ℝ := L * quaternionRk
  let D₀ : Matrix (Fin 4) (Fin 4) ℝ := L * B
  let T' : Tensor3 ℝ 4 4 4 := fun i => ![1, M₀, A₀, D₀] i
  have hdiv : Div443.IsDivisionTriple M₀ A₀ := by
    intro r s t hne
    have hfac : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • M₀ + t • A₀ = L * rightQuat r s t := by
      dsimp [M₀, A₀, L, rightQuat]
      rw [Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul,
        neg_quaternionRi_mul_self]
    rw [hfac, Matrix.det_mul, neg_quaternionRi_det, one_mul, rightQuat_det]
    apply pow_ne_zero 2
    intro hz
    have hr : r = 0 := by nlinarith [sq_nonneg r, sq_nonneg s, sq_nonneg t]
    have hs : s = 0 := by nlinarith [sq_nonneg r, sq_nonneg s, sq_nonneg t]
    have ht : t = 0 := by nlinarith [sq_nonneg r, sq_nonneg s, sq_nonneg t]
    rcases hne with h | h | h
    · exact h hr
    · exact h hs
    · exact h ht
  have hleaf (x : Fin 4 → ℝ) :
      leafMatrix T' x = L * leafMatrix T ![x 3, x 0, x 1, x 2] := by
    have h1 : L * quaternionRi = (1 : Matrix (Fin 4) (Fin 4) ℝ) := neg_quaternionRi_mul_self
    simp [leafMatrix, T', T, M₀, A₀, D₀, Fin.sum_univ_four,
      Matrix.mul_add, h1]
    abel
  have hdet' (x : Fin 4 → ℝ) :
      (leafMatrix T' x).det = (leafMatrix T ![x 3, x 0, x 1, x 2]).det := by
    rw [hleaf, Matrix.det_mul, neg_quaternionRi_det, one_mul]
  obtain ⟨b, hb⟩ := hneg
  let b' : Fin 4 → ℝ := ![b 1, b 2, b 3, b 0]
  have hb' : (leafMatrix T' b').det < 0 := by
    rw [hdet']
    have hb_eq : ![b' 3, b' 0, b' 1, b' 2] = b := by ext i; fin_cases i <;> rfl
    rw [hb_eq]; exact hb
  have hback : HasRankLe T' 8 → HasRankLe (quatModelGeneral B) 8 := by
    intro h8'
    have hLmul : HasRankLe (fun k => quaternionRi * T' k) 8 := hasRankLe_mul_left quaternionRi h8'
    have hperm : HasRankLe T 8 := by
      let R : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
      have hqL : quaternionRi * L = 1 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [L, quaternionRi, Matrix.mul_apply, Fin.sum_univ_four]
      convert hasRankLe_slice_map R hLmul using 1
      funext k; fin_cases k <;>
        simp [T, T', R, M₀, A₀, D₀, Fin.sum_univ_four, ← Matrix.mul_assoc, hqL]
    exact hasRankLe_mode2 hperm
  rcases OvaloidCorollaryD.divisionTriple_neg_det_hasRankLe_eight_or_persistent_pfaffian_net
      M₀ A₀ D₀ hdiv b' hb' with h8' | hbox'
  · exact hback h8'
  · apply hback
    have h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') :=
      Submodule.subset_span ⟨0, rfl⟩
    let σ : Equiv.Perm (Fin 4) :=
      { toFun := ![3, 0, 1, 2]
        invFun := ![1, 2, 3, 0]
        left_inv := fun i => by fin_cases i <;> rfl
        right_inv := fun i => by fin_cases i <;> rfl }
    have hpoly_eq : detPoly T' = MvPolynomial.rename σ (detPoly T) := by
      apply MvPolynomial.funext; intro x
      rw [eval_detPoly, hdet', MvPolynomial.eval_rename, eval_detPoly]
      congr 2; ext i; fin_cases i <;> rfl
    have hirr' : Irreducible (detPoly T') := by
      rw [hpoly_eq]
      exact (MulEquiv.irreducible_iff (MvPolynomial.renameEquiv ℝ σ).toMulEquiv).mpr hirr
    exact boxNet_to_hasRankLe_eight T' h1 hirr' ⟨b', hb'⟩ hbox'

private theorem detPoly_generalSkew_map_complex (a b c d : ℝ) (p : Fin 3 → ℝ) :
    (detPoly ![diagonalPart a b c d + leftQuat (p 0) (p 1) (p 2),
      quaternionRi, quaternionRj, quaternionRk]).map Complex.ofRealHom =
      generalSkewPoly a b c d p := by
  let T : Tensor3 ℝ 4 4 4 :=
    ![diagonalPart a b c d + leftQuat (p 0) (p 1) (p 2), quaternionRi, quaternionRj, quaternionRk]
  have hreal : detPoly T =
      generalSkewExpression (MvPolynomial.C a) (MvPolynomial.C b)
        (MvPolynomial.C c) (MvPolynomial.C d)
        (MvPolynomial.C (p 0)) (MvPolynomial.C (p 1)) (MvPolynomial.C (p 2))
        (MvPolynomial.X 0) (MvPolynomial.X 1) (MvPolynomial.X 2) (MvPolynomial.X 3) := by
    apply MvPolynomial.funext; intro x
    rw [eval_detPoly]
    have hl : leafMatrix T x = generalSkewPencil a b c d p (x 0) (x 1) (x 2) (x 3) := by
      simp [T, leafMatrix, generalSkewPencil, Fin.sum_univ_four, add_assoc]
    rw [hl, generalSkew_det_formula, ← generalSkew_expression_eq]
    simp [generalSkewExpression]
  rw [hreal]
  simp [generalSkewPoly, generalSkewExpression]

private theorem generalSkew_31_hasRankLe_eight (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (generalSkewTensor a b c d p) 8 := by
  let T : Tensor3 ℝ 4 4 4 :=
    ![diagonalPart a b c d + leftQuat (p 0) (p 1) (p 2), quaternionRi, quaternionRj, quaternionRk]
  by_cases hirr : Irreducible (detPoly T)
  · obtain ⟨_, t, y₁, y₂, y₃, hneg⟩ := generalSkew_signChanging a b c d p ha hb hc hd
    apply quatModel_division_hasRankLe_eight _ hirr
    refine ⟨![t, y₁, y₂, y₃], ?_⟩
    simpa [T, leafMatrix, generalSkewPencil, Fin.sum_univ_four, add_assoc] using hneg
  · apply AxisOvaloid.generalSkew_reducible_hasRankLe_eight a b c d p ha hb hc hd
    rw [← detPoly_generalSkew_map_complex a b c d p]
    intro hirrC
    apply hirr
    have hnu : ¬ IsUnit (detPoly T) := fun hu =>
      hirrC.not_isUnit (hu.map (MvPolynomial.map Complex.ofRealHom))
    refine ⟨hnu, fun g h hgh => ?_⟩
    have hghC := congrArg (MvPolynomial.map Complex.ofRealHom) hgh
    rw [map_mul] at hghC
    rcases hirrC.isUnit_or_isUnit hghC with hu | hu
    · left
      have hdeg0 : g.totalDegree = 0 := by
        obtain ⟨u, hu'⟩ := hu
        have h1 : (g.map Complex.ofRealHom).totalDegree = 0 := by
          have hinv : g.map Complex.ofRealHom * u.inv = 1 := by
            rw [← hu']; exact u.val_inv
          have hhom := isHomogeneous_of_mul (p := g.map Complex.ofRealHom) (q := u.inv)
            (n := 0) (by rw [hinv]; exact MvPolynomial.isHomogeneous_one (Fin 4) ℂ) (by rw [hinv]; exact one_ne_zero)
          omega
        have h2 : (g.map Complex.ofRealHom).totalDegree = g.totalDegree := by
          simp [MvPolynomial.totalDegree, MvPolynomial.support_map_of_injective _ Complex.ofRealHom.injective]
        omega
      have hgC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hdeg0
      have hc0 : g.coeff 0 ≠ 0 := fun hz => by
        rw [hgC, hz, map_zero, map_zero] at hu; exact not_isUnit_zero hu
      rw [hgC]; exact (isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C
    · right
      have hdeg0 : h.totalDegree = 0 := by
        obtain ⟨u, hu'⟩ := hu
        have h1 : (h.map Complex.ofRealHom).totalDegree = 0 := by
          have hinv : h.map Complex.ofRealHom * u.inv = 1 := by
            rw [← hu']; exact u.val_inv
          have hhom := isHomogeneous_of_mul (p := h.map Complex.ofRealHom) (q := u.inv)
            (n := 0) (by rw [hinv]; exact MvPolynomial.isHomogeneous_one (Fin 4) ℂ) (by rw [hinv]; exact one_ne_zero)
          omega
        have h2 : (h.map Complex.ofRealHom).totalDegree = h.totalDegree := by
          simp [MvPolynomial.totalDegree, MvPolynomial.support_map_of_injective _ Complex.ofRealHom.injective]
        omega
      have hhC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hdeg0
      have hc0 : h.coeff 0 ≠ 0 := fun hz => by
        rw [hhC, hz, map_zero, map_zero] at hu; exact not_isUnit_zero hu
      rw [hhC]; exact (isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C

/-- Elementary 1-variable quadratic rigidity: if `(1 + b s + c s²)(1 + b' s + c' s²) = (1 + s²)²`
over `ℝ`, then `b = b' = 0` and `c = c' = 1`. -/
private theorem real_quad_factor_one_add_sq (b c b' c' : ℝ)
    (h : ∀ s : ℝ, (1 + b * s + c * s ^ 2) * (1 + b' * s + c' * s ^ 2) = (1 + s ^ 2) ^ 2) :
    b = 0 ∧ c = 1 ∧ b' = 0 ∧ c' = 1 := by
  have h1 := h 1; have hm1 := h (-1); have h2 := h 2; have hm2 := h (-2)
  have hbb' : b + b' = 0 := by linarith
  have hbc : b * c' + b' * c = 0 := by linarith
  have hcc' : c * c' = 1 := by linarith
  have hsum : c + c' + b * b' = 2 := by linarith
  have hb' : b' = -b := by linarith
  rw [hb'] at hbc hsum
  have hbc' : b * (c' - c) = 0 := by linarith
  by_cases hb0 : b = 0
  · subst hb0
    norm_num at hsum hb'
    have hc1 : (c - 1) ^ 2 = 0 := by linear_combination c * hsum - hcc'
    have hc : c = 1 := by nlinarith
    exact ⟨rfl, hc, by linarith, by linarith⟩
  · exfalso
    have hceq : c' = c := sub_eq_zero.mp ((mul_eq_zero.mp hbc').resolve_left hb0)
    rw [hceq] at hcc' hsum
    have hcsq : c ^ 2 = 1 := by nlinarith
    rcases sq_eq_one_iff.mp hcsq with hc1 | hcm1
    · rw [hc1] at hsum; exact hb0 (by nlinarith)
    · rw [hcm1] at hsum; nlinarith [sq_nonneg b]

private theorem homog_deg2_fin4_eval_real {g : MvPolynomial (Fin 4) ℝ}
    (hg : g.IsHomogeneous 2) :
    ∃ (c₀₀ c₀₁ c₀₂ c₀₃ c₁₁ c₁₂ c₁₃ c₂₂ c₂₃ c₃₃ : ℝ),
      ∀ t x y z : ℝ, MvPolynomial.eval ![t, x, y, z] g =
        c₁₁ * x ^ 2 + c₂₂ * y ^ 2 + c₃₃ * z ^ 2 + c₁₂ * x * y + c₁₃ * x * z + c₂₃ * y * z +
        t * (c₀₁ * x + c₀₂ * y + c₀₃ * z) + c₀₀ * t ^ 2 := by
  let Q : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j =>
    (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) g -
     MvPolynomial.eval (Pi.single i (1 : ℝ)) g - MvPolynomial.eval (Pi.single j (1 : ℝ)) g) / 2
  have hQ (v : Fin 4 → ℝ) : MvPolynomial.eval v g = v ⬝ᵥ (Q *ᵥ v) := by
    have hmono (d : Fin 4 →₀ ℕ) (hd : Finsupp.degree d = 2) (r : ℝ) :
        MvPolynomial.eval v (MvPolynomial.monomial d r) =
          v ⬝ᵥ ((Matrix.of fun i j =>
            (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) (MvPolynomial.monomial d r) -
             MvPolynomial.eval (Pi.single i (1 : ℝ)) (MvPolynomial.monomial d r) -
             MvPolynomial.eval (Pi.single j (1 : ℝ)) (MvPolynomial.monomial d r)) / 2) *ᵥ v) := by
      have hsum : d 0 + d 1 + d 2 + d 3 = 2 := by
        have : d.sum (fun _ k => k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ => rfl)
        rw [show Finsupp.degree d = d.sum (fun _ k => k) from rfl, this, Fin.sum_univ_four] at hd; linarith
      have hc : d 0 = 2 ∨ d 1 = 2 ∨ d 2 = 2 ∨ d 3 = 2 ∨ (d 0 = 1 ∧ d 1 = 1) ∨ (d 0 = 1 ∧ d 2 = 1) ∨
          (d 0 = 1 ∧ d 3 = 1) ∨ (d 1 = 1 ∧ d 2 = 1) ∨ (d 1 = 1 ∧ d 3 = 1) ∨ (d 2 = 1 ∧ d 3 = 1) := by omega
      have hpair : ∃ a b : Fin 4, d = Finsupp.single a 1 + Finsupp.single b 1 := by
        rcases hc with h | h | h | h | h | h | h | h | h | h
        · exact ⟨0, 0, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨1, 1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨2, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨3, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨0, 1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨0, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨0, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨1, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨1, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
        · exact ⟨2, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
      obtain ⟨a, b, rfl⟩ := hpair
      have hev (y : Fin 4 → ℝ) :
          MvPolynomial.eval y (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) r) =
            r * (y a * y b) := by
        rw [MvPolynomial.eval_monomial,
          Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _)]
        simp [Finsupp.prod_single_index]
      simp only [hev, dotProduct, Matrix.mulVec, Matrix.of_apply, Pi.add_apply, Pi.single_apply,
        Fin.sum_univ_four]
      fin_cases a <;> fin_cases b <;> simp <;> ring
    have hlin (s : Finset (Fin 4 →₀ ℕ)) (f : (Fin 4 →₀ ℕ) → MvPolynomial (Fin 4) ℝ) :
        v ⬝ᵥ ((Matrix.of fun i j =>
          (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) (∑ d ∈ s, f d) -
           MvPolynomial.eval (Pi.single i (1 : ℝ)) (∑ d ∈ s, f d) -
           MvPolynomial.eval (Pi.single j (1 : ℝ)) (∑ d ∈ s, f d)) / 2) *ᵥ v) =
        ∑ d ∈ s, v ⬝ᵥ ((Matrix.of fun i j =>
          (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) (f d) -
           MvPolynomial.eval (Pi.single i (1 : ℝ)) (f d) -
           MvPolynomial.eval (Pi.single j (1 : ℝ)) (f d)) / 2) *ᵥ v) := by
      have hm : (Matrix.of fun i j : Fin 4 =>
          (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) (∑ d ∈ s, f d) -
           MvPolynomial.eval (Pi.single i (1 : ℝ)) (∑ d ∈ s, f d) -
           MvPolynomial.eval (Pi.single j (1 : ℝ)) (∑ d ∈ s, f d)) / 2) =
          ∑ d ∈ s, Matrix.of fun i j : Fin 4 =>
            (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) (f d) -
             MvPolynomial.eval (Pi.single i (1 : ℝ)) (f d) -
             MvPolynomial.eval (Pi.single j (1 : ℝ)) (f d)) / 2 := by
        ext i j; simp only [Matrix.of_apply, Matrix.sum_apply, map_sum]
        rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.sum_div]
      rw [hm, Matrix.sum_mulVec, dotProduct_sum]
    conv_lhs => rw [MvPolynomial.as_sum g, map_sum]
    dsimp only [Q]; conv_rhs => rw [MvPolynomial.as_sum g, hlin]
    refine Finset.sum_congr rfl fun d hd => hmono d ?_ (g.coeff d)
    have := hg (MvPolynomial.mem_support_iff.mp hd)
    change ∑ i ∈ d.support, d i = 2
    simpa [Finsupp.weight_apply, Finsupp.sum] using this
  refine ⟨Q 0 0, Q 0 1 + Q 1 0, Q 0 2 + Q 2 0, Q 0 3 + Q 3 0,
    Q 1 1, Q 1 2 + Q 2 1, Q 1 3 + Q 3 1, Q 2 2, Q 2 3 + Q 3 2, Q 3 3, fun t x y z => ?_⟩
  rw [hQ]; simp [dotProduct, Matrix.mulVec, Fin.sum_univ_four]; ring

private theorem splitSkew_detPoly_irreducible (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    Irreducible (detPoly ![diagonalPart a b (-c) d + leftQuat (p 0) (p 1) (p 2),
      quaternionRi, quaternionRj, quaternionRk]) := by
  let T : Tensor3 ℝ 4 4 4 :=
    ![diagonalPart a b (-c) d + leftQuat (p 0) (p 1) (p 2), quaternionRi, quaternionRj, quaternionRk]
  have hleaf (x : Fin 4 → ℝ) :
      (leafMatrix T x).det = generalSkewExpression a b (-c) d (p 0) (p 1) (p 2) (x 0) (x 1) (x 2) (x 3) := by
    have hl : leafMatrix T x = generalSkewPencil a b (-c) d p (x 0) (x 1) (x 2) (x 3) := by
      simp [T, leafMatrix, generalSkewPencil, Fin.sum_univ_four, add_assoc]
    rw [hl, generalSkew_det_formula, generalSkew_expression_eq]
  have hne : detPoly T ≠ 0 := fun h0 => by
    have he := congrArg (MvPolynomial.eval ![0, 1, 0, 0]) h0
    rw [eval_detPoly, hleaf, map_zero] at he
    norm_num [generalSkewExpression] at he
  have hnu : ¬ IsUnit (detPoly T) := fun hu => by
    have h0 := hu.map (MvPolynomial.eval (0 : Fin 4 → ℝ))
    rw [eval_detPoly, hleaf] at h0
    norm_num [generalSkewExpression] at h0
  refine ⟨hnu, fun g h hgh => ?_⟩
  by_contra hnot; push Not at hnot; obtain ⟨hng, hnh⟩ := hnot
  have hg0 : g ≠ 0 := fun hz => hne (by rw [hgh, hz, zero_mul])
  have hh0 : h ≠ 0 := fun hz => hne (by rw [hgh, hz, mul_zero])
  obtain ⟨hghom, hhhom, hdeg4⟩ := isHomogeneous_of_mul (by rw [← hgh]; exact detPoly_isHomogeneous T) (hgh ▸ hne)
  have hpos (q : MvPolynomial (Fin 4) ℝ) (hq0 : q ≠ 0) (hqnu : ¬ IsUnit q) : 1 ≤ q.totalDegree := by
    by_contra hlt
    have h0 : q.totalDegree = 0 := by omega
    have hqC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp h0
    have hc0 : q.coeff 0 ≠ 0 := fun hz => hq0 (by rw [hqC, hz, map_zero])
    exact hqnu (by rw [hqC]; exact (isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C)
  have hdg := hpos g hg0 hng
  have hdh := hpos h hh0 hnh
  have hno_lin (q r : MvPolynomial (Fin 4) ℝ) (hq1 : q.IsHomogeneous 1)
      (hqr : detPoly T = q * r) : False := by
    let ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
      { toFun := fun x => ∑ i : Fin 4, q.coeff (Finsupp.single i 1) * x i
        map_add' := fun x y => by simp [mul_add, Finset.sum_add_distrib]
        map_smul' := fun s x => by
          simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
          exact Finset.sum_congr rfl fun _ _ => by ring }
    have hq_eval (x : Fin 4 → ℝ) : MvPolynomial.eval x q = ℓ x := by
      have hrep : q = ∑ i : Fin 4, MvPolynomial.C (q.coeff (Finsupp.single i 1)) * MvPolynomial.X i := by
        ext e; rw [MvPolynomial.coeff_sum]
        by_cases he : Finsupp.degree e = 1
        · have hsum : e 0 + e 1 + e 2 + e 3 = 1 := by
            have : e.sum (fun _ k => k) = ∑ i : Fin 4, e i := Finsupp.sum_fintype e _ (fun _ => rfl)
            rw [show Finsupp.degree e = e.sum (fun _ k => k) from rfl, this, Fin.sum_univ_four] at he; linarith
          have hi : ∃ i : Fin 4, e = Finsupp.single i 1 := by
            rcases (by omega : e 0 = 1 ∨ e 1 = 1 ∨ e 2 = 1 ∨ e 3 = 1) with h0 | h1 | h2 | h3
            · exact ⟨0, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
            · exact ⟨1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
            · exact ⟨2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
            · exact ⟨3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
          obtain ⟨i, rfl⟩ := hi
          have ht (j : Fin 4) : (MvPolynomial.C (q.coeff (Finsupp.single j 1)) * MvPolynomial.X j).coeff
              (Finsupp.single i 1) = if j = i then q.coeff (Finsupp.single i 1) else 0 := by
            rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
            by_cases hji : j = i
            · subst hji; simp
            · have hne' : Finsupp.single j 1 ≠ Finsupp.single i 1 := fun heq => hji (by
                have := Finsupp.ext_iff.mp heq j; simp [Finsupp.single_eq_of_ne hji] at this)
              simp [hji, hne']
          simp_rw [ht]; simp
        · rw [hq1.coeff_eq_zero he]; symm; refine Finset.sum_eq_zero fun j _ => ?_
          rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
          have : Finsupp.single j 1 ≠ e := by rintro rfl; exact he (by simp)
          simp [this]
      conv_lhs => rw [hrep]
      simp [ℓ]
    refine quaternionPencil_no_real_linear_factor a b (-c) d p ℓ (fun x => MvPolynomial.eval x r) fun x => ?_
    have h1 := congrArg (MvPolynomial.eval x) hqr
    rw [eval_detPoly, map_mul, hq_eval] at h1
    have hl : leafMatrix T x = generalSkewPencil a b (-c) d p (x 0) (x 1) (x 2) (x 3) := by
      simp [T, leafMatrix, generalSkewPencil, Fin.sum_univ_four, add_assoc]
    rwa [hl] at h1
  have hg2 : g.totalDegree = 2 := by
    by_contra hne2
    rcases (by omega : g.totalDegree = 1 ∨ h.totalDegree = 1) with h1 | h1
    · exact hno_lin g h (h1 ▸ hghom) hgh
    · exact hno_lin h g (h1 ▸ hhhom) (by rw [hgh, mul_comm])
  have hh2 : h.totalDegree = 2 := by omega
  obtain ⟨α, u0, u1, u2, g11, g12, g13, g22, g23, g33, hg_ev⟩ := homog_deg2_fin4_eval_real (hg2 ▸ hghom)
  obtain ⟨β, w0, w1, w2, h11, h12, h13, h22, h23, h33, hh_ev⟩ := homog_deg2_fin4_eval_real (hh2 ▸ hhhom)
  have hprod (t x y z : ℝ) :
      generalSkewExpression a b (-c) d (p 0) (p 1) (p 2) t x y z =
        (g11 * x ^ 2 + g22 * y ^ 2 + g33 * z ^ 2 + g12 * x * y + g13 * x * z + g23 * y * z +
          t * (u0 * x + u1 * y + u2 * z) + α * t ^ 2) *
        (h11 * x ^ 2 + h22 * y ^ 2 + h33 * z ^ 2 + h12 * x * y + h13 * x * z + h23 * y * z +
          t * (w0 * x + w1 * y + w2 * z) + β * t ^ 2) := by
    have h1 := congrArg (MvPolynomial.eval ![t, x, y, z]) hgh
    rw [eval_detPoly, hleaf, map_mul, hg_ev, hh_ev] at h1; exact h1
  have h100 : g11 * h11 = 1 := by simpa [generalSkewExpression] using (hprod 0 1 0 0).symm
  have hg11_ne : g11 ≠ 0 := left_ne_zero_of_mul_eq_one h100
  have hh11_eq : h11 = g11⁻¹ := by field_simp [hg11_ne]; linear_combination h100
  have hxy := real_quad_factor_one_add_sq (g12 / g11) (g22 / g11) (h12 * g11) (h22 * g11) fun s => by
    have h := (hprod 0 1 s 0).symm; simp [generalSkewExpression] at h
    have heq : (1 + g12 / g11 * s + g22 / g11 * s ^ 2) * (1 + h12 * g11 * s + h22 * g11 * s ^ 2) =
        (g11 + g22 * s ^ 2 + g12 * s) * (h11 + h22 * s ^ 2 + h12 * s) := by
      rw [hh11_eq]; field_simp [hg11_ne]; ring
    linarith
  have hxz := real_quad_factor_one_add_sq (g13 / g11) (g33 / g11) (h13 * g11) (h33 * g11) fun s => by
    have h := (hprod 0 1 0 s).symm; simp [generalSkewExpression] at h
    have heq : (1 + g13 / g11 * s + g33 / g11 * s ^ 2) * (1 + h13 * g11 * s + h33 * g11 * s ^ 2) =
        (g11 + g33 * s ^ 2 + g13 * s) * (h11 + h33 * s ^ 2 + h13 * s) := by
      rw [hh11_eq]; field_simp [hg11_ne]; ring
    linarith
  have hg22 : g22 = g11 := by field_simp [hg11_ne] at hxy; linarith
  have hg33 : g33 = g11 := by field_simp [hg11_ne] at hxz; linarith
  have hg12 : g12 = 0 := (div_eq_zero_iff.mp hxy.1).resolve_right hg11_ne
  have hg13 : g13 = 0 := (div_eq_zero_iff.mp hxz.1).resolve_right hg11_ne
  have hh22 : h22 = g11⁻¹ := by
    have := hxy.2.2.2; field_simp [hg11_ne]; linarith
  have hh33 : h33 = g11⁻¹ := by
    have := hxz.2.2.2; field_simp [hg11_ne]; linarith
  have hh12 : h12 = 0 := (mul_eq_zero.mp hxy.2.2.1).resolve_right hg11_ne
  have hh13 : h13 = 0 := (mul_eq_zero.mp hxz.2.2.1).resolve_right hg11_ne
  have hyz := real_quad_factor_one_add_sq (g23 / g11) 1 (h23 * g11) 1 fun s => by
    have h := (hprod 0 0 1 s).symm; simp [generalSkewExpression, hg22, hg33, hh22, hh33] at h
    have heq : (1 + g23 / g11 * s + 1 * s ^ 2) * (1 + h23 * g11 * s + 1 * s ^ 2) =
        (g11 + g11 * s ^ 2 + g23 * s) * (g11⁻¹ + g11⁻¹ * s ^ 2 + h23 * s) := by
      field_simp [hg11_ne]; ring
    linarith
  have hg23 : g23 = 0 := (div_eq_zero_iff.mp hyz.1).resolve_right hg11_ne
  have hh23 : h23 = 0 := (mul_eq_zero.mp hyz.2.2.1).resolve_right hg11_ne
  refine splitSkew_no_normalized_real_quadratic_factors a b c d p
    ![u0 / g11, u1 / g11, u2 / g11] ![w0 * g11, w1 * g11, w2 * g11] (α / g11) (β * g11)
    ha hb hc hd fun t x y z => ?_
  rw [hprod t x y z, hg22, hg33, hg12, hg13, hg23, hh11_eq, hh22, hh33, hh12, hh13, hh23]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  field_simp [hg11_ne]; ring

private theorem generalSkew_22_hasRankLe_eight
    (hSemidef : ∀ U : Tensor3 ℝ 4 4 4, IsSemidefiniteDet U → HasRankLe U 8)
    (a b c d : ℝ) (p : Fin 3 → ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (generalSkewTensor a b (-c) d p) 8 := by
  let T : Tensor3 ℝ 4 4 4 :=
    ![diagonalPart a b (-c) d + leftQuat (p 0) (p 1) (p 2), quaternionRi, quaternionRj, quaternionRk]
  by_cases hneg : ∃ b₀ : Fin 4 → ℝ, (leafMatrix T b₀).det < 0
  · exact quatModel_division_hasRankLe_eight _
      (splitSkew_detPoly_irreducible a b c d p ha hb hc hd) hneg
  · push Not at hneg
    exact hasRankLe_mode2 (hSemidef T (Or.inl hneg))

private theorem diag_span_props (d : Fin 4 → ℝ) (P : Fin 4 → Prop) [DecidablePred P] :
    let S : Submodule ℝ (Fin 4 → ℝ) :=
      Submodule.span ℝ (Set.range fun i : {i : Fin 4 // P i} => (Pi.single i.1 (1 : ℝ) : Fin 4 → ℝ))
    Module.finrank ℝ S = Fintype.card {i : Fin 4 // P i} ∧
    ∀ x ∈ S, (∀ i, ¬ P i → x i = 0) ∧
      x ⬝ᵥ (Matrix.diagonal d *ᵥ x) = ∑ i : Fin 4, d i * (x i) ^ 2 := by
  intro S
  have hli : LinearIndependent ℝ (fun i : {i : Fin 4 // P i} => (Pi.single i.1 (1 : ℝ) : Fin 4 → ℝ)) := by
    simpa [Function.comp_def] using (Pi.basisFun ℝ (Fin 4)).linearIndependent.comp Subtype.val Subtype.val_injective
  refine ⟨(finrank_span_eq_card hli).trans (Fintype.card_congr (Equiv.refl _)), fun x hx => ?_⟩
  rw [Submodule.mem_span_range_iff_exists_fun] at hx
  obtain ⟨c, rfl⟩ := hx
  refine ⟨fun i hi => ?_, ?_⟩
  · simp [show ∀ j : {j : Fin 4 // P j}, j.1 ≠ i from fun j h => hi (h ▸ j.2)]
  · simp only [Matrix.mulVec_diagonal, dotProduct]
    exact Finset.sum_congr rfl fun i _ => by ring

private theorem sylvester_sign_counts_of_congruence
    (Q P O : Matrix (Fin 4) (Fin 4) ℝ) (s d : Fin 4 → ℝ)
    (hP : P.det ≠ 0) (hO : O.det ≠ 0)
    (hPQ : Pᵀ * Q * P = Matrix.diagonal s) (hOQ : Oᵀ * Q * O = Matrix.diagonal d) :
    Fintype.card {i : Fin 4 // 0 < d i} = Fintype.card {i : Fin 4 // 0 < s i} ∧
    Fintype.card {i : Fin 4 // d i < 0} = Fintype.card {i : Fin 4 // s i < 0} := by
  have hle_pos (d₁ d₂ : Fin 4 → ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.det ≠ 0)
      (heq : ∀ x, x ⬝ᵥ (Matrix.diagonal d₁ *ᵥ x) = (M *ᵥ x) ⬝ᵥ (Matrix.diagonal d₂ *ᵥ (M *ᵥ x))) :
      Fintype.card {i : Fin 4 // 0 < d₁ i} ≤ Fintype.card {i : Fin 4 // 0 < d₂ i} := by
    classical
    let S₁ : Submodule ℝ (Fin 4 → ℝ) :=
      Submodule.span ℝ (Set.range fun i : {i : Fin 4 // 0 < d₁ i} => (Pi.single i.1 (1 : ℝ) : Fin 4 → ℝ))
    let S₂ : Submodule ℝ (Fin 4 → ℝ) :=
      Submodule.span ℝ (Set.range fun i : {i : Fin 4 // d₂ i ≤ 0} => (Pi.single i.1 (1 : ℝ) : Fin 4 → ℝ))
    obtain ⟨hd₁, hS₁⟩ := diag_span_props d₁ (fun i => 0 < d₁ i)
    obtain ⟨hd₂, hS₂⟩ := diag_span_props d₂ (fun i => d₂ i ≤ 0)
    have hMinj : Function.Injective M.mulVecLin := Matrix.mulVec_injective_of_det_ne_zero hM
    have hdisj : S₁.map M.mulVecLin ⊓ S₂ = ⊥ := by
      rw [eq_bot_iff]; rintro y ⟨⟨x, hx, rfl⟩, hy⟩
      rw [Submodule.mem_bot]; by_contra hy0
      have hx0 : x ≠ 0 := fun h0 => hy0 (by simp [h0])
      obtain ⟨hx_zero, hx_quad⟩ := hS₁ x hx
      obtain ⟨hy_zero, hy_quad⟩ := hS₂ (M *ᵥ x) hy
      obtain ⟨i₀, hi₀⟩ := Function.ne_iff.mp hx0
      have hi₀_pos : 0 < d₁ i₀ := by by_contra hle; exact hi₀ (hx_zero i₀ hle)
      have hpos : 0 < x ⬝ᵥ (Matrix.diagonal d₁ *ᵥ x) := by
        rw [hx_quad]
        refine Finset.sum_pos' (fun i _ => ?_)
          ⟨i₀, Finset.mem_univ _, mul_pos hi₀_pos (sq_pos_of_ne_zero hi₀)⟩
        by_cases hi : 0 < d₁ i
        · positivity
        · simp [hx_zero i hi]
      have hnonpos : (M *ᵥ x) ⬝ᵥ (Matrix.diagonal d₂ *ᵥ (M *ᵥ x)) ≤ 0 := by
        rw [hy_quad]
        refine Finset.sum_nonpos fun i _ => ?_
        by_cases hi : d₂ i ≤ 0
        · exact mul_nonpos_of_nonpos_of_nonneg hi (sq_nonneg _)
        · simp [hy_zero i hi]
      linarith [heq x]
    have hsum := Submodule.finrank_sup_add_finrank_inf_eq (S₁.map M.mulVecLin) S₂
    have hmap_dim : Module.finrank ℝ (S₁.map M.mulVecLin) = Module.finrank ℝ S₁ := by
      have hrng : LinearMap.range (M.mulVecLin.domRestrict S₁) = S₁.map M.mulVecLin := by
        ext y; simp [Submodule.mem_map]
      rw [← hrng]
      exact (LinearEquiv.ofInjective (M.mulVecLin.domRestrict S₁)
        (fun a b hab => Subtype.ext (hMinj hab))).finrank_eq.symm
    rw [hdisj, finrank_bot, add_zero, hmap_dim, hd₁, hd₂] at hsum
    have hle4 : Module.finrank ℝ (↥(S₁.map M.mulVecLin ⊔ S₂)) ≤ 4 := by
      simpa using Submodule.finrank_le (S₁.map M.mulVecLin ⊔ S₂)
    have hcompl : Fintype.card {i : Fin 4 // d₂ i ≤ 0} + Fintype.card {i : Fin 4 // 0 < d₂ i} = 4 := by
      have h1 := Fintype.card_subtype_compl (fun i : Fin 4 => 0 < d₂ i)
      have h2 := Fintype.card_subtype_le (fun i : Fin 4 => 0 < d₂ i)
      have h3 : Fintype.card {i : Fin 4 // d₂ i ≤ 0} = Fintype.card {i : Fin 4 // ¬ (0 < d₂ i)} :=
        Fintype.card_congr (Equiv.subtypeEquivRight fun _ => not_lt.symm)
      rw [Fintype.card_fin] at h1 h2; omega
    omega
  have hM : (P⁻¹ * O).det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv]
    exact mul_ne_zero (inv_ne_zero hP) hO
  have hMinv : (O⁻¹ * P).det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv]
    exact mul_ne_zero (inv_ne_zero hO) hP
  have hcongr1 (x : Fin 4 → ℝ) :
      x ⬝ᵥ (Matrix.diagonal d *ᵥ x) = ((P⁻¹ * O) *ᵥ x) ⬝ᵥ (Matrix.diagonal s *ᵥ ((P⁻¹ * O) *ᵥ x)) := by
    have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hmat : (P⁻¹ * O)ᵀ * Matrix.diagonal s * (P⁻¹ * O) = Matrix.diagonal d := by
      rw [← hPQ, ← hOQ, Matrix.transpose_mul]
      calc Oᵀ * (P⁻¹)ᵀ * (Pᵀ * Q * P) * (P⁻¹ * O)
          = Oᵀ * ((P⁻¹)ᵀ * Pᵀ) * Q * (P * P⁻¹) * O := by simp only [Matrix.mul_assoc]
        _ = Oᵀ * Q * O := by
            rw [← Matrix.transpose_mul, hPP, Matrix.transpose_one, Matrix.mul_one, Matrix.mul_one]
    rw [← hmat, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
      Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
  have hcongr2 (x : Fin 4 → ℝ) :
      x ⬝ᵥ (Matrix.diagonal s *ᵥ x) = ((O⁻¹ * P) *ᵥ x) ⬝ᵥ (Matrix.diagonal d *ᵥ ((O⁻¹ * P) *ᵥ x)) := by
    have hOO : O * O⁻¹ = 1 := Matrix.mul_nonsing_inv O (isUnit_iff_ne_zero.mpr hO)
    have hmat : (O⁻¹ * P)ᵀ * Matrix.diagonal d * (O⁻¹ * P) = Matrix.diagonal s := by
      rw [← hOQ, ← hPQ, Matrix.transpose_mul]
      calc Pᵀ * (O⁻¹)ᵀ * (Oᵀ * Q * O) * (O⁻¹ * P)
          = Pᵀ * ((O⁻¹)ᵀ * Oᵀ) * Q * (O * O⁻¹) * P := by simp only [Matrix.mul_assoc]
        _ = Pᵀ * Q * P := by
            rw [← Matrix.transpose_mul, hOO, Matrix.transpose_one, Matrix.mul_one, Matrix.mul_one]
    rw [← hmat, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
      Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
  refine ⟨le_antisymm (hle_pos d s _ hM hcongr1) (hle_pos s d _ hMinv hcongr2), ?_⟩
  have hdn (v : Fin 4 → ℝ) : Matrix.diagonal (-v) = -Matrix.diagonal v := by
    ext i j; by_cases h : i = j <;> simp [h]
  have hneg1 (x : Fin 4 → ℝ) :
      x ⬝ᵥ (Matrix.diagonal (-d) *ᵥ x) =
        ((P⁻¹ * O) *ᵥ x) ⬝ᵥ (Matrix.diagonal (-s) *ᵥ ((P⁻¹ * O) *ᵥ x)) := by
    rw [hdn, hdn, Matrix.neg_mulVec, Matrix.neg_mulVec,
      dotProduct_neg, dotProduct_neg, hcongr1]
  have hneg2 (x : Fin 4 → ℝ) :
      x ⬝ᵥ (Matrix.diagonal (-s) *ᵥ x) =
        ((O⁻¹ * P) *ᵥ x) ⬝ᵥ (Matrix.diagonal (-d) *ᵥ ((O⁻¹ * P) *ᵥ x)) := by
    rw [hdn, hdn, Matrix.neg_mulVec, Matrix.neg_mulVec,
      dotProduct_neg, dotProduct_neg, hcongr2]
  have heq := le_antisymm (hle_pos (-d) (-s) _ hM hneg1) (hle_pos (-s) (-d) _ hMinv hneg2)
  have hc (f : Fin 4 → ℝ) : Fintype.card {i : Fin 4 // f i < 0} = Fintype.card {i : Fin 4 // 0 < (-f) i} :=
    Fintype.card_congr (Equiv.subtypeEquivRight fun i => by simp)
  rw [hc d, hc s]; exact heq

private theorem quatModel_congruence_so4
    (B : Matrix (Fin 4) (Fin 4) ℝ) (O : Matrix (Fin 4) (Fin 4) ℝ)
    (hO : Oᵀ * O = 1) (hOdet : O.det = 1)
    (h : HasRankLe (quatModelGeneral (Oᵀ * B * O)) 8) :
    HasRankLe (quatModelGeneral B) 8 := by
  have hOi : O.det ≠ 0 := by rw [hOdet]; exact one_ne_zero
  choose w' hw' _ using fun i : Fin 3 => so4_preserves_quatR O hO hOdet (Pi.single i 1)
  have hqR_single (i : Fin 3) : quatR (Pi.single i 1) = ![quaternionRi, quaternionRj, quaternionRk] i := by
    fin_cases i <;> simp [quatR, rightQuat]
  let A : Matrix (Fin 3) (Fin 3) ℝ := fun i j => w' j i
  have hAdet : A.det ≠ 0 := by
    intro h0
    obtain ⟨c, hc0, hAc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hsum : Oᵀ * quatR c * O = 0 := by
      have hc_eq : quatR c = ∑ j : Fin 3, c j • quatR (Pi.single j 1) := by
        ext a b; fin_cases a <;> fin_cases b <;>
          simp [quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk, Fin.sum_univ_three]
      rw [hc_eq, Matrix.mul_sum, Matrix.sum_mul]
      have hterm (j : Fin 3) : Oᵀ * (c j • quatR (Pi.single j 1)) * O = c j • quatR (w' j) := by
        rw [Matrix.mul_smul, Matrix.smul_mul, hw' j]
      simp_rw [hterm]
      have hlin : ∑ j : Fin 3, c j • quatR (w' j) = quatR (A *ᵥ c) := by
        ext a b; fin_cases a <;> fin_cases b <;>
          simp [A, quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk,
            Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring
      rw [hlin, hAc]; ext a b; fin_cases a <;> fin_cases b <;>
        simp [quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk]
    have hOO : O * Oᵀ = 1 := mul_eq_one_comm.mp hO
    have hRc0 : quatR c = 0 := by
      calc quatR c = (O * Oᵀ) * quatR c * (O * Oᵀ) := by rw [hOO, Matrix.one_mul, Matrix.mul_one]
        _ = O * (Oᵀ * quatR c * O) * Oᵀ := by simp only [Matrix.mul_assoc]
        _ = 0 := by rw [hsum, Matrix.mul_zero, Matrix.zero_mul]
    have hdet0 := congrArg Matrix.det hRc0
    rw [show quatR c = rightQuat (c 0) (c 1) (c 2) from rfl, rightQuat_det, Matrix.det_zero] at hdet0
    have hsq : c 0 ^ 2 + c 1 ^ 2 + c 2 ^ 2 = 0 := eq_zero_of_pow_eq_zero hdet0
    exact hc0 (funext fun i => by fin_cases i <;> dsimp <;> nlinarith [sq_nonneg (c 0), sq_nonneg (c 1), sq_nonneg (c 2)])
  let M : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0; 0, A 0 0, A 0 1, A 0 2; 0, A 1 0, A 1 1, A 1 2; 0, A 2 0, A 2 1, A 2 2]
  have hmode := (hasRankLe_mode2_iff _).mp h
  have hconj : HasRankLe (fun k => O * (![Oᵀ * B * O, quaternionRi, quaternionRj, quaternionRk] k) * Oᵀ) 8 :=
    hasRankLe_mul_right Oᵀ (hasRankLe_mul_left O hmode)
  have hOO : O * Oᵀ = 1 := mul_eq_one_comm.mp hO
  have hundo (X : Matrix (Fin 4) (Fin 4) ℝ) : O * (Oᵀ * X * O) * Oᵀ = X := by
    calc O * (Oᵀ * X * O) * Oᵀ = (O * Oᵀ) * X * (O * Oᵀ) := by simp only [Matrix.mul_assoc]
      _ = X := by rw [hOO, Matrix.one_mul, Matrix.mul_one]
  have hslice : HasRankLe ![B, quaternionRi, quaternionRj, quaternionRk] 8 := by
    convert hasRankLe_slice_map Mᵀ hconj using 1
    funext k; fin_cases k
    · simp [M, Fin.sum_univ_four]
      exact (hundo B).symm
    · have h1 := hw' 0
      rw [hqR_single 0] at h1
      have h2 := (hundo quaternionRi).symm.trans (congrArg (fun X => O * X * Oᵀ) h1)
      simp [M, A, Fin.sum_univ_four]
      conv_lhs => rw [h2]
      simp [quatR, rightQuat, Matrix.mul_add, Matrix.add_mul]
    · have h1 := hw' 1
      rw [hqR_single 1] at h1
      have h2 := (hundo quaternionRj).symm.trans (congrArg (fun X => O * X * Oᵀ) h1)
      simp [M, A, Fin.sum_univ_four]
      conv_lhs => rw [h2]
      simp [quatR, rightQuat, Matrix.mul_add, Matrix.add_mul]
    · have h1 := hw' 2
      rw [hqR_single 2] at h1
      have h2 := (hundo quaternionRk).symm.trans (congrArg (fun X => O * X * Oᵀ) h1)
      simp [M, A, Fin.sum_univ_four]
      conv_lhs => rw [h2]
      simp [quatR, rightQuat, Matrix.mul_add, Matrix.add_mul]
  exact hasRankLe_mode2 hslice

private theorem quatModel_remove_quatR (B : Matrix (Fin 4) (Fin 4) ℝ) (w : Fin 3 → ℝ)
    (h : HasRankLe (quatModelGeneral B) 8) :
    HasRankLe (quatModelGeneral (B + quatR w)) 8 := by
  have hmode := (hasRankLe_mode2_iff _).mp h
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, w 0, w 1, w 2; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  apply hasRankLe_mode2
  convert hasRankLe_slice_map R hmode using 1
  funext k; fin_cases k <;>
    simp [R, quatR, rightQuat, Fin.sum_univ_four, add_assoc]

private theorem signedPerm_so4 (e : Equiv.Perm (Fin 4)) (d : Fin 4 → ℝ) :
    ∃ S : Matrix (Fin 4) (Fin 4) ℝ,
      Sᵀ * S = 1 ∧ S.det = 1 ∧ Sᵀ * Matrix.diagonal d * S = Matrix.diagonal (d ∘ e) := by
  let P : Matrix (Fin 4) (Fin 4) ℝ := Equiv.Perm.permMatrix ℝ e.symm
  let D : Matrix (Fin 4) (Fin 4) ℝ :=
    if Equiv.Perm.sign e = 1 then 1 else Matrix.diagonal ![-1, 1, 1, 1]
  have hPorth : Pᵀ * P = 1 := by
    simp [P, Matrix.transpose_permMatrix, ← Matrix.permMatrix_mul]
  have hPdet : P.det = (Equiv.Perm.sign e : ℝ) := by
    simp [P, Matrix.det_permutation]
  have hPdiag : Pᵀ * Matrix.diagonal d * P = Matrix.diagonal (d ∘ e) := by
    simp only [P, Matrix.transpose_permMatrix, Equiv.Perm.inv_def,
      PEquiv.toMatrix_toPEquiv_mul, PEquiv.mul_toMatrix_toPEquiv, Matrix.submatrix_submatrix]
    ext i j; simp [Matrix.submatrix_apply, Matrix.diagonal_apply, e.injective.eq_iff]
  have hDorth : Dᵀ * D = 1 := by
    dsimp [D]; split_ifs
    · simp
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
  have hDdet : D.det = (Equiv.Perm.sign e : ℝ) := by
    dsimp [D]; split_ifs with hs
    · simp [hs]
    · have hsm : Equiv.Perm.sign e = -1 := (Int.units_eq_one_or (Equiv.Perm.sign e)).resolve_left hs
      rw [hsm, Matrix.det_diagonal, Fin.prod_univ_four]; norm_num
  have hDdiag (v : Fin 4 → ℝ) : Dᵀ * Matrix.diagonal v * D = Matrix.diagonal v := by
    dsimp [D]; split_ifs
    · simp
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
  refine ⟨P * D, ?_, ?_, ?_⟩
  · rw [Matrix.transpose_mul]
    calc Dᵀ * Pᵀ * (P * D) = Dᵀ * (Pᵀ * P) * D := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hPorth, Matrix.mul_one, hDorth]
  · rw [Matrix.det_mul, hPdet, hDdet]
    rcases Int.units_eq_one_or (Equiv.Perm.sign e) with h | h <;> simp [h]
  · rw [Matrix.transpose_mul]
    calc Dᵀ * Pᵀ * Matrix.diagonal d * (P * D)
        = Dᵀ * (Pᵀ * Matrix.diagonal d * P) * D := by simp only [Matrix.mul_assoc]
      _ = Matrix.diagonal (d ∘ e) := by rw [hPdiag, hDdiag]

private theorem quatModel_masterSignature_hasRankLe_eight
    (hSemidef : ∀ U : Tensor3 ℝ 4 4 4, IsSemidefiniteDet U → HasRankLe U 8)
    (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hE : Eᵀ = -E) (hs : MasterSignature Q) :
    HasRankLe (quatModelGeneral (Q + E)) 8 := by
  obtain ⟨p, w, hEpw⟩ := skew_exists_quaternion_coordinates E hE
  rw [hEpw, ← add_assoc]
  apply quatModel_remove_quatR (Q + quatL p) w
  obtain ⟨O, d, hOorth, hOdet, hOdiag, _, hOL⟩ :=
    symmetric_so4_diagonalize_preserving_quat Q hQ
  obtain ⟨p₁, hp₁⟩ := hOL p
  apply quatModel_congruence_so4 (Q + quatL p) O hOorth hOdet
  rw [Matrix.mul_add, Matrix.add_mul, hOdiag, hp₁]
  have hO_ne : O.det ≠ 0 := by rw [hOdet]; exact one_ne_zero
  rcases hs with ⟨P, hP, hPQ⟩ | ⟨P, hP, hPQ⟩ | ⟨P, hP, hPQ⟩
  · obtain ⟨hp_cnt, hm_cnt⟩ :=
      sylvester_sign_counts_of_congruence Q P O ![1, 1, 1, -1] d hP hO_ne hPQ hOdiag
    obtain ⟨e, he⟩ := exists_spectralClass_permutation d ![1, 1, 1, -1] hp_cnt hm_cnt
    obtain ⟨S, hSorth, hSdet, hSdiag⟩ := signedPerm_so4 e d
    obtain ⟨p₂, hp₂, _⟩ := so4_preserves_quatL S hSorth hSdet p₁
    apply quatModel_congruence_so4 _ S hSorth hSdet
    rw [Matrix.mul_add, Matrix.add_mul, hSdiag, hp₂]
    have h0 : 0 < d (e 0) := by
      have := he 0; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h1 : 0 < d (e 1) := by
      have := he 1; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h2 : 0 < d (e 2) := by
      have := he 2; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h3 : d (e 3) < 0 := by
      have := he 3; simp [spectralClass] at this; split_ifs at this <;> grind
    have hmat : Matrix.diagonal (d ∘ e) + quatL p₂ =
        diagonalPart (d (e 0)) (d (e 1)) (d (e 2)) (-d (e 3)) + leftQuat (p₂ 0) (p₂ 1) (p₂ 2) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [diagonalPart, quatL]
    rw [hmat]
    exact generalSkew_31_hasRankLe_eight _ _ _ _ p₂ h0 h1 h2 (neg_pos.mpr h3)
  · obtain ⟨hp_cnt, hm_cnt⟩ :=
      sylvester_sign_counts_of_congruence Q P O ![1, 1, -1, -1] d hP hO_ne hPQ hOdiag
    obtain ⟨e, he⟩ := exists_spectralClass_permutation d ![1, 1, -1, -1] hp_cnt hm_cnt
    obtain ⟨S, hSorth, hSdet, hSdiag⟩ := signedPerm_so4 e d
    obtain ⟨p₂, hp₂, _⟩ := so4_preserves_quatL S hSorth hSdet p₁
    apply quatModel_congruence_so4 _ S hSorth hSdet
    rw [Matrix.mul_add, Matrix.add_mul, hSdiag, hp₂]
    have h0 : 0 < d (e 0) := by
      have := he 0; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h1 : 0 < d (e 1) := by
      have := he 1; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h2 : d (e 2) < 0 := by
      have := he 2; simp [spectralClass] at this; split_ifs at this <;> grind
    have h3 : d (e 3) < 0 := by
      have := he 3; simp [spectralClass] at this; split_ifs at this <;> grind
    have hmat : Matrix.diagonal (d ∘ e) + quatL p₂ =
        diagonalPart (d (e 0)) (d (e 1)) (-(-d (e 2))) (-d (e 3)) + leftQuat (p₂ 0) (p₂ 1) (p₂ 2) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [diagonalPart, quatL]
    rw [hmat]
    exact generalSkew_22_hasRankLe_eight hSemidef _ _ _ _ p₂ h0 h1 (neg_pos.mpr h2) (neg_pos.mpr h3)
  · obtain ⟨hp_cnt, hm_cnt⟩ :=
      sylvester_sign_counts_of_congruence Q P O ![1, 1, -1, 0] d hP hO_ne hPQ hOdiag
    obtain ⟨e, he⟩ := exists_spectralClass_permutation d ![1, 1, -1, 0] hp_cnt hm_cnt
    obtain ⟨S, hSorth, hSdet, hSdiag⟩ := signedPerm_so4 e d
    obtain ⟨p₂, hp₂, _⟩ := so4_preserves_quatL S hSorth hSdet p₁
    apply quatModel_congruence_so4 _ S hSorth hSdet
    rw [Matrix.mul_add, Matrix.add_mul, hSdiag, hp₂]
    have h0 : 0 < d (e 0) := by
      have := he 0; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h1 : 0 < d (e 1) := by
      have := he 1; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have h2 : d (e 2) < 0 := by
      have := he 2; simp [spectralClass] at this; split_ifs at this <;> grind
    have h3 : d (e 3) = 0 := by
      have := he 3; simp [spectralClass] at this; split_ifs at this <;> grind
    have hmat : Matrix.diagonal (d ∘ e) + quatL p₂ =
        coneSkewB (d (e 0)) (d (e 1)) (-d (e 2)) (p₂ 0) (p₂ 1) (p₂ 2) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [coneSkewB, quatL, h3]
    rw [hmat]
    exact nonSymmetric_cone_VB_hasRankLe_eight _ _ _ _ _ _ h0 h1 (neg_pos.mpr h2)

/-! ### Section 3: Case B — Rank-Two PSD Skew Nets (`H.rank = 2`) -/

private theorem leafModeSingular_smul_local (T : Tensor3 ℝ 4 4 4) (p : Fin 4 → ℝ)
    {c : ℝ} (hc : c ≠ 0) (hs : LeafModeSingular T p) : LeafModeSingular T (c • p) := by
  have hlin (v : Fin 4 → ℝ) : leafMatrix T (c • v) = c • leafMatrix T v := by
    simp [leafMatrix, Finset.smul_sum, mul_smul]
  refine ⟨by rw [hlin, Matrix.det_smul, Fintype.card_fin, hs.1, mul_zero], fun z => ?_⟩
  have hfun : (fun t : ℝ => (leafMatrix T (c • p + t • z)).det) =
      fun t : ℝ => c ^ 4 * (leafMatrix T (p + t • (c⁻¹ • z))).det := by
    ext t
    have harg : c • p + t • z = c • (p + t • (c⁻¹ • z)) := by
      rw [smul_add, smul_smul, smul_smul, mul_right_comm, mul_inv_cancel₀ hc, one_mul]
    rw [harg, hlin, Matrix.det_smul, Fintype.card_fin]
  rw [hfun]; simpa using (hs.2 (c⁻¹ • z)).const_mul (c ^ 4)

private theorem rankTwoNet_masterSignature_hasRankLe_eight
    (hSemidef : ∀ U : Tensor3 ℝ 4 4 4, IsSemidefiniteDet U → HasRankLe U 8)
    (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hE : Eᵀ = -E) (hs : MasterSignature Q) :
    HasRankLe (rankTwoNetTensor Q E) 8 := by
  by_cases hG : (topLeftBlock (Q + E)).det = 0
  · exact master_singular_net_hasRankLe_eight Q E hG
  let W : Tensor3 ℝ 4 4 4 := modeB (rankTwoNetTensor Q E)
  have hback : HasRankLe W 8 → HasRankLe (rankTwoNetTensor Q E) 8 := fun h => hasRankLe_modeB h
  rcases real_quartic_exhaustion_dispatch W with h8 | hsemi | hR | hC | hnc
  · exact hback h8
  · exact hback (hSemidef W hsemi)
  · exfalso
    obtain ⟨Q₁, H₁, _, _, hH₁_psd, _, _, _, _, hfac⟩ := hR
    rcases hfac with hf | hf
    · obtain ⟨_, _, y, hy⟩ := modeSwitched_quadratic_factors_indefinite Q E Q₁ H₁ hG hf
      linarith [hH₁_psd y]
    · have hf' : ∀ c, (leafMatrix W c).det = (c ⬝ᵥ ((-Q₁) *ᵥ c)) * (c ⬝ᵥ (H₁ *ᵥ c)) := fun c => by
        rw [hf c]; simp [Matrix.neg_mulVec, dotProduct_neg]
      obtain ⟨_, _, y, hy⟩ := modeSwitched_quadratic_factors_indefinite Q E (-Q₁) H₁ hG hf'
      linarith [hH₁_psd y]
  · exact hback (leafC_master_hasRankLe_eight W hC)
  · rcases hs with h31 | h22 | h210
    · refine hback (nonConical_irred_finiteSingularRays_hasRankLe_eight W hnc {![0, 1, 0, 0]} ?_)
      intro p _ hp
      exact ⟨![0, 1, 0, 0], Finset.mem_singleton_self _, p 1,
        modeSwitched_only_singular_point_skewA_of_31_or_210RadInH Q E hQ hE hG (Or.inl h31) p hp⟩
    · have hQdet : Q.det ≠ 0 := by
        obtain ⟨P, _, hPQ⟩ := h22
        intro hQ0; have h := congrArg Matrix.det hPQ
        simp [Matrix.det_mul, Matrix.det_transpose, hQ0, Matrix.det_diagonal, Fin.prod_univ_four] at h
      have hQ0 : Q ≠ 0 := fun hz => hQdet (by rw [hz]; simp)
      let R2 : Set (Fin 3 → ℝ) := {u : Fin 3 → ℝ | (modeSwitchedMat Q E 1 (u 0) (u 1) (u 2)).rank ≤ 2}
      by_cases hinf : R2.Infinite
      · exact rankTwoNet_infinite_affine_rankLeTwo_hasRankLe_eight Q E hQ hQ0 hE hinf
      · have hfin : R2.Finite := Set.not_infinite.mp hinf
        let S : Finset Space :=
          insert ![0, 1, 0, 0] (hfin.toFinset.image fun u => ![1, u 0, u 1, u 2])
        refine hback (nonConical_irred_finiteSingularRays_hasRankLe_eight W hnc S ?_)
        intro p _ hp
        by_cases hτ : p 0 = 0
        · have hdet := hp.1
          rw [show p = ![0, p 1, p 2, p 3] by ext i; fin_cases i <;> simp [hτ],
            modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero] at hdet
          have h23 : p 2 ^ 2 + p 3 ^ 2 = 0 := eq_zero_of_pow_eq_zero hdet
          have hp2 : p 2 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          have hp3 : p 3 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          exact ⟨![0, 1, 0, 0], Finset.mem_insert_self _ _, p 1, by ext i; fin_cases i <;> simp [hτ, hp2, hp3]⟩
        · let q : Space := (p 0)⁻¹ • p
          have hq_eq : q = ![1, q 1, q 2, q 3] := by ext i; fin_cases i <;> simp [q, inv_mul_cancel₀ hτ]
          have hq_sing : LeafModeSingular W ![1, q 1, q 2, q 3] := by
            rw [← hq_eq]; exact leafModeSingular_smul_local W p (inv_ne_zero hτ) hp
          have hWdet : (modeSwitchedMat Q E 1 (q 1) (q 2) (q 3)).det = 0 := by
            rw [← modeSwitchedMat_eq_leafMatrix_modeB]; exact hq_sing.1
          have hWle3 := matrix_rank_le_of_det_eq_zero _ hWdet
          have hWle2 : (modeSwitchedMat Q E 1 (q 1) (q 2) (q 3)).rank ≤ 2 := by
            by_contra hgt
            obtain ⟨x, hx_ne, hWx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hWdet
            have hQx := modeSwitched_affine_rankThree_singular_forces_radQ Q E hQ hE hG
              (q 1) (q 2) (q 3) x hx_ne hq_sing (by omega) hWx
            exact hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hx_ne, hQx⟩)
          let u : Fin 3 → ℝ := ![q 1, q 2, q 3]
          refine ⟨![1, u 0, u 1, u 2],
            Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (hfin.mem_toFinset.mpr hWle2)), p 0, ?_⟩
          have hpq : p = p 0 • q := by simp only [q, smul_smul, mul_inv_cancel₀ hτ, one_smul]
          conv_lhs => rw [hpq, hq_eq]
          rfl
    · by_cases hex : ∃ μ ν η : ℝ, LeafModeSingular W ![1, μ, ν, η]
      · obtain ⟨μ₀, ν₀, η₀, h₀⟩ := hex
        let S : Finset Space := {![0, 1, 0, 0], ![1, μ₀, ν₀, η₀]}
        refine hback (nonConical_irred_finiteSingularRays_hasRankLe_eight W hnc S ?_)
        intro p _ hp
        by_cases hτ : p 0 = 0
        · have hdet := hp.1
          rw [show p = ![0, p 1, p 2, p 3] by ext i; fin_cases i <;> simp [hτ],
            modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero] at hdet
          have h23 : p 2 ^ 2 + p 3 ^ 2 = 0 := eq_zero_of_pow_eq_zero hdet
          have hp2 : p 2 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          have hp3 : p 3 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          exact ⟨![0, 1, 0, 0], by simp [S], p 1, by ext i; fin_cases i <;> simp [hτ, hp2, hp3]⟩
        · let q : Space := (p 0)⁻¹ • p
          have hq_eq : q = ![1, q 1, q 2, q 3] := by ext i; fin_cases i <;> simp [q, inv_mul_cancel₀ hτ]
          have hq_sing : LeafModeSingular W ![1, q 1, q 2, q 3] := by
            rw [← hq_eq]; exact leafModeSingular_smul_local W p (inv_ne_zero hτ) hp
          obtain ⟨h1, h2, h3⟩ := modeSwitched_signature210_at_most_one_affine_singular
            Q E hQ hE hG h210 (q 1) (q 2) (q 3) μ₀ ν₀ η₀ hq_sing h₀
          refine ⟨![1, μ₀, ν₀, η₀], by simp [S], p 0, ?_⟩
          have hpq : p = p 0 • q := by simp only [q, smul_smul, mul_inv_cancel₀ hτ, one_smul]
          conv_lhs => rw [hpq, hq_eq, h1, h2, h3]
      · refine hback (nonConical_irred_finiteSingularRays_hasRankLe_eight W hnc {![0, 1, 0, 0]} ?_)
        intro p _ hp
        by_cases hτ : p 0 = 0
        · have hdet := hp.1
          rw [show p = ![0, p 1, p 2, p 3] by ext i; fin_cases i <;> simp [hτ],
            modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero] at hdet
          have h23 : p 2 ^ 2 + p 3 ^ 2 = 0 := eq_zero_of_pow_eq_zero hdet
          have hp2 : p 2 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          have hp3 : p 3 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
          exact ⟨![0, 1, 0, 0], Finset.mem_singleton_self _, p 1, by ext i; fin_cases i <;> simp [hτ, hp2, hp3]⟩
        · exfalso
          let q : Space := (p 0)⁻¹ • p
          have hq_eq : q = ![1, q 1, q 2, q 3] := by ext i; fin_cases i <;> simp [q, inv_mul_cancel₀ hτ]
          exact hex ⟨q 1, q 2, q 3, by rw [← hq_eq]; exact leafModeSingular_smul_local W p (inv_ne_zero hτ) hp⟩

/-! ### Section 4: Cokernel Extraction, Skew-Space Congruence Bridge, and Final Assembly -/

private theorem exists_colChange_vecMul_eq_e0 (τ : Fin 4 → ℝ) (hτ : τ ≠ 0) :
    ∃ C : Matrix (Fin 4) (Fin 4) ℝ, C.det ≠ 0 ∧ τ ᵥ* C = Pi.single 0 1 := by
  classical
  have hs : LinearIndepOn ℝ id ({τ} : Set (Fin 4 → ℝ)) := (linearIndepOn_singleton_iff ℝ).mpr hτ
  let b0 := Module.Basis.extend hs
  let e := b0.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let j : hs.extend (Set.subset_univ _) := ⟨τ, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton τ)⟩
  let b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ) := (b0.reindex e).reindex (Equiv.swap (e j) 0)
  have hb0 : b 0 = τ := by
    simp only [b, Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
      Equiv.symm_apply_apply]
    exact Module.Basis.extend_apply_self hs j
  let R : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of b
  have hRdet : R.det ≠ 0 := by
    intro h0
    obtain ⟨v, hv, hRtv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (show Rᵀ.det = 0 by simpa using h0)
    have hvR : v ᵥ* R = 0 := by rwa [← Matrix.mulVec_transpose]
    have hsum : ∑ i, v i • b i = 0 := by
      ext k; simpa [R, Matrix.vecMul, dotProduct] using congrFun hvR k
    exact hv (funext (Fintype.linearIndependent_iff.mp b.linearIndependent v hsum))
  have hRi : IsUnit R.det := isUnit_iff_ne_zero.mpr hRdet
  refine ⟨R⁻¹, ?_, ?_⟩
  · rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv]; exact inv_ne_zero hRdet
  · ext k
    have hmul : (R * R⁻¹) 0 k = (1 : Matrix (Fin 4) (Fin 4) ℝ) 0 k := by
      rw [Matrix.mul_nonsing_inv R hRi]
    simpa [R, hb0, Matrix.vecMul, Matrix.mul_apply, dotProduct, Matrix.one_apply, Pi.single_apply, eq_comm] using hmul

private theorem masterSignature_congruence (Q P : Matrix (Fin 4) (Fin 4) ℝ)
    (hP : P.det ≠ 0) (hs : MasterSignature Q) : MasterSignature (Pᵀ * Q * P) := by
  have hPinv : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv]; exact inv_ne_zero hP
  have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have htr (R : Matrix (Fin 4) (Fin 4) ℝ) (hR : R.det ≠ 0) (d : Fin 4 → ℝ)
      (hRQ : Rᵀ * Q * R = Matrix.diagonal d) :
      ∃ R' : Matrix (Fin 4) (Fin 4) ℝ, R'.det ≠ 0 ∧ R'ᵀ * (Pᵀ * Q * P) * R' = Matrix.diagonal d := by
    refine ⟨P⁻¹ * R, by rw [Matrix.det_mul]; exact mul_ne_zero hPinv hR, ?_⟩
    rw [Matrix.transpose_mul]
    calc Rᵀ * (P⁻¹)ᵀ * (Pᵀ * Q * P) * (P⁻¹ * R)
        = Rᵀ * ((P⁻¹)ᵀ * Pᵀ) * Q * (P * P⁻¹) * R := by simp only [Matrix.mul_assoc]
      _ = Rᵀ * Q * R := by
          rw [← Matrix.transpose_mul, hPP, Matrix.transpose_one, Matrix.mul_one, Matrix.mul_one]
      _ = Matrix.diagonal d := hRQ
  rcases hs with ⟨R, hR, hRQ⟩ | ⟨R, hR, hRQ⟩ | ⟨R, hR, hRQ⟩
  · exact Or.inl (htr R hR _ hRQ)
  · exact Or.inr (Or.inl (htr R hR _ hRQ))
  · exact Or.inr (Or.inr (htr R hR _ hRQ))

private theorem masterSignature_exists_nonzero_quad (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hs : MasterSignature Q) : ∃ x₀ : Fin 4 → ℝ, x₀ ⬝ᵥ (Q *ᵥ x₀) ≠ 0 := by
  have hex (P : Matrix (Fin 4) (Fin 4) ℝ) (d : Fin 4 → ℝ) (hd0 : d 0 = 1)
      (hPQ : Pᵀ * Q * P = Matrix.diagonal d) : ∃ x₀ : Fin 4 → ℝ, x₀ ⬝ᵥ (Q *ᵥ x₀) ≠ 0 := by
    refine ⟨P *ᵥ Pi.single 0 1, ?_⟩
    have h1 : (P *ᵥ Pi.single 0 1) ⬝ᵥ (Q *ᵥ (P *ᵥ Pi.single 0 1)) =
        (Pi.single 0 (1 : ℝ)) ⬝ᵥ ((Pᵀ * Q * P) *ᵥ Pi.single 0 1) := by
      symm; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
        Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
    rw [h1, hPQ]; simp [hd0]
  rcases hs with ⟨P, _, hPQ⟩ | ⟨P, _, hPQ⟩ | ⟨P, _, hPQ⟩
  · exact hex P _ rfl hPQ
  · exact hex P _ rfl hPQ
  · exact hex P _ rfl hPQ

private theorem cancel_quad_factor_real (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hs : MasterSignature Q) (f : (Fin 4 → ℝ) → ℝ) (hf_cont : Continuous f)
    (hprod : ∀ x : Fin 4 → ℝ, (x ⬝ᵥ (Q *ᵥ x)) * f x = 0) : ∀ x : Fin 4 → ℝ, f x = 0 := by
  obtain ⟨x₀, hx₀⟩ := masterSignature_exists_nonzero_quad Q hs
  intro x; by_contra hfx
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
    ((isOpen_ne_fun hf_cont continuous_const).preimage
      (by fun_prop : Continuous fun t : ℝ => x + t • x₀)) (0 : ℝ) (by simpa using hfx)
  have hq0 (t : ℝ) (ht : |t| < δ) : (x + t • x₀) ⬝ᵥ (Q *ᵥ (x + t • x₀)) = 0 := by
    have hft : f (x + t • x₀) ≠ 0 := hball (by simpa [Metric.mem_ball, Real.dist_eq] using ht)
    exact (mul_eq_zero.mp (hprod (x + t • x₀))).resolve_right hft
  have hexp (t : ℝ) : (x + t • x₀) ⬝ᵥ (Q *ᵥ (x + t • x₀)) =
      (x₀ ⬝ᵥ (Q *ᵥ x₀)) * t ^ 2 + (x ⬝ᵥ (Q *ᵥ x₀) + x₀ ⬝ᵥ (Q *ᵥ x)) * t + x ⬝ᵥ (Q *ᵥ x) := by
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring
  have h0 := hq0 0 (by simpa using hδ)
  have hp := hq0 (δ / 2) (by rw [abs_of_pos (by positivity)]; linarith)
  have hm := hq0 (-(δ / 2)) (by rw [abs_neg, abs_of_pos (by positivity)]; linarith)
  rw [hexp] at h0 hp hm
  have hsq : (x₀ ⬝ᵥ (Q *ᵥ x₀)) * (δ / 2) ^ 2 = 0 := by linarith
  exact hx₀ ((mul_eq_zero.mp hsq).resolve_right (pow_ne_zero 2 (by positivity)))

private theorem det_skew_eq_pfaffian_sq (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A) :
    A.det = pfaffian4 A ^ 2 := by
  have hdiag (i : Fin 4) : A i i = 0 := by
    have hh := congrArg (fun M => M i i) hA
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at hh; linarith
  have hsk (i j : Fin 4) : A j i = -A i j := congrArg (fun M => M i j) hA
  rw [Matrix.det_succ_row_zero]
  simp [pfaffian4, Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove,
    hdiag, hsk 0 1, hsk 0 2, hsk 0 3, hsk 1 2, hsk 1 3, hsk 2 3]
  ring

private theorem psd_mulVec_eq_zero_of_dot_zero
    (H : Matrix (Fin 4) (Fin 4) ℝ) (hH : H.IsSymm)
    (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin 4 → ℝ} (hx : x ⬝ᵥ (H *ᵥ x) = 0) :
    H *ᵥ x = 0 := by
  have hdot (y : Fin 4 → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ x); set b := y ⬝ᵥ (H *ᵥ y)
    have hb : 0 ≤ b := hp y
    have hxy : x ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hp (x + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add,
        add_dotProduct, dotProduct_smul, smul_dotProduct, smul_eq_mul, hx, hxy] at h0
      linarith
    by_contra ha
    have hpos : 0 < b + 1 := by linarith
    have hmul : 0 ≤ (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) :=
      mul_nonneg (sq_nonneg _) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) =
        -(a ^ 2 * (b + 2)) := by field_simp [ne_of_gt hpos]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem fourColumns_det_zero_of_dep_cols
    (v : Fin 4 → ℝ) (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ)
    (a : Fin 3 → ℝ) (ha : a ≠ 0) (hdep : skewNetCombination K a *ᵥ x = 0) :
    (fourColumns v (K 0 *ᵥ x) (K 1 *ᵥ x) (K 2 *ᵥ x)).det = 0 := by
  apply Matrix.exists_mulVec_eq_zero_iff.mp
  refine ⟨![0, a 0, a 1, a 2], fun h0 => ha (funext fun i => by
      fin_cases i
      · simpa using congrFun h0 1
      · simpa using congrFun h0 2
      · simpa using congrFun h0 3), ?_⟩
  ext i
  have hi := congrFun hdep i
  simp only [skewNetCombination, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four,
    Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Pi.zero_apply] at hi
  simp only [fourColumns, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.transpose_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
    mul_zero, zero_add, Pi.zero_apply]
  linarith

private theorem skew_net_hodge_properties
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (H : Matrix (Fin 4) (Fin 4) ℝ) (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x))
    (hHne : H ≠ 0) (c : ℝ) (hc : c ≠ 0)
    (hhodge : ∀ x : Fin 4 → ℝ,
      -(x ⬝ᵥ ((K 0 * hodgeStar (K 1) * K 2) *ᵥ x)) = c * (x ⬝ᵥ (H *ᵥ x))) :
    (∀ a : Fin 3 → ℝ, a ≠ 0 → skewNetCombination K a ≠ 0) ∧
    (∀ a : Fin 3 → ℝ, a ≠ 0 → ∀ x : Fin 4 → ℝ, skewNetCombination K a *ᵥ x = 0 → H *ᵥ x = 0) := by
  have hker (a : Fin 3 → ℝ) (ha : a ≠ 0) (x : Fin 4 → ℝ) (hAx : skewNetCombination K a *ᵥ x = 0) :
      H *ᵥ x = 0 := by
    by_cases hx : x = 0
    · simp [hx]
    have hdet0 := fourColumns_det_zero_of_dep_cols x K x a ha hAx
    rw [skew_hodge_norm_det_identity (K 0) (K 1) (K 2) (hK 0) (hK 1) (hK 2) x, hhodge x] at hdet0
    have hxx : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 ≠ 0 := fun hz => hx (funext fun i => by
      fin_cases i <;> dsimp <;> nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2), sq_nonneg (x 3)])
    have hHx0 : x ⬝ᵥ (H *ᵥ x) = 0 :=
      (mul_eq_zero.mp ((mul_eq_zero.mp hdet0).resolve_left hxx)).resolve_left hc
    exact psd_mulVec_eq_zero_of_dot_zero H hH hp hHx0
  refine ⟨fun a ha hzero => ?_, hker⟩
  apply hHne; ext i j
  have hj : H *ᵥ Pi.single j 1 = 0 := hker a ha (Pi.single j 1) (by rw [hzero, Matrix.zero_mulVec])
  simpa [Matrix.mulVec_single] using congrFun hj i

private theorem skew_singular_of_ker_eq_e01
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : Mᵀ = -M) (hpf : pfaffian4 M = 0)
    (hker : ∀ x : Fin 4 → ℝ, M *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0) :
    M = M 2 3 • skewA := by
  have hMdet : M.det = 0 := by rw [det_skew_eq_pfaffian_sq M hM, hpf]; norm_num
  obtain ⟨u, hu0, hMu⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hMdet
  have hadj : M.adjugate = 0 := leaf_singular_skew_adjugate_zero M hM u hu0 hMu
  have hrk_le : M.rank ≤ 2 := by
    by_contra hr
    obtain ⟨V, U, e, _, _, hnormal⟩ := Matrix.exists_rank_normal_form M
    have hadj' : (V * M * U).adjugate = 0 := by
      rw [Matrix.adjugate_mul_distrib, Matrix.adjugate_mul_distrib, hadj, Matrix.zero_mul, Matrix.mul_zero]
    rw [hnormal, Matrix.adjugate_submatrix_equiv_self] at hadj'
    have hblock : (Matrix.fromBlocks (1 : Matrix (Fin M.rank) (Fin M.rank) ℝ)
        (0 : Matrix (Fin M.rank) (Fin (4 - M.rank)) ℝ) 0 0).adjugate = 0 :=
      Matrix.submatrix_injective e.surjective e.surjective hadj'
    have hle4 : M.rank ≤ 4 := by simpa using Matrix.rank_le_width M
    rcases (by omega : M.rank = 3 ∨ M.rank = 4) with h3 | h4
    · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
      have he := congrFun (congrFun hblock (Sum.inr ⟨0, by omega⟩)) (Sum.inr ⟨0, by omega⟩)
      simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
      have ho : (∏ j ∈ Finset.univ.erase (Sum.inr (⟨0, by omega⟩ : Fin (4 - M.rank))),
          Sum.elim (fun _ : Fin M.rank => (1 : ℝ)) (fun _ : Fin (4 - M.rank) => 0) j) = 1 := by
        refine Finset.prod_eq_one fun j hj => ?_
        cases j with
        | inl _ => rfl
        | inr j => exfalso; exact (Finset.ne_of_mem_erase hj) (congrArg Sum.inr (Fin.ext (by have := j.isLt; omega)))
      rw [ho] at he; exact one_ne_zero he
    · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
      have he := congrFun (congrFun hblock (Sum.inl ⟨0, by omega⟩)) (Sum.inl ⟨0, by omega⟩)
      simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
      have ho : (∏ j ∈ Finset.univ.erase (Sum.inl (⟨0, by omega⟩ : Fin M.rank)),
          Sum.elim (fun _ : Fin M.rank => (1 : ℝ)) (fun _ : Fin (4 - M.rank) => 0) j) = 1 := by
        refine Finset.prod_eq_one fun j _ => ?_
        cases j with
        | inl _ => rfl
        | inr j => exact absurd j.isLt (by omega)
      rw [ho] at he; exact one_ne_zero he
  let Hsub : Submodule ℝ (Fin 4 → ℝ) :=
    Submodule.span ℝ (Set.range (fun i : Fin 2 => (Pi.single i.castSucc.castSucc (1 : ℝ) : Fin 4 → ℝ)))
  have hsub_le : LinearMap.ker M.mulVecLin ≤ Hsub := by
    intro x hx
    obtain ⟨hx2, hx3⟩ := hker x hx
    rw [Submodule.mem_span_range_iff_exists_fun]
    refine ⟨![x 0, x 1], ?_⟩
    ext i; fin_cases i <;> simp [Fin.sum_univ_two, Pi.single_apply, hx2, hx3]
  have hker_dim : 2 ≤ Module.finrank ℝ (LinearMap.ker M.mulVecLin) := by
    have he := M.mulVecLin.finrank_range_add_finrank_ker
    change M.rank + _ = _ at he
    simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
  have hH_dim : Module.finrank ℝ Hsub = 2 := by
    have hli : LinearIndependent ℝ (fun i : Fin 2 => (Pi.single i.castSucc.castSucc (1 : ℝ) : Fin 4 → ℝ)) := by
      rw [Fintype.linearIndependent_iff]; intro g hg i
      fin_cases i
      · simpa [Fin.sum_univ_two] using congrFun hg 0
      · simpa [Fin.sum_univ_two] using congrFun hg 1
    exact (finrank_span_eq_card hli).trans (by simp)
  have hker_eq : LinearMap.ker M.mulVecLin = Hsub :=
    Submodule.eq_of_le_of_finrank_le hsub_le (by omega)
  have hMe0 : M *ᵥ Pi.single 0 1 = 0 := by
    change Pi.single 0 (1 : ℝ) ∈ LinearMap.ker M.mulVecLin
    rw [hker_eq]; exact Submodule.subset_span ⟨0, rfl⟩
  have hMe1 : M *ᵥ Pi.single 1 1 = 0 := by
    change Pi.single 1 (1 : ℝ) ∈ LinearMap.ker M.mulVecLin
    rw [hker_eq]; exact Submodule.subset_span ⟨1, rfl⟩
  have hdiag (i : Fin 4) : M i i = 0 := by
    have hh := congrArg (fun A => A i i) hM
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at hh; linarith
  have hsk (i j : Fin 4) : M j i = -M i j := congrArg (fun A => A i j) hM
  have hc0 (i : Fin 4) : M i 0 = 0 := by simpa [Matrix.mulVec_single] using congrFun hMe0 i
  have hc1 (i : Fin 4) : M i 1 = 0 := by simpa [Matrix.mulVec_single] using congrFun hMe1 i
  have hr0 (j : Fin 4) : M 0 j = 0 := by
    have h := hsk j 0; rw [hc0 j] at h; linarith
  have hr1 (j : Fin 4) : M 1 j = 0 := by
    have h := hsk j 1; rw [hc1 j] at h; linarith
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [skewA, hdiag, hc0, hc1, hr0, hr1, hsk 2 3]

private theorem binary_quad_nonzero_definite (f : ℝ → ℝ → ℝ)
    (hform : ∃ A B C : ℝ, ∀ x y : ℝ, f x y = A * x ^ 2 + B * x * y + C * y ^ 2)
    (hne : ∀ x y : ℝ, (x, y) ≠ (0, 0) → f x y ≠ 0) :
    (∀ x y : ℝ, (x, y) ≠ (0, 0) → f x y < 0) ∨ (∀ x y : ℝ, (x, y) ≠ (0, 0) → 0 < f x y) := by
  obtain ⟨A, B, C, hf⟩ := hform
  have hA : A ≠ 0 := by simpa [hf] using hne 1 0 (by simp)
  have hdisc : B ^ 2 - 4 * A * C < 0 := by
    by_contra hle; push Not at hle
    let s := Real.sqrt (B ^ 2 - 4 * A * C)
    have hs : s ^ 2 = B ^ 2 - 4 * A * C := Real.sq_sqrt hle
    apply hne (-B + s) (2 * A) (by intro h; exact mul_ne_zero two_ne_zero hA (congrArg Prod.snd h))
    rw [hf]; linear_combination A * hs
  rcases lt_or_gt_of_ne hA with hAn | hAp
  · left; intro x y hxy
    have h4 : 4 * A * f x y = (2 * A * x + B * y) ^ 2 + (4 * A * C - B ^ 2) * y ^ 2 := by rw [hf]; ring
    have hpos : 0 < (2 * A * x + B * y) ^ 2 + (4 * A * C - B ^ 2) * y ^ 2 := by
      by_cases hy : y = 0
      · have hx : x ≠ 0 := fun hx => hxy (Prod.ext hx hy)
        subst hy; nlinarith [sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero hA) hx)]
      · nlinarith [sq_nonneg (2 * A * x + B * y), sq_pos_of_ne_zero hy, hdisc]
    nlinarith
  · right; intro x y hxy
    have h4 : 4 * A * f x y = (2 * A * x + B * y) ^ 2 + (4 * A * C - B ^ 2) * y ^ 2 := by rw [hf]; ring
    have hpos : 0 < (2 * A * x + B * y) ^ 2 + (4 * A * C - B ^ 2) * y ^ 2 := by
      by_cases hy : y = 0
      · have hx : x ≠ 0 := fun hx => hxy (Prod.ext hx hy)
        subst hy; nlinarith [sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero hA) hx)]
      · nlinarith [sq_nonneg (2 * A * x + B * y), sq_pos_of_ne_zero hy, hdisc]
    nlinarith

private theorem tensor_column_congruence_transport
    (U : Tensor3 ℝ 4 4 4) (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hU : ∀ x, leafMatrix U x =
      (Matrix.of ![(Q + E) *ᵥ x, K 0 *ᵥ x, K 1 *ᵥ x, K 2 *ᵥ x])ᵀ)
    (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : IsUnit P.det)
    (S₀ S₁ S₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (α₀ α₁ α₂ : Fin 3 → ℝ)
    (hα₀ : Pᵀ * skewNetCombination K α₀ * P = S₀)
    (hα₁ : Pᵀ * skewNetCombination K α₁ * P = S₁)
    (hα₂ : Pᵀ * skewNetCombination K α₂ * P = S₂)
    (hSli : ∀ a b c : ℝ, a • S₀ + b • S₁ + c • S₂ = 0 → a = 0 ∧ b = 0 ∧ c = 0)
    (V : Tensor3 ℝ 4 4 4)
    (hV : ∀ y, leafMatrix V y =
      (Matrix.of ![(Pᵀ * Q * P + Pᵀ * E * P) *ᵥ y, S₀ *ᵥ y, S₁ *ᵥ y, S₂ *ᵥ y])ᵀ)
    (hV8 : HasRankLe V 8) : HasRankLe U 8 := by
  let M : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, α₀ 0, α₁ 0, α₂ 0;
       0, α₀ 1, α₁ 1, α₂ 1;
       0, α₀ 2, α₁ 2, α₂ 2]
  have hMdet : M.det ≠ 0 := by
    intro h0
    obtain ⟨v, hv, hMv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hv0 : v 0 = 0 := by simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using congrFun hMv 0
    have hcomb : v 1 • α₀ + v 2 • α₁ + v 3 • α₂ = 0 := by
      ext i; fin_cases i
      · have h1 := congrFun hMv 1
        simp only [M, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, zero_mul, zero_add, Pi.zero_apply] at h1
        change v 1 * α₀ 0 + v 2 * α₁ 0 + v 3 * α₂ 0 = 0; linarith
      · have h2 := congrFun hMv 2
        simp only [M, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, zero_mul, zero_add, Pi.zero_apply] at h2
        change v 1 * α₀ 1 + v 2 * α₁ 1 + v 3 * α₂ 1 = 0; linarith
      · have h3 := congrFun hMv 3
        simp only [M, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, zero_mul, zero_add, Pi.zero_apply] at h3
        change v 1 * α₀ 2 + v 2 * α₁ 2 + v 3 * α₂ 2 = 0; linarith
    have hS0 : v 1 • S₀ + v 2 • S₁ + v 3 • S₂ = 0 := by
      rw [← hα₀, ← hα₁, ← hα₂]
      have hlin : v 1 • (Pᵀ * skewNetCombination K α₀ * P) +
          v 2 • (Pᵀ * skewNetCombination K α₁ * P) +
          v 3 • (Pᵀ * skewNetCombination K α₂ * P) =
          Pᵀ * skewNetCombination K (v 1 • α₀ + v 2 • α₁ + v 3 • α₂) * P := by
        change _ = Pᵀ * skewNetLinear K (v 1 • α₀ + v 2 • α₁ + v 3 • α₂) * P
        simp only [map_add, map_smul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]
        rfl
      rw [hlin, hcomb, show skewNetCombination K 0 = 0 by simp [skewNetCombination],
        Matrix.mul_zero, Matrix.zero_mul]
    obtain ⟨hv1, hv2, hv3⟩ := hSli (v 1) (v 2) (v 3) hS0
    exact hv (funext fun i => by fin_cases i <;> assumption)
  have hrel (y : Fin 4 → ℝ) : leafMatrix V y = Pᵀ * leafMatrix U (P *ᵥ y) * M := by
    rw [hV y, hU (P *ᵥ y)]
    have hmul_col :
        Pᵀ * (Matrix.of ![(Q + E) *ᵥ (P *ᵥ y), K 0 *ᵥ (P *ᵥ y), K 1 *ᵥ (P *ᵥ y), K 2 *ᵥ (P *ᵥ y)])ᵀ =
        (Matrix.of ![(Pᵀ * (Q + E) * P) *ᵥ y, (Pᵀ * K 0 * P) *ᵥ y,
          (Pᵀ * K 1 * P) *ᵥ y, (Pᵀ * K 2 * P) *ᵥ y])ᵀ := by
      ext i j; fin_cases j <;>
        simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
    rw [hmul_col]
    ext i j; fin_cases j
    · simp [M, Matrix.mul_apply, Fin.sum_univ_four, Matrix.mul_add, Matrix.add_mul]
    · rw [← hα₀]
      simp [M, skewNetCombination, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three,
        Matrix.mul_add, Matrix.add_mul, Matrix.add_mulVec, Matrix.smul_mulVec]
      ring
    · rw [← hα₁]
      simp [M, skewNetCombination, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three,
        Matrix.mul_add, Matrix.add_mul, Matrix.add_mulVec, Matrix.smul_mulVec]
      ring
    · rw [← hα₂]
      simp [M, skewNetCombination, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three,
        Matrix.mul_add, Matrix.add_mul, Matrix.add_mulVec, Matrix.smul_mulVec]
      ring
  have hPtu : IsUnit Pᵀ.det := by simpa [Matrix.det_transpose] using hP
  have hMu : IsUnit M.det := isUnit_iff_ne_zero.mpr hMdet
  have hV' : HasRankLe (fun k => Pᵀ⁻¹ * V k * M⁻¹) 8 :=
    hasRankLe_mul_right M⁻¹ (hasRankLe_mul_left Pᵀ⁻¹ hV8)
  have hV'_leaf (y : Fin 4 → ℝ) : leafMatrix (fun k => Pᵀ⁻¹ * V k * M⁻¹) y = leafMatrix U (P *ᵥ y) := by
    have h1 : leafMatrix (fun k => Pᵀ⁻¹ * V k * M⁻¹) y = Pᵀ⁻¹ * leafMatrix V y * M⁻¹ := by
      simp [leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
    rw [h1, hrel y]
    calc Pᵀ⁻¹ * (Pᵀ * leafMatrix U (P *ᵥ y) * M) * M⁻¹
        = (Pᵀ⁻¹ * Pᵀ) * leafMatrix U (P *ᵥ y) * (M * M⁻¹) := by simp only [Matrix.mul_assoc]
      _ = leafMatrix U (P *ᵥ y) := by
          rw [Matrix.nonsing_inv_mul Pᵀ hPtu, Matrix.mul_nonsing_inv M hMu, Matrix.one_mul, Matrix.mul_one]
  convert hasRankLe_slice_map P⁻¹ᵀ hV' using 1
  funext k
  have h1 := hV'_leaf (P⁻¹ *ᵥ Pi.single k 1)
  rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hP, Matrix.one_mulVec] at h1
  have h2 : leafMatrix U (Pi.single k 1) = U k := by simp [leafMatrix]
  rw [h2] at h1
  rw [← h1]
  simp only [leafMatrix, Matrix.mulVec_single, Matrix.transpose_apply]
  refine Finset.sum_congr rfl fun j _ => by simp

/-- **Unconditional assembly of `MasterLeafRTransport.fullCokernel` (modulo `hSemidef`):**
Every full-rank linear cokernel (`Λ.rank = 4`) on a Leaf R factorization with `H.rank ∈ {2, 4}`
has tensor rank at most eight. -/
public theorem fullCokernel_hasRankLe_eight_of_semidef
    (hSemidef : ∀ U : Tensor3 ℝ 4 4 4, IsSemidefiniteDet U → HasRankLe U 8)
    (T : Tensor3 ℝ 4 4 4) (Q H Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hH : H.IsSymm)
    (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHr : H.rank = 2 ∨ H.rank = 4)
    (hs : MasterSignature Q) (hτ : τ ≠ 0) (hΛ : Λ.rank = 4)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    HasRankLe T 8 := by
  obtain ⟨C, hCdet, hτC⟩ := exists_colChange_vecMul_eq_e0 τ hτ
  let T₁ : Tensor3 ℝ 4 4 4 := fun k => T k * C
  have hT₁_leaf (x : Fin 4 → ℝ) : leafMatrix T₁ x = leafMatrix T x * C := by
    simp [T₁, leafMatrix, Matrix.sum_mul]
  have hcok₁ (x : Fin 4 → ℝ) :
      (Λ *ᵥ x) ᵥ* leafMatrix T₁ x = (x ⬝ᵥ (Q *ᵥ x)) • Pi.single 0 1 := by
    rw [hT₁_leaf, ← Matrix.vecMul_vecMul, hcok x, Matrix.smul_vecMul, hτC]
  have hback₁ : HasRankLe T₁ 8 → HasRankLe T 8 := fun h => by
    convert hasRankLe_mul_right C⁻¹ h using 1
    funext k; simp [T₁, Matrix.mul_assoc, Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.mpr hCdet)]
  obtain ⟨E, K₁, K₂, K₃, hE, hK₁, hK₂, hK₃, hΛT₁⟩ :=
    linear_cokernel_first_column_form T₁ Q Λ hcok₁
  let K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := ![K₁, K₂, K₃]
  have hK : ∀ i, (K i)ᵀ = -K i := fun i => by fin_cases i <;> assumption
  let U : Tensor3 ℝ 4 4 4 := fun k => Λᵀ * T₁ k
  have hU_mul (x : Fin 4 → ℝ) : leafMatrix U x = Λᵀ * leafMatrix T₁ x := by
    simp [U, leafMatrix, Matrix.mul_sum]
  have hU (x : Fin 4 → ℝ) : leafMatrix U x =
      (Matrix.of ![(Q + E) *ᵥ x, K 0 *ᵥ x, K 1 *ᵥ x, K 2 *ᵥ x])ᵀ := by
    rw [hU_mul, hΛT₁ x]; rfl
  have hUback : HasRankLe U 8 → HasRankLe T₁ 8 :=
    hasRankLe_of_full_rank_output T₁ U Λᵀ (by simpa [Matrix.rank_transpose] using hΛ) (fun _ => rfl) 8
  apply hback₁ ∘ hUback
  have hΛu : IsUnit Λ.det := isUnit_det_of_rank_four Λ hΛ
  have hΛdet : Λ.det ≠ 0 := isUnit_iff_ne_zero.mp hΛu
  let c : ℝ := Λ.det * C.det
  have hc : c ≠ 0 := mul_ne_zero hΛdet hCdet
  have hhodge : ∀ x : Fin 4 → ℝ,
      -(x ⬝ᵥ ((K 0 * hodgeStar (K 1) * K 2) *ᵥ x)) = c * (x ⬝ᵥ (H *ᵥ x)) := by
    have hprod (x : Fin 4 → ℝ) :
        (x ⬝ᵥ (Q *ᵥ x)) * (-(x ⬝ᵥ ((K 0 * hodgeStar (K 1) * K 2) *ᵥ x)) - c * (x ⬝ᵥ (H *ᵥ x))) = 0 := by
      have h1 : (leafMatrix U x).det = (x ⬝ᵥ (Q *ᵥ x)) * (-(x ⬝ᵥ ((K 0 * hodgeStar (K 1) * K 2) *ᵥ x))) := by
        rw [hU x]
        have hfc : (Matrix.of ![(Q + E) *ᵥ x, K 0 *ᵥ x, K 1 *ᵥ x, K 2 *ᵥ x])ᵀ =
            fourColumns ((Q + E) *ᵥ x) (K 0 *ᵥ x) (K 1 *ᵥ x) (K 2 *ᵥ x) := rfl
        rw [hfc, skew_hodge_det_identity (K 0) (K 1) (K 2) (hK 0) (hK 1) (hK 2) x ((Q + E) *ᵥ x)]
        have hdot : ((Q + E) *ᵥ x) ⬝ᵥ x = x ⬝ᵥ (Q *ᵥ x) := by
          rw [Matrix.add_mulVec, add_dotProduct, dotProduct_comm (Q *ᵥ x) x,
            dotProduct_comm (E *ᵥ x) x, leaf_skew_orthogonal E hE x, add_zero]
        rw [hdot]
      have h2 : (leafMatrix U x).det = (x ⬝ᵥ (Q *ᵥ x)) * (c * (x ⬝ᵥ (H *ᵥ x))) := by
        rw [hU_mul, hT₁_leaf, Matrix.det_mul, Matrix.det_transpose, Matrix.det_mul, hdet x]
        dsimp [c]; ring
      linarith
    intro x
    have hcont : Continuous (fun y : Fin 4 → ℝ =>
        -(y ⬝ᵥ ((K 0 * hodgeStar (K 1) * K 2) *ᵥ y)) - c * (y ⬝ᵥ (H *ᵥ y))) := by
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four]; fun_prop
    exact sub_eq_zero.mp (cancel_quad_factor_real Q hs _ hcont hprod x)
  have hHne : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hHr; omega
  obtain ⟨hK_li, hK_ker⟩ := skew_net_hodge_properties K hK H hH hp hHne c hc hhodge
  rcases hHr with hHr2 | hHr4
  · -- Case B: `H.rank = 2`
    have hHh : H.IsHermitian := by
      ext i j; simpa [Matrix.conjTranspose_apply] using congrFun (congrFun hH i) j
    have heig_nn (i : Fin 4) : 0 ≤ hHh.eigenvalues i := by
      have h1 := hp (hHh.eigenvectorBasis i).ofLp
      rw [hHh.mulVec_eigenvectorBasis i, dotProduct_smul, smul_eq_mul] at h1
      have hnorm : (hHh.eigenvectorBasis i).ofLp ⬝ᵥ (hHh.eigenvectorBasis i).ofLp = 1 := by
        have h0 := orthonormal_iff_ite.mp hHh.eigenvectorBasis.orthonormal i i
        rw [ite_eq_left_iff.mpr (fun h => absurd rfl h),
          EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm] at h0
        exact h0
      rw [hnorm, mul_one] at h1; exact h1
    have hneg_cnt : Fintype.card {i : Fin 4 // hHh.eigenvalues i < 0} =
        Fintype.card {i : Fin 4 // (![0, 0, 1, 1] : Fin 4 → ℝ) i < 0} := by
      have h1 : Fintype.card {i : Fin 4 // hHh.eigenvalues i < 0} = 0 :=
        Fintype.card_eq_zero_iff.mpr ⟨fun ⟨i, hi⟩ => not_lt_of_ge (heig_nn i) hi⟩
      have h2 : Fintype.card {i : Fin 4 // (![0, 0, 1, 1] : Fin 4 → ℝ) i < 0} = 0 := by
        simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter, Fin.sum_univ_four]; norm_num
      omega
    have hpos_cnt : Fintype.card {i : Fin 4 // 0 < hHh.eigenvalues i} =
        Fintype.card {i : Fin 4 // 0 < (![0, 0, 1, 1] : Fin 4 → ℝ) i} := by
      have h1 : Fintype.card {i : Fin 4 // 0 < hHh.eigenvalues i} =
          Fintype.card {i : Fin 4 // hHh.eigenvalues i ≠ 0} :=
        Fintype.card_congr (Equiv.subtypeEquivRight fun i =>
          ⟨fun h => ne_of_gt h, fun h => lt_of_le_of_ne (heig_nn i) (Ne.symm h)⟩)
      have h2 : Fintype.card {i : Fin 4 // hHh.eigenvalues i ≠ 0} = 2 := by
        rw [← hHh.rank_eq_card_non_zero_eigs]; exact hHr2
      have h3 : Fintype.card {i : Fin 4 // 0 < (![0, 0, 1, 1] : Fin 4 → ℝ) i} = 2 := by
        simp only [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter, Fin.sum_univ_four]; norm_num
      omega
    obtain ⟨e, he⟩ := exists_spectralClass_permutation hHh.eigenvalues ![0, 0, 1, 1] hpos_cnt hneg_cnt
    obtain ⟨O₀, _, hO₀det, hO₀diag⟩ := spectral_diagonalize_reindex H hHh e
    have he0 : hHh.eigenvalues (e 0) = 0 := by
      have := he 0; simp [spectralClass] at this; split_ifs at this <;> grind
    have he1 : hHh.eigenvalues (e 1) = 0 := by
      have := he 1; simp [spectralClass] at this; split_ifs at this <;> grind
    have he2 : 0 < hHh.eigenvalues (e 2) := by
      have := he 2; simp [spectralClass] at this; split_ifs at this <;> simp_all
    have he3 : 0 < hHh.eigenvalues (e 3) := by
      have := he 3; simp [spectralClass] at this; split_ifs at this <;> simp_all
    let K' : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := fun i => O₀ᵀ * K i * O₀
    have hK' : ∀ i, (K' i)ᵀ = -K' i := fun i => by simp [K', Matrix.transpose_mul, hK, Matrix.mul_assoc]
    have hK'_li (a : Fin 3 → ℝ) (ha : a ≠ 0) : skewNetCombination K' a ≠ 0 := by
      intro hz; apply hK_li a ha
      rw [skewNetCombination_congruence] at hz
      have hO₀u : IsUnit O₀.det := isUnit_iff_ne_zero.mpr hO₀det
      have hO₀tu : IsUnit O₀ᵀ.det := by simpa [Matrix.det_transpose] using hO₀u
      calc skewNetCombination K a
          = (O₀ᵀ⁻¹ * O₀ᵀ) * skewNetCombination K a * (O₀ * O₀⁻¹) := by
              rw [Matrix.nonsing_inv_mul _ hO₀tu, Matrix.mul_nonsing_inv _ hO₀u, Matrix.one_mul, Matrix.mul_one]
        _ = O₀ᵀ⁻¹ * (O₀ᵀ * skewNetCombination K a * O₀) * O₀⁻¹ := by simp only [Matrix.mul_assoc]
        _ = 0 := by rw [hz, Matrix.mul_zero, Matrix.zero_mul]
    have hK'_ker (a : Fin 3 → ℝ) (ha : a ≠ 0) (y : Fin 4 → ℝ)
        (hy : skewNetCombination K' a *ᵥ y = 0) : y 2 = 0 ∧ y 3 = 0 := by
      rw [skewNetCombination_congruence] at hy
      have hO₀tu : IsUnit O₀ᵀ.det := isUnit_iff_ne_zero.mpr (by simpa [Matrix.det_transpose] using hO₀det)
      have hKOy : skewNetCombination K a *ᵥ (O₀ *ᵥ y) = 0 := by
        calc skewNetCombination K a *ᵥ (O₀ *ᵥ y)
            = ((O₀ᵀ⁻¹ * O₀ᵀ) * skewNetCombination K a * O₀) *ᵥ y := by
                rw [Matrix.nonsing_inv_mul _ hO₀tu, Matrix.one_mul, Matrix.mulVec_mulVec]
          _ = O₀ᵀ⁻¹ *ᵥ ((O₀ᵀ * skewNetCombination K a * O₀) *ᵥ y) := by
                simp only [Matrix.mul_assoc, ← Matrix.mulVec_mulVec]
          _ = 0 := by rw [hy, Matrix.mulVec_zero]
      have hHOy : H *ᵥ (O₀ *ᵥ y) = 0 := hK_ker a ha (O₀ *ᵥ y) hKOy
      have hDy : Matrix.diagonal (fun i => hHh.eigenvalues (e i)) *ᵥ y = 0 := by
        rw [← hO₀diag, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hHOy, Matrix.mulVec_zero]
      have h2 := congrFun hDy 2; have h3 := congrFun hDy 3
      simp [Matrix.mulVec_diagonal] at h2 h3
      exact ⟨h2.resolve_left he2.ne', h3.resolve_left he3.ne'⟩
    -- Find `a₀ ≠ 0` such that `skewNetCombination K' a₀ = skewA`
    have hex_a₀ : ∃ a₀ : Fin 3 → ℝ, a₀ ≠ 0 ∧ skewNetCombination K' a₀ *ᵥ Pi.single 0 1 = 0 := by
      have hdet0 : (fourColumns (O₀ *ᵥ Pi.single 0 1) (K 0 *ᵥ (O₀ *ᵥ Pi.single 0 1))
          (K 1 *ᵥ (O₀ *ᵥ Pi.single 0 1)) (K 2 *ᵥ (O₀ *ᵥ Pi.single 0 1))).det = 0 := by
        rw [skew_hodge_norm_det_identity (K 0) (K 1) (K 2) (hK 0) (hK 1) (hK 2), hhodge]
        have hHe0 : (O₀ *ᵥ Pi.single 0 1) ⬝ᵥ (H *ᵥ (O₀ *ᵥ Pi.single 0 1)) = 0 := by
          have h1 : (O₀ *ᵥ Pi.single 0 1) ⬝ᵥ (H *ᵥ (O₀ *ᵥ Pi.single 0 1)) =
              (Pi.single 0 (1 : ℝ)) ⬝ᵥ ((O₀ᵀ * H * O₀) *ᵥ Pi.single 0 1) := by
            symm; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
              Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
          rw [h1, hO₀diag]; simp [he0]
        rw [hHe0, mul_zero, mul_zero]
      obtain ⟨v, hv0, hMv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet0
      have hv_comb : v 0 • (O₀ *ᵥ Pi.single 0 1) + v 1 • (K 0 *ᵥ (O₀ *ᵥ Pi.single 0 1)) +
          v 2 • (K 1 *ᵥ (O₀ *ᵥ Pi.single 0 1)) + v 3 • (K 2 *ᵥ (O₀ *ᵥ Pi.single 0 1)) = 0 := by
        ext i; have hi := congrFun hMv i
        rw [Matrix.mulVec] at hi
        simp only [fourColumns, dotProduct, Fin.sum_univ_four,
          Matrix.transpose_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
          Pi.zero_apply] at hi
        change v 0 * (O₀ *ᵥ Pi.single 0 1) i + v 1 * (K 0 *ᵥ (O₀ *ᵥ Pi.single 0 1)) i +
          v 2 * (K 1 *ᵥ (O₀ *ᵥ Pi.single 0 1)) i + v 3 * (K 2 *ᵥ (O₀ *ᵥ Pi.single 0 1)) i = 0
        linarith
      have hv0_eq : v 0 = 0 := by
        have hdot := congrArg (fun w => (O₀ *ᵥ Pi.single 0 1) ⬝ᵥ w) hv_comb
        simp only [dotProduct_add, dotProduct_smul, smul_eq_mul, dotProduct_zero,
          leaf_skew_orthogonal (K 0) (hK 0), leaf_skew_orthogonal (K 1) (hK 1),
          leaf_skew_orthogonal (K 2) (hK 2), mul_zero, add_zero] at hdot
        have hne : O₀ *ᵥ Pi.single 0 1 ≠ 0 := fun h0 => by
          have h1 : (Pi.single 0 (1 : ℝ) : Fin 4 → ℝ) = 0 := by
            have := congrArg (O₀⁻¹ *ᵥ ·) h0
            rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul O₀ (isUnit_iff_ne_zero.mpr hO₀det),
              Matrix.one_mulVec, Matrix.mulVec_zero] at this
            exact this
          simpa using congrFun h1 0
        exact (mul_eq_zero.mp hdot).resolve_right (fun hz => hne (dotProduct_self_eq_zero.mp hz))
      rw [hv0_eq, zero_smul, zero_add] at hv_comb
      let a₀ : Fin 3 → ℝ := ![v 1, v 2, v 3]
      have ha₀_ne : a₀ ≠ 0 := fun hz => hv0 (funext fun i => by
        fin_cases i
        · exact hv0_eq
        · simpa [a₀] using congrFun hz 0
        · simpa [a₀] using congrFun hz 1
        · simpa [a₀] using congrFun hz 2)
      refine ⟨a₀, ha₀_ne, ?_⟩
      rw [skewNetCombination_congruence, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
      have hKa : skewNetCombination K a₀ *ᵥ (O₀ *ᵥ Pi.single 0 1) = 0 := by
        rw [skewNetCombination, Matrix.sum_mulVec, Fin.sum_univ_three]
        simp only [a₀, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Matrix.smul_mulVec]
        simpa [add_assoc] using hv_comb
      rw [hKa, Matrix.mulVec_zero]
    obtain ⟨a₀', ha₀'_ne, ha₀'_e0⟩ := hex_a₀
    have ha₀'_pf : pfaffian4 (skewNetCombination K' a₀') = 0 := by
      have hdet0 : (skewNetCombination K' a₀').det = 0 :=
        Matrix.exists_mulVec_eq_zero_iff.mp ⟨Pi.single 0 1, by simp, ha₀'_e0⟩
      rw [det_skew_eq_pfaffian_sq _ (skewNetCombination_skew K' hK' a₀')] at hdet0
      exact sq_eq_zero_iff.mp hdet0
    have ha₀'_skewA := skew_singular_of_ker_eq_e01 _ (skewNetCombination_skew K' hK' a₀')
      ha₀'_pf (hK'_ker a₀' ha₀'_ne)
    set s23 : ℝ := skewNetCombination K' a₀' 2 3
    have h23_ne : s23 ≠ 0 := fun hz =>
      hK'_li a₀' ha₀'_ne (by rw [ha₀'_skewA, hz, zero_smul])
    let a₀ : Fin 3 → ℝ := s23⁻¹ • a₀'
    have ha₀_ne : a₀ ≠ 0 := smul_ne_zero (inv_ne_zero h23_ne) ha₀'_ne
    have ha₀_eq : skewNetCombination K' a₀ = skewA := by
      change skewNetLinear K' (s23⁻¹ • a₀') = skewA
      rw [map_smul]; change s23⁻¹ • skewNetCombination K' a₀' = skewA
      rw [ha₀'_skewA, smul_smul, inv_mul_cancel₀ h23_ne, one_smul]
    -- Complete `a₀` to a basis `{a₀, b₁, b₂}` of `ℝ³`
    have hs3 : LinearIndepOn ℝ id ({a₀} : Set (Fin 3 → ℝ)) := (linearIndepOn_singleton_iff ℝ).mpr ha₀_ne
    let b30 := Module.Basis.extend hs3
    let e3 := b30.indexEquiv (Pi.basisFun ℝ (Fin 3))
    let j3 : hs3.extend (Set.subset_univ _) := ⟨a₀, hs3.subset_extend (Set.subset_univ _) (Set.mem_singleton a₀)⟩
    let b3 : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ) := (b30.reindex e3).reindex (Equiv.swap (e3 j3) 0)
    have hb30 : b3 0 = a₀ := by
      simp only [b3, Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right, Equiv.symm_apply_apply]
      exact Module.Basis.extend_apply_self hs3 j3
    let b₁ := b3 1; let b₂ := b3 2
    have hpf_zero_iff (μ ν η : ℝ) :
        pfaffian4 (skewNetCombination K' (μ • a₀ + ν • b₁ + η • b₂)) = 0 ↔ ν = 0 ∧ η = 0 := by
      constructor
      · intro hpf0
        let v := μ • a₀ + ν • b₁ + η • b₂
        by_cases hv : v = 0
        · have hlin := Fintype.linearIndependent_iff.mp b3.linearIndependent ![μ, ν, η]
            (by dsimp [v] at hv; simpa [Fin.sum_univ_three, hb30, b₁, b₂, add_assoc] using hv)
          exact ⟨hlin 1, hlin 2⟩
        · have hM := skew_singular_of_ker_eq_e01 _ (skewNetCombination_skew K' hK' v)
            hpf0 (hK'_ker v hv)
          set c₀ := skewNetCombination K' v 2 3
          have hsub : skewNetCombination K' (v - c₀ • a₀) = 0 := by
            change skewNetLinear K' (v - c₀ • a₀) = 0
            rw [map_sub, map_smul]; change skewNetCombination K' v - c₀ • skewNetCombination K' a₀ = 0
            rw [ha₀_eq, hM, sub_self]
          have hv_eq : v - c₀ • a₀ = 0 := by
            by_contra hne; exact hK'_li _ hne hsub
          have hlin := Fintype.linearIndependent_iff.mp b3.linearIndependent ![μ - c₀, ν, η]
            (by
              have : (μ - c₀) • a₀ + ν • b₁ + η • b₂ = v - c₀ • a₀ := by dsimp [v]; module
              simpa [Fin.sum_univ_three, hb30, b₁, b₂, add_assoc, this] using hv_eq)
          exact ⟨hlin 1, hlin 2⟩
      · rintro ⟨rfl, rfl⟩
        simp only [zero_smul, add_zero]
        change pfaffian4 (skewNetLinear K' (μ • a₀)) = 0
        rw [map_smul]; change pfaffian4 (μ • skewNetCombination K' a₀) = 0
        rw [ha₀_eq]; simp [pfaffian4, skewA]
    have h01_zero (x : Fin 3 → ℝ) (h01 : (skewNetCombination K' x) 0 1 ≠ 0)
        (hne : ∀ t : ℝ, pfaffian4 (skewNetCombination K' (t • a₀ + x)) ≠ 0) : False := by
      let t := -pfaffian4 (skewNetCombination K' x) / (skewNetCombination K' x 0 1)
      apply hne t
      have hlin : skewNetCombination K' (t • a₀ + x) = skewNetCombination K' x + t • skewA := by
        change skewNetLinear K' (t • a₀ + x) = _
        rw [map_add, map_smul]; change t • skewNetCombination K' a₀ + skewNetCombination K' x = _
        rw [ha₀_eq, add_comm]
      rw [hlin, pfaffian_add_skewA]; dsimp [t]; field_simp [h01]; ring
    have hb₁_01 : skewNetCombination K' b₁ 0 1 = 0 := by
      by_contra hne
      exact h01_zero b₁ hne fun t => by
        have h := (hpf_zero_iff t 1 0).not.mpr (by simp)
        simpa using h
    have hb₂_01 : skewNetCombination K' b₂ 0 1 = 0 := by
      by_contra hne
      exact h01_zero b₂ hne fun t => by
        have h := (hpf_zero_iff t 0 1).not.mpr (by simp)
        simpa using h
    have hpf_indep_mu (μ ν η : ℝ) :
        pfaffian4 (skewNetCombination K' (μ • a₀ + ν • b₁ + η • b₂)) =
        pfaffian4 (skewNetCombination K' (ν • b₁ + η • b₂)) := by
      have hlin : skewNetCombination K' (μ • a₀ + ν • b₁ + η • b₂) =
          skewNetCombination K' (ν • b₁ + η • b₂) + μ • skewA := by
        change skewNetLinear K' (μ • a₀ + ν • b₁ + η • b₂) = _
        have : μ • a₀ + ν • b₁ + η • b₂ = (ν • b₁ + η • b₂) + μ • a₀ := by abel
        rw [this, map_add, map_smul]; change _ + μ • skewNetCombination K' a₀ = _
        rw [ha₀_eq]; rfl
      rw [hlin, pfaffian_add_skewA]
      have h01 : skewNetCombination K' (ν • b₁ + η • b₂) 0 1 = 0 := by
        have hlin2 : skewNetCombination K' (ν • b₁ + η • b₂) =
            ν • skewNetCombination K' b₁ + η • skewNetCombination K' b₂ := by
          change skewNetLinear K' (ν • b₁ + η • b₂) = _; rw [map_add, map_smul, map_smul]; rfl
        rw [hlin2]; simp [hb₁_01, hb₂_01]
      rw [h01, mul_zero, add_zero]
    have hbin_form : ∃ A B C : ℝ, ∀ ν η : ℝ,
        pfaffian4 (skewNetCombination K' (ν • b₁ + η • b₂)) = A * ν ^ 2 + B * ν * η + C * η ^ 2 := by
      let M₁ := skewNetCombination K' b₁; let M₂ := skewNetCombination K' b₂
      refine ⟨pfaffian4 M₁,
        M₁ 0 1 * M₂ 2 3 + M₂ 0 1 * M₁ 2 3 - (M₁ 0 2 * M₂ 1 3 + M₂ 0 2 * M₁ 1 3) +
          (M₁ 0 3 * M₂ 1 2 + M₂ 0 3 * M₁ 1 2),
        pfaffian4 M₂, fun ν η => ?_⟩
      have heq : skewNetCombination K' (ν • b₁ + η • b₂) = ν • M₁ + η • M₂ := by
        change skewNetLinear K' (ν • b₁ + η • b₂) = _; rw [map_add, map_smul, map_smul]; rfl
      rw [heq]; simp [pfaffian4]; ring
    have hbin_ne : ∀ ν η : ℝ, (ν, η) ≠ (0, 0) →
        pfaffian4 (skewNetCombination K' (ν • b₁ + η • b₂)) ≠ 0 := fun ν η hne => by
      have h := (hpf_zero_iff 0 ν η).not.mpr (fun ⟨h1, h2⟩ => hne (Prod.ext h1 h2))
      simpa using h
    have hex_P : ∃ P : Matrix (Fin 4) (Fin 4) ℝ, IsUnit P.det ∧
        ∀ μ ν η : ℝ, ∃ α : Fin 3 → ℝ, Pᵀ * skewNetCombination K α * P = canonicalRankTwoSkew μ ν η := by
      rcases binary_quad_nonzero_definite _ hbin_form hbin_ne with hneg | hpos
      · have hnp : ∀ x : Fin 3 → ℝ, pfaffian4 (skewNetCombination K' x) ≤ 0 := fun x => by
          have hx : x = b3.repr x 0 • a₀ + b3.repr x 1 • b₁ + b3.repr x 2 • b₂ := by
            conv_lhs => rw [← b3.sum_repr x]
            rw [Fin.sum_univ_three, hb30, add_assoc]
          rw [hx, hpf_indep_mu]
          by_cases h0 : (b3.repr x 1, b3.repr x 2) = (0, 0)
          · obtain ⟨h1, h2⟩ := Prod.mk.inj h0
            rw [h1, h2]; simp [skewNetCombination, pfaffian4]
          · exact (hneg _ _ h0).le
        obtain ⟨P₁, hP₁, hsurj⟩ := rankTwo_psd_skew_threeSpace_congruent_canonical K' hK' hnp a₀ b₁ b₂
          (hK'_li a₀ ha₀_ne) (by rw [ha₀_eq]; simp [pfaffian4, skewA]) hneg
        refine ⟨O₀ * P₁, by rw [Matrix.det_mul]; exact (isUnit_iff_ne_zero.mpr hO₀det).mul hP₁, fun μ ν η => ?_⟩
        obtain ⟨α, hα⟩ := hsurj μ ν η
        refine ⟨α, ?_⟩
        calc (O₀ * P₁)ᵀ * skewNetCombination K α * (O₀ * P₁)
            = P₁ᵀ * (O₀ᵀ * skewNetCombination K α * O₀) * P₁ := by
                rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
          _ = P₁ᵀ * skewNetCombination K' α * P₁ := by rw [← skewNetCombination_congruence]
          _ = canonicalRankTwoSkew μ ν η := hα
      · let K'' : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := fun i => quaternionReversalᵀ * K' i * quaternionReversal
        have hK'' : ∀ i, (K'' i)ᵀ = -K'' i := fun i => by simp [K'', Matrix.transpose_mul, hK', Matrix.mul_assoc]
        have hpf'' (x : Fin 3 → ℝ) : pfaffian4 (skewNetCombination K'' x) = -pfaffian4 (skewNetCombination K' x) := by
          rw [skewNetCombination_congruence, quaternionReversal_pfaffian _ (skewNetCombination_skew K' hK' x)]
        have hnp : ∀ x : Fin 3 → ℝ, pfaffian4 (skewNetCombination K'' x) ≤ 0 := fun x => by
          rw [hpf'']
          have hx : x = b3.repr x 0 • a₀ + b3.repr x 1 • b₁ + b3.repr x 2 • b₂ := by
            conv_lhs => rw [← b3.sum_repr x]
            rw [Fin.sum_univ_three, hb30, add_assoc]
          rw [hx, hpf_indep_mu]
          by_cases h0 : (b3.repr x 1, b3.repr x 2) = (0, 0)
          · obtain ⟨h1, h2⟩ := Prod.mk.inj h0
            rw [h1, h2]; simp [skewNetCombination, pfaffian4]
          · linarith [hpos _ _ h0]
        have hneg'' (ν η : ℝ) (hne : (ν, η) ≠ (0, 0)) :
            pfaffian4 (skewNetCombination K'' (ν • b₁ + η • b₂)) < 0 := by
          rw [hpf'']; linarith [hpos ν η hne]
        have ha₀''_ne : skewNetCombination K'' a₀ ≠ 0 := by
          intro hz; apply hK'_li a₀ ha₀_ne
          rw [skewNetCombination_congruence] at hz
          have h1 := congrArg (fun X => quaternionReversal * X * quaternionReversal) hz
          have hrevT : quaternionReversalᵀ = quaternionReversal := by
            ext i j; fin_cases i <;> fin_cases j <;> simp [quaternionReversal]
          rw [hrevT] at h1
          simpa [Matrix.mul_assoc, ← Matrix.mul_assoc quaternionReversal quaternionReversal,
            quaternionReversal_square] using h1
        obtain ⟨P₁, hP₁, hsurj⟩ := rankTwo_psd_skew_threeSpace_congruent_canonical K'' hK'' hnp a₀ b₁ b₂
          ha₀''_ne (by rw [hpf'', ha₀_eq]; simp [pfaffian4, skewA]) hneg''
        have hrev_u : IsUnit quaternionReversal.det := by rw [quaternionReversal_det]; norm_num
        refine ⟨O₀ * quaternionReversal * P₁,
          by rw [Matrix.det_mul, Matrix.det_mul]; exact ((isUnit_iff_ne_zero.mpr hO₀det).mul hrev_u).mul hP₁,
          fun μ ν η => ?_⟩
        obtain ⟨α, hα⟩ := hsurj μ ν η
        refine ⟨α, ?_⟩
        calc (O₀ * quaternionReversal * P₁)ᵀ * skewNetCombination K α * (O₀ * quaternionReversal * P₁)
            = P₁ᵀ * (quaternionReversalᵀ * (O₀ᵀ * skewNetCombination K α * O₀) * quaternionReversal) * P₁ := by
                rw [Matrix.transpose_mul, Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
          _ = P₁ᵀ * skewNetCombination K'' α * P₁ := by
                rw [← skewNetCombination_congruence, ← skewNetCombination_congruence]
          _ = canonicalRankTwoSkew μ ν η := hα
    obtain ⟨P, hP, hsurj⟩ := hex_P
    obtain ⟨α₀, hα₀⟩ := hsurj 1 0 0
    obtain ⟨α₁, hα₁⟩ := hsurj 0 1 0
    obtain ⟨α₂, hα₂⟩ := hsurj 0 0 1
    simp only [canonicalRankTwoSkew, one_smul, zero_smul, add_zero, zero_add] at hα₀ hα₁ hα₂
    have hPne : P.det ≠ 0 := isUnit_iff_ne_zero.mp hP
    let Q' := Pᵀ * Q * P; let E' := Pᵀ * E * P
    have hQ' : Q'.IsSymm := by
      change (Pᵀ * Q * P)ᵀ = Pᵀ * Q * P; simp [Matrix.transpose_mul, hQ.eq, Matrix.mul_assoc]
    have hE' : E'ᵀ = -E' := by simp [E', Matrix.transpose_mul, hE, Matrix.mul_assoc]
    have hs' : MasterSignature Q' := masterSignature_congruence Q P hPne hs
    refine tensor_column_congruence_transport U Q E K hU P hP skewA skewB skewD α₀ α₁ α₂
      hα₀ hα₁ hα₂ (fun a b c h => (canonicalRankTwoSkew_eq_zero_iff a b c).mp h)
      (rankTwoNetTensor Q' E') (fun y => by rw [rankTwoNetTensor_leafMatrix]; rfl) ?_
    exact rankTwoNet_masterSignature_hasRankLe_eight hSemidef Q' E' hQ' hE' hs'
  · -- Case A: `H.rank = 4`
    have hHu : IsUnit H.det := isUnit_det_of_rank_four H hHr4
    have hHdet : H.det ≠ 0 := isUnit_iff_ne_zero.mp hHu
    have hdef : ∀ a : Fin 3 → ℝ, a ≠ 0 → pfaffian4 (skewNetCombination K a) ≠ 0 := by
      intro a ha hpf0
      have hdet0 : (skewNetCombination K a).det = 0 := by
        rw [det_skew_eq_pfaffian_sq _ (skewNetCombination_skew K hK a), hpf0]; norm_num
      obtain ⟨x, hx0, hAx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet0
      have hHx : H *ᵥ x = 0 := hK_ker a ha x hAx
      exact hHdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hx0, hHx⟩)
    obtain ⟨P, hP, hsurj⟩ := definite_skew_threeSpace_congruent_quatR K hK hdef
    obtain ⟨α₀, hα₀⟩ := hsurj ![1, 0, 0]
    obtain ⟨α₁, hα₁⟩ := hsurj ![0, 1, 0]
    obtain ⟨α₂, hα₂⟩ := hsurj ![0, 0, 1]
    have hq0 : quatR ![1, 0, 0] = quaternionRi := by simp [quatR, rightQuat]
    have hq1 : quatR ![0, 1, 0] = quaternionRj := by simp [quatR, rightQuat]
    have hq2 : quatR ![0, 0, 1] = quaternionRk := by simp [quatR, rightQuat]
    rw [hq0] at hα₀; rw [hq1] at hα₁; rw [hq2] at hα₂
    have hPne : P.det ≠ 0 := isUnit_iff_ne_zero.mp hP
    let Q' := Pᵀ * Q * P; let E' := Pᵀ * E * P
    have hQ' : Q'.IsSymm := by
      change (Pᵀ * Q * P)ᵀ = Pᵀ * Q * P; simp [Matrix.transpose_mul, hQ.eq, Matrix.mul_assoc]
    have hE' : E'ᵀ = -E' := by simp [E', Matrix.transpose_mul, hE, Matrix.mul_assoc]
    have hs' : MasterSignature Q' := masterSignature_congruence Q P hPne hs
    have hRli (a b c : ℝ) (h : a • quaternionRi + b • quaternionRj + c • quaternionRk = 0) :
        a = 0 ∧ b = 0 ∧ c = 0 := by
      have hd := congrArg Matrix.det h
      have : a • quaternionRi + b • quaternionRj + c • quaternionRk = rightQuat a b c := rfl
      rw [this, rightQuat_det, Matrix.det_zero] at hd
      have hsq : a ^ 2 + b ^ 2 + c ^ 2 = 0 := eq_zero_of_pow_eq_zero hd
      exact ⟨by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c],
             by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c],
             by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c]⟩
    have hV_leaf (y : Fin 4 → ℝ) :
        leafMatrix (quatModelGeneral (Q' + E')) y =
          (Matrix.of ![(Q' + E') *ᵥ y, quaternionRi *ᵥ y, quaternionRj *ᵥ y, quaternionRk *ᵥ y])ᵀ := by
      ext i j; fin_cases j <;>
        simp [quatModelGeneral, quaternionModel, mode2, modeB, leafMatrix,
          Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
    refine tensor_column_congruence_transport U Q E K hU P hP
      quaternionRi quaternionRj quaternionRk α₀ α₁ α₂ hα₀ hα₁ hα₂ hRli
      (quatModelGeneral (Q' + E')) hV_leaf ?_
    exact quatModel_masterSignature_hasRankLe_eight hSemidef Q' E' hQ' hE' hs'

/-- Compatibility wrapper for the geometric transport interface. -/
public theorem masterLeafRTransport_fullCokernel_of_semidef
    (hSemidef : ∀ U : Tensor3 ℝ 4 4 4, IsSemidefiniteDet U → HasRankLe U 8)
    (T : Tensor3 ℝ 4 4 4) (Q H Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hH : H.IsSymm)
    (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHr : H.rank = 2 ∨ H.rank = 4)
    (hs : MasterSignature Q) (hτ : τ ≠ 0) (hΛ : Λ.rank = 4)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    MasterSkewReduction T :=
  masterSkewReduction_of_hasRankLe T
    (fullCokernel_hasRankLe_eight_of_semidef hSemidef T Q H Λ τ
      hdet hQ hH hp hHr hs hτ hΛ hcok)

end Maxrank444.Real
