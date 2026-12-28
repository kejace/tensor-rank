module

public import WaringEsymm4.BorderApolarityExactHilbert
public import WaringEsymm4.QModuleMacaulayGrowth

/-!
# Cyclic decomposition for the logarithmic border bound

This file proves the disjoint cyclic decomposition of the actual Q survivors.
Each summand is an ordinary monomial downset, shifted by two. It also proves
the middle survivor bound directly from exact border apolarity, as well as
iteration and the numerical contradiction once strict sub-binomial growth is
available. It does not yet establish that growth theorem, the squarefree
quotient degeneration, or the coefficient estimate in W11 §6. Consequently
it does not assert either unconditional landmark theorem.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open QModule

/-- Multiply a monomial by the square of the specified variable. -/
def attachSquare {n : ℕ} (i : Fin n) (u : Monomial n) : Monomial n :=
  fun j => u j + if j = i then 2 else 0

/-- The degree shift of a cyclic generator is exactly two. -/
theorem degree_attachSquare {n : ℕ} (i : Fin n) (u : Monomial n) :
    degree (attachSquare i u) = degree u + 2 := by
  simp [degree, attachSquare, Finset.sum_add_distrib]

/-- Every square multiple belongs to Q. -/
theorem attachSquare_inQ {n : ℕ} (i : Fin n) (u : Monomial n) :
    InQ (attachSquare i u) := by
  refine ⟨i, ?_⟩
  simp [attachSquare]

/-- Square multiplication preserves divisibility. -/
theorem attachSquare_mono {n : ℕ} (i : Fin n) : Monotone (attachSquare i) := by
  intro u v huv j
  exact Nat.add_le_add_right (huv j) _

/-- Square multiplication is injective. -/
theorem attachSquare_injective {n : ℕ} (i : Fin n) :
    Function.Injective (attachSquare i) := by
  intro u v h
  funext j
  have := congrFun h j
  simpa only [attachSquare, Nat.add_right_cancel_iff] using this

/-- The i-th cyclic standard set. Earlier variables may occur at most once,
so i is precisely the first repeated variable after attaching its square. -/
def cyclicStandard {n : ℕ} (L : Set (Monomial n)) (i : Fin n) :
    Set (Monomial n) :=
  {u | (∀ j < i, u j ≤ 1) ∧ attachSquare i u ∉ L}

/-- Each cyclic standard set is a monomial downset. -/
theorem cyclicStandard_downward {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) (i : Fin n) {u v : Monomial n}
    (hv : v ∈ cyclicStandard L i) (huv : u ≤ v) :
    u ∈ cyclicStandard L i := by
  refine ⟨fun j hj => (huv j).trans (hv.1 j hj), ?_⟩
  exact fun hu => hv.2 (hL hu (attachSquare_mono i huv))

/-- Different cyclic summands have disjoint square multiples. -/
theorem cyclicStandard_disjoint {n : ℕ} (L : Set (Monomial n))
    {i j : Fin n} {u v : Monomial n}
    (hu : u ∈ cyclicStandard L i) (hv : v ∈ cyclicStandard L j)
    (heq : attachSquare i u = attachSquare j v) : i = j := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hij | hji
  · have h := congrFun heq i
    have hvsmall := hv.1 i hij
    simp only [attachSquare, ite_true, ite_eq_right (ne_of_lt hij)] at h
    omega
  · have h := congrFun heq j
    have husmall := hu.1 j hji
    simp only [attachSquare, ite_true, ite_eq_right (ne_of_lt hji)] at h
    omega

