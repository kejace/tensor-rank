module

public import Maxrank444.Real.TheoremQQuartic4RLine
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Basic.Complex.Basic
import Maxrank444.Real.IdenticallySingularReal444
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Tactic

/-!
# Real Quartic Determinant Polynomial Factorization and Branch Dispatch

Formalizes the complete real quartic determinant factorization and exhaustive
5-way branch dispatch for an arbitrary `T : Tensor3 ℝ 4 4 4`:

1. `detPoly T : MvPolynomial (Fin 4) ℝ`, its degree-4 homogeneity
   (`detPoly_isHomogeneous`), and evaluation identity (`eval_detPoly`).
2. `irreducible_map_ofReal_of_signChanging`: a real-irreducible sign-changing
   polynomial in `ℝ[x₀, x₁, x₂, x₃]` remains irreducible in `ℂ[x₀, x₁, x₂, x₃]`.
3. Spectral inertia classification (`HasInertia`) for real symmetric `4 × 4`
   matrices, splitting rank-2 indefinite quadrics into real linear factors and
   isolating Leaf R signatures `(3, 1)`, `(2, 2)`, `(2, 1, 0)` with
   `H.rank ∈ {2, 3, 4}`.
4. `real_quartic_exhaustion_dispatch`: exhaustive 5-way dispatch into
   `HasRankLe T 8`, `IsSemidefiniteDet T`, `IsLeafRDet T`, `IsLeafCDet T`, or
   `IsNonConicalIrredNo4RDet T`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix

/-! ### Section 1: Determinant polynomial `detPoly` -/

/-- The symbolic homogeneous quartic determinant polynomial of `T : Tensor3 ℝ 4 4 4`. -/
def detPoly (T : Tensor3 ℝ 4 4 4) : MvPolynomial (Fin 4) ℝ :=
  (∑ i : Fin 4, (MvPolynomial.X i : MvPolynomial (Fin 4) ℝ) • (T i).map MvPolynomial.C).det

/-- `detPoly T` is homogeneous of degree `4`. -/
theorem detPoly_isHomogeneous (T : Tensor3 ℝ 4 4 4) :
    (detPoly T).IsHomogeneous 4 := by
  let M : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) :=
    ∑ i : Fin 4, (MvPolynomial.X i : MvPolynomial (Fin 4) ℝ) • (T i).map MvPolynomial.C
  have hM (a b : Fin 4) : (M a b).IsHomogeneous 1 := by
    have heq : M a b = ∑ i : Fin 4, MvPolynomial.X i * MvPolynomial.C (T i a b) := by
      simp [M, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply]
    rw [heq]
    refine MvPolynomial.IsHomogeneous.sum Finset.univ _ 1 fun i _ ↦ ?_
    simpa only [add_zero] using
      (MvPolynomial.isHomogeneous_X ℝ i).mul (MvPolynomial.isHomogeneous_C (Fin 4) (T i a b))
  change M.det.IsHomogeneous 4
  rw [Matrix.det_apply]
  refine MvPolynomial.IsHomogeneous.sum Finset.univ _ 4 fun σ _ ↦ ?_
  have hprod : (∏ i : Fin 4, M (σ i) i).IsHomogeneous 4 := by
    have h := MvPolynomial.IsHomogeneous.prod Finset.univ
      (fun i : Fin 4 ↦ M (σ i) i) (fun _ ↦ 1) (fun i _ ↦ hM (σ i) i)
    simpa only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul, mul_one] using h
  have hsmul : (Equiv.Perm.sign σ : ℤ) • ∏ i : Fin 4, M (σ i) i =
      MvPolynomial.C ((Equiv.Perm.sign σ : ℤ) : ℝ) * ∏ i : Fin 4, M (σ i) i := by
    rw [zsmul_eq_mul, map_intCast]
  rw [Units.smul_def, hsmul]
  simpa only [zero_add] using
    (MvPolynomial.isHomogeneous_C (Fin 4) ((Equiv.Perm.sign σ : ℤ) : ℝ)).mul hprod

/-- Evaluating `detPoly T` at `x : Fin 4 → ℝ` recovers `(leafMatrix T x).det`. -/
theorem eval_detPoly (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x (detPoly T) = (leafMatrix T x).det := by
  rw [detPoly, RingHom.map_det]
  congr 1; ext a b
  simp [leafMatrix, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]

/-! ### Section 2: Homogeneous factor splitting and units in `MvPolynomial (Fin 4) K` -/

private lemma finsupp_degree_eq_weight_one (d : Fin 4 →₀ ℕ) :
    Finsupp.degree d = Finsupp.weight (1 : Fin 4 → ℕ) d := by
  simp [Finsupp.degree, Finsupp.weight_apply, Finsupp.sum]; rfl

private lemma homogeneousComponent_mul_extreme {K : Type*} [Field K]
    (p q : MvPolynomial (Fin 4) K) (d₁ d₂ : ℕ)
    (hext : (∀ s ∈ p.support, Finsupp.degree s ≤ d₁) ∧ (∀ t ∈ q.support, Finsupp.degree t ≤ d₂) ∨
            (∀ s ∈ p.support, d₁ ≤ Finsupp.degree s) ∧ (∀ t ∈ q.support, d₂ ≤ Finsupp.degree t)) :
    MvPolynomial.homogeneousComponent (d₁ + d₂) (p * q) =
      MvPolynomial.homogeneousComponent d₁ p * MvPolynomial.homogeneousComponent d₂ q := by
  ext d
  rw [MvPolynomial.coeff_homogeneousComponent]
  by_cases hd : Finsupp.degree d = d₁ + d₂
  · rw [ite_eq_left_iff.mpr (fun h ↦ absurd hd h), MvPolynomial.coeff_mul, MvPolynomial.coeff_mul]
    refine Finset.sum_congr rfl fun x hx ↦ ?_
    have hx_deg : Finsupp.degree x.1 + Finsupp.degree x.2 = d₁ + d₂ := by
      rw [← map_add, Finset.mem_antidiagonal.mp hx, hd]
    rw [MvPolynomial.coeff_homogeneousComponent, MvPolynomial.coeff_homogeneousComponent]
    by_cases h1 : Finsupp.degree x.1 = d₁
    · have h2 : Finsupp.degree x.2 = d₂ := by omega
      simp [h1, h2]
    · by_cases hx1 : x.1 ∈ p.support
      · by_cases hx2 : x.2 ∈ q.support
        · exfalso
          rcases hext with ⟨hp, hq⟩ | ⟨hp, hq⟩ <;>
            [have := hp x.1 hx1; have := hp x.1 hx1] <;>
            have := hq x.2 hx2 <;> omega
        · simp [MvPolynomial.notMem_support_iff.mp hx2]
      · simp [MvPolynomial.notMem_support_iff.mp hx1]
  · rw [ite_eq_right_iff.mpr (fun h ↦ absurd h hd)]
    exact (((MvPolynomial.homogeneousComponent_isHomogeneous d₁ p).mul
      (MvPolynomial.homogeneousComponent_isHomogeneous d₂ q)).coeff_eq_zero hd).symm

private lemma homogeneousComponent_ne_zero_of_mem_support {K : Type*} [Field K]
    {p : MvPolynomial (Fin 4) K} {d : Fin 4 →₀ ℕ} (hd : d ∈ p.support) :
    MvPolynomial.homogeneousComponent (Finsupp.degree d) p ≠ 0 := fun h0 ↦ by
  have hc := congrArg (fun f : MvPolynomial (Fin 4) K ↦ f.coeff d) h0
  simp [MvPolynomial.coeff_homogeneousComponent] at hc
  exact (MvPolynomial.mem_support_iff.mp hd) hc

/-- Every factor of a nonzero homogeneous multivariate polynomial over a field
is itself homogeneous, and their degrees sum to the degree of the product. -/
theorem isHomogeneous_of_mul {K : Type*} [Field K]
    {p q : MvPolynomial (Fin 4) K} {n : ℕ}
    (h : (p * q).IsHomogeneous n) (hne : p * q ≠ 0) :
    p.IsHomogeneous p.totalDegree ∧ q.IsHomogeneous q.totalDegree ∧
      p.totalDegree + q.totalDegree = n := by
  have hp : p.support.Nonempty := MvPolynomial.support_nonempty.mpr (left_ne_zero_of_mul hne)
  have hq : q.support.Nonempty := MvPolynomial.support_nonempty.mpr (right_ne_zero_of_mul hne)
  obtain ⟨d₁, hd₁, hsup₁⟩ := Finset.exists_mem_eq_sup p.support hp Finsupp.degree
  obtain ⟨d₂, hd₂, hsup₂⟩ := Finset.exists_mem_eq_sup q.support hq Finsupp.degree
  have hdeg₁ : Finsupp.degree d₁ = p.totalDegree := hsup₁.symm
  have hdeg₂ : Finsupp.degree d₂ = q.totalDegree := hsup₂.symm
  obtain ⟨e₁, he₁, hmin₁⟩ := Finset.exists_min_image p.support Finsupp.degree hp
  obtain ⟨e₂, he₂, hmin₂⟩ := Finset.exists_min_image q.support Finsupp.degree hq
  have hM_ne : MvPolynomial.homogeneousComponent (p.totalDegree + q.totalDegree) (p * q) ≠ 0 := by
    rw [homogeneousComponent_mul_extreme p q p.totalDegree q.totalDegree
      (Or.inl ⟨fun _ hs ↦ MvPolynomial.le_totalDegree hs, fun _ ht ↦ MvPolynomial.le_totalDegree ht⟩)]
    exact mul_ne_zero (hdeg₁ ▸ homogeneousComponent_ne_zero_of_mem_support hd₁)
      (hdeg₂ ▸ homogeneousComponent_ne_zero_of_mem_support hd₂)
  have hm_ne : MvPolynomial.homogeneousComponent (Finsupp.degree e₁ + Finsupp.degree e₂) (p * q) ≠ 0 := by
    rw [homogeneousComponent_mul_extreme p q _ _ (Or.inr ⟨hmin₁, hmin₂⟩)]
    exact mul_ne_zero (homogeneousComponent_ne_zero_of_mem_support he₁)
      (homogeneousComponent_ne_zero_of_mem_support he₂)
  have hcomp_eq (k : ℕ) (hk : MvPolynomial.homogeneousComponent k (p * q) ≠ 0) : k = n := by
    by_contra hne_k
    exact hk (MvPolynomial.homogeneousComponent_eq_zero' k (p * q) fun d hd ↦ by
      have hdn : Finsupp.degree d = n := by
        by_contra hdn; exact (MvPolynomial.mem_support_iff.mp hd) (h.coeff_eq_zero hdn)
      rw [hdn]; exact Ne.symm hne_k)
  have hMn : p.totalDegree + q.totalDegree = n := hcomp_eq _ hM_ne
  have hmn : Finsupp.degree e₁ + Finsupp.degree e₂ = n := hcomp_eq _ hm_ne
  have hm1_le : Finsupp.degree e₁ ≤ p.totalDegree := hdeg₁ ▸ hmin₁ d₁ hd₁
  have hm2_le : Finsupp.degree e₂ ≤ q.totalDegree := hdeg₂ ▸ hmin₂ d₂ hd₂
  refine ⟨fun d hd ↦ ?_, fun d hd ↦ ?_, hMn⟩
  · have hm : d ∈ p.support := MvPolynomial.mem_support_iff.mpr hd
    rw [← finsupp_degree_eq_weight_one]
    have hle : Finsupp.degree d ≤ p.totalDegree := MvPolynomial.le_totalDegree hm
    have hge := hmin₁ d hm; omega
  · have hm : d ∈ q.support := MvPolynomial.mem_support_iff.mpr hd
    rw [← finsupp_degree_eq_weight_one]
    have hle : Finsupp.degree d ≤ q.totalDegree := MvPolynomial.le_totalDegree hm
    have hge := hmin₂ d hm; omega

private lemma isUnit_mvPoly_iff {K : Type*} [Field K] (p : MvPolynomial (Fin 4) K) :
    IsUnit p ↔ ∃ c : K, c ≠ 0 ∧ p = MvPolynomial.C c := by
  constructor
  · rintro ⟨u, rfl⟩
    have hdeg := (isHomogeneous_of_mul (p := u.val) (q := u.inv) (n := 0)
      (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 4) K)
      (by rw [u.val_inv]; exact one_ne_zero)).2.2
    have heq := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : u.val.totalDegree = 0)
    exact ⟨u.val.coeff 0, fun hc0 ↦ u.ne_zero (by rw [heq, hc0, map_zero]), heq⟩
  · rintro ⟨c, hc, rfl⟩
    exact (isUnit_iff_ne_zero.mpr hc).map MvPolynomial.C

