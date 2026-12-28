module

public import Maxrank444.Real.OvaloidPointedCone
import Mathlib.Analysis.Convex.Cone.Dual
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-!
# Closed pointed convex cones and strict negative hyperplanes

Independent endpoints are separated from the opposite cone by a negative
value on the opposite arc. Dependent endpoints in the cone are positive
multiples of the base, and their whole arc is strictly positive.
Generic transversality then proves convexity of the closure; the exclusion
of nonnegative positive planes proves pointedness. Separation and compactness
supply strict supports, which can avoid any finite family of nonzero rays.
No polynomial restriction on affine lines is needed for these conclusions.
-/

@[expose] public section

namespace Maxrank444.Real.OvaloidPointedCone

open Set Filter Topology

/-- Strict positivity on a compact arc persists under endpoint perturbation. -/
theorem eventually_positive_arc {f : Space → ℝ} (hcont : Continuous f)
    {a b : Space} (hb : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc a b t)) :
    ∀ᶠ c in 𝓝 b, ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc a c t) := by
  apply isCompact_Icc.eventually_forall_of_forall_eventually
  intro t ht
  have hc : Continuous (fun p : Space × ℝ ↦ f (arc a p.1 p.2)) := by
    apply hcont.comp
    unfold arc
    fun_prop
  exact (isOpen_lt continuous_const hc).mem_nhds (hb t ht)

/-- The zero-avoiding cone is open in the ambient vector space. -/
theorem isOpen_positiveCone {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) {a : Space} (ha : 0 < f a) :
    IsOpen (ConeCandidate f a) := by
  apply isOpen_iff_mem_nhds.mpr
  intro b hb
  have hpos : ∀ᶠ c in 𝓝 b, 0 < f c :=
    (isOpen_lt continuous_const hcont).mem_nhds hb.1
  by_cases hab : LinearIndependent ℝ ![a, b]
  · have hn : ∃ t ∈ Icc (0 : ℝ) 1, f (arc a (-b) t) < 0 := by
      by_contra hn
      push Not at hn
      have hz := hplane a b hab (nonneg_plane_of_two_arcs hf
        (fun t ht ↦ (hb.2 t ht).2) hn) 1 0
      simp only [one_smul, zero_smul, add_zero] at hz
      linarith
    obtain ⟨t, ht, hneg⟩ := hn
    have hc : Continuous (fun c : Space ↦ f (arc a (-c) t)) := by
      apply hcont.comp
      unfold arc
      fun_prop
    have hn := (isOpen_lt hc continuous_const).mem_nhds hneg
    filter_upwards [hpos, hn] with c hc hn
    have hu : c ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
      rw [← positive_eq_union hcont hf hno ha]
      exact hc
    rcases hu with hu | hu
    · exact hu
    · exact False.elim (not_lt_of_ge (hu.2 t ht).2 hn)
  · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab
    push Not at hab
    obtain ⟨d, hd⟩ := hab
    have hdpos := scalar_pos_of_mem (hd ▸ hb)
    have harc : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc a b t) := by
      intro t ht
      have hp : 0 < 1 - t + t * d := by
        by_cases he : t = 1
        · simpa [he] using hdpos
        · have := lt_of_le_of_ne ht.2 he
          nlinarith [mul_nonneg ht.1 hdpos.le]
      rw [← hd]
      have he : arc a (d • a) t = (1 - t + t * d) • a := by
        simp [arc, smul_smul, add_smul]
      rw [he, hf]
      exact mul_pos (pow_pos hp 4) ha
    filter_upwards [hpos, eventually_positive_arc hcont harc] with c hc harc
    exact ⟨hc, fun t ht ↦ ⟨positive_ne_zero hf (harc t ht), (harc t ht).le⟩⟩

