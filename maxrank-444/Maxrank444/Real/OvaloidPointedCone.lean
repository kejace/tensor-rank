module

public import Mathlib.Analysis.Convex.Topology
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Topology.Order.LocalExtr
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# Zero-avoiding quartic cones

The segment in `ConeCandidate` is required to avoid the origin, including
when its endpoints are collinear. Four roots are recorded in a single
affine chart of a projective line.

This module proves the arc dichotomy, the antipodal decomposition and
its disjointness, scaling and vertex avoidance, and consequences of an
already supplied strict supporting functional. Openness, convexity,
pointedness of the closure, and existence of supporting functionals
are not established here.
-/

@[expose] public section

namespace Maxrank444.Real.OvaloidPointedCone

open Set

abbrev Space := Fin 4 → ℝ

/-- Homogeneity of degree four. -/
def QuarticScaling (f : Space → ℝ) : Prop :=
  ∀ (c : ℝ) (x : Space), f (c • x) = c ^ 4 * f x

/-- The polynomial restriction on every affine line. -/
def QuarticOnLines (f : Space → ℝ) : Prop :=
  ∀ a b : Space, ∃ p : Polynomial ℝ,
    p.natDegree ≤ 4 ∧ ∀ t : ℝ, p.eval t = f (a + t • b)

/-- Four distinct real projective roots in an affine chart. -/
def Has4RLine (f : Space → ℝ) : Prop :=
  ∃ a b : Space, LinearIndependent ℝ ![a, b] ∧
    ∃ t₁ t₂ t₃ t₄ : ℝ, t₁ < t₂ ∧ t₂ < t₃ ∧ t₃ < t₄ ∧
      f (a + t₁ • b) = 0 ∧ f (a + t₂ • b) = 0 ∧
      f (a + t₃ • b) = 0 ∧ f (a + t₄ • b) = 0

/-- A nonnegative plane cannot contain a strictly positive point. -/
def NoNonnegativePositiveLine (f : Space → ℝ) : Prop :=
  ∀ a b : Space, LinearIndependent ℝ ![a, b] →
    (∀ s t : ℝ, 0 ≤ f (s • a + t • b)) →
    ∀ s t : ℝ, f (s • a + t • b) = 0

/-- Affine parametrization of a closed segment. -/
def arc (a b : Space) (t : ℝ) : Space := (1 - t) • a + t • b

/-- Generic lines have no interior contact with the zero set on this arc. -/
def HasGenericTransversalLine (f : Space → ℝ) : Prop :=
  ∀ U V : Set Space, IsOpen U → U.Nonempty → IsOpen V → V.Nonempty →
    ∃ b ∈ U, ∃ c ∈ V, LinearIndependent ℝ ![b, c] ∧
      ((∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc b (-c) t)) →
        0 < f b → 0 < f (-c) →
        ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc b (-c) t))

/-- The positive cone with the origin excluded along the whole segment. -/
def ConeCandidate (f : Space → ℝ) (a : Space) : Set Space :=
  {b | 0 < f b ∧ ∀ t ∈ Icc (0 : ℝ) 1,
    arc a b t ≠ 0 ∧ 0 ≤ f (arc a b t)}

def Antipodal (C : Set Space) : Set Space := {x | -x ∈ C}

def ClosedCone (f : Space → ℝ) (a : Space) : Set Space :=
  closure (ConeCandidate f a)

theorem value_zero {f : Space → ℝ} (hf : QuarticScaling f) : f 0 = 0 := by
  simpa using hf 0 0

theorem value_neg {f : Space → ℝ} (hf : QuarticScaling f) (x : Space) :
    f (-x) = f x := by
  have h := hf (-1) x
  norm_num at h
  exact h

theorem positive_ne_zero {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) : a ≠ 0 := by
  intro h
  subst a
  rw [value_zero hf] at ha
  exact (lt_irrefl 0) ha

theorem arc_self (a : Space) (t : ℝ) : arc a a t = a := by
  simp [arc, ← add_smul]

theorem base_mem {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) : a ∈ ConeCandidate f a := by
  refine ⟨ha, fun t _ ↦ ?_⟩
  rw [arc_self]
  exact ⟨positive_ne_zero hf ha, ha.le⟩