/-! ### Section 3: Real-irreducible sign-changing ⇒ Complex-irreducible -/

private abbrev toComplex : MvPolynomial (Fin 4) ℝ →+* MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.map Complex.ofRealHom

private abbrev conjPoly : MvPolynomial (Fin 4) ℂ →+* MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.map (starRingEnd ℂ)

private lemma conjPoly_conjPoly (p : MvPolynomial (Fin 4) ℂ) : conjPoly (conjPoly p) = p := by
  rw [conjPoly, MvPolynomial.map_map]
  have hid : (starRingEnd ℂ).comp (starRingEnd ℂ) = RingHom.id ℂ := by ext z; simp
  rw [hid, MvPolynomial.map_id]

private lemma conjPoly_toComplex (p : MvPolynomial (Fin 4) ℝ) :
    conjPoly (toComplex p) = toComplex p := by
  rw [conjPoly, toComplex, MvPolynomial.map_map]
  have hcomp : (starRingEnd ℂ).comp Complex.ofRealHom = Complex.ofRealHom := by ext r; simp
  rw [hcomp]

private lemma exists_toComplex_of_conjPoly_eq {p : MvPolynomial (Fin 4) ℂ}
    (hp : conjPoly p = p) : ∃ r : MvPolynomial (Fin 4) ℝ, toComplex r = p := by
  refine ⟨∑ d ∈ p.support, MvPolynomial.monomial d (p.coeff d).re, ?_⟩
  ext d
  rw [toComplex, MvPolynomial.coeff_map, MvPolynomial.coeff_sum]
  simp_rw [MvPolynomial.coeff_monomial]; rw [Finset.sum_ite_eq']
  have hre : (if d ∈ p.support then (p.coeff d).re else 0) = (p.coeff d).re := by
    split_ifs with hd
    · rfl
    · rw [MvPolynomial.notMem_support_iff.mp hd, Complex.zero_re]
  rw [hre]
  have hconj : starRingEnd ℂ (p.coeff d) = p.coeff d := by
    simpa [conjPoly, MvPolynomial.coeff_map] using congrArg (fun f : MvPolynomial (Fin 4) ℂ ↦ f.coeff d) hp
  apply Complex.ext
  · simp
  · have him := congrArg Complex.im hconj
    simp only [Complex.conj_im] at him
    simp only [Complex.ofRealHom_eq_coe, Complex.ofReal_im]; linarith

private lemma isUnit_toComplex_iff (p : MvPolynomial (Fin 4) ℝ) :
    IsUnit (toComplex p) ↔ IsUnit p := by
  refine ⟨fun hu ↦ ?_, fun hu ↦ hu.map toComplex⟩
  obtain ⟨c, hc, heq⟩ := (isUnit_mvPoly_iff _).mp hu
  have hconj := conjPoly_toComplex p
  rw [heq, conjPoly, MvPolynomial.map_C] at hconj
  have hcc : starRingEnd ℂ c = c := by
    simpa using congrArg (fun f : MvPolynomial (Fin 4) ℂ ↦ f.coeff 0) hconj
  have him : c.im = 0 := by have := congrArg Complex.im hcc; simp only [Complex.conj_im] at this; linarith
  have hc_eq : c = Complex.ofReal c.re := Complex.ext rfl (by simp [him])
  refine (isUnit_mvPoly_iff p).mpr ⟨c.re, fun h0 ↦ hc (by rw [hc_eq, h0]; simp), ?_⟩
  apply MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
  change toComplex p = toComplex (MvPolynomial.C c.re)
  rw [heq, hc_eq, toComplex, MvPolynomial.map_C]; rfl

private lemma irreducible_conjPoly {p : MvPolynomial (Fin 4) ℂ}
    (hp : Irreducible p) : Irreducible (conjPoly p) :=
  ⟨fun hu ↦ hp.not_isUnit (by simpa only [conjPoly_conjPoly] using hu.map conjPoly),
   fun a b hab ↦ (hp.isUnit_or_isUnit (by
      simpa only [conjPoly_conjPoly, map_mul] using congrArg conjPoly hab)).imp
      (fun ha ↦ by simpa only [conjPoly_conjPoly] using ha.map conjPoly)
      (fun hb ↦ by simpa only [conjPoly_conjPoly] using hb.map conjPoly)⟩

private lemma eval_toComplex_ofReal (p : MvPolynomial (Fin 4) ℝ) (x : Fin 4 → ℝ) :
    MvPolynomial.eval (Complex.ofReal ∘ x) (toComplex p) =
      Complex.ofReal (MvPolynomial.eval x p) := by
  induction p using MvPolynomial.induction_on with
  | C r => simp [toComplex]
  | add a b ha hb => simp [ha, hb]
  | mul_X a i ha => simp [toComplex, ha]

private lemma eval_conjPoly_ofReal (p : MvPolynomial (Fin 4) ℂ) (x : Fin 4 → ℝ) :
    MvPolynomial.eval (Complex.ofReal ∘ x) (conjPoly p) =
      starRingEnd ℂ (MvPolynomial.eval (Complex.ofReal ∘ x) p) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp [conjPoly]
  | add a b ha hb => simp [ha, hb]
  | mul_X a i ha => simp [conjPoly, ha]

/-- **Real-irreducible sign-changing ⇒ Complex-irreducible:**
If `F : MvPolynomial (Fin 4) ℝ` is irreducible over `ℝ` and changes sign on `ℝ⁴`,
then `F.map Complex.ofRealHom` is irreducible in `ℂ[x₀, x₁, x₂, x₃]`. -/
theorem irreducible_map_ofReal_of_signChanging
    (F : MvPolynomial (Fin 4) ℝ) (hF : Irreducible F)
    (hsign : ∃ a b : Fin 4 → ℝ, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0) :
    Irreducible (F.map Complex.ofRealHom) := by
  change Irreducible (toComplex F)
  have hF_ne : toComplex F ≠ 0 := fun h0 ↦ hF.ne_zero
    (MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa [toComplex] using h0))
  have hF_nu : ¬ IsUnit (toComplex F) := mt (isUnit_toComplex_iff F).mp hF.not_isUnit
  by_contra hnot
  rw [irreducible_iff] at hnot; push Not at hnot
  obtain ⟨g, h, hFgh, hg_nu, hh_nu⟩ := hnot hF_nu
  obtain ⟨p, hp_irr, g', rfl⟩ :=
    WfDvdMonoid.exists_irreducible_factor hg_nu (fun h0 ↦ hF_ne (by rw [hFgh, h0, zero_mul]))
  let q : MvPolynomial (Fin 4) ℂ := g' * h
  have hFpq : toComplex F = p * q := by rw [hFgh, mul_assoc]
  have hq_nu : ¬ IsUnit q := fun hu ↦ hh_nu (isUnit_of_mul_isUnit_right hu)
  let pBar : MvPolynomial (Fin 4) ℂ := conjPoly p
  have hpBar_irr : Irreducible pBar := irreducible_conjPoly hp_irr
  have hpBar_dvd : pBar ∣ toComplex F :=
    ⟨conjPoly q, by simpa only [conjPoly_toComplex, map_mul] using congrArg conjPoly hFpq⟩
  by_cases hassoc : Associated p pBar
  · obtain ⟨u, hu⟩ := hassoc
    obtain ⟨c, _, hc_eq⟩ := (isUnit_mvPoly_iff u.val).mp u.isUnit
    have hpBar_eq : pBar = MvPolynomial.C c * p := by rw [← hu, hc_eq, mul_comm]
    have hcc1 : starRingEnd ℂ c * c = 1 := by
      have h1 : p = MvPolynomial.C (starRingEnd ℂ c * c) * p := by
        calc p = conjPoly pBar := (conjPoly_conjPoly p).symm
          _ = MvPolynomial.C (starRingEnd ℂ c) * pBar := by
              conv_lhs => rw [hpBar_eq]
              rw [map_mul, show conjPoly (MvPolynomial.C c) =
                MvPolynomial.C (starRingEnd ℂ c) by simp [conjPoly]]
          _ = MvPolynomial.C (starRingEnd ℂ c * c) * p := by rw [hpBar_eq, ← mul_assoc, map_mul]
      have h2 : (MvPolynomial.C (starRingEnd ℂ c * c) - 1) * p = 0 := by
        rw [sub_mul, one_mul, sub_eq_zero]; exact h1.symm
      simpa [sub_eq_zero] using congrArg (fun f : MvPolynomial (Fin 4) ℂ ↦ f.coeff 0)
        ((mul_eq_zero.mp h2).resolve_right hp_irr.ne_zero)
    obtain ⟨w, hw_ne, hw_eq⟩ : ∃ w : ℂ, w ≠ 0 ∧ starRingEnd ℂ w * c = w := by
      by_cases hcm : c = -1
      · exact ⟨Complex.I, Complex.I_ne_zero, by rw [hcm]; simp⟩
      · exact ⟨1 + c, fun h0 ↦ hcm (by linear_combination h0), by
          rw [map_add, map_one, add_mul, one_mul, hcc1, add_comm]⟩
    let p₁ := MvPolynomial.C w * p; let q₁ := MvPolynomial.C w⁻¹ * q
    have hp1_conj : conjPoly p₁ = p₁ := by
      dsimp [p₁]; rw [map_mul, show conjPoly (MvPolynomial.C w) = MvPolynomial.C (starRingEnd ℂ w) by
        simp [conjPoly], show conjPoly p = MvPolynomial.C c * p from hpBar_eq, ← mul_assoc, ← map_mul, hw_eq]
    have hF1 : toComplex F = p₁ * q₁ := by
      dsimp [p₁, q₁]
      calc toComplex F = MvPolynomial.C (w * w⁻¹) * (p * q) := by
            rw [mul_inv_cancel₀ hw_ne, map_one, one_mul, hFpq]
        _ = MvPolynomial.C w * p * (MvPolynomial.C w⁻¹ * q) := by rw [map_mul]; ring
    have hq1_conj : conjPoly q₁ = q₁ := mul_left_cancel₀
      (mul_ne_zero (fun h0 ↦ hw_ne (MvPolynomial.C_eq_zero.mp h0)) hp_irr.ne_zero) (by
        calc p₁ * conjPoly q₁ = conjPoly p₁ * conjPoly q₁ := by rw [hp1_conj]
          _ = conjPoly (p₁ * q₁) := (map_mul conjPoly p₁ q₁).symm
          _ = p₁ * q₁ := by rw [← hF1, conjPoly_toComplex, hF1])
    obtain ⟨r, hr⟩ := exists_toComplex_of_conjPoly_eq hp1_conj
    obtain ⟨s, hs⟩ := exists_toComplex_of_conjPoly_eq hq1_conj
    have hFrs : F = r * s := MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
      (by change toComplex F = toComplex (r * s); rw [map_mul, hr, hs, hF1])
    rcases hF.isUnit_or_isUnit hFrs with hru | hsu
    · exact hp_irr.not_isUnit (isUnit_of_mul_isUnit_right (hr ▸ (isUnit_toComplex_iff r).mpr hru))
    · exact hq_nu (isUnit_of_mul_isUnit_right (hs ▸ (isUnit_toComplex_iff s).mpr hsu))
  · have hpBar_dvd_q : pBar ∣ q := by
      rw [hFpq] at hpBar_dvd
      rcases (UniqueFactorizationMonoid.irreducible_iff_prime.mp hpBar_irr).dvd_or_dvd hpBar_dvd with
        ⟨t, ht⟩ | hdiv_q
      · exfalso
        rcases hp_irr.isUnit_or_isUnit ht with hbu | ⟨u, rfl⟩
        · exact hpBar_irr.not_isUnit hbu
        · exact hassoc ⟨u⁻¹, by rw [ht, mul_assoc, Units.mul_inv, mul_one]⟩
      · exact hdiv_q
    obtain ⟨r, hqr⟩ := hpBar_dvd_q
    have hF_pr : toComplex F = (p * pBar) * r := by rw [hFpq, hqr, mul_assoc]
    have hpp_conj : conjPoly (p * pBar) = p * pBar := by
      rw [map_mul, show conjPoly p = pBar from rfl, conjPoly_conjPoly, mul_comm]
    have hr_conj : conjPoly r = r := mul_left_cancel₀ (mul_ne_zero hp_irr.ne_zero hpBar_irr.ne_zero) (by
      calc (p * pBar) * conjPoly r = conjPoly ((p * pBar) * r) := by rw [map_mul, hpp_conj]
        _ = (p * pBar) * r := by rw [← hF_pr, conjPoly_toComplex, hF_pr])
    obtain ⟨G, hG⟩ := exists_toComplex_of_conjPoly_eq hpp_conj
    obtain ⟨H, hH⟩ := exists_toComplex_of_conjPoly_eq hr_conj
    have hFGH : F = G * H := MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
      (by change toComplex F = toComplex (G * H); rw [map_mul, hG, hH, hF_pr])
    have hGu : ¬ IsUnit G := fun hu ↦
      hp_irr.not_isUnit (isUnit_of_mul_isUnit_left (hG ▸ (isUnit_toComplex_iff G).mpr hu))
    obtain ⟨c, hc_ne, hHc⟩ := (isUnit_mvPoly_iff H).mp ((hF.isUnit_or_isUnit hFGH).resolve_left hGu)
    have heval (x : Fin 4 → ℝ) :
        MvPolynomial.eval x F =
          c * ((MvPolynomial.eval (Complex.ofReal ∘ x) p).re ^ 2 +
               (MvPolynomial.eval (Complex.ofReal ∘ x) p).im ^ 2) := by
      have h1 := (eval_toComplex_ofReal F x).symm
      rw [show MvPolynomial.eval (Complex.ofReal ∘ x) (toComplex F) =
          Complex.ofReal c * (MvPolynomial.eval (Complex.ofReal ∘ x) p *
            starRingEnd ℂ (MvPolynomial.eval (Complex.ofReal ∘ x) p)) by
        rw [hFGH, hHc, map_mul, toComplex, MvPolynomial.map_C, map_mul, MvPolynomial.eval_C,
          show MvPolynomial.map Complex.ofRealHom G = p * pBar from hG, map_mul,
          eval_conjPoly_ofReal, Complex.ofRealHom_eq_coe, mul_comm]] at h1
      have hre := congrArg Complex.re h1
      simp only [Complex.ofReal_re, Complex.mul_re, Complex.ofReal_im, zero_mul, sub_zero,
        Complex.conj_re, Complex.conj_im] at hre
      rw [hre]; ring
    obtain ⟨a, b, ha, hb⟩ := hsign
    rw [heval a] at ha; rw [heval b] at hb
    rcases lt_or_gt_of_ne hc_ne with hc_neg | hc_pos
    · nlinarith [sq_nonneg (MvPolynomial.eval (Complex.ofReal ∘ a) p).re,
                 sq_nonneg (MvPolynomial.eval (Complex.ofReal ∘ a) p).im]
    · nlinarith [sq_nonneg (MvPolynomial.eval (Complex.ofReal ∘ b) p).re,
                 sq_nonneg (MvPolynomial.eval (Complex.ofReal ∘ b) p).im]