/-- A positive arc cannot cross the antipodal partition. -/
theorem positive_arc_mem {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) {a : Space} (ha : 0 < f a)
    {b c : Space} (hb : b ∈ ConeCandidate f a)
    (hp : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc b c t)) :
    ∀ t ∈ Icc (0 : ℝ) 1, arc b c t ∈ ConeCandidate f a := by
  have ho := isOpen_positiveCone hcont hf hno hplane ha
  have hn : IsOpen (Antipodal (ConeCandidate f a)) := ho.preimage continuous_neg
  have hi : IsPreconnected (arc b c '' Icc (0 : ℝ) 1) :=
    isPreconnected_Icc.image _ (by unfold arc; fun_prop)
  have hs : arc b c '' Icc (0 : ℝ) 1 ⊆
      ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union hcont hf hno ha]
    rintro _ ⟨t, ht, rfl⟩
    exact hp t ht
  have hm : (arc b c '' Icc (0 : ℝ) 1 ∩ ConeCandidate f a).Nonempty := by
    refine ⟨b, ?_, hb⟩
    exact ⟨0, by norm_num, by simp [arc]⟩
  exact fun t ht ↦ hi.subset_left_of_subset_union ho hn
    (disjoint_antipodal hf hplane ha) hs hm ⟨t, ht, rfl⟩

/-- Segments between cone points have nonnegative values. -/
theorem nonneg_arc_of_mem {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) {b c : Space}
    (hb : b ∈ ConeCandidate f a) (hc : c ∈ ConeCandidate f a) :
    ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc b c t) := by
  intro t ht
  by_contra hn
  have hneg : f (arc b c t) < 0 := lt_of_not_ge hn
  have hC := isOpen_positiveCone hcont hf hno hplane ha
  have hF : Continuous (fun p : Space × Space ↦ f (arc p.1 p.2 t)) := by
    apply hcont.comp
    unfold arc
    fun_prop
  have hO := (hC.prod hC).inter (isOpen_lt hF (continuous_const (y := (0 : ℝ))))
  obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ :=
    isOpen_prod_iff.mp hO b c ⟨⟨hb, hc⟩, hneg⟩
  obtain ⟨d, hd, e, he, hde, hg⟩ := hgeneric U V hU ⟨b, hbU⟩ hV ⟨c, hcV⟩
  have hpair := hUV (show (d, e) ∈ U ×ˢ V from ⟨hd, he⟩)
  have hdC := hpair.1.1
  have heC := hpair.1.2
  have hp : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc d (-e) u) := by
    rcases arc_nonneg_of_no_4R hcont hf hno hdC.1 heC.1 hde with h | h
    · exact False.elim (not_lt_of_ge (h t ht) hpair.2)
    · exact h
  have hstrict := hg hp hdC.1 (by rw [value_neg hf]; exact heC.1)
  have hmem := positive_arc_mem hcont hf hno hplane ha hdC hstrict 1 (by norm_num)
  have hne : -e ∈ ConeCandidate f a := by simpa [arc] using hmem
  exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) heC hne

/-- Every segment between cone points lies in its closure. -/
theorem arc_mem_closedCone {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) {b c : Space}
    (hb : b ∈ ConeCandidate f a) (hc : c ∈ ConeCandidate f a)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : arc b c t ∈ ClosedCone f a := by
  apply mem_closure_iff.mpr
  intro O hO hxO
  have hC := isOpen_positiveCone hcont hf hno hplane ha
  have hF : Continuous (fun p : Space × Space ↦ arc p.1 p.2 t) := by
    unfold arc
    fun_prop
  have hopen := (hC.prod hC).inter (hO.preimage hF)
  obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ :=
    isOpen_prod_iff.mp hopen b c ⟨⟨hb, hc⟩, hxO⟩
  obtain ⟨d, hd, e, he, _, hg⟩ := hgeneric U (Antipodal V)
    hU ⟨b, hbU⟩ (hV.preimage continuous_neg) ⟨-c, by simpa [Antipodal] using hcV⟩
  have hpair := hUV (show (d, -e) ∈ U ×ˢ V from ⟨hd, he⟩)
  have hp := nonneg_arc_of_mem hcont hf hno hplane hgeneric ha hpair.1.1 hpair.1.2
  have hstrict := hg hp hpair.1.1.1 hpair.1.2.1
  exact ⟨arc d (-e) t, hpair.2,
    positive_arc_mem hcont hf hno hplane ha hpair.1.1 hstrict t ht⟩

