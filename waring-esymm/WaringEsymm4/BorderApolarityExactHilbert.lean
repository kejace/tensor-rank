module

public import WaringEsymm4.BorderApolarityFromDecomp
public import Mathlib.Algebra.MvPolynomial.Funext
public import WaringEsymm4.BorderRemovalCubicFinal

/-!
# Exact generic Hilbert function in weak border apolarity

Polynomial avoidance on arbitrarily small boxes gives simultaneous full rank
by adding points. Perturbations preserve the limiting Waring sum. Compact
orthonormal frames then preserve the exact kernel dimensions, multiplication,
and apolar containment. Initial degeneration is applied to the actual
intersection with the coordinate square ideal `Q`.
-/

@[expose] public section
namespace WaringEsymm4.BorderApolarity
open Filter Topology MvPolynomial

private theorem avoid_polynomial {n : ℕ} (P : MvPolynomial (Fin n) ℂ)
    (hP : P ≠ 0) (v : Fin n → ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : Fin n → ℂ, dist w v < ε ∧ eval w P ≠ 0 := by
  classical
  by_contra! h
  apply hP
  apply MvPolynomial.funext_set (fun i => Metric.ball (v i) ε)
    (fun i => infinite_of_mem_nhds (v i) (Metric.ball_mem_nhds _ hε))
  intro x hx
  simp only [map_zero]
  apply h
  apply (dist_pi_lt_iff hε).mpr
  intro i
  exact hx i (Set.mem_univ i)

private theorem eval_decode {n m : ℕ} (p : HomogPoly (K := ℂ) n m)
    (v : Fin n → ℂ) :
    eval v (homogeneousDecode n m p) = pointEvaluation (fun _ : Fin 1 => v) p 0 := by
  classical
  simp [OrderedExp, homogeneousDecode, pointEvaluation, eval_monomial, Finsupp.prod_fintype,
    expDegToFinsupp]
  rfl

private theorem pointIdeal_snoc_le {n m r : ℕ} (a : Fin r → Fin n → ℂ)
    (v : Fin n → ℂ) :
    pointIdeal (m := m) (Fin.snoc a v) ≤ pointIdeal a := by
  intro p hp
  ext j
  simpa [pointEvaluation] using congrFun hp j.castSucc

private theorem pointIdeal_snoc_drop {n m r : ℕ} (a : Fin r → Fin n → ℂ)
    (v : Fin n → ℂ) (p : HomogPoly (K := ℂ) n m)
    (hp : p ∈ pointIdeal a) (hne : eval v (homogeneousDecode n m p) ≠ 0) :
    Module.finrank ℂ (pointIdeal (m := m) (Fin.snoc a v)) + 1 =
      Module.finrank ℂ (pointIdeal (m := m) a) := by
  classical
  let U := pointIdeal (m := m) a
  let V := pointIdeal (m := m) (Fin.snoc a v)
  let f := ((LinearMap.proj (0 : Fin 1)).comp
    (pointEvaluation (m := m) (fun _ : Fin 1 => v))).comp U.subtype
  have hf : Function.Surjective f := by
    intro z
    refine ⟨(z / eval v (homogeneousDecode n m p)) • (⟨p, hp⟩ : U), ?_⟩
    rw [map_smul]
    change (z / eval v (homogeneousDecode n m p)) *
      pointEvaluation (fun _ : Fin 1 => v) p 0 = z
    rw [← eval_decode, div_mul_cancel₀ z hne]
  have hk : LinearMap.ker f = V.comap U.subtype := by
    ext q
    change f q = 0 ↔ pointEvaluation (Fin.snoc a v) q.val = 0
    constructor
    · intro h
      ext i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · simpa [f, pointEvaluation] using h
      · simpa [pointEvaluation] using congrFun q.property j
    · intro h
      simpa [f, pointEvaluation] using congrFun h (Fin.last r)
  have hd := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hf, finrank_top, Module.finrank_self, hk,
    (Submodule.comapSubtypeEquivOfLe (pointIdeal_snoc_le (m := m) a v)).finrank_eq] at hd
  simpa [U, Nat.add_comm] using hd