theorem antipode_not_mem {f : Space → ℝ} {a : Space} :
    -a ∉ ConeCandidate f a := by
  intro h
  have hmid := (h.2 (1 / 2) (by norm_num)).1
  apply hmid
  norm_num [arc, smul_neg, ← sub_eq_add_neg]

theorem positive_smul_base_mem {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) {c : ℝ} (hc : 0 < c) :
    c • a ∈ ConeCandidate f a := by
  refine ⟨by rw [hf]; positivity, ?_⟩
  intro t ht
  have hd : 0 < 1 - t + t * c := by
    by_cases he : t = 1
    · simpa [he] using hc
    · have hlt : t < 1 := lt_of_le_of_ne ht.2 he
      linarith [mul_nonneg ht.1 hc.le]
  have he : arc a (c • a) t = (1 - t + t * c) • a := by
    simp [arc, smul_smul, add_smul]
  rw [he]
  exact ⟨smul_ne_zero hd.ne' (positive_ne_zero hf ha), by rw [hf]; positivity⟩

theorem arc_ne_zero_of_independent {a b : Space}
    (hab : LinearIndependent ℝ ![a, b]) {t : ℝ} (_ht : t ∈ Icc (0 : ℝ) 1) :
    arc a b t ≠ 0 := by
  intro h
  have he := (LinearIndependent.pair_iff.mp hab) (1 - t) t h
  linarith [he.1, he.2]

theorem mem_iff_of_independent {f : Space → ℝ} {a b : Space}
    (hab : LinearIndependent ℝ ![a, b]) :
    b ∈ ConeCandidate f a ↔
      0 < f b ∧ ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b t) := by
  constructor
  · exact fun h ↦ ⟨h.1, fun t ht ↦ (h.2 t ht).2⟩
  · exact fun h ↦ ⟨h.1, fun t ht ↦ ⟨arc_ne_zero_of_independent hab ht, h.2 t ht⟩⟩

/-- A continuous positive-negative-positive arc has two interior roots. -/
theorem two_roots_of_negative {g : ℝ → ℝ} (hg : Continuous g)
    (h₀ : 0 < g 0) (h₁ : 0 < g 1)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hn : g t < 0) :
    ∃ r s : ℝ, 0 < r ∧ r < s ∧ s < 1 ∧ g r = 0 ∧ g s = 0 := by
  obtain ⟨r, hr, hgr⟩ := intermediate_value_Ioo' ht.1 hg.continuousOn ⟨hn, h₀⟩
  obtain ⟨s, hs, hgs⟩ := intermediate_value_Ioo ht.2 hg.continuousOn ⟨hn, h₁⟩
  exact ⟨r, s, hr.1, hr.2.trans hs.1, hs.2, hgr, hgs⟩

