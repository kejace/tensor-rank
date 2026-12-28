module

public import WaringEsymm4.BorderApolarityExtraction
public import WaringEsymm4.BorderRank

/-!
# Border-apolar ideals from convergent Waring decompositions

The degree pieces are kernels of evaluation at the approximating points. Their
quotients inject into the space of functions on the list of `r` points; repeated
points and zero points require no separate assumptions.

Simultaneous orthonormal frames give a common subsequence in every degree up to
`D`. Finite linear combinations approximate every vector in the limiting span.
Conversely, the orthonormal reconstruction identity proves that any convergent
sequence of vectors in the moving spans belongs to the limiting span.

These two facts transfer multiplication by variables. The multinomial identity
and coefficientwise convergence transfer the full apolar contraction. Finally,
the initial indices of the actual intersection with `Q` give the monomial ideal
and its exact quotient dimensions.
-/

@[expose] public section
namespace WaringEsymm4.BorderApolarity
open Filter Topology MvPolynomial

/-- Evaluation of homogeneous coefficient vectors at a list of points. -/
noncomputable def pointEvaluation {n m r : ℕ} (a : Fin r → Fin n → ℂ) :
    HomogPoly (K := ℂ) n m →ₗ[ℂ] (Fin r → ℂ) where
  toFun p j := ∑ α, p α * ∏ i, a j i ^ (α.1 i : ℕ)
  map_add' p q := by ext j; simp [add_mul, Finset.sum_add_distrib]
  map_smul' c p := by ext j; simp [Finset.mul_sum, mul_assoc]

/-- The homogeneous vanishing space of a finite list of points. -/
noncomputable def pointIdeal {n m r : ℕ} (a : Fin r → Fin n → ℂ) :=
  LinearMap.ker (pointEvaluation (m := m) a)

private theorem pointIdeal_codim {n m r : ℕ} (a : Fin r → Fin n → ℂ) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ pointIdeal a) ≤ r := by
  unfold pointIdeal
  rw [LinearEquiv.finrank_eq (pointEvaluation (m := m) a).quotKerEquivRange]
  simpa using (Submodule.finrank_le (pointEvaluation (m := m) a).range)

