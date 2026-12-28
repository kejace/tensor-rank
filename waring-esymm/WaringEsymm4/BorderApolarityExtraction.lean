module

public import WaringEsymm4.BorderApolarityIdeal
public import WaringEsymm4.BorderRemovalCubic
public import Mathlib.Algebra.Order.Group.PiLex

/-!
# Initial monomial degeneration and simultaneous compact frames

Initial indices are taken directly on a graded ideal, including its intersection
with Q. The pivot-count theorem preserves dimensions, variable multiplication
preserves lexicographic leading indices, and survivors compute the exact quotient
by the actual intersection. The monomial Q-corollary requires an existing graded
ideal with a codimension bound.

The compactness results stabilize every degree's dimension on one subsequence
and extract all spanning orthonormal frames simultaneously. This file does not
yet construct the graded border-apolar ideal from a border decomposition: passage
of ideal closedness and apolar contraction to the limiting spans remains open.
-/

@[expose] public section

namespace WaringEsymm4.BorderApolarity

variable {K ι : Type*} [Field K] [Fintype ι] [LinearOrder ι]

/-- The hyperplane of a subspace on which a specified coordinate vanishes. -/
def coordinateKernel (W : Submodule K (ι → K)) (a : ι) : Submodule K (ι → K) where
  carrier := {p | p ∈ W ∧ p a = 0}
  zero_mem' := ⟨W.zero_mem, rfl⟩
  add_mem' := by
    rintro p q ⟨hp, hpa⟩ ⟨hq, hqa⟩
    exact ⟨W.add_mem hp hq, by simp [hpa, hqa]⟩
  smul_mem' := by
    rintro c p ⟨hp, hpa⟩
    exact ⟨W.smul_mem c hp, by simp [hpa]⟩

omit [LinearOrder ι] in
/-- A nonzero coordinate splits off one dimension. -/
private theorem coordinateKernel_finrank (W : Submodule K (ι → K)) (a : ι)
    (w : ι → K) (hw : w ∈ W) (hwa : w a ≠ 0) :
    Module.finrank K W = Module.finrank K (coordinateKernel W a) + 1 := by
  classical
  have hw0 : w ≠ 0 := fun h => hwa (by simp [h])
  have hsplit : coordinateKernel W a ⊔ K ∙ w = W := by
    apply le_antisymm
    · exact sup_le (fun _ hp => hp.1) (Submodule.span_le.mpr (by simpa using hw))
    · intro p hp
      refine Submodule.mem_sup.mpr ⟨p - (p a / w a) • w, ?_,
        (p a / w a) • w, Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self w),
        sub_add_cancel _ _⟩
      exact ⟨W.sub_mem hp (W.smul_mem _ hw), by simp [div_mul_cancel₀ _ hwa]⟩
  have hdis : Disjoint (coordinateKernel W a) (K ∙ w) :=
    Submodule.disjoint_span_singleton_of_notMem (fun h => hwa h.2)
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq (coordinateKernel W a) (K ∙ w)
  rw [hsplit, hdis.eq_bot, finrank_bot, add_zero, finrank_span_singleton hw0] at hdim
  exact hdim

/-- A nonzero vector in a finite coordinate space has a leading coordinate. -/
theorem exists_leading_coordinate (p : ι → K) (hp : p ≠ 0) :
    ∃ a, p a ≠ 0 ∧ ∀ j, a < j → p j = 0 := by
  classical
  let s := Finset.univ.filter (fun a => p a ≠ 0)
  have hs : s.Nonempty := by
    by_contra h
    apply hp
    funext a
    by_contra ha
    exact h ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ a, ha⟩⟩
  refine ⟨s.max' hs, (Finset.mem_filter.mp (Finset.max'_mem s hs)).2, ?_⟩
  intro j hj
  by_contra h
  exact (not_le_of_gt hj) (Finset.le_max' s j (Finset.mem_filter.mpr
    ⟨Finset.mem_univ j, h⟩))