/-! ### Section 4: Linear/quadratic forms and spectral inertia classification -/

private lemma eq_single_one_of_degree_eq_one {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 1) :
    ∃ i : Fin 4, d = Finsupp.single i 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 1 := by
    have : d.sum (fun _ k ↦ k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ ↦ rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k ↦ k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hcases : d 0 = 1 ∨ d 1 = 1 ∨ d 2 = 1 ∨ d 3 = 1 := by omega
  rcases hcases with h | h | h | h
  · exact ⟨0, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩

private lemma eq_single_add_single_of_degree_eq_two {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 2) :
    ∃ i j : Fin 4, d = Finsupp.single i 1 + Finsupp.single j 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 2 := by
    have : d.sum (fun _ k ↦ k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ ↦ rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k ↦ k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hc : d 0 = 2 ∨ d 1 = 2 ∨ d 2 = 2 ∨ d 3 = 2 ∨ (d 0 = 1 ∧ d 1 = 1) ∨ (d 0 = 1 ∧ d 2 = 1) ∨
      (d 0 = 1 ∧ d 3 = 1) ∨ (d 1 = 1 ∧ d 2 = 1) ∨ (d 1 = 1 ∧ d 3 = 1) ∨ (d 2 = 1 ∧ d 3 = 1) := by omega
  rcases hc with h | h | h | h | h | h | h | h | h | h
  · exact ⟨0, 0, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩

private def linearFormOfHom1 (L : MvPolynomial (Fin 4) ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ where
  toFun x := ∑ i : Fin 4, L.coeff (Finsupp.single i 1) * x i
  map_add' x y := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r x := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ ↦ by ring

private lemma eval_eq_linearFormOfHom1 {L : MvPolynomial (Fin 4) ℝ}
    (hL : L.IsHomogeneous 1) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x L = linearFormOfHom1 L x := by
  have hrep : L = ∑ i : Fin 4, MvPolynomial.C (L.coeff (Finsupp.single i 1)) * MvPolynomial.X i := by
    ext d; rw [MvPolynomial.coeff_sum]
    by_cases hd : Finsupp.degree d = 1
    · obtain ⟨i, rfl⟩ := eq_single_one_of_degree_eq_one hd
      have hterm (j : Fin 4) :
          (MvPolynomial.C (L.coeff (Finsupp.single j 1)) * MvPolynomial.X j).coeff
            (Finsupp.single i 1) = if j = i then L.coeff (Finsupp.single i 1) else 0 := by
        rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
        by_cases hji : j = i
        · subst hji; simp
        · have hne : Finsupp.single j 1 ≠ Finsupp.single i 1 := fun heq ↦ hji (by
            have := Finsupp.ext_iff.mp heq j; simp [Finsupp.single_eq_of_ne hji] at this)
          simp [hji, hne]
      simp_rw [hterm]; simp
    · rw [hL.coeff_eq_zero hd]
      symm; refine Finset.sum_eq_zero fun j _ ↦ ?_
      rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
      have hne : Finsupp.single j 1 ≠ d := by rintro rfl; exact hd (by simp)
      simp [hne]
  conv_lhs => rw [hrep]
  simp [linearFormOfHom1]

private def symmMatrixOfHom2 (q : MvPolynomial (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j ↦
    (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) q -
     MvPolynomial.eval (Pi.single i (1 : ℝ)) q - MvPolynomial.eval (Pi.single j (1 : ℝ)) q) / 2

private lemma symmMatrixOfHom2_isSymm (q : MvPolynomial (Fin 4) ℝ) :
    (symmMatrixOfHom2 q).IsSymm := by
  ext i j; simp only [Matrix.transpose_apply, symmMatrixOfHom2, Matrix.of_apply, add_comm]; ring

private lemma eval_eq_quadEval_symmMatrixOfHom2 {q : MvPolynomial (Fin 4) ℝ}
    (hq : q.IsHomogeneous 2) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x q = x ⬝ᵥ (symmMatrixOfHom2 q *ᵥ x) := by
  have hmono (a b : Fin 4) (c : ℝ) :
      MvPolynomial.eval x (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
        x ⬝ᵥ (symmMatrixOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) *ᵥ x) := by
    have hmeval (y : Fin 4 → ℝ) :
        MvPolynomial.eval y (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
          c * (y a * y b) := by
      rw [MvPolynomial.eval_monomial, Finsupp.prod_add_index' (fun _ ↦ pow_zero _) (fun _ _ _ ↦ pow_add _ _ _)]
      simp [Finsupp.prod_single_index]
    rw [hmeval x]
    have hentry (i j : Fin 4) :
        symmMatrixOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) i j =
          c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
               (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 := by
      simp only [symmMatrixOfHom2, Matrix.of_apply, hmeval, Pi.add_apply, Pi.single_apply]; ring
    simp only [dotProduct, Matrix.mulVec, hentry]
    have hterm (i j : Fin 4) :
        x i * (c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
                    (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 * x j) =
          (c / 2) * ((if a = i then x i else 0) * (if b = j then x j else 0) +
                     (if b = i then x i else 0) * (if a = j then x j else 0)) := by
      split_ifs <;> ring
    simp_rw [Finset.mul_sum, hterm, ← Finset.mul_sum, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.sum_mul]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]; ring
  have hrep : q = ∑ d ∈ q.support, MvPolynomial.monomial d (q.coeff d) := MvPolynomial.as_sum q
  have hquad_sum (s : Finset (Fin 4 →₀ ℕ)) (f : (Fin 4 →₀ ℕ) → MvPolynomial (Fin 4) ℝ) :
      x ⬝ᵥ (symmMatrixOfHom2 (∑ d ∈ s, f d) *ᵥ x) = ∑ d ∈ s, x ⬝ᵥ (symmMatrixOfHom2 (f d) *ᵥ x) := by
    have hmat : symmMatrixOfHom2 (∑ d ∈ s, f d) = ∑ d ∈ s, symmMatrixOfHom2 (f d) := by
      ext i j; simp only [symmMatrixOfHom2, Matrix.of_apply, Matrix.sum_apply, map_sum]
      rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.sum_div]
    rw [hmat, Matrix.sum_mulVec, dotProduct_sum]
  conv_lhs => rw [hrep, map_sum]
  conv_rhs => rw [hrep, hquad_sum]
  refine Finset.sum_congr rfl fun d hd ↦ ?_
  obtain ⟨a, b, rfl⟩ := eq_single_add_single_of_degree_eq_two
    (finsupp_degree_eq_weight_one d ▸ hq (MvPolynomial.mem_support_iff.mp hd))
  exact hmono a b (q.coeff _)

/-- A real symmetric `4 × 4` matrix `Q` has inertia `(p, m)` if its spectral eigenvalues
have exactly `p` strictly positive and `m` strictly negative entries (with multiplicity). -/
def HasInertia (Q : Matrix (Fin 4) (Fin 4) ℝ) (p m : ℕ) : Prop :=
  ∃ hQ : Q.IsHermitian,
    Fintype.card { i : Fin 4 // 0 < hQ.eigenvalues i } = p ∧
    Fintype.card { i : Fin 4 // hQ.eigenvalues i < 0 } = m

private lemma isHermitian_of_isSymm {Q : Matrix (Fin 4) (Fin 4) ℝ} (hQ : Q.IsSymm) :
    Q.IsHermitian := by
  ext i j; simpa [Matrix.conjTranspose_apply] using congrFun (congrFun hQ i) j

private lemma quadEval_spectral {Q : Matrix (Fin 4) (Fin 4) ℝ} (hQ : Q.IsHermitian)
    (x : Fin 4 → ℝ) :
    x ⬝ᵥ (Q *ᵥ x) = ∑ i : Fin 4, hQ.eigenvalues i * ((hQ.eigenvectorBasis i).ofLp ⬝ᵥ x) ^ 2 := by
  let b := hQ.eigenvectorBasis; let xE : EuclideanSpace ℝ (Fin 4) := WithLp.toLp 2 x
  have hinner (i : Fin 4) : inner ℝ (b i) xE = (b i).ofLp ⬝ᵥ x := by
    rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm]
  have hx_exp : x = ∑ i : Fin 4, ((b i).ofLp ⬝ᵥ x) • (b i).ofLp := by
    ext k
    simpa [xE, hinner] using (congrArg (fun v : EuclideanSpace ℝ (Fin 4) ↦ v.ofLp k) (b.sum_repr' xE)).symm
  have hQx : Q *ᵥ x = ∑ i : Fin 4, (hQ.eigenvalues i * ((b i).ofLp ⬝ᵥ x)) • (b i).ofLp := by
    conv_lhs => rw [hx_exp]
    rw [Matrix.mulVec_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [Matrix.mulVec_smul, hQ.mulVec_eigenvectorBasis i, smul_smul, mul_comm]
  rw [hQx, dotProduct_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [dotProduct_smul, smul_eq_mul, dotProduct_comm x (b i).ofLp]; ring

private def eigenSpan {A : Matrix (Fin 4) (Fin 4) ℝ} (hA : A.IsHermitian)
    (P : Fin 4 → Prop) : Submodule ℝ (Fin 4 → ℝ) :=
  Submodule.span ℝ (Set.range fun i : { i : Fin 4 // P i } ↦ (hA.eigenvectorBasis i.1).ofLp)

private lemma eigenSpan_props {A : Matrix (Fin 4) (Fin 4) ℝ} (hA : A.IsHermitian)
    (P : Fin 4 → Prop) [DecidablePred P] :
    Module.finrank ℝ (eigenSpan hA P) = Fintype.card { i : Fin 4 // P i } ∧
    ∀ x ∈ eigenSpan hA P, ∃ c : Fin 4 → ℝ,
      (∀ i, ¬ P i → c i = 0) ∧ (x ≠ 0 → ∃ i, P i ∧ c i ≠ 0) ∧
      x ⬝ᵥ (A *ᵥ x) = ∑ i : Fin 4, hA.eigenvalues i * (c i) ^ 2 := by
  classical
  let v : Fin 4 → (Fin 4 → ℝ) := fun i ↦ (hA.eigenvectorBasis i).ofLp
  have hv_li : LinearIndependent ℝ v :=
    hA.eigenvectorBasis.orthonormal.linearIndependent.map'
      (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).toLinearMap
      (LinearMap.ker_eq_bot.mpr (WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).injective)
  have hv_orth (i j : Fin 4) : v i ⬝ᵥ v j = if i = j then 1 else 0 := by
    have h := orthonormal_iff_ite.mp hA.eigenvectorBasis.orthonormal i j
    rwa [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm] at h
  refine ⟨(finrank_span_eq_card (hv_li.comp Subtype.val Subtype.val_injective)).trans
      (Fintype.card_congr (Equiv.refl _)), fun x hx ↦ ?_⟩
  rw [eigenSpan, Submodule.mem_span_range_iff_exists_fun] at hx
  obtain ⟨c, rfl⟩ := hx
  refine ⟨fun j ↦ if hj : P j then c ⟨j, hj⟩ else 0, fun j hj ↦ by simp [hj], fun hne ↦ ?_, ?_⟩
  · by_contra hall; push Not at hall
    exact hne (Finset.sum_eq_zero fun i _ ↦ by
      have hi := hall i.1 i.2; simp only [i.2, ↓reduceDIte] at hi; simp [hi])
  · rw [quadEval_spectral hA]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    have hdot : v j ⬝ᵥ (∑ i : { i : Fin 4 // P i }, c i • v i.1) =
        if hj : P j then c ⟨j, hj⟩ else 0 := by
      rw [dotProduct_sum]; simp_rw [dotProduct_smul, smul_eq_mul, hv_orth]
      split_ifs with hj
      · rw [Finset.sum_eq_single ⟨j, hj⟩]
        · simp
        · intro b _ hb; simp [show j ≠ b.1 from fun h ↦ hb (Subtype.ext h.symm)]
        · intro hm; exact absurd (Finset.mem_univ _) hm
      · exact Finset.sum_eq_zero fun b _ ↦ by simp [show j ≠ b.1 from fun h ↦ hj (h ▸ b.2)]
    change hA.eigenvalues j * (v j ⬝ᵥ _) ^ 2 = _
    rw [hdot]

private lemma card_pos_eq_card_neg_of_neg {A B : Matrix (Fin 4) (Fin 4) ℝ}
    (hA : A.IsHermitian) (hB : B.IsHermitian) (hBA : B = -A) :
    Fintype.card { i : Fin 4 // 0 < hA.eigenvalues i } =
      Fintype.card { i : Fin 4 // hB.eigenvalues i < 0 } := by
  have hneg (x : Fin 4 → ℝ) : x ⬝ᵥ (B *ᵥ x) = -(x ⬝ᵥ (A *ᵥ x)) := by
    rw [hBA, Matrix.neg_mulVec, dotProduct_neg]
  have hdisj_le (S T : Submodule ℝ (Fin 4 → ℝ)) (hinf : S ⊓ T = ⊥) :
      Module.finrank ℝ S + Module.finrank ℝ T ≤ 4 := by
    have h1 := Submodule.finrank_sup_add_finrank_inf_eq S T
    rw [hinf, finrank_bot, add_zero] at h1
    have h2 := Submodule.finrank_le (S ⊔ T : Submodule ℝ (Fin 4 → ℝ))
    simp only [Module.finrank_pi, Fintype.card_fin] at h2; omega
  have hcompl (f : Fin 4 → ℝ) :
      Fintype.card { i : Fin 4 // f i ≤ 0 } + Fintype.card { i : Fin 4 // 0 < f i } = 4 ∧
      Fintype.card { i : Fin 4 // 0 ≤ f i } + Fintype.card { i : Fin 4 // f i < 0 } = 4 := by
    have h1 (P : Fin 4 → Prop) [DecidablePred P] :
        Fintype.card { i : Fin 4 // ¬ P i } + Fintype.card { i : Fin 4 // P i } = 4 := by
      have h := Fintype.card_subtype_compl P
      have hle := Fintype.card_subtype_le P
      rw [Fintype.card_fin] at h hle
      omega
    refine ⟨?_, ?_⟩
    · have h := h1 (fun i ↦ 0 < f i)
      have heq : Fintype.card { i : Fin 4 // f i ≤ 0 } = Fintype.card { i : Fin 4 // ¬ (0 < f i) } :=
        Fintype.card_congr (Equiv.subtypeEquivRight fun _ ↦ not_lt.symm)
      omega
    · have h := h1 (fun i ↦ f i < 0)
      have heq : Fintype.card { i : Fin 4 // 0 ≤ f i } = Fintype.card { i : Fin 4 // ¬ (f i < 0) } :=
        Fintype.card_congr (Equiv.subtypeEquivRight fun _ ↦ not_lt.symm)
      omega
  -- Direction 1: `pos(A) ≤ neg(B)` via `eigenSpan hA (0 < λ) ⊓ eigenSpan hB (0 ≤ λ) = ⊥`
  obtain ⟨hS1_dim, hS1⟩ := eigenSpan_props hA (fun i ↦ 0 < hA.eigenvalues i)
  obtain ⟨hT1_dim, hT1⟩ := eigenSpan_props hB (fun i ↦ 0 ≤ hB.eigenvalues i)
  have hle1 : Fintype.card { i : Fin 4 // 0 < hA.eigenvalues i } ≤
      Fintype.card { i : Fin 4 // hB.eigenvalues i < 0 } := by
    have hsum := hdisj_le (eigenSpan hA (fun i ↦ 0 < hA.eigenvalues i))
      (eigenSpan hB (fun i ↦ 0 ≤ hB.eigenvalues i)) (eq_bot_iff.mpr fun x ⟨hxS, hxT⟩ ↦ by
      rw [Submodule.mem_bot]; by_contra hx0
      obtain ⟨c, hc0, hcne, hAeq⟩ := hS1 x hxS
      obtain ⟨i₀, hi₀p, hi₀c⟩ := hcne hx0
      have hpos : 0 < x ⬝ᵥ (A *ᵥ x) := by
        rw [hAeq]; refine Finset.sum_pos' (fun j _ ↦ ?_) ⟨i₀, Finset.mem_univ _, mul_pos hi₀p (sq_pos_of_ne_zero hi₀c)⟩
        by_cases hj : 0 < hA.eigenvalues j
        · positivity
        · simp [hc0 j hj]
      obtain ⟨d, hd0, _, hBeq⟩ := hT1 x hxT
      have hnn : 0 ≤ x ⬝ᵥ (B *ᵥ x) := by
        rw [hBeq]; refine Finset.sum_nonneg fun j _ ↦ ?_
        by_cases hj : 0 ≤ hB.eigenvalues j
        · exact mul_nonneg hj (sq_nonneg _)
        · simp [hd0 j hj]
      linarith [hneg x])
    rw [hS1_dim, hT1_dim] at hsum; linarith [(hcompl hB.eigenvalues).2]
  -- Direction 2: `neg(B) ≤ pos(A)` via `eigenSpan hB (λ < 0) ⊓ eigenSpan hA (λ ≤ 0) = ⊥`
  obtain ⟨hS2_dim, hS2⟩ := eigenSpan_props hB (fun i ↦ hB.eigenvalues i < 0)
  obtain ⟨hT2_dim, hT2⟩ := eigenSpan_props hA (fun i ↦ hA.eigenvalues i ≤ 0)
  have hle2 : Fintype.card { i : Fin 4 // hB.eigenvalues i < 0 } ≤
      Fintype.card { i : Fin 4 // 0 < hA.eigenvalues i } := by
    have hsum := hdisj_le (eigenSpan hB (fun i ↦ hB.eigenvalues i < 0))
      (eigenSpan hA (fun i ↦ hA.eigenvalues i ≤ 0)) (eq_bot_iff.mpr fun x ⟨hxS, hxT⟩ ↦ by
      rw [Submodule.mem_bot]; by_contra hx0
      obtain ⟨c, hc0, hcne, hBeq⟩ := hS2 x hxS
      obtain ⟨i₀, hi₀n, hi₀c⟩ := hcne hx0
      have hnegB : x ⬝ᵥ (B *ᵥ x) < 0 := by
        rw [hBeq]; refine Finset.sum_neg' (fun j _ ↦ ?_) ⟨i₀, Finset.mem_univ _, mul_neg_of_neg_of_pos hi₀n (sq_pos_of_ne_zero hi₀c)⟩
        by_cases hj : hB.eigenvalues j < 0
        · exact mul_nonpos_of_nonpos_of_nonneg hj.le (sq_nonneg _)
        · simp [hc0 j hj]
      obtain ⟨d, hd0, _, hAeq⟩ := hT2 x hxT
      have hnpA : x ⬝ᵥ (A *ᵥ x) ≤ 0 := by
        rw [hAeq]; refine Finset.sum_nonpos fun j _ ↦ ?_
        by_cases hj : hA.eigenvalues j ≤ 0
        · exact mul_nonpos_of_nonpos_of_nonneg hj (sq_nonneg _)
        · simp [hd0 j hj]
      linarith [hneg x])
    rw [hS2_dim, hT2_dim] at hsum; linarith [(hcompl hA.eigenvalues).1]
  exact le_antisymm hle1 hle2

private lemma hasInertia_neg {Q : Matrix (Fin 4) (Fin 4) ℝ} {p m : ℕ}
    (h : HasInertia Q p m) : HasInertia (-Q) m p := by
  obtain ⟨hQ, hp, hm⟩ := h
  have hnQ : (-Q).IsHermitian := by
    simpa [Matrix.IsHermitian, Matrix.conjTranspose_neg] using congrArg Neg.neg hQ.eq
  exact ⟨hnQ, (card_pos_eq_card_neg_of_neg hnQ hQ (neg_neg Q).symm).trans hm,
    (card_pos_eq_card_neg_of_neg hQ hnQ rfl).symm.trans hp⟩

private lemma quadEval_factors_of_hasInertia_one_one {Q : Matrix (Fin 4) (Fin 4) ℝ}
    (h : HasInertia Q 1 1) :
    ∃ ℓ₁ ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, ∀ x : Fin 4 → ℝ, x ⬝ᵥ (Q *ᵥ x) = ℓ₁ x * ℓ₂ x := by
  obtain ⟨hQ, hp, hm⟩ := h
  obtain ⟨⟨iPos, hiPos⟩⟩ :=
    Fintype.card_pos_iff.mp (by omega : 0 < Fintype.card { i : Fin 4 // 0 < hQ.eigenvalues i })
  obtain ⟨⟨iNeg, hiNeg⟩⟩ :=
    Fintype.card_pos_iff.mp (by omega : 0 < Fintype.card { i : Fin 4 // hQ.eigenvalues i < 0 })
  have hne : iPos ≠ iNeg := fun heq ↦ by rw [heq] at hiPos; linarith
  have huniq_pos (j : Fin 4) (hj : 0 < hQ.eigenvalues j) : j = iPos := by
    have : Subsingleton { i : Fin 4 // 0 < hQ.eigenvalues i } :=
      Fintype.card_le_one_iff_subsingleton.mp (by omega)
    exact congrArg Subtype.val
      (Subsingleton.elim (⟨j, hj⟩ : { i : Fin 4 // 0 < hQ.eigenvalues i }) ⟨iPos, hiPos⟩)
  have huniq_neg (j : Fin 4) (hj : hQ.eigenvalues j < 0) : j = iNeg := by
    have : Subsingleton { i : Fin 4 // hQ.eigenvalues i < 0 } :=
      Fintype.card_le_one_iff_subsingleton.mp (by omega)
    exact congrArg Subtype.val
      (Subsingleton.elim (⟨j, hj⟩ : { i : Fin 4 // hQ.eigenvalues i < 0 }) ⟨iNeg, hiNeg⟩)
  let α := Real.sqrt (hQ.eigenvalues iPos); let β := Real.sqrt (-hQ.eigenvalues iNeg)
  let uPos := (hQ.eigenvectorBasis iPos).ofLp; let uNeg := (hQ.eigenvectorBasis iNeg).ofLp
  let ℓ₁ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun x ↦ α * (uPos ⬝ᵥ x) - β * (uNeg ⬝ᵥ x)
      map_add' := fun x y ↦ by simp only [dotProduct_add]; ring
      map_smul' := fun r x ↦ by simp only [dotProduct_smul, smul_eq_mul, RingHom.id_apply]; ring }
  let ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun x ↦ α * (uPos ⬝ᵥ x) + β * (uNeg ⬝ᵥ x)
      map_add' := fun x y ↦ by simp only [dotProduct_add]; ring
      map_smul' := fun r x ↦ by simp only [dotProduct_smul, smul_eq_mul, RingHom.id_apply]; ring }
  refine ⟨ℓ₁, ℓ₂, fun x ↦ ?_⟩
  rw [quadEval_spectral hQ, ← Finset.add_sum_erase _ _ (Finset.mem_univ iPos),
      ← Finset.add_sum_erase _ _ (Finset.mem_erase.mpr ⟨hne.symm, Finset.mem_univ iNeg⟩)]
  have hrest : ∑ j ∈ (Finset.univ.erase iPos).erase iNeg,
      hQ.eigenvalues j * ((hQ.eigenvectorBasis j).ofLp ⬝ᵥ x) ^ 2 = 0 := by
    refine Finset.sum_eq_zero fun j hj ↦ ?_
    have hj1 : j ≠ iNeg := (Finset.mem_erase.mp hj).1
    have hj2 : j ≠ iPos := (Finset.mem_erase.mp (Finset.mem_erase.mp hj).2).1
    have h0 : hQ.eigenvalues j = 0 := by
      rcases lt_trichotomy (hQ.eigenvalues j) 0 with hlt | heq | hgt
      · exact absurd (huniq_neg j hlt) hj1
      · exact heq
      · exact absurd (huniq_pos j hgt) hj2
    simp [h0]
  rw [hrest, add_zero]
  change hQ.eigenvalues iPos * (uPos ⬝ᵥ x) ^ 2 + hQ.eigenvalues iNeg * (uNeg ⬝ᵥ x) ^ 2 =
    (α * (uPos ⬝ᵥ x) - β * (uNeg ⬝ᵥ x)) * (α * (uPos ⬝ᵥ x) + β * (uNeg ⬝ᵥ x))
  linear_combination -(uPos ⬝ᵥ x) ^ 2 * Real.sq_sqrt hiPos.le +
    (uNeg ⬝ᵥ x) ^ 2 * Real.sq_sqrt (by linarith : 0 ≤ -hQ.eigenvalues iNeg)

private lemma rank_le_one_vanishes_on_hyperplane {H : Matrix (Fin 4) (Fin 4) ℝ}
    (hH : H.IsSymm) (hr : H.rank ≤ 1) :
    ∃ ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, ∀ x : Fin 4 → ℝ, ℓ x = 0 → x ⬝ᵥ (H *ᵥ x) = 0 := by
  have hHh : H.IsHermitian := isHermitian_of_isSymm hH
  have hcard : Fintype.card { i : Fin 4 // hHh.eigenvalues i ≠ 0 } ≤ 1 := by
    rw [← hHh.rank_eq_card_non_zero_eigs]; exact hr
  by_cases h0 : Fintype.card { i : Fin 4 // hHh.eigenvalues i ≠ 0 } = 0
  · refine ⟨0, fun x _ ↦ ?_⟩
    rw [quadEval_spectral hHh]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    have hi : hHh.eigenvalues i = 0 := by
      by_contra hne
      have : 0 < Fintype.card { i : Fin 4 // hHh.eigenvalues i ≠ 0 } := Fintype.card_pos_iff.mpr ⟨⟨i, hne⟩⟩
      omega
    simp [hi]
  · obtain ⟨⟨i₀, hi₀⟩⟩ :=
      Fintype.card_pos_iff.mp (by omega : 0 < Fintype.card { i : Fin 4 // hHh.eigenvalues i ≠ 0 })
    have : Subsingleton { i : Fin 4 // hHh.eigenvalues i ≠ 0 } :=
      Fintype.card_le_one_iff_subsingleton.mp hcard
    let u₀ := (hHh.eigenvectorBasis i₀).ofLp
    refine ⟨{ toFun := fun x ↦ u₀ ⬝ᵥ x, map_add' := dotProduct_add u₀,
              map_smul' := fun r x ↦ by simp [dotProduct_smul, smul_eq_mul] }, fun x hx ↦ ?_⟩
    rw [quadEval_spectral hHh]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    by_cases hne : hHh.eigenvalues i = 0
    · simp [hne]
    · have hi_eq : i = i₀ := congrArg Subtype.val
        (Subsingleton.elim (⟨i, hne⟩ : { i : Fin 4 // hHh.eigenvalues i ≠ 0 }) ⟨i₀, hi₀⟩)
      subst hi_eq; change hHh.eigenvalues i * (u₀ ⬝ᵥ x) ^ 2 = 0
      change u₀ ⬝ᵥ x = 0 at hx; simp [hx]

private lemma indefinite_hasInertia_cases {Q : Matrix (Fin 4) (Fin 4) ℝ}
    (hQ : Q.IsSymm) (hind : (∃ a, 0 < a ⬝ᵥ (Q *ᵥ a)) ∧ (∃ b, b ⬝ᵥ (Q *ᵥ b) < 0)) :
    HasInertia Q 1 1 ∨
    (HasInertia Q 3 1 ∨ HasInertia Q 2 2 ∨ HasInertia Q 2 1) ∨
    (HasInertia (-Q) 3 1 ∨ HasInertia (-Q) 2 1) := by
  have hQh : Q.IsHermitian := isHermitian_of_isSymm hQ
  let p := Fintype.card { i : Fin 4 // 0 < hQh.eigenvalues i }
  let m := Fintype.card { i : Fin 4 // hQh.eigenvalues i < 0 }
  have hpm_le : p + m ≤ 4 := by
    classical
    have hp' : p = (Finset.univ.filter (fun i : Fin 4 ↦ 0 < hQh.eigenvalues i)).card :=
      (Fintype.card_congr (Equiv.refl _)).trans (Fintype.card_subtype _)
    have hm' : m = (Finset.univ.filter (fun i : Fin 4 ↦ hQh.eigenvalues i < 0)).card :=
      (Fintype.card_congr (Equiv.refl _)).trans (Fintype.card_subtype _)
    rw [hp', hm', ← Finset.card_union_of_disjoint]
    · exact (Finset.card_le_univ _).trans (by simp)
    · rw [Finset.disjoint_filter]; intro i _ h1 h2; linarith
  have hp_pos : 1 ≤ p := by
    by_contra hp0
    obtain ⟨a, ha⟩ := hind.1; rw [quadEval_spectral hQh] at ha
    have hle : ∑ i : Fin 4, hQh.eigenvalues i * ((hQh.eigenvectorBasis i).ofLp ⬝ᵥ a) ^ 2 ≤ 0 :=
      Finset.sum_nonpos fun i _ ↦ mul_nonpos_of_nonpos_of_nonneg (by
        by_contra hgt; push Not at hgt
        have : 0 < p := Fintype.card_pos_iff.mpr ⟨⟨i, hgt⟩⟩; omega) (sq_nonneg _)
    linarith
  have hm_pos : 1 ≤ m := by
    by_contra hm0
    obtain ⟨b, hb⟩ := hind.2; rw [quadEval_spectral hQh] at hb
    have hge : 0 ≤ ∑ i : Fin 4, hQh.eigenvalues i * ((hQh.eigenvectorBasis i).ofLp ⬝ᵥ b) ^ 2 :=
      Finset.sum_nonneg fun i _ ↦ mul_nonneg (by
        by_contra hlt; push Not at hlt
        have : 0 < m := Fintype.card_pos_iff.mpr ⟨⟨i, hlt⟩⟩; omega) (sq_nonneg _)
    linarith
  have hI (a b : ℕ) (ha : p = a) (hb : m = b) : HasInertia Q a b := ⟨hQh, ha, hb⟩
  have hcases : (p = 1 ∧ m = 1) ∨ (p = 3 ∧ m = 1) ∨ (p = 2 ∧ m = 2) ∨ (p = 2 ∧ m = 1) ∨
      (p = 1 ∧ m = 3) ∨ (p = 1 ∧ m = 2) := by omega
  rcases hcases with ⟨hp1, hm1⟩ | ⟨hp3, hm1⟩ | ⟨hp2, hm2⟩ | ⟨hp2, hm1⟩ | ⟨hp1, hm3⟩ | ⟨hp1, hm2⟩
  · exact Or.inl (hI 1 1 hp1 hm1)
  · exact Or.inr (Or.inl (Or.inl (hI 3 1 hp3 hm1)))
  · exact Or.inr (Or.inl (Or.inr (Or.inl (hI 2 2 hp2 hm2))))
  · exact Or.inr (Or.inl (Or.inr (Or.inr (hI 2 1 hp2 hm1))))
  · exact Or.inr (Or.inr (Or.inl (hasInertia_neg (hI 1 3 hp1 hm3))))
  · exact Or.inr (Or.inr (Or.inr (hasInertia_neg (hI 1 2 hp1 hm2))))

/-! ### Section 5: Closure helpers and the exhaustive 5-way real quartic dispatch -/

/-- If `detPoly T = 0`, then `T` is identically singular and `HasRankLe T 8`. -/
theorem hasRankLe_eight_of_detPoly_eq_zero (T : Tensor3 ℝ 4 4 4)
    (h : detPoly T = 0) : HasRankLe T 8 :=
  identically_singular_real_444_hasRankLe_eight T fun c ↦ by
    have he := eval_detPoly T c; rw [h, map_zero] at he; simpa [leafMatrix] using he.symm

/-- If `detPoly T` admits a real homogeneous linear factor, then `T` has a singular
frontal 3-space and hence `HasRankLe T 8`. -/
theorem hasRankLe_eight_of_linear_factor_detPoly (T : Tensor3 ℝ 4 4 4)
    {L G : MvPolynomial (Fin 4) ℝ} (hL : L.IsHomogeneous 1)
    (hfac : detPoly T = L * G) : HasRankLe T 8 := by
  refine singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
    singularThreeSpace_hasRankLe_eight_unconditional T (linearFormOfHom1 L) fun v hv ↦ ?_
  have he := eval_detPoly T v
  rw [hfac, map_mul, eval_eq_linearFormOfHom1 hL, hv, zero_mul] at he
  simpa [leafMatrix] using he.symm

/-- Case 2 (Semidefinite / non-sign-changing): `det(leafMatrix T ·)` has constant sign. -/
def IsSemidefiniteDet (T : Tensor3 ℝ 4 4 4) : Prop :=
  (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det) ∨
  (∀ x : Fin 4 → ℝ, (leafMatrix T x).det ≤ 0)

/-- Case 3 (Leaf R): `det(leafMatrix T x) = ± (xᵀ Q x) (xᵀ H x)` with symmetric `Q, H`,
`H` positive semidefinite of rank `∈ {2, 3, 4}`, and `Q` indefinite of inertia
`(3, 1)`, `(2, 2)`, or `(2, 1, 0)`. -/
def IsLeafRDet (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ Q H : Matrix (Fin 4) (Fin 4) ℝ,
    Q.IsSymm ∧ H.IsSymm ∧
    (∀ x : Fin 4 → ℝ, 0 ≤ x ⬝ᵥ (H *ᵥ x)) ∧
    2 ≤ H.rank ∧ (H.rank = 2 ∨ H.rank = 3 ∨ H.rank = 4) ∧
    (HasInertia Q 3 1 ∨ HasInertia Q 2 2 ∨ HasInertia Q 2 1) ∧
    (∃ a b : Fin 4 → ℝ, a ⬝ᵥ (Q *ᵥ a) > 0 ∧ b ⬝ᵥ (Q *ᵥ b) < 0) ∧
    ((∀ x : Fin 4 → ℝ, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x))) ∨
     (∀ x : Fin 4 → ℝ, (leafMatrix T x).det = -((x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))))

/-- Case 4 (Leaf C): `detPoly T` is irreducible over both `ℝ` and `ℂ`, sign-changing,
admits no proper 4R line, and is a quartic cone (`∃ v ≠ 0` translation-invariant). -/
def IsLeafCDet (T : Tensor3 ℝ 4 4 4) : Prop :=
  Irreducible (detPoly T) ∧
  Irreducible ((detPoly T).map Complex.ofRealHom) ∧
  (∃ a b : Fin 4 → ℝ, 0 < (leafMatrix T a).det ∧ (leafMatrix T b).det < 0) ∧
  ¬ TheoremQ.HasProper4RLine (fun x ↦ (leafMatrix T x).det) ∧
  (∃ v : Fin 4 → ℝ, v ≠ 0 ∧ ∀ x : Fin 4 → ℝ, ∀ s : ℝ,
    (leafMatrix T (x + s • v)).det = (leafMatrix T x).det)

/-- Case 5: `detPoly T` is irreducible over both `ℝ` and `ℂ`, sign-changing,
admits no proper 4R line, and is NOT a cone. -/
def IsNonConicalIrredNo4RDet (T : Tensor3 ℝ 4 4 4) : Prop :=
  Irreducible (detPoly T) ∧
  Irreducible ((detPoly T).map Complex.ofRealHom) ∧
  (∃ a b : Fin 4 → ℝ, 0 < (leafMatrix T a).det ∧ (leafMatrix T b).det < 0) ∧
  ¬ TheoremQ.HasProper4RLine (fun x ↦ (leafMatrix T x).det) ∧
  ¬ (∃ v : Fin 4 → ℝ, v ≠ 0 ∧ ∀ x : Fin 4 → ℝ, ∀ s : ℝ,
    (leafMatrix T (x + s • v)).det = (leafMatrix T x).det)

private lemma leafR_or_rank8_of_indef_semidef (T : Tensor3 ℝ 4 4 4)
    (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hH : H.IsSymm)
    (hHsemi : (∀ x : Fin 4 → ℝ, 0 ≤ x ⬝ᵥ (H *ᵥ x)) ∨ (∀ x : Fin 4 → ℝ, x ⬝ᵥ (H *ᵥ x) ≤ 0))
    (hQind : (∃ a, 0 < a ⬝ᵥ (Q *ᵥ a)) ∧ (∃ b, b ⬝ᵥ (Q *ᵥ b) < 0))
    (hdet : ∀ x : Fin 4 → ℝ, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x))) :
    HasRankLe T 8 ∨ IsLeafRDet T := by
  have hpsd_case (Q' H' : Matrix (Fin 4) (Fin 4) ℝ) (hQ' : Q'.IsSymm) (hH' : H'.IsSymm)
      (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H' *ᵥ x))
      (hQ'ind : (∃ a, 0 < a ⬝ᵥ (Q' *ᵥ a)) ∧ (∃ b, b ⬝ᵥ (Q' *ᵥ b) < 0))
      (hdet' : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q' *ᵥ x)) * (x ⬝ᵥ (H' *ᵥ x))) :
      HasRankLe T 8 ∨ IsLeafRDet T := by
    by_cases hHrk : H'.rank ≤ 1
    · left
      obtain ⟨ℓ, hℓ⟩ := rank_le_one_vanishes_on_hyperplane hH' hHrk
      refine singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
        singularThreeSpace_hasRankLe_eight_unconditional T ℓ fun v hv ↦ ?_
      have := hdet' v; rw [hℓ v hv, mul_zero] at this; simpa [leafMatrix] using this
    have hH_le4 : H'.rank ≤ 4 := by simpa using H'.rank_le_card_height
    have hH_cases : H'.rank = 2 ∨ H'.rank = 3 ∨ H'.rank = 4 := by omega
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := hQ'ind
    rcases indefinite_hasInertia_cases hQ' ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ with h11 | hpos_sig | hneg_sig
    · left
      obtain ⟨ℓ₁, _, hfac⟩ := quadEval_factors_of_hasInertia_one_one h11
      refine singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
        singularThreeSpace_hasRankLe_eight_unconditional T ℓ₁ fun v hv ↦ ?_
      have := hdet' v; rw [hfac v, hv, zero_mul, zero_mul] at this; simpa [leafMatrix] using this
    · exact Or.inr ⟨Q', H', hQ', hH', hHpsd, by omega, hH_cases, hpos_sig, ⟨a, b, ha, hb⟩, Or.inl hdet'⟩
    · have hnQ : (-Q').IsSymm := by simpa [Matrix.IsSymm, Matrix.transpose_neg] using congrArg Neg.neg hQ'
      have hsig : HasInertia (-Q') 3 1 ∨ HasInertia (-Q') 2 2 ∨ HasInertia (-Q') 2 1 :=
        hneg_sig.elim Or.inl (fun h ↦ Or.inr (Or.inr h))
      refine Or.inr ⟨-Q', H', hnQ, hH', hHpsd, by omega, hH_cases, hsig,
        ⟨b, a, by simp [Matrix.neg_mulVec, dotProduct_neg, hb],
               by simp [Matrix.neg_mulVec, dotProduct_neg, ha]⟩, Or.inr fun x ↦ ?_⟩
      rw [hdet' x]; simp [Matrix.neg_mulVec, dotProduct_neg]
  rcases hHsemi with hpsd | hnsd
  · exact hpsd_case Q H hQ hH hpsd hQind hdet
  · exact hpsd_case (-Q) (-H)
      (by simpa [Matrix.IsSymm, Matrix.transpose_neg] using congrArg Neg.neg hQ)
      (by simpa [Matrix.IsSymm, Matrix.transpose_neg] using congrArg Neg.neg hH)
      (fun x ↦ by simpa [Matrix.neg_mulVec, dotProduct_neg] using neg_nonneg.mpr (hnsd x))
      ⟨let ⟨b, hb⟩ := hQind.2; ⟨b, by simpa [Matrix.neg_mulVec, dotProduct_neg] using hb⟩,
       let ⟨a, ha⟩ := hQind.1; ⟨a, by simpa [Matrix.neg_mulVec, dotProduct_neg] using ha⟩⟩
      (fun x ↦ by rw [hdet x]; simp [Matrix.neg_mulVec, dotProduct_neg])

/-- **Exhaustive Real Quartic Factorization and Branch Dispatch:**
Every real `4 × 4 × 4` tensor `T : Tensor3 ℝ 4 4 4` falls into one of five
mutually exhaustive branches:
1. `HasRankLe T 8` (immediately closed: identically singular, linear factor,
   two indefinite quadrics, or proper 4R line),
2. `IsSemidefiniteDet T` (non-sign-changing determinant),
3. `IsLeafRDet T` (indefinite × PSD quadric factorization with classified inertia
   and `H.rank ∈ {2, 3, 4}`),
4. `IsLeafCDet T` (real- and complex-irreducible sign-changing quartic cone, no 4R line),
5. `IsNonConicalIrredNo4RDet T` (real- and complex-irreducible sign-changing non-conical
   quartic, no 4R line). -/
theorem real_quartic_exhaustion_dispatch (T : Tensor3 ℝ 4 4 4) :
    HasRankLe T 8 ∨
    IsSemidefiniteDet T ∨
    IsLeafRDet T ∨
    IsLeafCDet T ∨
    IsNonConicalIrredNo4RDet T := by
  by_cases hzero : detPoly T = 0
  · exact Or.inl (hasRankLe_eight_of_detPoly_eq_zero T hzero)
  by_cases h4r : TheoremQ.HasProper4RLine (fun x ↦ (leafMatrix T x).det)
  · exact Or.inl (TheoremQ.hasRankLe_eight_of_hasProper4RLine T h4r)
  by_cases hsign : ∃ a b : Fin 4 → ℝ, 0 < (leafMatrix T a).det ∧ (leafMatrix T b).det < 0
  · by_cases hirr : Irreducible (detPoly T)
    · have hirrC : Irreducible ((detPoly T).map Complex.ofRealHom) :=
        irreducible_map_ofReal_of_signChanging (detPoly T) hirr
          (let ⟨a, b, ha, hb⟩ := hsign; ⟨a, b, by rw [eval_detPoly]; exact ha, by rw [eval_detPoly]; exact hb⟩)
      by_cases hcone : ∃ v : Fin 4 → ℝ, v ≠ 0 ∧ ∀ x : Fin 4 → ℝ, ∀ s : ℝ,
          (leafMatrix T (x + s • v)).det = (leafMatrix T x).det
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hirr, hirrC, hsign, h4r, hcone⟩)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hirr, hirrC, hsign, h4r, hcone⟩)))
    · have hnu : ¬ IsUnit (detPoly T) := fun hu ↦ by
        obtain ⟨c, _, heq⟩ := (isUnit_mvPoly_iff (detPoly T)).mp hu
        have h4 := (detPoly_isHomogeneous T).totalDegree hzero
        have h0 : (detPoly T).totalDegree = 0 := by rw [heq]; exact MvPolynomial.totalDegree_C c
        omega
      rw [irreducible_iff] at hirr; push Not at hirr
      obtain ⟨g, h, hFgh, hg_nu, hh_nu⟩ := hirr hnu
      have hgh_ne : g * h ≠ 0 := by rw [← hFgh]; exact hzero
      obtain ⟨hg_hom, hh_hom, hdeg_sum⟩ :=
        isHomogeneous_of_mul (by rw [← hFgh]; exact detPoly_isHomogeneous T) hgh_ne
      have hpos (p : MvPolynomial (Fin 4) ℝ) (hp_ne : p ≠ 0) (hp_nu : ¬ IsUnit p) : 1 ≤ p.totalDegree := by
        by_contra h0
        have hp0 : p.totalDegree = 0 := by omega
        exact hp_nu ((isUnit_mvPoly_iff p).mpr ⟨p.coeff 0, fun hc ↦
          hp_ne (by rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hp0, hc, map_zero]),
          MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hp0⟩)
      have hg_pos := hpos g (left_ne_zero_of_mul hgh_ne) hg_nu
      have hh_pos := hpos h (right_ne_zero_of_mul hgh_ne) hh_nu
      have hdeg_cases : g.totalDegree = 1 ∨ h.totalDegree = 1 ∨
          (g.totalDegree = 2 ∧ h.totalDegree = 2) := by omega
      rcases hdeg_cases with hg1 | hh1 | ⟨hg2, hh2⟩
      · exact Or.inl (hasRankLe_eight_of_linear_factor_detPoly T (hg1 ▸ hg_hom) hFgh)
      · exact Or.inl (hasRankLe_eight_of_linear_factor_detPoly T (hh1 ▸ hh_hom) (by rw [hFgh, mul_comm]))
      · let Q₁ := symmMatrixOfHom2 g; let Q₂ := symmMatrixOfHom2 h
        have hdet_eq (x : Fin 4 → ℝ) : (leafMatrix T x).det = quadEval Q₁ x * quadEval Q₂ x := by
          rw [← eval_detPoly, hFgh, map_mul,
              eval_eq_quadEval_symmMatrixOfHom2 (hg2 ▸ hg_hom),
              eval_eq_quadEval_symmMatrixOfHom2 (hh2 ▸ hh_hom)]; rfl
        have htri (Q : Matrix (Fin 4) (Fin 4) ℝ) :
            ((∃ a, 0 < quadEval Q a) ∧ (∃ b, quadEval Q b < 0)) ∨
            (∀ x, 0 ≤ quadEval Q x) ∨ (∀ x, quadEval Q x ≤ 0) := by
          by_cases hp : ∃ a, 0 < quadEval Q a
          · by_cases hn : ∃ b, quadEval Q b < 0
            · exact Or.inl ⟨hp, hn⟩
            · push Not at hn; exact Or.inr (Or.inl hn)
          · push Not at hp; exact Or.inr (Or.inr hp)
        rcases htri Q₁ with hind₁ | hpsd₁ | hnsd₁ <;> rcases htri Q₂ with hind₂ | hpsd₂ | hnsd₂
        · by_cases hprop : ∃ α : ℝ, ∀ c : Fin 4 → ℝ, quadEval Q₂ c = α * quadEval Q₁ c
          · obtain ⟨α, hα⟩ := hprop
            right; left
            rcases le_or_gt 0 α with hα0 | hα0
            · exact Or.inl fun x ↦ by
                rw [hdet_eq x, hα x, show quadEval Q₁ x * (α * quadEval Q₁ x) = α * (quadEval Q₁ x) ^ 2 by ring]
                exact mul_nonneg hα0 (sq_nonneg _)
            · exact Or.inr fun x ↦ by
                rw [hdet_eq x, hα x, show quadEval Q₁ x * (α * quadEval Q₁ x) = α * (quadEval Q₁ x) ^ 2 by ring]
                exact mul_nonpos_of_nonpos_of_nonneg hα0.le (sq_nonneg _)
          · by_cases hcf : ∃ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
                (∀ c, quadEval Q₁ c = ℓ c * m₁ c) ∧ (∀ c, quadEval Q₂ c = ℓ c * m₂ c)
            · left; obtain ⟨ℓ, m₁, _, hm₁, _⟩ := hcf
              refine singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
                singularThreeSpace_hasRankLe_eight_unconditional T ℓ fun v hv ↦ ?_
              have := hdet_eq v; rw [hm₁ v, hv, zero_mul, zero_mul] at this; simpa [leafMatrix] using this
            · exact Or.inl (TheoremQ.theoremQ_two_indefinite_quadrics_hasRankLe_eight T Q₁ Q₂
                hdet_eq hind₁ hind₂ (fun α hα ↦ hprop ⟨α, hα⟩) (fun ℓ m₁ m₂ h1 h2 ↦ hcf ⟨ℓ, m₁, m₂, h1, h2⟩))
        · rcases leafR_or_rank8_of_indef_semidef T Q₁ Q₂ (symmMatrixOfHom2_isSymm g)
            (symmMatrixOfHom2_isSymm h) (Or.inl hpsd₂) hind₁ hdet_eq with h8 | hR
          · exact Or.inl h8
          · exact Or.inr (Or.inr (Or.inl hR))
        · rcases leafR_or_rank8_of_indef_semidef T Q₁ Q₂ (symmMatrixOfHom2_isSymm g)
            (symmMatrixOfHom2_isSymm h) (Or.inr hnsd₂) hind₁ hdet_eq with h8 | hR
          · exact Or.inl h8
          · exact Or.inr (Or.inr (Or.inl hR))
        · rcases leafR_or_rank8_of_indef_semidef T Q₂ Q₁ (symmMatrixOfHom2_isSymm h)
            (symmMatrixOfHom2_isSymm g) (Or.inl hpsd₁) hind₂ (fun x ↦ by rw [hdet_eq x, mul_comm]; rfl) with h8 | hR
          · exact Or.inl h8
          · exact Or.inr (Or.inr (Or.inl hR))
        · exact Or.inr (Or.inl (Or.inl fun x ↦ by rw [hdet_eq x]; exact mul_nonneg (hpsd₁ x) (hpsd₂ x)))
        · exact Or.inr (Or.inl (Or.inr fun x ↦ by
            rw [hdet_eq x]; exact mul_nonpos_of_nonneg_of_nonpos (hpsd₁ x) (hnsd₂ x)))
        · rcases leafR_or_rank8_of_indef_semidef T Q₂ Q₁ (symmMatrixOfHom2_isSymm h)
            (symmMatrixOfHom2_isSymm g) (Or.inr hnsd₁) hind₂ (fun x ↦ by rw [hdet_eq x, mul_comm]; rfl) with h8 | hR
          · exact Or.inl h8
          · exact Or.inr (Or.inr (Or.inl hR))
        · exact Or.inr (Or.inl (Or.inr fun x ↦ by
            rw [hdet_eq x]; exact mul_nonpos_of_nonpos_of_nonneg (hnsd₁ x) (hpsd₂ x)))
        · exact Or.inr (Or.inl (Or.inl fun x ↦ by
            rw [hdet_eq x]; exact mul_nonneg_of_nonpos_of_nonpos (hnsd₁ x) (hnsd₂ x)))
  · right; left
    by_cases hp : ∃ a : Fin 4 → ℝ, 0 < (leafMatrix T a).det
    · exact Or.inl fun x ↦ by
        by_contra hlt; push Not at hlt; obtain ⟨a, ha⟩ := hp; exact hsign ⟨a, x, ha, hlt⟩
    · push Not at hp; exact Or.inr hp

end Maxrank444.Real