/-- The closure of the positive cone is convex. -/
theorem convex_closure_positiveCone {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) : Convex ℝ (ClosedCone f a) := by
  intro x hx y hy s t hs ht hst
  have hF : Continuous (fun p : Space × Space ↦ arc p.1 p.2 t) := by
    unfold arc
    fun_prop
  have hm := map_mem_closure₂ hF hx hy (fun b hb c hc ↦
    arc_mem_closedCone hcont hf hno hplane hgeneric ha hb hc
      (show t ∈ Icc (0 : ℝ) 1 from ⟨ht, by linarith⟩))
  have he : 1 - t = s := by linarith
  simpa only [arc, he, ClosedCone, closure_closure] using hm

/-- Taking closure introduces no new strictly positive points. -/
theorem positive_mem_of_mem_closedCone {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) {a : Space} (ha : 0 < f a)
    {x : Space} (hx : x ∈ ClosedCone f a) (hp : 0 < f x) :
    x ∈ ConeCandidate f a := by
  have hd := (disjoint_antipodal hf hplane ha).closure_left
    ((isOpen_positiveCone hcont hf hno hplane ha).preimage continuous_neg)
  have hu : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union hcont hf hno ha]
    exact hp
  exact hu.resolve_right (fun hn ↦ Set.disjoint_left.mp hd hx hn)

/-- Addition is preserved by the closed cone. -/
theorem add_mem_closedCone {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) (hconv : Convex ℝ (ClosedCone f a))
    {x y : Space} (hx : x ∈ ClosedCone f a) (hy : y ∈ ClosedCone f a) :
    x + y ∈ ClosedCone f a := by
  have hm := hconv hx hy (a := (1 / 2 : ℝ)) (b := (1 / 2 : ℝ))
    (by norm_num) (by norm_num) (by norm_num)
  have hh := nonnegative_smul_mem_closedCone hf ha hm (c := 2) (by norm_num)
  simpa only [smul_add, smul_smul, show (2 : ℝ) * (1 / 2) = 1 by norm_num,
    one_smul] using hh

/-- The closed convex cone contains no nonzero antipodal pair. -/
theorem pointed_closure_positiveCone {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) :
    ∀ x ∈ ClosedCone f a, -x ∈ ClosedCone f a → x = 0 := by
  intro x hx hnx
  by_contra hzero
  have hconv := convex_closure_positiveCone hcont hf hno hplane hgeneric ha
  have hab : LinearIndependent ℝ ![a, x] := by
    by_contra hn
    rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hn
    push Not at hn
    obtain ⟨d, hd⟩ := hn
    have hd0 : d ≠ 0 := by rintro rfl; simp only [zero_smul] at hd; exact hzero hd.symm
    have hp : 0 < f x := by
      rw [← hd, hf]
      exact mul_pos ((show Even 4 from ⟨2, rfl⟩).pow_pos hd0) ha
    have hm := positive_mem_of_mem_closedCone hcont hf hno hplane ha hx hp
    have hnm := positive_mem_of_mem_closedCone hcont hf hno hplane ha hnx
      (by rw [value_neg hf]; exact hp)
    exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) hm hnm
  have hhalf : ∀ s t : ℝ, 0 ≤ s → 0 ≤ f (s • a + t • x) := by
    intro s t hs
    have haK := nonnegative_smul_mem_closedCone hf ha (subset_closure (base_mem hf ha)) hs
    have htK : t • x ∈ ClosedCone f a := by
      by_cases ht : 0 ≤ t
      · exact nonnegative_smul_mem_closedCone hf ha hx ht
      · simpa using nonnegative_smul_mem_closedCone hf ha hnx (neg_nonneg.mpr (le_of_not_ge ht))
    exact closedCone_nonneg hcont (add_mem_closedCone hf ha hconv haK htK)
  have hfull : ∀ s t : ℝ, 0 ≤ f (s • a + t • x) := by
    intro s t
    by_cases hs : 0 ≤ s
    · exact hhalf s t hs
    · simpa only [neg_smul, ← neg_add, value_neg hf] using
        hhalf (-s) (-t) (neg_nonneg.mpr (le_of_not_ge hs))
  have hz := hplane a x hab hfull 1 0
  simp only [one_smul, zero_smul, add_zero] at hz
  linarith

