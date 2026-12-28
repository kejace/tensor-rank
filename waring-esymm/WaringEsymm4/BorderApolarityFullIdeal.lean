module

public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import WaringEsymm4.SexticEightAndNineBridge

/-!
# Full graded border apolarity

Countable product compactness assembles finite exact-Hilbert extractions into
one compatible family in every natural-number degree.
-/

@[expose] public section
namespace WaringEsymm4.BorderApolarity
open Filter Topology MvPolynomial

private theorem frame_approx {S T : Type*} [Fintype S] [Fintype T]
    (e : ℕ → T → EuclideanSpace ℂ S) (e₀ : T → EuclideanSpace ℂ S)
    (he : ∀ i, Tendsto (fun t => e t i) atTop (nhds (e₀ i)))
    (v : EuclideanSpace ℂ S) (hv : v ∈ Submodule.span ℂ (Set.range e₀)) :
    ∃ w : ℕ → EuclideanSpace ℂ S,
      (∀ t, w t ∈ Submodule.span ℂ (Set.range (e t))) ∧
      Tendsto w atTop (nhds v) := by
  classical
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hv
  refine ⟨fun t => ∑ i, c i • e t i, ?_, ?_⟩
  · intro t
    exact (Submodule.mem_span_range_iff_exists_fun ℂ).mpr ⟨c, rfl⟩
  · rw [← hc]
    exact tendsto_finsetSum _ fun i _ => (he i).const_smul (c i)

private theorem frame_closed {S T : Type*} [Fintype S] [Fintype T]
    (e : ℕ → T → EuclideanSpace ℂ S) (e₀ : T → EuclideanSpace ℂ S)
    (ho : ∀ t, Orthonormal ℂ (e t))
    (he : ∀ i, Tendsto (fun t => e t i) atTop (nhds (e₀ i)))
    (v : ℕ → EuclideanSpace ℂ S) (v₀ : EuclideanSpace ℂ S)
    (hv : ∀ t, v t ∈ Submodule.span ℂ (Set.range (e t)))
    (hlim : Tendsto v atTop (nhds v₀)) :
    v₀ ∈ Submodule.span ℂ (Set.range e₀) := by
  classical
  have hid (t : ℕ) : ∑ i, inner ℂ (e t i) (v t) • e t i = v t := by
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp (hv t)
    conv_lhs => rw [← hc]
    simpa only [(ho t).inner_right_fintype] using hc
  have hproj : Tendsto (fun t => ∑ i, inner ℂ (e t i) (v t) • e t i) atTop
      (nhds (∑ i, inner ℂ (e₀ i) v₀ • e₀ i)) :=
    tendsto_finsetSum _ fun i _ => ((he i).inner hlim).smul (he i)
  have hidlim : (∑ i, inner ℂ (e₀ i) v₀ • e₀ i) = v₀ :=
    tendsto_nhds_unique (by simpa only [hid] using hproj) hlim
  exact (Submodule.mem_span_range_iff_exists_fun ℂ).mpr ⟨_, hidlim⟩