/-- Every Q survivor belongs to a unique square-shifted cyclic downset. -/
theorem exists_cyclicStandard {n : ℕ} (L : Set (Monomial n))
    {w : Monomial n} (hwQ : InQ w) (hwL : w ∉ L) :
    ∃ (i : Fin n) (u : Monomial n), u ∈ cyclicStandard L i ∧
      attachSquare i u = w := by
  classical
  let S := Finset.univ.filter (fun i : Fin n => 2 ≤ w i)
  have hS : S.Nonempty := by
    obtain ⟨i, hi⟩ := hwQ
    exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
  let i := S.min' hS
  have hi : 2 ≤ w i := (Finset.mem_filter.mp (S.min'_mem hS)).2
  let u : Monomial n := fun j => w j - if j = i then 2 else 0
  have hu : attachSquare i u = w := by
    funext j
    dsimp [attachSquare, u]
    split_ifs with h
    · subst j
      omega
    · omega
  refine ⟨i, u, ⟨?_, hu ▸ hwL⟩, hu⟩
  intro j hj
  have hji : j ≠ i := ne_of_lt hj
  have hsmall : w j ≤ 1 := by
    by_contra h
    have hjS : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _, by omega⟩
    have := S.min'_le j hjS
    exact (not_le_of_gt hj) this
  simpa [u, hji] using hsmall

/-- The complete ordinary monomial layer, without the Q restriction. -/
noncomputable def ordinaryLayer (n q : ℕ) : Finset (Monomial n) := by
  classical
  exact Finset.univ.image (fun a : ExpDeg n q => fun i => (a.1 i : ℕ))

/-- Membership in an ordinary layer is exactly its degree condition. -/
theorem mem_ordinaryLayer {n q : ℕ} {u : Monomial n} :
    u ∈ ordinaryLayer n q ↔ degree u = q := by
  classical
  constructor
  · intro hu
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hu
    exact a.2
  · intro hd
    let a : ExpDeg n q := ⟨fun i => ⟨u i, by
      have hi : u i ≤ degree u :=
        Finset.single_le_sum (fun j _ => Nat.zero_le (u j)) (Finset.mem_univ i)
      omega⟩, hd⟩
    exact Finset.mem_image.mpr ⟨a, Finset.mem_univ _, rfl⟩

/-- The degree-q part of a cyclic downset. -/
noncomputable def cyclicLayer {n : ℕ} (L : Set (Monomial n))
    (i : Fin n) (q : ℕ) : Finset (Monomial n) := by
  classical
  exact (ordinaryLayer n q).filter (fun u => u ∈ cyclicStandard L i)

/-- Membership in a cyclic layer records both degree and standardness. -/
theorem mem_cyclicLayer {n q : ℕ} {L : Set (Monomial n)}
    {i : Fin n} {u : Monomial n} :
    u ∈ cyclicLayer L i q ↔ degree u = q ∧ u ∈ cyclicStandard L i := by
  classical
  simp only [cyclicLayer, Finset.mem_filter, mem_ordinaryLayer]

/-- The Q-module Hilbert value is the sum of the shifted cyclic Hilbert
values. The first-repeated-variable convention accounts for all overlaps
between the square generators. -/
theorem survivors_card_eq_sum_cyclicLayer {n q : ℕ} (L : Set (Monomial n)) :
    (survivors (layer n (q + 2)) L).card =
      ∑ i : Fin n, (cyclicLayer L i q).card := by
  classical
  let T := Finset.univ.sigma (fun i : Fin n => cyclicLayer L i q)
  have hc : T.card = (survivors (layer n (q + 2)) L).card := by
    apply Finset.card_bij (fun a _ => attachSquare a.1 a.2)
    · intro a ha
      have hu := mem_cyclicLayer.mp (Finset.mem_sigma.mp ha).2
      apply Finset.mem_filter.mpr
      exact ⟨mem_layer.mpr ⟨(degree_attachSquare _ _).trans (by rw [hu.1]),
        attachSquare_inQ _ _⟩, hu.2.2⟩
    · intro a ha b hb hab
      have hau := (mem_cyclicLayer.mp (Finset.mem_sigma.mp ha).2).2
      have hbu := (mem_cyclicLayer.mp (Finset.mem_sigma.mp hb).2).2
      obtain ⟨i, u⟩ := a
      obtain ⟨j, v⟩ := b
      dsimp only at hab hau hbu
      have hij := cyclicStandard_disjoint L hau hbu hab
      subst j
      have huv := attachSquare_injective i hab
      subst v
      rfl
    · intro w hw
      obtain ⟨hw, hwL⟩ := Finset.mem_filter.mp hw
      obtain ⟨hd, hwQ⟩ := mem_layer.mp hw
      obtain ⟨i, u, hu, heq⟩ := exists_cyclicStandard L hwQ hwL
      have hdu : degree u = q := by
        have := degree_attachSquare i u
        rw [heq, hd] at this
        omega
      exact ⟨⟨i, u⟩, Finset.mem_sigma.mpr ⟨Finset.mem_univ _,
        mem_cyclicLayer.mpr ⟨hdu, hu⟩⟩, heq⟩
  rw [← hc]
  simp [T]

/-- Exact sequence for the intersection with a coordinate subspace. The
second quotient is the squarefree quotient when S is the Q monomial set. -/
theorem coordinate_quotient_dimension_identity {K ι : Type*}
    [Field K] [Fintype ι] [LinearOrder ι]
    (I : Submodule K (ι → K)) (S : Finset ι) :
    Module.finrank K (BorderApolarity.coordinateSpace S ⧸
      BorderApolarity.coordinateIntersection I S) +
      Module.finrank K ((ι → K) ⧸ (I ⊔ BorderApolarity.coordinateSpace S)) =
      Module.finrank K ((ι → K) ⧸ I) := by
  classical
  have hi := BorderApolarity.initial_intersection_survivors I S
  have hs := BorderApolarity.initial_intersection_survivors_eq_sub I S
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq I
    (BorderApolarity.coordinateSpace (K := K) S)
  have hI := I.finrank_quotient_add_finrank
  have hIQ := (I ⊔ BorderApolarity.coordinateSpace (K := K) S).finrank_quotient_add_finrank
  have hinf := Submodule.finrank_mono
    (show I ⊓ BorderApolarity.coordinateSpace (K := K) S ≤
      BorderApolarity.coordinateSpace S from inf_le_right)
  omega

/-- Full middle apolarity forces the entire ideal piece into Q, rather
than merely giving a lower bound on the ambient quotient dimension. -/
theorem middle_apolar_le_Q {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n)
    (I : Submodule ℂ (BorderApolarity.HomogPoly (K := ℂ) n k))
    (ha : ∀ p ∈ I, ∀ β : BorderApolarity.OrderedExp n k,
      BorderApolarity.apolarPair p (MvPolynomial.esymm (Fin n) ℂ (2 * k)) β = 0) :
    I ≤ BorderApolarity.Q (K := ℂ) n k := by
  classical
  dsimp only [BorderApolarity.HomogPoly, BorderApolarity.OrderedExp] at *
  intro p hp
  let v : ExpDeg n k → ℂ := fun α => p α
  have hker : v ∈ LinearMap.ker (Matrix.mulVecLin
      (catalecticantMatrix ℂ k (MvPolynomial.esymm (Fin n) ℂ (2 * k)))) := by
    rw [LinearMap.mem_ker]
    ext β
    calc
      _ = BorderApolarity.apolarPair p
          (MvPolynomial.esymm (Fin n) ℂ (2 * k)) β := by
        unfold BorderApolarity.apolarPair
        simp only [Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct]
        apply Finset.sum_congr
        · apply Finset.ext
          intro α
          constructor <;> intro _ <;> exact Finset.mem_univ _
        · intro α _
          simp [catalecticantMatrix, v, add_comm, mul_comm]
      _ = 0 := ha p hp β
  intro a haQ
  apply (mem_ker_catalecticant_esymm hk hn v).mp hker a
  simpa [BorderApolarity.Q_monoms] using haQ

/-- The squarefree quotient in the middle degree has dimension binom(n,k). -/
theorem middle_Q_quotient_finrank {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n k ⧸
      BorderApolarity.Q (K := ℂ) n k) = Nat.choose n k := by
  classical
  let T := Matrix.mulVecLin
    (catalecticantMatrix ℂ k (MvPolynomial.esymm (Fin n) ℂ (2 * k)))
  have hker : BorderApolarity.Q (K := ℂ) n k = T.ker := by
    ext p
    constructor
    · intro hp
      apply (mem_ker_catalecticant_esymm hk hn (fun α => p α)).mpr
      intro a ha
      apply hp a
      intro haQ
      exact (Finset.mem_filter.mp haQ).2 ha
    · intro hp a ha
      exact (mem_ker_catalecticant_esymm hk hn (fun α => p α)).mp hp a
        (by simpa [BorderApolarity.Q_monoms] using ha)
  have hdim := LinearEquiv.finrank_eq T.quotKerEquivRange
  rw [← hker] at hdim
  exact hdim.trans (finrank_range_catalecticant_esymm hk hn)

/-- The initial middle Q-survivor bound uses only the codimension cap;
it does not require proving that the generic Hilbert function has stabilized. -/
theorem middle_Q_survivors_lt_bonus {n k r : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n)
    (I : Submodule ℂ (BorderApolarity.HomogPoly (K := ℂ) n k))
    (ha : ∀ p ∈ I, ∀ β : BorderApolarity.OrderedExp n k,
      BorderApolarity.apolarPair p (MvPolynomial.esymm (Fin n) ℂ (2 * k)) β = 0)
    (hcodim : Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n k ⧸ I) ≤ r)
    (hr : r < Nat.choose n k + generalLogBonus k n) :
    Module.finrank ℂ (BorderApolarity.Q (K := ℂ) n k ⧸
      BorderApolarity.coordinateIntersection I (BorderApolarity.Q_monoms n k)) <
      generalLogBonus k n := by
  have hIQ := middle_apolar_le_Q hk hn I ha
  have hsplit := coordinate_quotient_dimension_identity I (BorderApolarity.Q_monoms n k)
  change _ + Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n k ⧸
    (I ⊔ BorderApolarity.Q (K := ℂ) n k)) = _ at hsplit
  rw [sup_eq_right.mpr hIQ, middle_Q_quotient_finrank hk hn] at hsplit
  have hsplit' :
      Module.finrank ℂ (BorderApolarity.Q (K := ℂ) n k ⧸
        BorderApolarity.coordinateIntersection I (BorderApolarity.Q_monoms n k)) +
        Nat.choose n k =
      Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n k ⧸ I) := hsplit
  omega