private theorem eval_mul {n m r : ℕ} (a : Fin r → Fin n → ℂ)
    (i : Fin n) (p : HomogPoly (K := ℂ) n m) (j : Fin r) :
    pointEvaluation a (mulCoordinate i p) j = a j i * pointEvaluation a p j := by
  classical
  simp only [pointEvaluation, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate,
    Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  simp only [mulExponent, pow_add, Finset.prod_mul_distrib]
  simp [Finset.mul_sum, mul_comm, mul_left_comm]

private theorem pointIdeal_mul {n m r : ℕ} (a : Fin r → Fin n → ℂ)
    (i : Fin n) (p : HomogPoly (K := ℂ) n m) (hp : p ∈ pointIdeal a) :
    mulCoordinate i p ∈ pointIdeal a := by
  ext j
  rw [eval_mul]
  have h := congrFun hp j
  simp only [Pi.zero_apply] at h
  simp only [h, mul_zero, Pi.zero_apply]

/-- Full factorial-weighted contraction, tested against every complementary monomial.
Its vanishing is equivalent to vanishing of the degree `m` differential operator. -/
noncomputable def apolarPair {n m q : ℕ} (p : HomogPoly (K := ℂ) n m)
    (F : MvPolynomial (Fin n) ℂ) (β : OrderedExp n q) : ℂ :=
  ∑ α, p α * ((∏ i, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
    F.coeff (expDegToFinsupp α + expDegToFinsupp β))

private theorem pointIdeal_apolar {n m q r : ℕ} (a : Fin r → Fin n → ℂ)
    (p : HomogPoly (K := ℂ) n m) (hp : p ∈ pointIdeal a)
    (β : OrderedExp n q) :
    apolarPair p (∑ j, linearForm (a j) ^ (m + q)) β = 0 := by
  classical
  simp only [HomogPoly, OrderedExp] at *
  have hpow (j : Fin r) (α : OrderedExp n m) :=
    factorial_mul_coeff_linearForm_pow (a j) (m + q)
      (expDegToFinsupp α + expDegToFinsupp β) (by
        change (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = m + q
        rw [Finset.sum_add_distrib, α.2, β.2])
  change ∀ j α, (∏ i, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
    (linearForm (a j) ^ (m + q)).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    ((m + q).factorial : ℂ) * ∏ i, a j i ^ ((α.1 i : ℕ) + (β.1 i : ℕ)) at hpow
  simp only [pow_add, Finset.prod_mul_distrib] at hpow
  simp only [apolarPair, coeff_sum, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro j _
  simp only [pow_add]
  dsimp only [OrderedExp]
  simp_rw [hpow j]
  have h := congrFun hp j
  change (∑ α, p α * ∏ i, a j i ^ (α.1 i : ℕ)) = 0 at h
  calc
    _ = (∑ α, p α * ∏ i, a j i ^ (α.1 i : ℕ)) *
        ((m + q).factorial : ℂ) * ∏ i, a j i ^ (β.1 i : ℕ) := by
      dsimp only [OrderedExp]
      simp [Finset.sum_mul, Finset.mul_sum, mul_comm, mul_left_comm, mul_assoc]
    _ = 0 := by rw [h]; simp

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

/-- A border decomposition supplies compatible apolar pieces in every degree up
through an arbitrary truncation, each of codimension at most the border length. -/
public theorem exists_graded_borderApolar_ideal {n d r D : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r) ∧
      (∀ m (_hm : m.val ≤ d) p, p ∈ I m →
        ∀ β : OrderedExp n (d - m.val), apolarPair p F β = 0) := by
  classical
  obtain ⟨a, ha⟩ := hF
  let C (m : Fin (D + 1)) : EuclideanSpace ℂ (OrderedExp n m.val) ≃L[ℂ]
      HomogPoly (K := ℂ) n m.val :=
    (WithLp.linearEquiv 2 ℂ (OrderedExp n m.val → ℂ)).toContinuousLinearEquiv
  let E (t : ℕ) (m : Fin (D + 1)) :=
    (pointIdeal (m := m.val) (a t)).comap (C m).toLinearMap
  obtain ⟨k, e, e₀, φ, hφ, ho, hs, he, ho₀, hd, hd₀⟩ :=
    exists_simultaneous_limit_frames E
  let L (m : Fin (D + 1)) := Submodule.span ℂ (Set.range (e₀ m))
  let I (m : Fin (D + 1)) := (L m).map (C m).toLinearMap
  have hec (m : Fin (D + 1)) (i : Fin (k m)) :
      Tendsto (fun t => e t m i) atTop (nhds (e₀ m i)) :=
    tendsto_pi_nhds.mp (tendsto_pi_nhds.mp he m) i
  have happrox (m : Fin (D + 1)) (p : HomogPoly (K := ℂ) n m.val)
      (hp : p ∈ I m) :
      ∃ w : ℕ → HomogPoly (K := ℂ) n m.val,
        (∀ t, w t ∈ pointIdeal (a (φ t))) ∧ Tendsto w atTop (nhds p) := by
    obtain ⟨v, hv, rfl⟩ := hp
    obtain ⟨w, hw, hl⟩ := frame_approx (fun t => e t m) (e₀ m) (hec m) v hv
    refine ⟨fun t => C m (w t), ?_, ((C m).continuous.tendsto v).comp hl⟩
    intro t
    change w t ∈ E (φ t) m
    rw [← hs t m]
    exact hw t
  have hclosed (m : Fin (D + 1))
      (w : ℕ → HomogPoly (K := ℂ) n m.val) (p : HomogPoly (K := ℂ) n m.val)
      (hw : ∀ t, w t ∈ pointIdeal (a (φ t))) (hl : Tendsto w atTop (nhds p)) :
      p ∈ I m := by
    refine ⟨(C m).symm p, ?_, (C m).apply_symm_apply p⟩
    apply frame_closed (fun t => e t m) (e₀ m) (fun t => ho t m) (hec m)
      (fun t => (C m).symm (w t)) ((C m).symm p)
    · intro t
      rw [hs t m]
      change C m ((C m).symm (w t)) ∈ pointIdeal (a (φ t))
      simpa using hw t
    · exact ((C m).symm.continuous.tendsto p).comp hl
  refine ⟨I, ?_, ?_, ?_⟩
  · intro m hm i p hp
    obtain ⟨w, hw, hl⟩ := happrox m p hp
    apply hclosed ⟨m.val + 1, by omega⟩ (fun t => mulCoordinate i (w t))
      (mulCoordinate i p) (fun t => pointIdeal_mul _ i _ (hw t))
    exact ((mulCoordinate (K := ℂ) i).continuous_of_finiteDimensional.tendsto p).comp hl
  · intro m
    have hcod : Module.finrank ℂ (EuclideanSpace ℂ (OrderedExp n m.val) ⧸
        E (φ 0) m) ≤ r := by
      have eqv := Submodule.Quotient.equiv (E (φ 0) m)
        (pointIdeal (m := m.val) (a (φ 0))) (C m).toLinearEquiv
        (Submodule.map_comap_eq_of_surjective (C m).surjective _)
      rw [eqv.finrank_eq]
      exact pointIdeal_codim _
    have eqv := Submodule.Quotient.equiv (L m) (I m) (C m).toLinearEquiv rfl
    rw [← eqv.finrank_eq]
    exact limit_frame_codimension_le (E (φ 0) m) (e₀ m) (ho₀ m)
      (by simpa using hd 0 m) r hcod
  · intro m hm p hp β
    obtain ⟨w, hw, hl⟩ := happrox m p hp
    let Fs (t : ℕ) := ∑ j, linearForm (a (φ t) j) ^ d
    have hzero (t : ℕ) : apolarPair (w t) (Fs t) β = 0 := by
      have h := pointIdeal_apolar (a (φ t)) (w t) (hw t) β
      simpa only [Nat.add_sub_of_le hm] using h
    have hlim : Tendsto (fun t => apolarPair (w t) (Fs t) β) atTop
        (nhds (apolarPair p F β)) := by
      unfold apolarPair
      apply tendsto_finsetSum
      intro α _
      exact (tendsto_pi_nhds.mp hl α).mul
        (((ha (expDegToFinsupp α + expDegToFinsupp β)).comp hφ.tendsto_atTop).const_mul _)
    exact tendsto_nhds_unique hlim (by simpa only [hzero] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0)))

/-- Initial degeneration of the actual intersection of the extracted ideal
with `Q`, retaining both apolarity and the exact quotient Hilbert values. -/
public theorem exists_initial_Q_monomial_ideal {n d r D : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
      (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r) ∧
      (∀ m (_hm : m.val ≤ d) p, p ∈ I m →
        ∀ β : OrderedExp n (d - m.val), apolarPair p F β = 0) ∧
      (∀ m, L m ⊆ Q_monoms n m.val) ∧
      (∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
        (a : OrderedExp n m.val), a ∈ L m →
        mulExponent i a ∈ L ⟨m.val + 1, by omega⟩) ∧
      (∀ m, (L m).card = Module.finrank ℂ (I m ⊓ Q (K := ℂ) n m.val :
        Submodule ℂ (HomogPoly (K := ℂ) n m.val))) ∧
      (∀ m, (Q_monoms n m.val \ L m).card =
        Module.finrank ℂ (Q (K := ℂ) n m.val ⧸
          coordinateIntersection (I m) (Q_monoms n m.val))) ∧
      (∀ m, (Q_monoms n m.val \ L m).card ≤ r) := by
  obtain ⟨I, hI, hr, ha⟩ := exists_graded_borderApolar_ideal (D := D) hF
  obtain ⟨L, hL⟩ := exists_initial_Q_monomial_ideal_of_graded I hI hr
  exact ⟨I, L, hI, hr, ha, hL⟩


end WaringEsymm4.BorderApolarity