/-- Only the zero subspace has no leading coordinate. -/
@[simp] theorem leadingIndices_eq_empty_iff (W : Submodule K (ι → K)) :
    leadingIndices W = ∅ ↔ W = ⊥ := by
  classical
  constructor
  · intro h
    apply le_antisymm ?_ bot_le
    intro p hp
    change p = 0
    by_contra hp0
    obtain ⟨a, ha, hmax⟩ := exists_leading_coordinate p hp0
    have : a ∈ leadingIndices W := (mem_leadingIndices W a).mpr ⟨p, hp, ha, hmax⟩
    simp [h] at this
  · rintro rfl
    exact leadingIndices_bot

/-- Removing the greatest pivot removes precisely that leading index. -/
private theorem leadingIndices_coordinateKernel (W : Submodule K (ι → K))
    (a : ι) (ha : ∀ b ∈ leadingIndices W, b ≤ a) :
    leadingIndices (coordinateKernel W a) = (leadingIndices W).erase a := by
  classical
  ext b
  rw [Finset.mem_erase, mem_leadingIndices]
  constructor
  · rintro ⟨p, hp, hpb, hmax⟩
    refine ⟨?_, (mem_leadingIndices W b).mpr ⟨p, hp.1, hpb, hmax⟩⟩
    rintro rfl
    exact hpb hp.2
  · rintro ⟨hba, hb⟩
    obtain ⟨p, hp, hpb, hmax⟩ := (mem_leadingIndices W b).mp hb
    exact ⟨p, ⟨hp, hmax a (lt_of_le_of_ne (ha b hb) hba)⟩, hpb, hmax⟩