/-- The exact numerical endgame requires only strict growth at binomial
thresholds, rather than a definition of the entire Macaulay operator. -/
theorem iterate_strict_binomial {k D s : ℕ} (M : ℕ → ℕ)
    (hstart : M k < Nat.choose (k - 2 + s) (k - 2))
    (hstep : ∀ d, k ≤ d → d < D →
      M d < Nat.choose (d - 2 + s) (d - 2) →
      M (d + 1) < Nat.choose (d + 1 - 2 + s) (d + 1 - 2)) :
    ∀ d, k ≤ d → d ≤ D → M d < Nat.choose (d - 2 + s) (d - 2) := by
  intro d hkd
  induction d, hkd using Nat.le_induction with
  | base => exact fun _ => hstart
  | succ d hkd ih =>
    intro hdD
    exact hstep d hkd (by omega) (ih (by omega))

/-- Nilpotence at the terminal degree contradicts strict threshold growth
as soon as the terminal binomial coefficient is at most the border length. -/
theorem strict_growth_contradiction {k D s r : ℕ} (M : ℕ → ℕ)
    (hkD : k ≤ D)
    (hstart : M k < Nat.choose (k - 2 + s) (k - 2))
    (hstep : ∀ d, k ≤ d → d < D →
      M d < Nat.choose (d - 2 + s) (d - 2) →
      M (d + 1) < Nat.choose (d + 1 - 2 + s) (d + 1 - 2))
    (hterminal : M D = r) (hbound : Nat.choose (D - 2 + s) (D - 2) ≤ r) :
    False := by
  have h := iterate_strict_binomial M hstart hstep D hkD le_rfl
  omega