/-- Arbitrarily small perturbations simultaneously have maximal evaluation rank
in every degree through the requested truncation. The proof adds points, avoiding
one nonzero kernel polynomial for each unfinished degree at every step. -/
public theorem exists_nearby_fullRank_eval_points (n r D : ℕ)
    (v : Fin r → Fin n → ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : Fin r → Fin n → ℂ, (∀ j, dist (w j) (v j) < ε) ∧
      ∀ m : Fin (D + 1), Module.finrank ℂ (pointIdeal (m := m.val) w) =
        Fintype.card (OrderedExp n m.val) - min r (Fintype.card (OrderedExp n m.val)) := by
  classical
  induction r with
  | zero =>
    refine ⟨v, fun j => Fin.elim0 j, fun m => ?_⟩
    have htop : pointIdeal (m := m.val) v = ⊤ := by
      ext p
      simp [pointIdeal, LinearMap.mem_ker, _root_.funext_iff]
    rw [htop, finrank_top]
    simp [HomogPoly]
  | succ r ih =>
    obtain ⟨a, ha, hd⟩ := ih (fun j => v j.castSucc)
    let J := {m : Fin (D + 1) // r < Fintype.card (OrderedExp n m.val)}
    have hex (m : J) : ∃ p : HomogPoly (K := ℂ) n m.val.val,
        p ∈ pointIdeal a ∧ p ≠ 0 := by
      apply Submodule.exists_mem_ne_zero_of_ne_bot
      apply Submodule.one_le_finrank_iff.mp
      rw [hd]
      have := m.property
      omega
    choose p hp hp0 using hex
    have hP (m : J) : homogeneousDecode n m.val.val (p m) ≠ 0 := by
      intro h
      apply hp0 m
      funext α
      have hc := congrArg (fun P : MvPolynomial (Fin n) ℂ =>
        P.coeff (expDegToFinsupp α)) h
      exact (coeff_homogeneousDecode (p m) α).symm.trans (by simpa using hc)
    obtain ⟨b, hb, hprod⟩ := avoid_polynomial
      (∏ m : J, homogeneousDecode n m.val.val (p m))
      (Finset.prod_ne_zero_iff.mpr (fun m _ => hP m)) (v (Fin.last r)) hε
    have hn (m : J) : eval b (homogeneousDecode n m.val.val (p m)) ≠ 0 := by
      rw [map_prod] at hprod
      exact Finset.prod_ne_zero_iff.mp hprod m (Finset.mem_univ m)
    refine ⟨Fin.snoc a b, ?_, fun m => ?_⟩
    · intro j
      refine Fin.lastCases ?_ (fun i => ?_) j
      · simpa using hb
      · simpa using ha i
    · by_cases hm : r < Fintype.card (OrderedExp n m.val)
      · have hdrop := pointIdeal_snoc_drop a b (p ⟨m, hm⟩) (hp ⟨m, hm⟩) (hn ⟨m, hm⟩)
        have hdim := hd m
        change Module.finrank ℂ (pointIdeal (m := m.val) (Fin.snoc a b)) + 1 =
          Module.finrank ℂ (pointIdeal (m := m.val) a) at hdrop
        omega
      · have hle := Submodule.finrank_mono (pointIdeal_snoc_le (m := m.val) a b)
        have hdim := hd m
        omega

private theorem continuous_waring_coefficient (n d r : ℕ) (γ : Fin n →₀ ℕ) :
    Continuous (fun a : Fin r → Fin n → ℂ =>
      (∑ j, linearForm (a j) ^ d).coeff γ) := by
  classical
  simp only [coeff_sum]
  apply continuous_finsetSum
  intro j _
  by_cases hγ : (∑ i, γ i) = d
  · have hc (a : Fin r → Fin n → ℂ) :
        (linearForm (a j) ^ d).coeff γ =
          ((d.factorial : ℂ) * ∏ i, a j i ^ γ i) / ∏ i, ((γ i).factorial : ℂ) := by
      apply (eq_div_iff (Finset.prod_ne_zero_iff.mpr (fun i _ => Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)))).mpr
      simpa [mul_comm] using factorial_mul_coeff_linearForm_pow (a j) d γ hγ
    simp_rw [hc]
    fun_prop
  · simpa only [coeff_linearForm_pow_eq_zero_of_sum_ne _ _ _ hγ] using
      (continuous_const : Continuous (fun _ : Fin r → Fin n → ℂ => (0 : ℂ)))

private theorem exists_generic_approximants {n d r D : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ a : ℕ → Fin r → Fin n → ℂ,
      (∀ γ, Tendsto (fun k => (∑ j, linearForm (a k j) ^ d).coeff γ)
        atTop (nhds (F.coeff γ))) ∧
      (∀ k (m : Fin (D + 1)), Module.finrank ℂ (pointIdeal (m := m.val) (a k)) =
        Fintype.card (OrderedExp n m.val) - min r (Fintype.card (OrderedExp n m.val))) := by
  classical
  obtain ⟨a, ha⟩ := hF
  change ∀ γ, Tendsto (fun k => (∑ j, linearForm (a k j) ^ d).coeff γ)
    atTop (nhds (F.coeff γ)) at ha
  let S (v : Fin r → Fin n → ℂ) (α : ExpDeg n d) :=
    (∑ j, linearForm (v j) ^ d).coeff (expDegToFinsupp α)
  have hS : Continuous S := continuous_pi (fun α =>
    continuous_waring_coefficient n d r (expDegToFinsupp α))
  have hex (k : ℕ) : ∃ b : Fin r → Fin n → ℂ,
      dist (S b) (S (a k)) < 1 / ((k : ℝ) + 1) ∧
      ∀ m : Fin (D + 1), Module.finrank ℂ (pointIdeal (m := m.val) b) =
        Fintype.card (OrderedExp n m.val) - min r (Fintype.card (OrderedExp n m.val)) := by
    obtain ⟨δ, hδ, hdist⟩ := Metric.continuousAt_iff.mp (hS.continuousAt (x := a k))
      (1 / ((k : ℝ) + 1)) (by positivity)
    obtain ⟨b, hb, hr⟩ := exists_nearby_fullRank_eval_points n r D (a k) hδ
    exact ⟨b, hdist ((dist_pi_lt_iff hδ).mpr hb), hr⟩
  choose b hb hr using hex
  have hdist : Tendsto (fun k => dist (S (b k)) (S (a k))) atTop (nhds 0) :=
    squeeze_zero (fun _ => dist_nonneg) (fun k => (hb k).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨b, ?_, hr⟩
  intro γ
  by_cases hγ : (∑ i, γ i) = d
  · let α : ExpDeg n d := ⟨fun i => ⟨γ i, by
        have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (γ j))
          (Finset.mem_univ i)
        omega⟩, hγ⟩
    have hα : expDegToFinsupp α = γ := by ext i; rfl
    have ht : Tendsto (fun k => S (a k)) atTop
        (nhds (fun α : ExpDeg n d => F.coeff (expDegToFinsupp α))) :=
      tendsto_pi_nhds.mpr (fun α => ha _)
    have hbt : Tendsto (fun k => S (b k)) atTop
        (nhds (fun α : ExpDeg n d => F.coeff (expDegToFinsupp α))) :=
      ht.congr_dist (by simpa only [dist_comm] using hdist)
    have := tendsto_pi_nhds.mp hbt α
    simpa only [S, hα] using this
  · have hz (v : Fin r → Fin n → ℂ) : (∑ j, linearForm (v j) ^ d).coeff γ = 0 := by
      simp [coeff_linearForm_pow_eq_zero_of_sum_ne _ _ _ hγ]
    have hF0 : F.coeff γ = 0 := tendsto_nhds_unique (ha γ)
      (by simpa only [hz] using
        (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0)))
    simpa only [hz, hF0] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℂ)) atTop (nhds 0))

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