/-- Converting an interior segment root to an affine chart. -/
theorem chart_root {f : Space → ℝ} (hf : QuarticScaling f)
    {a b : Space} {t : ℝ} (ht : t < 1) (hz : f (arc a b t) = 0) :
    f (a + (t / (1 - t)) • b) = 0 := by
  have hne : 1 - t ≠ 0 := by linarith
  have he : arc a b t = (1 - t) • (a + (t / (1 - t)) • b) := by
    ext i
    simp only [arc, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
  rw [he, hf] at hz
  exact (mul_eq_zero.mp hz).resolve_left (pow_ne_zero 4 hne)

/-- The two projective arcs cannot both contain a negative point. -/
theorem arc_nonneg_of_no_4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a b : Space} (ha : 0 < f a) (hb : 0 < f b)
    (hab : LinearIndependent ℝ ![a, b]) :
    (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b t)) ∨
      (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a (-b) t)) := by
  by_contra hn
  push Not at hn
  obtain ⟨⟨t, ht, hnt⟩, u, hu, hnu⟩ := hn
  have hc : ∀ d : Space, Continuous (fun t : ℝ ↦ f (arc a d t)) := by
    intro d
    apply hcont.comp
    unfold arc
    fun_prop
  have ha₀ : ∀ d : Space, 0 < f (arc a d 0) := by
    simpa [arc] using fun _ : Space ↦ ha
  have hb₁ : 0 < f (arc a b 1) := by simpa [arc] using hb
  have hnb₁ : 0 < f (arc a (-b) 1) := by
    simpa [arc, value_neg hf] using hb
  obtain ⟨r, s, hr, hrs, hs, hfr, hfs⟩ :=
    two_roots_of_negative (hc b) (ha₀ b) hb₁ ht hnt
  obtain ⟨v, w, hv, hvw, hw, hfv, hfw⟩ :=
    two_roots_of_negative (hc (-b)) (ha₀ (-b)) hnb₁ hu hnu
  have hs₀ : 0 < s := hr.trans hrs
  have hw₀ : 0 < w := hv.trans hvw
  have hr₁ : r < 1 := hrs.trans hs
  have hv₁ : v < 1 := hvw.trans hw
  apply hno
  refine ⟨a, b, hab, -(w / (1 - w)), -(v / (1 - v)),
    r / (1 - r), s / (1 - s), ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have he : v / (1 - v) < w / (1 - w) := by
      apply (div_lt_div_iff₀ (by linarith) (by linarith)).2
      nlinarith
    linarith
  · have hneg : 0 < v / (1 - v) := div_pos hv (by linarith)
    have hpos : 0 < r / (1 - r) := div_pos hr (by linarith)
    linarith
  · apply (div_lt_div_iff₀ (by linarith) (by linarith)).2
    nlinarith
  · simpa only [neg_smul, smul_neg] using chart_root hf hw hfw
  · simpa only [neg_smul, smul_neg] using chart_root hf hv₁ hfv
  · exact chart_root hf hr₁ hfr
  · exact chart_root hf hs hfs

/-- A nonpositive multiple cannot be reached without crossing the origin. -/
theorem scalar_pos_of_mem {f : Space → ℝ} {a : Space} {d : ℝ}
    (h : d • a ∈ ConeCandidate f a) : 0 < d := by
  by_contra hn
  have hd : d ≤ 0 := le_of_not_gt hn
  have hden : 0 < 1 - d := by linarith
  have ht : 1 / (1 - d) ∈ Icc (0 : ℝ) 1 := by
    constructor
    · positivity
    · apply (div_le_iff₀ hden).2
      linarith
  apply (h.2 _ ht).1
  have he : 1 - 1 / (1 - d) + (1 / (1 - d)) * d = 0 := by
    field_simp; ring
  simp only [arc, smul_smul, ← add_smul, he, zero_smul]

/-- Nonnegative values on an arc extend to its positive hull. -/
theorem nonneg_positive_hull {f : Space → ℝ} (hf : QuarticScaling f)
    {a b : Space} (h : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b u))
    {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) :
    0 ≤ f (s • a + t • b) := by
  by_cases hd : s + t = 0
  · have hs₀ : s = 0 := by linarith
    have ht₀ : t = 0 := by linarith
    simp [hs₀, ht₀, value_zero hf]
  have hpos : 0 < s + t := lt_of_le_of_ne (add_nonneg hs ht) (Ne.symm hd)
  have hu : t / (s + t) ∈ Icc (0 : ℝ) 1 := by
    exact ⟨div_nonneg ht hpos.le, (div_le_one hpos).2 (by linarith)⟩
  have he : s • a + t • b = (s + t) • arc a b (t / (s + t)) := by
    ext i
    simp only [arc, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp; ring
  rw [he, hf]
  exact mul_nonneg (by positivity) (h _ hu)

/-- The two opposite arcs cover the projective line by scaling. -/
theorem nonneg_plane_of_two_arcs {f : Space → ℝ} (hf : QuarticScaling f)
    {a b : Space} (hp : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b u))
    (hn : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a (-b) u)) :
    ∀ s t : ℝ, 0 ≤ f (s • a + t • b) := by
  have hhalf : ∀ s t : ℝ, 0 ≤ s → 0 ≤ f (s • a + t • b) := by
    intro s t hs
    by_cases ht : 0 ≤ t
    · exact nonneg_positive_hull hf hp hs ht
    · have h := nonneg_positive_hull hf hn hs (neg_nonneg.mpr (le_of_not_ge ht))
      simpa using h
  intro s t
  by_cases hs : 0 ≤ s
  · exact hhalf s t hs
  · have h := hhalf (-s) (-t) (neg_nonneg.mpr (le_of_not_ge hs))
    simpa only [neg_smul, ← neg_add, value_neg hf] using h