/-- The no-face argument works with a cap only through the finite truncation.
This avoids imposing an infinite graded ideal on the extraction theorem. -/
theorem no_faces_of_truncated_cap {n D r : ℕ}
    (F : ℕ → Finset (Finset (Fin n)))
    (hdown : ∀ d, ∀ s ∈ F d, ∀ u ⊆ s, u ∈ F u.card)
    (hsized : ∀ d, ∀ s ∈ F d, s.card = d)
    (hcap : ∀ d, d ≤ D → (F d).card ≤ r)
    (hlarge : r < Nat.choose D (D / 2)) : F D = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro s hs
  have h := logBound_face_count (t := D / 2) F hdown hs (hsized D s hs)
  exact (not_le_of_gt hlarge) (h.trans (hcap _ (Nat.div_le_self _ _)))

/-- W11's truncation lies beyond the middle catalecticant degree. -/
theorem truncation_degree_ge {k n : ℕ} (hn : 2 ≤ n) :
    k ≤ 4 * k * Nat.clog 2 n := by
  have hlog : 1 ≤ Nat.clog 2 n := Nat.clog_pos (by decide) hn
  nlinarith

/-- A cap of n^(2k) suffices to kill the terminal squarefree layer. -/
theorem no_faces_at_log_truncation {k n r : ℕ} (hk : 1 ≤ k) (hn : 2 ≤ n)
    (F : ℕ → Finset (Finset (Fin n)))
    (hdown : ∀ d, ∀ s ∈ F d, ∀ u ⊆ s, u ∈ F u.card)
    (hsized : ∀ d, ∀ s ∈ F d, s.card = d)
    (hcap : ∀ d, d ≤ 4 * k * Nat.clog 2 n → (F d).card ≤ r)
    (hr : r ≤ n ^ (2 * k)) : F (4 * k * Nat.clog 2 n) = ∅ := by
  exact no_faces_of_truncated_cap F hdown hsized hcap
    (hr.trans_lt (logBound_middle_exceeds_power hk hn))