/-- Initial coordinates preserve the dimension of every finite subspace. -/
theorem leadingMonomials_card_eq_finrank (W : Submodule K (ι → K)) :
    (leadingIndices W).card = Module.finrank K W := by
  classical
  generalize hd : Module.finrank K W = d
  induction d using Nat.strong_induction_on generalizing W with
  | ind d ih =>
    by_cases hW : W = ⊥
    · subst W
      rw [leadingIndices_bot, Finset.card_empty]
      exact (finrank_bot K (ι → K)).symm.trans hd
    have hs : (leadingIndices W).Nonempty :=
      Finset.nonempty_iff_ne_empty.mpr (fun h => hW ((leadingIndices_eq_empty_iff W).mp h))
    let a := (leadingIndices W).max' hs
    have ha : a ∈ leadingIndices W := Finset.max'_mem _ hs
    obtain ⟨w, hw, hwa, _⟩ := (mem_leadingIndices W a).mp ha
    have hdim := coordinateKernel_finrank W a w hw hwa
    have hlt : Module.finrank K (coordinateKernel W a) < d := by omega
    have hind := ih _ hlt (coordinateKernel W a) rfl
    have he := leadingIndices_coordinateKernel W a
      (fun b hb => Finset.le_max' _ b hb)
    rw [he, Finset.card_erase_of_mem ha] at hind
    have hpos := Finset.card_pos.mpr hs
    omega

/-- Polynomials supported on a specified set of monomial coordinates. -/
def coordinateSpace (S : Finset ι) : Submodule K (ι → K) where
  carrier := {p | ∀ a, a ∉ S → p a = 0}
  zero_mem' := by simp
  add_mem' := by intro p q hp hq a ha; simp [hp a ha, hq a ha]
  smul_mem' := by intro c p hp a ha; simp [hp a ha]

/-- A coordinate subspace is its own initial subspace. -/
@[simp] theorem leadingIndices_coordinateSpace (S : Finset ι) :
    leadingIndices (coordinateSpace (K := K) S) = S := by
  classical
  ext a
  rw [mem_leadingIndices]
  constructor
  · rintro ⟨p, hp, hpa, _⟩
    exact Classical.byContradiction (fun ha => hpa (hp a ha))
  · intro ha
    refine ⟨Pi.single a 1, ?_, by simp, ?_⟩
    · intro b hb
      have hba : b ≠ a := fun h => hb (h.symm ▸ ha)
      simp [hba]
    · intro b hb
      simp [ne_of_gt hb]

/-- The initial indices of an intersection with a coordinate space stay inside it. -/
theorem leadingIndices_intersection_subset (I : Submodule K (ι → K)) (S : Finset ι) :
    leadingIndices (I ⊓ coordinateSpace S) ⊆ S := by
  simpa using (leadingIndices_mono (K := K)
    (show I ⊓ coordinateSpace S ≤ coordinateSpace S from inf_le_right))

/-- Intersection viewed as a submodule of the coordinate space, for taking quotients. -/
def coordinateIntersection (I : Submodule K (ι → K)) (S : Finset ι) :
    Submodule K (coordinateSpace (K := K) S) :=
  (I ⊓ coordinateSpace S).comap (coordinateSpace S).subtype

/-- Survivors compute exactly the quotient by the actual intersection. -/
theorem initial_intersection_survivors (I : Submodule K (ι → K)) (S : Finset ι) :
    (S \ leadingIndices (I ⊓ coordinateSpace S)).card =
      Module.finrank K (coordinateSpace S ⧸ coordinateIntersection I S) := by
  classical
  have he := (Submodule.comapSubtypeEquivOfLe
    (show I ⊓ coordinateSpace (K := K) S ≤ coordinateSpace S from inf_le_right)).finrank_eq
  change Module.finrank K (coordinateIntersection I S) =
    Module.finrank K (I ⊓ coordinateSpace S : Submodule K (ι → K)) at he
  have hd := (coordinateIntersection I S).finrank_quotient_add_finrank
  have hS : Module.finrank K (coordinateSpace (K := K) S) = S.card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  rw [he, hS] at hd
  rw [Finset.card_sdiff_of_subset (leadingIndices_intersection_subset I S),
    leadingMonomials_card_eq_finrank]
  omega

/-- The same survivor count is the exact dimension difference. -/
theorem initial_intersection_survivors_eq_sub (I : Submodule K (ι → K)) (S : Finset ι) :
    (S \ leadingIndices (I ⊓ coordinateSpace S)).card =
      Module.finrank K (coordinateSpace (K := K) S) -
        Module.finrank K (I ⊓ coordinateSpace S : Submodule K (ι → K)) := by
  classical
  rw [Finset.card_sdiff_of_subset (leadingIndices_intersection_subset I S),
    leadingMonomials_card_eq_finrank, ← leadingMonomials_card_eq_finrank (coordinateSpace S),
    leadingIndices_coordinateSpace]

/-- The Q-filtration quotient cannot exceed the full quotient. -/
theorem initial_intersection_survivors_le (I : Submodule K (ι → K)) (S : Finset ι) :
    (S \ leadingIndices (I ⊓ coordinateSpace S)).card ≤
      Module.finrank K ((ι → K) ⧸ I) := by
  classical
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq I (coordinateSpace (K := K) S)
  have hle := Submodule.finrank_le (I ⊔ coordinateSpace (K := K) S)
  have hquot := I.finrank_quotient_add_finrank
  have hS : Module.finrank K (coordinateSpace (K := K) S) = S.card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  rw [hS] at hsum
  rw [Finset.card_sdiff_of_subset (leadingIndices_intersection_subset I S),
    leadingMonomials_card_eq_finrank]
  omega

section Monomials

/-- Homogeneous exponent tuples with a lexicographic, rather than pointwise, order. -/
def OrderedExp (n m : ℕ) := ExpDeg n m

instance (n m : ℕ) : Fintype (OrderedExp n m) :=
  inferInstanceAs (Fintype (ExpDeg n m))

/-- Lexicographic order on the existing bounded homogeneous exponent tuples. -/
noncomputable instance expDegLinearOrder (n m : ℕ) : LinearOrder (OrderedExp n m) :=
  LinearOrder.lift' (fun a => toLex (fun i => (a.1 i : ℕ))) (by
    intro a b h
    apply Subtype.ext
    funext i
    apply Fin.ext
    exact congrArg (fun z : Lex (Fin n → ℕ) => ofLex z i) h)