/-- Zero avoidance deals with dependent endpoints; the plane hypothesis
deals with independent endpoints. -/
theorem disjoint_antipodal {f : Space → ℝ} (hf : QuarticScaling f)
    (hplane : NoNonnegativePositiveLine f) {a : Space} (ha : 0 < f a) :
    Disjoint (ConeCandidate f a) (Antipodal (ConeCandidate f a)) := by
  apply Set.disjoint_left.mpr
  intro b hb hnb
  change -b ∈ ConeCandidate f a at hnb
  by_cases hab : LinearIndependent ℝ ![a, b]
  · have hz := hplane a b hab (nonneg_plane_of_two_arcs hf
      (fun t ht ↦ (hb.2 t ht).2) (fun t ht ↦ (hnb.2 t ht).2)) 1 0
    simp only [one_smul, zero_smul, add_zero] at hz
    linarith
  · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab
    push Not at hab
    obtain ⟨d, hd⟩ := hab
    have hp := scalar_pos_of_mem (hd ▸ hb)
    have hn : (-d) • a ∈ ConeCandidate f a := by simpa [hd] using hnb
    have hq := scalar_pos_of_mem hn
    linarith

/-- Every positive point belongs to one of the two zero-avoiding cones. -/
theorem positive_eq_union {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) :
    {b | 0 < f b} = ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
  ext b
  constructor
  · intro hb
    by_cases hab : LinearIndependent ℝ ![a, b]
    · rcases arc_nonneg_of_no_4R hcont hf hno ha hb hab with hp | hn
      · exact Or.inl ((mem_iff_of_independent hab).2 ⟨hb, hp⟩)
      · apply Or.inr
        apply (mem_iff_of_independent (LinearIndependent.pair_neg_right_iff.mpr hab)).2
        exact ⟨by rw [value_neg hf]; exact hb, hn⟩
    · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab
      push Not at hab
      obtain ⟨d, hd⟩ := hab
      have hd₀ : d ≠ 0 := by
        intro hz
        subst d
        simp only [zero_smul] at hd
        exact positive_ne_zero hf hb hd.symm
      rcases lt_or_gt_of_ne hd₀ with hneg | hpos
      · apply Or.inr
        have he : -b = (-d) • a := by rw [← hd, neg_smul]
        change -b ∈ ConeCandidate f a
        rw [he]
        exact positive_smul_base_mem hf ha (neg_pos.mpr hneg)
      · exact Or.inl (hd ▸ positive_smul_base_mem hf ha hpos)
  · rintro (h | h)
    · exact h.1
    · change 0 < f b
      change -b ∈ ConeCandidate f a at h
      rw [← value_neg hf b]
      exact h.1