/-- Under a hypothetical counterexample to Theorem A, the exact-Hilbert
extraction supplies compatible initial Q pieces with a strictly small middle
layer. All the hypotheses here come from the border decomposition itself. -/
theorem exists_log_initial_Q_with_small_middle {k n r : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k ^ 2 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k) r
      (MvPolynomial.esymm (Fin n) ℂ (2 * k)))
    (hr : r < Nat.choose n k + generalLogBonus k n) :
    let D := 4 * k * Nat.clog 2 n
    ∃ (I : (m : Fin (D + 1)) →
        Submodule ℂ (BorderApolarity.HomogPoly (K := ℂ) n m.val))
      (L : (m : Fin (D + 1)) → Finset (BorderApolarity.OrderedExp n m.val)),
      BorderApolarity.IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n m.val ⧸ I m) =
        min r (Fintype.card (BorderApolarity.OrderedExp n m.val))) ∧
      (∀ m, L m ⊆ BorderApolarity.Q_monoms n m.val) ∧
      (∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
        (a : BorderApolarity.OrderedExp n m.val), a ∈ L m →
        BorderApolarity.mulExponent i a ∈ L ⟨m.val + 1, by omega⟩) ∧
      (∀ m, (BorderApolarity.Q_monoms n m.val \ L m).card =
        Module.finrank ℂ (BorderApolarity.Q (K := ℂ) n m.val ⧸
          BorderApolarity.coordinateIntersection (I m) (BorderApolarity.Q_monoms n m.val))) ∧
      (∀ m, (BorderApolarity.Q_monoms n m.val \ L m).card +
        Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n m.val ⧸
          (I m ⊔ BorderApolarity.Q (K := ℂ) n m.val)) =
        min r (Fintype.card (BorderApolarity.OrderedExp n m.val))) ∧
      ∃ m : Fin (D + 1), m.val = k ∧
        (BorderApolarity.Q_monoms n m.val \ L m).card < generalLogBonus k n := by
  classical
  let D := 4 * k * Nat.clog 2 n
  have hn2 : 2 ≤ n := by nlinarith
  have hkn : 2 * k ≤ n := by nlinarith
  have hkD : k ≤ D := truncation_degree_ge hn2
  let m : Fin (D + 1) := ⟨k, by omega⟩
  obtain ⟨I, L, hI, hdim, ha, hLQ, hLmul, _, hM, _⟩ :=
    BorderApolarity.exists_exactHilbert_initial_Q_monomial_ideal (D := D) hb
  have hsplit (a : Fin (D + 1)) :
      (BorderApolarity.Q_monoms n a.val \ L a).card +
        Module.finrank ℂ (BorderApolarity.HomogPoly (K := ℂ) n a.val ⧸
          (I a ⊔ BorderApolarity.Q (K := ℂ) n a.val)) =
        min r (Fintype.card (BorderApolarity.OrderedExp n a.val)) := by
    rw [hM a]
    exact (coordinate_quotient_dimension_identity (I a)
      (BorderApolarity.Q_monoms n a.val)).trans (hdim a)
  refine ⟨I, L, hI, hdim, hLQ, hLmul, hM, hsplit, m, rfl, ?_⟩
  rw [hM m]
  apply middle_Q_survivors_lt_bonus (by omega) hkn (I m) ?_ ?_ hr
  · have hamid := ha m (show m.val ≤ 2 * k by dsimp [m]; omega)
    dsimp only [m] at hamid
    rw [show 2 * k - k = k by omega] at hamid
    exact hamid
  · exact (hdim m).le.trans (Nat.min_le_left _ _)



end WaringEsymm4.LogBorder