/-- Multiplication of a homogeneous exponent by a variable. -/
def mulExponent {n m : ℕ} (i : Fin n) (a : OrderedExp n m) : OrderedExp n (m + 1) :=
  ⟨fun j => ⟨(a.1 j : ℕ) + if j = i then 1 else 0, by
    have := (a.1 j).isLt
    split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib]
      simp [a.2]⟩

/-- Lexicographic order is strictly preserved by multiplication by a variable. -/
theorem mulExponent_strictMono {n m : ℕ} (i : Fin n) :
    StrictMono (mulExponent (m := m) i) := by
  intro a b hab
  change toLex (fun j => (a.1 j : ℕ)) < toLex (fun j => (b.1 j : ℕ)) at hab
  change toLex (fun j => (a.1 j : ℕ) + if j = i then 1 else 0) <
    toLex (fun j => (b.1 j : ℕ) + if j = i then 1 else 0)
  exact add_lt_add_left hab (toLex (fun j => if j = i then 1 else 0))

/-- The coefficient-space model of homogeneous polynomials. -/
abbrev HomogPoly (n m : ℕ) := OrderedExp n m → K

/-- Multiplication by a variable, implemented on homogeneous coefficients. -/
noncomputable def mulCoordinate {n m : ℕ} (i : Fin n) :
    HomogPoly (K := K) n m →ₗ[K] HomogPoly (K := K) n (m + 1) := by
  classical
  exact {
    toFun := fun p b => ∑ a, if mulExponent i a = b then p a else 0
    map_add' := by
      intro p q
      funext b
      simp only [Pi.add_apply, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro a _
      split_ifs <;> simp
    map_smul' := by
      intro c p
      funext b
      simp [Finset.mul_sum, mul_ite] }

/-- The coefficient at a multiplied exponent is the original coefficient. -/
@[simp] theorem mulCoordinate_image {n m : ℕ} (i : Fin n)
    (p : HomogPoly (K := K) n m) (a : OrderedExp n m) :
    mulCoordinate i p (mulExponent i a) = p a := by
  classical
  simp [mulCoordinate, (mulExponent_strictMono i).injective.eq_iff]

/-- Multiplication sends a leading index to its variable multiple. -/
theorem leadingIndices_mulCoordinate {n m : ℕ}
    (U : Submodule K (HomogPoly (K := K) n m))
    (V : Submodule K (HomogPoly (K := K) n (m + 1))) (i : Fin n)
    (hUV : ∀ p ∈ U, mulCoordinate i p ∈ V)
    {a : OrderedExp n m} (ha : a ∈ leadingIndices U) :
    mulExponent i a ∈ leadingIndices V := by
  classical
  obtain ⟨p, hp, hpa, hmax⟩ := (mem_leadingIndices U a).mp ha
  refine (mem_leadingIndices V _).mpr
    ⟨mulCoordinate i p, hUV p hp, by simpa using hpa, ?_⟩
  intro b hb
  change (∑ c, if mulExponent i c = b then p c else 0) = 0
  apply Finset.sum_eq_zero
  intro c _
  split_ifs with hcb
  · exact hmax c ((mulExponent_strictMono i).lt_iff_lt.mp (hcb.symm ▸ hb))
  · rfl

/-- Truncated graded ideal closedness in homogeneous coefficient coordinates. -/
def IsGradedIdeal {n D : ℕ}
    (W : (m : Fin (D + 1)) → Submodule K (HomogPoly (K := K) n m.val)) : Prop :=
  ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n) p,
    p ∈ W m → mulCoordinate i p ∈ W ⟨m.val + 1, by omega⟩