/-- A closed cone without nonzero antipodal pairs has a strict support. -/
theorem exists_supporting_hyperplane (K : Set Space) (hclosed : IsClosed K)
    (hzero : (0 : Space) ∈ K) (hadd : ∀ x ∈ K, ∀ y ∈ K, x + y ∈ K)
    (hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ K, c • x ∈ K)
    (hpoint : ∀ x ∈ K, -x ∈ K → x = 0) :
    ∃ φ : Space →ₗ[ℝ] ℝ, StrictlySupports K φ := by
  classical
  let C : ProperCone ℝ Space := {
    carrier := K
    zero_mem' := hzero
    add_mem' := fun hx hy ↦ hadd _ hx _ hy
    smul_mem' := fun c x hx ↦ hsmul c c.property x hx
    isClosed' := hclosed }
  let S : Set Space := K ∩ Metric.sphere 0 1
  have hcompact : IsCompact S := by
    simpa only [S, inter_comm] using (isCompact_sphere (0 : Space) 1).inter_right hclosed
  have hsep : ∀ x : S, ∃ φ : Space →L[ℝ] ℝ,
      (∀ y ∈ K, 0 ≤ φ y) ∧ 0 < φ x := by
    intro x
    have hx0 : (x : Space) ≠ 0 := by
      intro he
      have hh := x.property.2
      simp [he] at hh
    have hn : -(x : Space) ∉ K := fun hn ↦ hx0 (hpoint x x.property.1 hn)
    obtain ⟨φ, hφ, hnφ⟩ := C.hyperplane_separation_point hn
    exact ⟨φ, hφ, by simpa using neg_pos.mpr hnφ⟩
  choose ψ hψ using hsep
  obtain ⟨T, hT⟩ := hcompact.elim_finite_subcover (fun x : S ↦ {y | 0 < ψ x y})
    (fun x ↦ isOpen_lt continuous_const (ψ x).continuous)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (hψ ⟨x, hx⟩).2⟩)
  let φ : Space →L[ℝ] ℝ := ∑ x ∈ T, ψ x
  refine ⟨φ.toLinearMap, fun x hx hx0 ↦ ?_⟩
  let y : Space := ‖x‖⁻¹ • x
  have hy : y ∈ S := by
    refine ⟨hsmul _ (inv_nonneg.mpr (norm_nonneg _)) x hx, ?_⟩
    simp [y, norm_smul,
      norm_ne_zero_iff.mpr hx0]
  obtain ⟨z, hz⟩ := mem_iUnion.mp (hT hy)
  obtain ⟨hzT, hzy⟩ := mem_iUnion.mp hz
  have hp : 0 < φ y := by
    simp only [φ, sum_apply]
    exact Finset.sum_pos' (fun i _ ↦ (hψ i).1 y hy.1) ⟨z, hzT, hzy⟩
  have hxpos : 0 < φ x := by
    have he : x = ‖x‖ • y := by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0]
    rw [he, map_smul, smul_eq_mul]
    exact mul_pos (norm_pos_iff.mpr hx0) hp
  exact hxpos