/-- Positive scaling preserves the exact segment condition. -/
theorem positive_smul_mem {f : Space → ℝ} (hf : QuarticScaling f)
    {a b : Space} (hb : b ∈ ConeCandidate f a) {c : ℝ} (hc : 0 < c) :
    c • b ∈ ConeCandidate f a := by
  refine ⟨by rw [hf]; exact mul_pos (pow_pos hc 4) hb.1, ?_⟩
  intro t ht
  let d := 1 - t + t * c
  have hd : 0 < d := by
    dsimp [d]
    by_cases he : t = 1
    · simpa [he] using hc
    · have hlt : t < 1 := lt_of_le_of_ne ht.2 he
      linarith [mul_nonneg ht.1 hc.le]
  have hu : t * c / d ∈ Icc (0 : ℝ) 1 := by
    refine ⟨div_nonneg (mul_nonneg ht.1 hc.le) hd.le, ?_⟩
    apply (div_le_one hd).2
    dsimp [d]
    linarith [ht.2]
  have he : arc a (c • b) t = d • arc a b (t * c / d) := by
    ext i
    simp only [arc, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    have hdne : 1 - t + t * c ≠ 0 := hd.ne'
    dsimp [d]
    field_simp [hdne]; ring
  rw [he]
  exact ⟨smul_ne_zero hd.ne' (hb.2 _ hu).1,
    by rw [hf]; exact mul_nonneg (pow_nonneg hd.le 4) (hb.2 _ hu).2⟩

theorem closedCone_isClosed (f : Space → ℝ) (a : Space) :
    IsClosed (ClosedCone f a) := isClosed_closure

/-- The closure lies in the nonnegative locus. -/
theorem closedCone_nonneg {f : Space → ℝ} (hcont : Continuous f)
    {a x : Space} (hx : x ∈ ClosedCone f a) : 0 ≤ f x := by
  exact closure_minimal (s := ConeCandidate f a) (t := {x | 0 ≤ f x})
    (fun _ h ↦ h.1.le) (isClosed_le continuous_const hcont) hx

/-- The vertex belongs to the closure, although it is excluded from the cone. -/
theorem zero_mem_closedCone {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) : (0 : Space) ∈ ClosedCone f a := by
  have h₀ : (0 : ℝ) ∈ closure (Ioi (0 : ℝ)) := by simp
  have h := mem_closure_image
    (show ContinuousAt (fun c : ℝ ↦ c • a) 0 from
      (continuous_id.smul continuous_const).continuousAt) h₀
  apply closure_mono (s := (fun c : ℝ ↦ c • a) '' Ioi (0 : ℝ)) ?_ (by simpa using h)
  rintro _ ⟨c, hc, rfl⟩
  exact positive_smul_base_mem hf ha hc

/-- The closure is stable under every nonnegative scalar. -/
theorem nonnegative_smul_mem_closedCone {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) {x : Space} (hx : x ∈ ClosedCone f a)
    {c : ℝ} (hc : 0 ≤ c) : c • x ∈ ClosedCone f a := by
  rcases hc.eq_or_lt with rfl | hc
  · simpa using zero_mem_closedCone hf ha
  · exact map_mem_closure (continuous_const_smul c) hx
      (fun _ hb ↦ positive_smul_mem hf hb hc)

/-- Strict positivity on the closed cone, except at its vertex. -/
def StrictlySupports (K : Set Space) (φ : Space →ₗ[ℝ] ℝ) : Prop :=
  ∀ x ∈ K, x ≠ 0 → 0 < φ x

/-- A strict supporting functional excludes positive points from its kernel. -/
theorem kernel_nonpos {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) {φ : Space →ₗ[ℝ] ℝ}
    (hφ : StrictlySupports (ClosedCone f a) φ) {x : Space} (hx : φ x = 0) :
    f x ≤ 0 := by
  by_contra hn
  have hp : 0 < f x := lt_of_not_ge hn
  have hxn := positive_ne_zero hf hp
  have hm : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union hcont hf hno ha]
    exact hp
  rcases hm with hm | hm
  · have h := hφ x (subset_closure hm) hxn
    linarith
  · have h := hφ (-x) (subset_closure hm) (neg_ne_zero.mpr hxn)
    rw [map_neg, hx, neg_zero] at h
    exact (lt_irrefl 0) h

/-- Outside both closed cones, the form is nonpositive. -/
theorem exterior_nonpos {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) {x : Space}
    (hx : x ∉ ClosedCone f a) (hnx : -x ∉ ClosedCone f a) : f x ≤ 0 := by
  by_contra hn
  have hp : 0 < f x := lt_of_not_ge hn
  have hm : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union hcont hf hno ha]
    exact hp
  exact hm.elim (fun h ↦ hx (subset_closure h)) (fun h ↦ hnx (subset_closure h))

/-- Every nonzero kernel zero of a strict support is an ambient local maximum. -/
theorem kernel_zero_isLocalMax {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) {φ : Space →ₗ[ℝ] ℝ}
    (hφ : StrictlySupports (ClosedCone f a) φ) {x : Space}
    (hx : φ x = 0) (hxn : x ≠ 0) (hz : f x = 0) : IsLocalMax f x := by
  have hxK : x ∉ ClosedCone f a := by
    intro h
    have hp := hφ x h hxn
    linarith
  have hnxK : -x ∉ ClosedCone f a := by
    intro h
    have hp := hφ (-x) h (neg_ne_zero.mpr hxn)
    rw [map_neg, hx, neg_zero] at hp
    exact (lt_irrefl 0) hp
  have hU := isClosed_closure.isOpen_compl.mem_nhds hxK
  have hV := (isClosed_closure.preimage continuous_neg).isOpen_compl.mem_nhds hnxK
  filter_upwards [hU, hV] with y hy hny
  rw [hz]
  exact exterior_nonpos hcont hf hno ha hy hny