/-- Taking initial indices directly preserves dimensions and graded ideal closedness. -/
theorem initial_monomial_ideal {n D : ℕ}
    (W : (m : Fin (D + 1)) → Submodule K (HomogPoly (K := K) n m.val))
    (hW : IsGradedIdeal W) :
    (∀ m, (leadingIndices (W m)).card = Module.finrank K (W m)) ∧
    (∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
      (a : OrderedExp n m.val), a ∈ leadingIndices (W m) →
      mulExponent i a ∈ leadingIndices (W ⟨m.val + 1, by omega⟩)) := by
  exact ⟨fun m => leadingMonomials_card_eq_finrank (W m),
    fun m hm i _ ha => leadingIndices_mulCoordinate _ _ i (hW m hm i) ha⟩

/-- The nonsquarefree degree-m monomials, in the same bounded exponent representation. -/
noncomputable def Q_monoms (n m : ℕ) : Finset (OrderedExp n m) := by
  classical
  exact Finset.univ.filter (fun a => ¬ isSquarefreeExp a)

/-- The degree-m square ideal, as a coordinate subspace. -/
noncomputable def Q (n m : ℕ) : Submodule K (HomogPoly (K := K) n m) :=
  coordinateSpace (Q_monoms n m)

/-- A nonsquarefree exponent stays nonsquarefree under variable multiplication. -/
theorem mulExponent_mem_Q {n m : ℕ} (i : Fin n) {a : OrderedExp n m}
    (ha : a ∈ Q_monoms n m) : mulExponent i a ∈ Q_monoms n (m + 1) := by
  classical
  simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and] at ha ⊢
  intro h
  apply ha
  intro j
  have hj := h j
  change (a.1 j : ℕ) + (if j = i then 1 else 0) ≤ 1 at hj
  exact (Nat.le_add_right _ _).trans hj

/-- The square coordinate spaces form a graded ideal. -/
theorem Q_mulCoordinate {n m : ℕ} (i : Fin n) (p : HomogPoly (K := K) n m)
    (hp : p ∈ Q (K := K) n m) : mulCoordinate i p ∈ Q (K := K) n (m + 1) := by
  classical
  intro b hb
  change (∑ a, if mulExponent i a = b then p a else 0) = 0
  apply Finset.sum_eq_zero
  intro a _
  split_ifs with hab
  · exact hp a (fun ha => hb (hab ▸ mulExponent_mem_Q i ha))
  · rfl

/-- Intersecting any graded ideal with Q gives another graded ideal. -/
theorem gradedIdeal_inter_Q {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule K (HomogPoly (K := K) n m.val))
    (hI : IsGradedIdeal I) :
    IsGradedIdeal (fun m => I m ⊓ Q (K := K) n m.val) := by
  intro m hm i p hp
  exact ⟨hI m hm i p hp.1, Q_mulCoordinate i p hp.2⟩

/-- Given a graded ideal of bounded codimension, initial degeneration of its
intersection with Q supplies a monomial Q-submodule with the exact Q-quotient
Hilbert values. No commutation of initial subspaces with intersection is used. -/
theorem exists_initial_Q_monomial_ideal_of_graded {n D r : ℕ}
    (I : (m : Fin (D + 1)) → Submodule K (HomogPoly (K := K) n m.val))
    (hI : IsGradedIdeal I)
    (hr : ∀ m, Module.finrank K (HomogPoly (K := K) n m.val ⧸ I m) ≤ r) :
    ∃ L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val),
      (∀ m, L m ⊆ Q_monoms n m.val) ∧
      (∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
        (a : OrderedExp n m.val), a ∈ L m →
        mulExponent i a ∈ L ⟨m.val + 1, by omega⟩) ∧
      (∀ m, (L m).card = Module.finrank K (I m ⊓ Q (K := K) n m.val :
        Submodule K (HomogPoly (K := K) n m.val))) ∧
      (∀ m, (Q_monoms n m.val \ L m).card =
        Module.finrank K (Q (K := K) n m.val ⧸
          coordinateIntersection (I m) (Q_monoms n m.val))) ∧
      (∀ m, (Q_monoms n m.val \ L m).card ≤ r) := by
  classical
  refine ⟨fun m => leadingIndices (I m ⊓ Q (K := K) n m.val),
    fun m => leadingIndices_intersection_subset _ _, ?_,
    fun m => leadingMonomials_card_eq_finrank _,
    fun m => initial_intersection_survivors _ _, ?_⟩
  · exact (initial_monomial_ideal _ (gradedIdeal_inter_Q I hI)).2
  · intro m
    exact (initial_intersection_survivors_le _ _).trans (hr m)