private theorem cutoff_piece_congr {n : ℕ}
    (J : (N : ℕ) → (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    {a b m : ℕ} (h : a = b) (ha : m ≤ a) (hb : m ≤ b) :
    J a ⟨m, by omega⟩ = J b ⟨m, by omega⟩ := by
  subst b
  rfl

/-- A family closed under multiplication by every coordinate in every degree. -/
def IsFullGradedIdeal {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m)) : Prop :=
  ∀ m i p, p ∈ I m → mulCoordinate i p ∈ I (m + 1)

/-- Full graded border apolarity with the exact generic Hilbert function.
The same family works in all degrees, with no cutoff in the conclusion. -/
public theorem exists_full_graded_borderApolar_ideal {n d r : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m),
      IsFullGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ I m) =
        min r (Fintype.card (OrderedExp n m))) ∧
      (∀ m (_hm : m ≤ d) p, p ∈ I m →
        ∀ β : OrderedExp n (d - m), apolarPair p F β = 0) := by
  classical
  have hex (N : ℕ) := exists_exactHilbert_borderApolar_ideal (D := N) hF
  choose J hJ hH hAp using hex
  let U (t m : ℕ) := J (max t m) ⟨m, by omega⟩
  let C (m : ℕ) : EuclideanSpace ℂ (OrderedExp n m) ≃L[ℂ]
      HomogPoly (K := ℂ) n m :=
    (WithLp.linearEquiv 2 ℂ (OrderedExp n m → ℂ)).toContinuousLinearEquiv
  let E (t m : ℕ) := (U t m).comap (C m).toLinearMap
  let k (m : ℕ) := Fintype.card (OrderedExp n m) -
    min r (Fintype.card (OrderedExp n m))
  have hdim (t m : ℕ) : Module.finrank ℂ (E t m) = k m := by
    have he := (Submodule.comap_equiv_self_of_inj_of_le
      (f := (C m).toLinearMap) (p := U t m) (C m).injective
      (by rw [LinearMap.range_eq_top.mpr (C m).surjective]; exact le_top)).finrank_eq
    have hq := (U t m).finrank_quotient_add_finrank
    have hh := hH (max t m) ⟨m, by omega⟩
    have ht : Module.finrank ℂ (HomogPoly (K := ℂ) n m) =
        Fintype.card (OrderedExp n m) := by simp [HomogPoly]
    change Module.finrank ℂ (E t m) = Module.finrank ℂ (U t m) at he
    change Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ U t m) =
      min r (Fintype.card (OrderedExp n m)) at hh
    change Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ U t m) +
      Module.finrank ℂ (U t m) = Module.finrank ℂ (HomogPoly (K := ℂ) n m) at hq
    dsimp only [k]
    omega
  let b (t m : ℕ) : OrthonormalBasis (Fin (k m)) ℂ (E t m) :=
    (stdOrthonormalBasis ℂ (E t m)).reindex (finCongr (hdim t m))
  let e (t m : ℕ) (i : Fin (k m)) : EuclideanSpace ℂ (OrderedExp n m) := b t m i
  have ho (t m : ℕ) : Orthonormal ℂ (e t m) :=
    (b t m).orthonormal.comp_linearIsometry (E t m).subtypeₗᵢ
  have hs (t m : ℕ) : Submodule.span ℂ (Set.range (e t m)) = E t m := by
    have h := congrArg (Submodule.map (E t m).subtype) (b t m).toBasis.span_eq
    simpa only [Submodule.map_span, ← Set.range_comp, Submodule.map_top,
      Submodule.range_subtype, OrthonormalBasis.coe_toBasis, e, Function.comp_def,
      Submodule.subtype_apply] using h
  let B (m : ℕ) := Metric.closedBall
    (0 : Fin (k m) → EuclideanSpace ℂ (OrderedExp n m)) 1
  have hcompact : IsCompact (Set.pi Set.univ B) :=
    isCompact_univ_pi (fun m => isCompact_closedBall _ _)
  have hmem (t : ℕ) : e t ∈ Set.pi Set.univ B := by
    intro m _
    rw [Metric.mem_closedBall, dist_zero_right]
    exact (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i => (ho t m |>.norm_eq_one i).le
  obtain ⟨e₀, _, φ, hφ, he⟩ := hcompact.tendsto_subseq hmem
  have hec (m : ℕ) (i : Fin (k m)) :
      Tendsto (fun t => e (φ t) m i) atTop (nhds (e₀ m i)) :=
    tendsto_pi_nhds.mp (tendsto_pi_nhds.mp he m) i
  have ho₀ (m : ℕ) : Orthonormal ℂ (e₀ m) := by
    rw [orthonormal_iff_ite]
    intro i j
    apply tendsto_nhds_unique ((hec m i).inner (𝕜 := ℂ) (hec m j))
    have hz : (fun t => inner ℂ (e (φ t) m i) (e (φ t) m j)) =
        (fun _ : ℕ => if i = j then (1 : ℂ) else 0) :=
      funext fun t => orthonormal_iff_ite.mp (ho (φ t) m) i j
    rw [hz]
    exact tendsto_const_nhds
  let L (m : ℕ) := Submodule.span ℂ (Set.range (e₀ m))
  let I (m : ℕ) := (L m).map (C m).toLinearMap
  have happrox (m : ℕ) (p : HomogPoly (K := ℂ) n m) (hp : p ∈ I m) :
      ∃ w : ℕ → HomogPoly (K := ℂ) n m,
        (∀ t, w t ∈ U (φ t) m) ∧ Tendsto w atTop (nhds p) := by
    obtain ⟨v, hv, rfl⟩ := hp
    obtain ⟨w, hw, hl⟩ := frame_approx (fun t => e (φ t) m) (e₀ m) (hec m) v hv
    refine ⟨fun t => C m (w t), ?_, ((C m).continuous.tendsto v).comp hl⟩
    intro t
    change w t ∈ E (φ t) m
    rw [← hs]
    exact hw t
  have hclosed (m : ℕ) (w : ℕ → HomogPoly (K := ℂ) n m)
      (p : HomogPoly (K := ℂ) n m) (hw : ∀ᶠ t in atTop, w t ∈ U (φ t) m)
      (hl : Tendsto w atTop (nhds p)) : p ∈ I m := by
    refine ⟨(C m).symm p, ?_, (C m).apply_symm_apply p⟩
    let w' (t : ℕ) := if w t ∈ U (φ t) m then w t else 0
    have hw' (t : ℕ) : w' t ∈ U (φ t) m := by
      dsimp [w']; split_ifs with h
      · exact h
      · exact Submodule.zero_mem _
    have hl' : Tendsto w' atTop (nhds p) := hl.congr' (hw.mono fun t ht => (ite_eq_left ht).symm)
    apply frame_closed (fun t => e (φ t) m) (e₀ m) (fun t => ho (φ t) m)
      (hec m) (fun t => (C m).symm (w' t)) ((C m).symm p)
    · intro t
      rw [hs]
      change C m ((C m).symm (w' t)) ∈ U (φ t) m
      simpa using hw' t
    · exact ((C m).symm.continuous.tendsto p).comp hl'
  refine ⟨I, ?_, ?_, ?_⟩
  · intro m i p hp
    obtain ⟨w, hw, hl⟩ := happrox m p hp
    apply hclosed (m + 1) (fun t => mulCoordinate i (w t)) (mulCoordinate i p)
    · filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop (m + 1))] with t ht
      have hu : w t ∈ J (φ t) ⟨m, by omega⟩ := by
        have he := cutoff_piece_congr J (Nat.max_eq_left (by omega : m ≤ φ t))
          (by omega : m ≤ max (φ t) m) (by omega : m ≤ φ t)
        exact he ▸ hw t
      have he := cutoff_piece_congr J (Nat.max_eq_left ht)
        (by omega : m + 1 ≤ max (φ t) (m + 1)) ht
      change mulCoordinate i (w t) ∈ J (max (φ t) (m + 1)) ⟨m + 1, by omega⟩
      exact he.symm ▸ hJ (φ t) ⟨m, by omega⟩ (by omega) i _ hu
    · exact ((mulCoordinate (K := ℂ) i).continuous_of_finiteDimensional.tendsto p).comp hl
  · intro m
    have hd : Module.finrank ℂ (I m) = k m := by
      rw [(C m).toLinearEquiv.finrank_map_eq (L m)]
      exact (finrank_span_eq_card (ho₀ m).linearIndependent).trans (Fintype.card_fin _)
    have hq := (I m).finrank_quotient_add_finrank
    have ht : Module.finrank ℂ (HomogPoly (K := ℂ) n m) =
        Fintype.card (OrderedExp n m) := by simp [HomogPoly]
    rw [hd, ht] at hq
    dsimp only [k] at hq
    have := min_le_right r (Fintype.card (OrderedExp n m))
    omega
  · intro m hm p hp β
    obtain ⟨w, hw, hl⟩ := happrox m p hp
    have hz (t : ℕ) : apolarPair (w t) F β = 0 :=
      hAp (max (φ t) m) ⟨m, by omega⟩ hm _ (hw t) β
    have hlim : Tendsto (fun t => apolarPair (w t) F β) atTop
        (nhds (apolarPair p F β)) := by
      unfold apolarPair
      exact tendsto_finsetSum _ fun α _ => (tendsto_pi_nhds.mp hl α).mul_const _
    exact tendsto_nhds_unique hlim (by simpa only [hz] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0)))


/-- Coefficients in one homogeneous degree. -/
noncomputable def fullCoefficient (n m : ℕ) :
    MvPolynomial (Fin n) ℂ →ₗ[ℂ] HomogPoly (K := ℂ) n m where
  toFun f α := f.coeff (expDegToFinsupp α)
  map_add' f g := by ext α; simp
  map_smul' c f := by ext α; simp

private theorem fullCoefficient_decode {n m : ℕ} (p : HomogPoly (K := ℂ) n m) :
    fullCoefficient n m (homogeneousDecode n m p) = p := by
  ext α
  exact coeff_homogeneousDecode p α

private theorem fullCoefficient_decode_ne {n m l : ℕ} (h : m ≠ l)
    (p : HomogPoly (K := ℂ) n l) :
    fullCoefficient n m (homogeneousDecode n l p) = 0 := by
  ext α
  exact coeff_homogeneousDecode_of_degree_ne p _ (by change (∑ i, (α.1 i : ℕ)) ≠ l; rw [α.property]; exact h)

/-- The homogeneous generators of a full coefficient-space ideal. -/
def fullGenerators {n : ℕ} (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    Set (MvPolynomial (Fin n) ℂ) :=
  {f | ∃ m p, p ∈ I m ∧ homogeneousDecode n m p = f}

noncomputable def fullSpan {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m)) :=
  Submodule.span ℂ (fullGenerators I)

private theorem decode_mem_fullSpan {n m : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    {p : HomogPoly (K := ℂ) n m} (hp : p ∈ I m) :
    homogeneousDecode n m p ∈ fullSpan I :=
  Submodule.subset_span ⟨m, p, hp, rfl⟩

private theorem coefficient_mem_of_fullSpan {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    {f : MvPolynomial (Fin n) ℂ} (hf : f ∈ fullSpan I) (m : ℕ) :
    fullCoefficient n m f ∈ I m := by
  induction hf using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨l, p, hp, rfl⟩ := hf
    by_cases h : m = l
    · subst l
      simpa only [fullCoefficient_decode] using hp
    · rw [fullCoefficient_decode_ne h]
      exact (I m).zero_mem
  | zero => simp
  | add f g _ _ hf hg => simpa using (I m).add_mem hf hg
  | smul c f _ hf => simpa using (I m).smul_mem c hf

private theorem coordinate_mem_fullSpan {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) (i : Fin n)
    {f : MvPolynomial (Fin n) ℂ} (hf : f ∈ fullSpan I) :
    X i * f ∈ fullSpan I := by
  induction hf using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨m, p, hp, rfl⟩ := hf
    rw [← SexticEightAndNineBridge.homogeneousDecode_mulCoordinate]
    exact decode_mem_fullSpan I (hI m i p hp)
  | zero => simp
  | add f g _ _ hf hg => simpa only [mul_add] using (fullSpan I).add_mem hf hg
  | smul c f _ hf => simpa only [mul_smul_comm] using (fullSpan I).smul_mem c hf

/-- The polynomial ideal spanned by all homogeneous pieces. -/
noncomputable def fullPolyIdeal {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) : Ideal (MvPolynomial (Fin n) ℂ) where
  __ := fullSpan I
  smul_mem' g f hf := by
    change g * f ∈ fullSpan I
    induction g using MvPolynomial.induction_on with
    | C c => simpa only [← MvPolynomial.smul_eq_C_mul] using (fullSpan I).smul_mem c hf
    | add g h hg hh => simpa only [add_mul] using (fullSpan I).add_mem hg hh
    | mul_X g i hg =>
      simpa only [mul_assoc, mul_left_comm, mul_comm] using
        coordinate_mem_fullSpan I hI i hg

/-- The generated ideal has exactly the prescribed piece in every degree. -/
public theorem fullPolyIdeal_realizes {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) (m : ℕ) (p : HomogPoly (K := ℂ) n m) :
    homogeneousDecode n m p ∈ fullPolyIdeal I hI ↔ p ∈ I m := by
  constructor
  · intro hp
    simpa only [fullCoefficient_decode] using coefficient_mem_of_fullSpan I hp m
  · exact decode_mem_fullSpan I

/-- The construction is the ideal span of the indicated union of images. -/
public theorem fullPolyIdeal_eq_span {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) :
    fullPolyIdeal I hI = Ideal.span (fullGenerators I) := by
  apply le_antisymm
  · change fullSpan I ≤ (Ideal.span (fullGenerators I)).restrictScalars ℂ
    exact Submodule.span_le.mpr (fun _ hf => Ideal.subset_span hf)
  · exact Ideal.span_le.mpr (fun _ hf => Submodule.subset_span hf)

set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp

private theorem decode_fullCoefficient {n : ℕ} (m : ℕ)
    (f : MvPolynomial (Fin n) ℂ) :
    homogeneousDecode n m (fullCoefficient n m f) = homogeneousComponent m f := by
  ext γ
  by_cases h : ∑ i, γ i = m
  · obtain ⟨α, rfl⟩ := exists_expDeg_of_sum γ h
    rw [coeff_homogeneousDecode, coeff_homogeneousComponent]
    simp only [Finsupp.degree_eq_sum, h, ite_true]
    rfl
  · rw [coeff_homogeneousDecode_of_degree_ne _ _ h, coeff_homogeneousComponent]
    simp only [Finsupp.degree_eq_sum]
    simp [h]

/-- Homogeneous components of members stay in the generated ideal. -/
public theorem fullPolyIdeal_homogeneousComponent_mem {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) {f : MvPolynomial (Fin n) ℂ}
    (hf : f ∈ fullPolyIdeal I hI) (m : ℕ) :
    homogeneousComponent m f ∈ fullPolyIdeal I hI := by
  rw [← decode_fullCoefficient]
  exact decode_mem_fullSpan I (coefficient_mem_of_fullSpan I hf m)


/-- True coordinate saturation in the whole polynomial ring. Each coordinate
may initially use a different exponent; finiteness gives a common exponent. -/
noncomputable def coordinateSaturation {n : ℕ} (A : Ideal (MvPolynomial (Fin n) ℂ)) :
    Ideal (MvPolynomial (Fin n) ℂ) where
  carrier := {f | ∀ i : Fin n, ∃ k : ℕ, X i ^ k * f ∈ A}
  zero_mem' := fun _ => ⟨0, by simp⟩
  add_mem' := by
    intro f g hf hg i
    obtain ⟨k, hk⟩ := hf i
    obtain ⟨l, hl⟩ := hg i
    refine ⟨k + l, ?_⟩
    rw [mul_add]
    apply A.add_mem
    · simpa only [pow_add, mul_assoc, mul_comm (X i ^ k)] using A.mul_mem_left (X i ^ l) hk
    · simpa only [pow_add, mul_assoc] using A.mul_mem_left (X i ^ k) hl
  smul_mem' := by
    intro g f hf i
    obtain ⟨k, hk⟩ := hf i
    exact ⟨k, by simpa only [smul_eq_mul, mul_left_comm] using A.mul_mem_left g hk⟩

/-- Saturation contains the original ideal. -/
public theorem le_coordinateSaturation {n : ℕ} (A : Ideal (MvPolynomial (Fin n) ℂ)) :
    A ≤ coordinateSaturation A := by
  intro f hf i
  exact ⟨0, by simpa using hf⟩

/-- Saturation is coordinate-saturated, without a degree cutoff. -/
public theorem coordinateSaturation_saturated {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) : IsCoordinateSaturated (coordinateSaturation A) := by
  intro f hf i
  obtain ⟨k, hk⟩ := hf i
  obtain ⟨l, hl⟩ := hk i
  exact ⟨l + k, by simpa only [pow_add, mul_assoc] using hl⟩

/-- The per-coordinate definition is equivalent to one common exponent. -/
public theorem mem_coordinateSaturation_iff {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (f : MvPolynomial (Fin n) ℂ) :
    f ∈ coordinateSaturation A ↔ ∃ k : ℕ, ∀ i : Fin n, X i ^ k * f ∈ A := by
  classical
  constructor
  · intro hf
    choose k hk using hf
    refine ⟨Finset.univ.sup k, fun i => ?_⟩
    obtain ⟨l, hl⟩ := Nat.exists_eq_add_of_le (Finset.le_sup (f := k) (Finset.mem_univ i))
    rw [hl, pow_add, mul_comm (X i ^ k i), mul_assoc]
    exact A.mul_mem_left _ (hk i)
  · rintro ⟨k, hk⟩ i
    exact ⟨k, hk i⟩

private theorem homogeneousComponent_X_pow_mul {n : ℕ} (i : Fin n) (k m : ℕ)
    (f : MvPolynomial (Fin n) ℂ) :
    homogeneousComponent (m + k) (X i ^ k * f) =
      X i ^ k * homogeneousComponent m f := by
  rw [mul_comm (X i ^ k), mul_comm (X i ^ k)]
  change weightedHomogeneousComponent (1 : Fin n → ℕ) (m + k) (f * X i ^ k) = _
  rw [weightedHomogeneousComponent_mul_of_isWeightedHomogeneous_right
    (isHomogeneous_X_pow i k) (by omega : k ≤ m + k), Nat.add_sub_cancel]
  rfl

/-- True coordinate saturation preserves homogeneity. -/
public theorem coordinateSaturation_homogeneousComponent_mem {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (hA : ∀ f ∈ A, ∀ m, homogeneousComponent m f ∈ A)
    {f : MvPolynomial (Fin n) ℂ} (hf : f ∈ coordinateSaturation A) (m : ℕ) :
    homogeneousComponent m f ∈ coordinateSaturation A := by
  intro i
  obtain ⟨k, hk⟩ := hf i
  refine ⟨k, ?_⟩
  rw [← homogeneousComponent_X_pow_mul]
  exact hA _ hk (m + k)

/-- Hilbert's basis theorem applies to the actual saturated polynomial ideal. -/
public theorem coordinateSaturation_fg {n : ℕ} (A : Ideal (MvPolynomial (Fin n) ℂ)) :
    (coordinateSaturation A).FG := IsNoetherian.noetherian _


/-- Noetherianity supplies one exponent for every member of the saturation,
not merely an exponent chosen separately for each polynomial. -/
public theorem exists_coordinateSaturation_uniform_exponent {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) :
    ∃ k : ℕ, ∀ f ∈ coordinateSaturation A, ∀ i : Fin n, X i ^ k * f ∈ A := by
  classical
  obtain ⟨s, hs⟩ := coordinateSaturation_fg A
  have hm (g : s) : g.val ∈ coordinateSaturation A := by
    rw [← hs]
    exact Ideal.subset_span g.property
  choose k hk using fun g : s => (mem_coordinateSaturation_iff A g.val).mp (hm g)
  let K := Finset.univ.sup k
  have hgen (g : s) (i : Fin n) : X i ^ K * g.val ∈ A := by
    obtain ⟨l, hl⟩ := Nat.exists_eq_add_of_le (Finset.le_sup (f := k) (Finset.mem_univ g))
    change X i ^ (Finset.univ.sup k) * g.val ∈ A
    rw [hl, pow_add, mul_comm (X i ^ k g), mul_assoc]
    exact A.mul_mem_left _ (hk g i)
  refine ⟨K, fun f hf => ?_⟩
  rw [← hs] at hf
  induction hf using Submodule.span_induction with
  | mem f hf => exact hgen ⟨f, hf⟩
  | zero => intro i; simp
  | add f g _ _ hf hg => intro i; simpa only [mul_add] using A.add_mem (hf i) (hg i)
  | smul g f _ hf =>
    intro i
    simpa only [smul_eq_mul, mul_left_comm] using A.mul_mem_left g (hf i)

attribute [local instance] MvPolynomial.gradedAlgebra

private theorem ideal_isHomogeneous_of_components {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (hA : ∀ f ∈ A, ∀ m, homogeneousComponent m f ∈ A) :
    A.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ) := by
  intro m f hf
  change (MvPolynomial.decomposition.decompose' f m : MvPolynomial (Fin n) ℂ) ∈ A
  rw [MvPolynomial.decomposition.decompose'_apply]
  exact hA f hf m

/-- Homogeneity in Mathlib's graded-algebra interface. -/
public theorem fullPolyIdeal_isHomogeneous {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) :
    (fullPolyIdeal I hI).IsHomogeneous (homogeneousSubmodule (Fin n) ℂ) :=
  ideal_isHomogeneous_of_components _ (fun _ hf m =>
    fullPolyIdeal_homogeneousComponent_mem I hI hf m)

/-- Saturation preserves Mathlib's homogeneous-ideal predicate. -/
public theorem coordinateSaturation_isHomogeneous {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (hA : A.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ)) :
    (coordinateSaturation A).IsHomogeneous (homogeneousSubmodule (Fin n) ℂ) := by
  apply ideal_isHomogeneous_of_components
  intro f hf m
  exact coordinateSaturation_homogeneousComponent_mem A
    (fun _ hg l => homogeneousComponent_mem_of_mem hA hg l) hf m

/-- Every finite restriction of the original full ideal is realized by the
same polynomial ideal. -/
public theorem fullPolyIdeal_realizes_cutoff {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) (N : ℕ) :
    SexticEightAndNineBridge.Realizes (fullPolyIdeal I hI)
      (fun m : Fin (N + 1) => I m.val) :=
  fun m p => (fullPolyIdeal_realizes I hI m.val p).symm

/-- The degree piece of a polynomial ideal in homogeneous coefficient coordinates. -/
noncomputable def polyIdealPiece {n : ℕ} (A : Ideal (MvPolynomial (Fin n) ℂ)) (m : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n m) :=
  (A.restrictScalars ℂ).comap (homogeneousDecode n m)

/-- Enlarging a polynomial ideal can only decrease its homogeneous Hilbert function. -/
public theorem saturated_piece_finrank_le {n : ℕ}
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (hI : IsFullGradedIdeal I) (m : ℕ) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸
      polyIdealPiece (coordinateSaturation (fullPolyIdeal I hI)) m) ≤
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ I m) := by
  have hle : I m ≤ polyIdealPiece (coordinateSaturation (fullPolyIdeal I hI)) m := by
    intro p hp
    exact le_coordinateSaturation _ ((fullPolyIdeal_realizes I hI m p).mpr hp)
  have hd := Submodule.finrank_mono hle
  have hq := (I m).finrank_quotient_add_finrank
  have hs := (polyIdealPiece (coordinateSaturation (fullPolyIdeal I hI)) m).finrank_quotient_add_finrank
  omega

/-- A full border-apolar ideal has a genuine homogeneous polynomial realization
and a homogeneous coordinate saturation with Hilbert function bounded by `r`.
One diagonal quadric is regular in the entire saturated quotient. Saturation
is not asserted to preserve apolar containment in the low degrees. -/
public theorem exists_saturated_borderApolar_polyIdeal {n d r : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
      (_hI : IsFullGradedIdeal I) (A A_sat : Ideal (MvPolynomial (Fin n) ℂ)),
      A = Ideal.span (fullGenerators I) ∧
      (∀ m p, homogeneousDecode n m p ∈ A ↔ p ∈ I m) ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ I m) =
        min r (Fintype.card (OrderedExp n m))) ∧
      (∀ m (_hm : m ≤ d) p, p ∈ I m →
        ∀ β : OrderedExp n (d - m), apolarPair p F β = 0) ∧
      (∀ f ∈ A, ∀ m, homogeneousComponent m f ∈ A) ∧
      A.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ) ∧
      A_sat = coordinateSaturation A ∧ A ≤ A_sat ∧ IsCoordinateSaturated A_sat ∧
      (∀ f ∈ A_sat, ∀ m, homogeneousComponent m f ∈ A_sat) ∧
      A_sat.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ) ∧ A_sat.FG ∧
      (∃ k : ℕ, ∀ f ∈ A_sat, ∀ i : Fin n, X i ^ k * f ∈ A) ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ polyIdealPiece A_sat m) ≤ r) ∧
      ∃ c : Fin n → ℂ, ∀ f, diagonalQuadric c * f ∈ A_sat → f ∈ A_sat := by
  obtain ⟨I, hI, hH, hAp⟩ := exists_full_graded_borderApolar_ideal hF
  let A := fullPolyIdeal I hI
  let A_sat := coordinateSaturation A
  have hA : ∀ f ∈ A, ∀ m, homogeneousComponent m f ∈ A :=
    fun _ hf m => fullPolyIdeal_homogeneousComponent_mem I hI hf m
  refine ⟨I, hI, A, A_sat, fullPolyIdeal_eq_span I hI, fullPolyIdeal_realizes I hI,
    hH, hAp, hA, fullPolyIdeal_isHomogeneous I hI, rfl,
    le_coordinateSaturation A, coordinateSaturation_saturated A,
    fun _ hf m => coordinateSaturation_homogeneousComponent_mem A hA hf m,
    coordinateSaturation_isHomogeneous A (fullPolyIdeal_isHomogeneous I hI),
    coordinateSaturation_fg A, exists_coordinateSaturation_uniform_exponent A, ?_, ?_⟩
  · intro m
    exact (saturated_piece_finrank_le I hI m).trans ((hH m).le.trans (min_le_left _ _))
  · exact exists_regular_diagQuadric_of_saturated A_sat (coordinateSaturation_saturated A)

end WaringEsymm4.BorderApolarity