/-- Segments between cone points avoid the vertex, including dependent pairs. -/
theorem arc_ne_zero_of_mem {f : Space → ℝ} (hf : QuarticScaling f)
    (hplane : NoNonnegativePositiveLine f) {a : Space} (ha : 0 < f a)
    {b c : Space} (hb : b ∈ ConeCandidate f a) (hc : c ∈ ConeCandidate f a)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : arc b c t ≠ 0 := by
  intro hz
  by_cases ht₀ : t = 0
  · simp only [ht₀, arc, sub_zero, one_smul, zero_smul, add_zero] at hz
    exact positive_ne_zero hf hb.1 hz
  by_cases ht₁ : t = 1
  · simp only [ht₁, arc, sub_self, zero_smul, one_smul, zero_add] at hz
    exact positive_ne_zero hf hc.1 hz
  have htpos : 0 < t := lt_of_le_of_ne ht.1 (Ne.symm ht₀)
  have hd : 0 < 1 - t := by have := lt_of_le_of_ne ht.2 ht₁; linarith
  have he : (t / (1 - t)) • c = -b := by
    ext i
    have hi := congr_fun hz i
    simp only [arc, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi
    simp only [Pi.smul_apply, smul_eq_mul, Pi.neg_apply]
    field_simp
    nlinarith
  have hnb : -b ∈ ConeCandidate f a := by
    rw [← he]
    exact positive_smul_mem hf hc (div_pos htpos hd)
  exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) hb hnb

/-- A strict support is nonzero since the cone contains its positive base. -/
theorem strictSupport_ne_zero {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) {φ : Space →ₗ[ℝ] ℝ}
    (hφ : StrictlySupports (ClosedCone f a) φ) : φ ≠ 0 := by
  intro hz
  have hp := hφ a (subset_closure (base_mem hf ha)) (positive_ne_zero hf ha)
  rw [hz] at hp
  exact (lt_irrefl 0) hp

/-- A finite family of representatives covers the exterior zero rays. -/
def CoversExteriorZeroRays (f : Space → ℝ) (a : Space) (S : Finset Space) : Prop :=
  ∀ x : Space, x ≠ 0 → x ∉ ClosedCone f a → -x ∉ ClosedCone f a →
    f x = 0 → ∃ p ∈ S, ∃ c : ℝ, x = c • p

/-- Avoiding the finitely many exterior zero rays makes the kernel negative. -/
theorem strict_kernel_of_ray_avoidance {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) {φ : Space →ₗ[ℝ] ℝ}
    (hφ : StrictlySupports (ClosedCone f a) φ)
    {S : Finset Space} (hS : CoversExteriorZeroRays f a S)
    (havoid : ∀ p ∈ S, p ≠ 0 → φ p ≠ 0)
    {x : Space} (hx : φ x = 0) (hxn : x ≠ 0) : f x < 0 := by
  have hle := kernel_nonpos hcont hf hno ha hφ hx
  apply lt_of_le_of_ne hle
  intro hz
  have hxK : x ∉ ClosedCone f a := by
    intro hm
    have hp := hφ x hm hxn
    linarith
  have hnxK : -x ∉ ClosedCone f a := by
    intro hm
    have hp := hφ (-x) hm (neg_ne_zero.mpr hxn)
    rw [map_neg, hx, neg_zero] at hp
    exact (lt_irrefl 0) hp
  obtain ⟨p, hp, c, hc⟩ := hS x hxn hxK hnxK hz
  have hp₀ : p ≠ 0 := by
    intro h
    rw [h, smul_zero] at hc
    exact hxn hc
  have hc₀ : c ≠ 0 := by
    intro h
    rw [h, zero_smul] at hc
    exact hxn hc
  rw [hc, map_smul, smul_eq_mul] at hx
  exact (mul_ne_zero hc₀ (havoid p hp hp₀)) hx

end Maxrank444.Real.OvaloidPointedCone