/-- Weak border apolarity with the generic Hilbert function in every degree
of an arbitrary finite truncation. -/
public theorem exists_exactHilbert_borderApolar_ideal {n d r D : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) =
        min r (Fintype.card (OrderedExp n m.val))) ∧
      (∀ m (_hm : m.val ≤ d) p, p ∈ I m →
        ∀ β : OrderedExp n (d - m.val), apolarPair p F β = 0) := by
  classical
  obtain ⟨a, ha, har⟩ := exists_generic_approximants (D := D) hF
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
    have hdimE := (Submodule.comap_equiv_self_of_inj_of_le
      (f := (C m).toLinearMap) (p := pointIdeal (m := m.val) (a (φ 0)))
      (C m).injective (by rw [LinearMap.range_eq_top.mpr (C m).surjective]; exact le_top)).finrank_eq
    change Module.finrank ℂ (E (φ 0) m) =
      Module.finrank ℂ (pointIdeal (m := m.val) (a (φ 0))) at hdimE
    have hdimI : Module.finrank ℂ (I m) = Module.finrank ℂ (L m) :=
      (C m).toLinearEquiv.finrank_map_eq (L m)
    have htotal : Module.finrank ℂ (HomogPoly (K := ℂ) n m.val) =
        Fintype.card (OrderedExp n m.val) := by simp [HomogPoly]
    have hquot := (I m).finrank_quotient_add_finrank
    rw [hdimI, hd₀ m, htotal] at hquot
    have hsource := hd 0 m
    rw [hdimE, har] at hsource
    omega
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

/-- Initial monomial degeneration of the actual intersection with `Q`,
retaining the exact ambient Hilbert function and the exact intersection dimensions. -/
public theorem exists_exactHilbert_initial_Q_monomial_ideal {n d r D : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (hF : HasBorderWaringDecompℂ d r F) :
    ∃ (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
      (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) =
        min r (Fintype.card (OrderedExp n m.val))) ∧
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
  obtain ⟨I, hI, hr, ha⟩ := exists_exactHilbert_borderApolar_ideal (D := D) hF
  obtain ⟨L, hL⟩ := exists_initial_Q_monomial_ideal_of_graded I hI
    (fun m => (hr m).le.trans (Nat.min_le_left _ _))
  exact ⟨I, L, hI, hr, ha, hL⟩


end WaringEsymm4.BorderApolarity