end Monomials

section SimultaneousFrames

open Filter Topology

/-- Compactness gives one subsequence for all degrees, preserving orthonormality
and spanning each original subspace. The dimensions may depend on the degree. -/
theorem exists_simultaneous_spanning_frame_subsequence
    {J : Type*} [Fintype J] {S : J → Type*} [∀ j, Fintype (S j)]
    (E : ℕ → (j : J) → Submodule ℂ (EuclideanSpace ℂ (S j)))
    (k : J → ℕ) (hdim : ∀ t j, Module.finrank ℂ (E t j) = k j) :
    ∃ (e : ℕ → (j : J) → Fin (k j) → EuclideanSpace ℂ (S j))
      (e₀ : (j : J) → Fin (k j) → EuclideanSpace ℂ (S j)) (φ : ℕ → ℕ),
      StrictMono φ ∧ (∀ t j, Orthonormal ℂ (e t j)) ∧
      (∀ t j, Submodule.span ℂ (Set.range (e t j)) = E (φ t) j) ∧
      Tendsto e atTop (nhds e₀) ∧ (∀ j, Orthonormal ℂ (e₀ j)) := by
  classical
  let b (t : ℕ) (j : J) : OrthonormalBasis (Fin (k j)) ℂ (E t j) :=
    (stdOrthonormalBasis ℂ (E t j)).reindex (finCongr (hdim t j))
  let f (t : ℕ) (j : J) (i : Fin (k j)) : EuclideanSpace ℂ (S j) := b t j i
  have hf : ∀ t j, Orthonormal ℂ (f t j) := fun t j =>
    (b t j).orthonormal.comp_linearIsometry (E t j).subtypeₗᵢ
  have hmem : ∀ t, f t ∈ Metric.closedBall
      (0 : (j : J) → Fin (k j) → EuclideanSpace ℂ (S j)) 1 := by
    intro t
    rw [Metric.mem_closedBall, dist_zero_right]
    exact (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun j =>
      (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i => (hf t j |>.norm_eq_one i).le
  obtain ⟨e₀, _, φ, hφ, hconv⟩ := (isCompact_closedBall
    (0 : (j : J) → Fin (k j) → EuclideanSpace ℂ (S j)) 1).tendsto_subseq hmem
  refine ⟨f ∘ φ, e₀, φ, hφ, fun t j => hf (φ t) j, ?_, hconv, ?_⟩
  · intro t j
    have h := congrArg (Submodule.map (E (φ t) j).subtype) (b (φ t) j).toBasis.span_eq
    simpa only [Submodule.map_span, ← Set.range_comp, Submodule.map_top,
      Submodule.range_subtype, OrthonormalBasis.coe_toBasis, f, Function.comp_def,
      Submodule.subtype_apply] using h
  · intro j
    rw [orthonormal_iff_ite]
    intro i l
    have hi := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hconv j) i
    have hl := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hconv j) l
    have hinner := hi.inner (𝕜 := ℂ) hl
    have hc : Tendsto (fun t => inner ℂ (f (φ t) j i) (f (φ t) j l)) atTop
        (nhds (if i = l then 1 else 0)) := by
      have heq : (fun t => inner ℂ (f (φ t) j i) (f (φ t) j l)) =
          (fun _ : ℕ => if i = l then (1 : ℂ) else 0) :=
        funext fun t => orthonormal_iff_ite.mp (hf (φ t) j) i l
      rw [heq]
      exact tendsto_const_nhds
    exact tendsto_nhds_unique hinner hc