private theorem finite_ray_avoidance (S : Finset Space)
    (U : Set (Space →L[ℝ] ℝ)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ φ ∈ U, ∀ p ∈ S, p ≠ 0 → φ p ≠ 0 := by
  classical
  induction S using Finset.induction_on generalizing U with
  | empty =>
    obtain ⟨φ, hφ⟩ := hne
    exact ⟨φ, hφ, by simp⟩
  | @insert p S _ ih =>
    by_cases hp : p = 0
    · subst p
      simpa using ih U hU hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hp
    let L := ContinuousLinearMap.apply ℝ ℝ p
    have hker : interior (L.ker : Set (Space →L[ℝ] ℝ)) = ∅ := by
      by_contra hn
      have htop := L.ker.eq_top_of_nonempty_interior' (Set.nonempty_iff_ne_empty.mpr hn)
      have hm : (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ) ∈ L.ker := by
        rw [htop]
        trivial
      exact hi hm
    have hd : Dense {φ : Space →L[ℝ] ℝ | φ p ≠ 0} :=
      interior_eq_empty_iff_dense_compl.mp hker
    have ho : IsOpen {φ : Space →L[ℝ] ℝ | φ p ≠ 0} :=
      isOpen_ne_fun L.continuous continuous_const
    obtain ⟨φ, hφ, havoid⟩ := ih (U ∩ {φ | φ p ≠ 0}) (hU.inter ho)
      (by simpa only [inter_comm] using hd.inter_open_nonempty U hU hne)
    refine ⟨φ, hφ.1, ?_⟩
    intro q hq hq0
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact hφ.2
    · exact havoid q hq hq0

/-- Finite exterior zero rays have a hyperplane with strictly negative restriction. -/
theorem exists_strict_hyperplane_of_finite_exterior_zeros {f : Space → ℝ}
    (hcont : Continuous f) (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) {S : Finset Space}
    (hS : CoversExteriorZeroRays f a S) :
    ∃ φ : Space →ₗ[ℝ] ℝ, φ ≠ 0 ∧ ∀ x, φ x = 0 → x ≠ 0 → f x < 0 := by
  have hconv := convex_closure_positiveCone hcont hf hno hplane hgeneric ha
  have hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ ClosedCone f a, c • x ∈ ClosedCone f a :=
    fun c hc _ hx ↦ nonnegative_smul_mem_closedCone hf ha hx (c := c) hc
  obtain ⟨ψ, hψ⟩ := exists_supporting_hyperplane (ClosedCone f a)
    (closedCone_isClosed f a) (zero_mem_closedCone hf ha)
    (fun _ hx _ hy ↦ add_mem_closedCone hf ha hconv hx hy) hsmul
    (pointed_closure_positiveCone hcont hf hno hplane hgeneric ha)
  let B : Set Space := ClosedCone f a ∩ Metric.sphere 0 1
  have hcompact : IsCompact B := by
    simpa only [B, inter_comm] using
      (isCompact_sphere (0 : Space) 1).inter_right (closedCone_isClosed f a)
  let U : Set (Space →L[ℝ] ℝ) := {φ | ∀ x ∈ B, 0 < φ x}
  have hU : IsOpen U := by
    apply isOpen_iff_mem_nhds.mpr
    intro φ hφ
    apply hcompact.eventually_forall_of_forall_eventually
    intro x hx
    have heval : Continuous (fun p : (Space →L[ℝ] ℝ) × Space ↦ p.1 p.2) :=
      isBoundedBilinearMap_apply.continuous
    exact (isOpen_lt continuous_const heval).mem_nhds (hφ x hx)
  have hne : U.Nonempty := by
    refine ⟨ψ.toContinuousLinearMap, fun x hx ↦ hψ x hx.1 ?_⟩
    intro he
    have hh := hx.2
    simp [he] at hh
  obtain ⟨φ, hφ, havoid⟩ := finite_ray_avoidance S U hU hne
  have hsupport : StrictlySupports (ClosedCone f a) φ.toLinearMap := by
    intro x hx hx0
    let y := ‖x‖⁻¹ • x
    have hy : y ∈ B := by
      refine ⟨hsmul _ (inv_nonneg.mpr (norm_nonneg _)) x hx, ?_⟩
      simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]
    have hp := hφ y hy
    have he : x = ‖x‖ • y := by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0]
    change 0 < φ x
    rw [he, map_smul, smul_eq_mul]
    exact mul_pos (norm_pos_iff.mpr hx0) hp
  exact ⟨φ.toLinearMap, strictSupport_ne_zero hf ha hsupport,
    fun _ hx hx0 ↦ strict_kernel_of_ray_avoidance hcont hf hno ha hsupport hS havoid hx hx0⟩

end Maxrank444.Real.OvaloidPointedCone