/-- Stabilize all dimensions simultaneously before extracting frames. This uses
full subspaces throughout; choosing arbitrary smaller subspaces would not preserve
compatibility between adjacent degrees. -/
theorem exists_simultaneous_limit_frames
    {J : Type*} [Fintype J] {S : J → Type*} [∀ j, Fintype (S j)]
    (E : ℕ → (j : J) → Submodule ℂ (EuclideanSpace ℂ (S j))) :
    ∃ (k : J → ℕ)
      (e : ℕ → (j : J) → Fin (k j) → EuclideanSpace ℂ (S j))
      (e₀ : (j : J) → Fin (k j) → EuclideanSpace ℂ (S j)) (φ : ℕ → ℕ),
      StrictMono φ ∧ (∀ t j, Orthonormal ℂ (e t j)) ∧
      (∀ t j, Submodule.span ℂ (Set.range (e t j)) = E (φ t) j) ∧
      Tendsto e atTop (nhds e₀) ∧ (∀ j, Orthonormal ℂ (e₀ j)) ∧
      (∀ t j, Module.finrank ℂ (E (φ t) j) = k j) ∧
      (∀ j, Module.finrank ℂ (Submodule.span ℂ (Set.range (e₀ j))) = k j) := by
  classical
  let d (t : ℕ) (j : J) : Fin (Fintype.card (S j) + 1) :=
    ⟨Module.finrank ℂ (E t j), by
      have h := Submodule.finrank_le (E t j)
      rw [finrank_euclideanSpace] at h
      omega⟩
  obtain ⟨v, hv⟩ := Finite.exists_infinite_fiber d
  have hs : (d ⁻¹' {v}).Infinite := Set.infinite_coe_iff.mp hv
  obtain ⟨ψ, hψ, hψmem⟩ := Nat.exists_strictMono_subsequence
    (P := fun t => d t = v) (fun N => by
      obtain ⟨t, ht, hNt⟩ := hs.exists_gt N
      exact ⟨t, hNt, ht⟩)
  have hdim : ∀ t j, Module.finrank ℂ (E (ψ t) j) = (v j).val := by
    intro t j
    exact congrArg (fun z => (z j).val) (hψmem t)
  obtain ⟨e, e₀, φ, hφ, he, hspan, hconv, he₀⟩ :=
    exists_simultaneous_spanning_frame_subsequence (E ∘ ψ) (fun j => (v j).val) hdim
  refine ⟨fun j => (v j).val, e, e₀, ψ ∘ φ, hψ.comp hφ,
    he, hspan, hconv, he₀, fun t j => hdim (φ t) j, ?_⟩
  intro j
  simpa using finrank_span_eq_card (he₀ j).linearIndependent

/-- The common limiting frames preserve every original codimension bound. -/
theorem limit_frame_codimension_le
    {S T : Type*} [Fintype S] [Fintype T]
    (E : Submodule ℂ (EuclideanSpace ℂ S)) (e : T → EuclideanSpace ℂ S)
    (he : Orthonormal ℂ e) (hdim : Module.finrank ℂ E = Fintype.card T)
    (r : ℕ) (hr : Module.finrank ℂ (EuclideanSpace ℂ S ⧸ E) ≤ r) :
    Module.finrank ℂ (EuclideanSpace ℂ S ⧸ Submodule.span ℂ (Set.range e)) ≤ r := by
  have hE := E.finrank_quotient_add_finrank
  have hL := (Submodule.span ℂ (Set.range e)).finrank_quotient_add_finrank
  rw [hdim] at hE
  rw [finrank_span_eq_card he.linearIndependent] at hL
  omega

end SimultaneousFrames


end WaringEsymm4.BorderApolarity
