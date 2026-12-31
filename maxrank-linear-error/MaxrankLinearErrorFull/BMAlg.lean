module

public import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
public import Mathlib.RingTheory.Smooth.Flat
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Ideal.GoingDown
public import Mathlib.RingTheory.Extension.Presentation.Submersive
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.RingTheory.Nullstellensatz

/-!
# Polynomial submersions over algebraically closed fields

A polynomial map `Φ : K^V → K^W` with `Φ(x₀) = 0` and a nonvanishing maximal
Jacobian minor at `x₀` has image meeting every line through the origin in a
nonzero point, over any algebraically closed field. The proof: a submersive
presentation makes the coordinate ring standard smooth over `K[W]`, hence flat
and of finite presentation, so the induced map on spectra is open; a basic open
neighbourhood of the origin meets every line in a cofinite set; the
Nullstellensatz lifts the resulting prime to a `K`-point.
-/

@[expose] public section
set_option linter.unusedSectionVars false
noncomputable section
namespace MaxrankLinearErrorFull
namespace BMAlg
open MvPolynomial

/-- A submersive presentation gives an open map on prime spectra. -/
theorem isOpenMap_comap_of_submersive {A S : Type*} [CommRing A] [CommRing S] [Algebra A S]
    {ι σ : Type*} [Finite ι] [Finite σ] (P : Algebra.SubmersivePresentation A S ι σ) :
    IsOpenMap (PrimeSpectrum.comap (algebraMap A S)) := by
  have := P.isStandardSmooth
  exact PrimeSpectrum.isOpenMap_comap_of_hasGoingDown_of_finitePresentation

variable {K : Type*} [Field K] {V W : Type*} [Fintype V] [Fintype W] [DecidableEq V]
  [DecidableEq W]

variable (W) in
/-- Polynomials in `x` viewed in the presentation ring. -/
def liftK : MvPolynomial V K →+* MvPolynomial (V ⊕ Unit) (MvPolynomial W K) :=
  (rename Sum.inl).toRingHom.comp (map (algebraMap K (MvPolynomial W K)))

theorem liftK_apply (p : MvPolynomial V K) :
    liftK W p = rename Sum.inl (map (algebraMap K (MvPolynomial W K)) p) := rfl

theorem pderiv_inl_liftK (v : V) (p : MvPolynomial V K) :
    pderiv (Sum.inl v) (liftK W p) = liftK W (pderiv v p) := by
  rw [liftK_apply, liftK_apply, pderiv_rename Sum.inl_injective, pderiv_map]

theorem pderiv_inr_liftK (u : Unit) (p : MvPolynomial V K) :
    pderiv (Sum.inr u) (liftK W p) = 0 := by
  classical
  apply pderiv_eq_zero_of_notMem_vars
  intro h
  have := vars_rename Sum.inl (map (algebraMap K (MvPolynomial W K)) p) h
  simp at this

variable (Φ : W → MvPolynomial V K) (c : W → V)

/-- The square Jacobian block selected by `c`. -/
def jac : Matrix W W (MvPolynomial V K) := Matrix.of fun w' w => pderiv (c w') (Φ w)

/-- Its determinant. -/
def jacDet : MvPolynomial V K := (jac Φ c).det

/-- Relations: `y_w = Φ_w(x)` and `t · Δ(x) = 1`. -/
def rel : W ⊕ Unit → MvPolynomial (V ⊕ Unit) (MvPolynomial W K)
  | .inl w => C (X w) - liftK W (Φ w)
  | .inr _ => X (.inr ()) * liftK W (jacDet Φ c) - 1

/-- The coordinate ring of `{(x, t) : Δ(x) t = 1}` over `K[W]` via `Φ`. -/
abbrev Coord := MvPolynomial (V ⊕ Unit) (MvPolynomial W K) ⧸ Ideal.span (Set.range (rel Φ c))

theorem mk_rel (i : W ⊕ Unit) :
    Ideal.Quotient.mk (Ideal.span (Set.range (rel Φ c))) (rel Φ c i) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span ⟨i, rfl⟩)

variable {c} (hc : Function.Injective c)

/-- The naive presentation, with relation `y_w` attached to the variable `x_{c w}`. -/
def prePres : Algebra.PreSubmersivePresentation (MvPolynomial W K) (Coord Φ c)
    (V ⊕ Unit) (W ⊕ Unit) :=
  Algebra.PreSubmersivePresentation.naive (v := rel Φ c) (Sum.map c id)
    (Sum.map_injective.mpr ⟨hc, Function.injective_id⟩)

theorem jacobiMatrix_det :
    (prePres Φ hc).jacobiMatrix.det =
      (-1) ^ Fintype.card W * liftK W (jacDet Φ c) * liftK W (jacDet Φ c) := by
  classical
  set M := (prePres Φ hc).jacobiMatrix
  have hM : ∀ i j, M i j = pderiv (Sum.map c id i) (rel Φ c j) := fun i j =>
    Algebra.PreSubmersivePresentation.jacobiMatrix_naive _ _ _ _ i j
  have h21 : M.toBlocks₂₁ = 0 := by
    ext i j
    simp [Matrix.toBlocks₂₁, hM, rel, pderiv_inr_liftK]
  have h11 : M.toBlocks₁₁ = -((jac Φ c).map (liftK W)) := by
    ext i j
    simp [Matrix.toBlocks₁₁, hM, rel, pderiv_inl_liftK, jac]
  have h22 : M.toBlocks₂₂.det = liftK W (jacDet Φ c) := by
    rw [Matrix.det_unique]
    simp [Matrix.toBlocks₂₂, hM, rel, pderiv_inr_liftK]
  rw [← Matrix.fromBlocks_toBlocks M, h21, Matrix.det_fromBlocks_zero₂₁, h11, h22,
    Matrix.det_neg,
    show ((jac Φ c).map (liftK W)).det = liftK W (jacDet Φ c) from (RingHom.map_det _ _).symm]

/-- The presentation is submersive. -/
def pres : Algebra.SubmersivePresentation (MvPolynomial W K) (Coord Φ c)
    (V ⊕ Unit) (W ⊕ Unit) where
  __ := prePres Φ hc
  jacobian_isUnit := by
    rw [Algebra.PreSubmersivePresentation.jacobian_eq_jacobiMatrix_det, jacobiMatrix_det]
    have hu : IsUnit (Ideal.Quotient.mk (Ideal.span (Set.range (rel Φ c)))
        (liftK W (jacDet Φ c))) := by
      have h := mk_rel Φ c (.inr ())
      simp only [rel, map_sub, map_mul, map_one, sub_eq_zero] at h
      exact ⟨⟨_, _, by rw [← h]; exact mul_comm (Ideal.Quotient.mk (Ideal.span (Set.range (rel Φ c))) (liftK W (jacDet Φ c))) _, h⟩, rfl⟩
    change IsUnit (Ideal.Quotient.mk _ _)
    simp only [map_mul, map_pow, map_neg, map_one]
    exact ((isUnit_one.neg).pow _).mul hu |>.mul hu

omit [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W] in
/-- Ring homomorphisms out of the presentation ring, restricted to `x`-polynomials. -/
theorem comp_liftK {R : Type*} [CommRing R]
    (π : MvPolynomial (V ⊕ Unit) (MvPolynomial W K) →+* R) :
    π.comp (liftK W) = eval₂Hom (π.comp (C.comp C)) (fun v => π (X (Sum.inl v))) := by
  apply MvPolynomial.ringHom_ext
  · intro a; simp [liftK_apply, MvPolynomial.algebraMap_eq]
  · intro v; simp [liftK_apply]

/-- The ideal of the fibre over `y`, in the variables `(x, t)`. -/
def fibre (y : W → K) : Ideal (MvPolynomial (V ⊕ Unit) K) :=
  Ideal.span (Set.range fun i : W ⊕ Unit => match i with
    | .inl w => rename Sum.inl (Φ w) - C (y w)
    | .inr _ => X (.inr ()) * rename Sum.inl (jacDet Φ c) - 1)

/-- A point of the fibre ideal gives a solution of `Φ x = y`. -/
theorem exists_eval_eq_of_fibre_ne_top [IsAlgClosed K] (y : W → K) (h : fibre Φ (c := c) y ≠ ⊤) :
    ∃ x : V → K, ∀ w, eval x (Φ w) = y w := by
  obtain ⟨M, hM, hJM⟩ := Ideal.exists_le_maximal _ h
  obtain ⟨z, rfl⟩ := (isMaximal_iff_eq_vanishingIdeal_singleton (K := K)).mp hM
  refine ⟨z ∘ Sum.inl, fun w => ?_⟩
  have hw := hJM (Ideal.subset_span ⟨Sum.inl w, rfl⟩)
  rw [mem_vanishingIdeal_singleton_iff] at hw
  simpa [sub_eq_zero, aeval_rename, coe_aeval_eq_eval, eval_rename, Function.comp_def] using hw

variable {Φ}

include hc in

/-- The polynomial-map form of the Buczyński–Michałek criterion over an
algebraically closed field: if `Φ(x₀) = 0` and a maximal minor of the Jacobian is
nonzero at `x₀`, then every line through `0` meets the image of `Φ` away from `0`. -/
theorem exists_smul_mem_range [IsAlgClosed K] (x₀ : V → K) (hx₀ : ∀ w, eval x₀ (Φ w) = 0)
    (hΔ : eval x₀ (jacDet Φ c) ≠ 0) (T : W → K) :
    ∃ t : K, t ≠ 0 ∧ ∃ x : V → K, ∀ w, eval x (Φ w) = t * T w := by
  classical
  set I := Ideal.span (Set.range (rel Φ c))
  set A := MvPolynomial W K
  -- the base point of `Spec S`
  let ψ : MvPolynomial (V ⊕ Unit) A →+* K :=
    eval₂Hom (eval 0) (Sum.elim x₀ fun _ => (eval x₀ (jacDet Φ c))⁻¹)
  have hψC' (a : A) : ψ (C a) = eval 0 a := eval₂Hom_C _ _ _
  have hψX (i) : ψ (X i) = Sum.elim x₀ (fun _ => (eval x₀ (jacDet Φ c))⁻¹) i :=
    eval₂Hom_X' _ _ _
  have hψC : ψ.comp (C.comp C) = RingHom.id K := by
    ext a; show ψ (C (C a)) = a; rw [hψC', eval_C]
  have hψL (p : MvPolynomial V K) : ψ (liftK W p) = eval x₀ p := by
    have := congrArg (fun f => f p) (comp_liftK ψ)
    simp only [RingHom.comp_apply] at this
    rw [this, hψC]
    show eval₂Hom _ _ p = eval₂Hom (RingHom.id K) x₀ p
    congr 2; funext v; rw [hψX]; rfl
  have hψI : I ≤ RingHom.ker ψ := by
    rw [Ideal.span_le, Set.range_subset_iff]
    rintro (w | u)
    · simp only [rel, SetLike.mem_coe, RingHom.mem_ker, map_sub, hψL, hψC', eval_X, hx₀]
      simp
    · simp only [rel, SetLike.mem_coe, RingHom.mem_ker, map_sub, map_mul, map_one, hψL, hψX,
        Sum.elim_inr]
      rw [inv_mul_cancel₀ hΔ, sub_self]
  let ψS : Coord Φ c →+* K := Ideal.Quotient.lift I ψ (fun a ha => hψI ha)
  let P₀ : PrimeSpectrum (Coord Φ c) := ⟨RingHom.ker ψS, RingHom.ker_isPrime _⟩
  have hP₀ : (PrimeSpectrum.comap (algebraMap A (Coord Φ c)) P₀).asIdeal =
      RingHom.ker (eval 0 : A →+* K) := by
    rw [PrimeSpectrum.comap_asIdeal, RingHom.comap_ker]
    congr 1
    refine RingHom.ext fun a => ?_
    change ψS (Ideal.Quotient.mk I (C a)) = eval 0 a
    exact (Ideal.Quotient.lift_mk _ _ _).trans (hψC' a)
  -- open image
  have hopen := (isOpenMap_comap_of_submersive (pres Φ hc)).isOpen_range
  obtain ⟨_, ⟨g, rfl⟩, hg0, hgU⟩ :=
    (PrimeSpectrum.isTopologicalBasis_basic_opens (R := A)).exists_subset_of_mem_open
      (Set.mem_range_self P₀) hopen
  have hg : eval 0 g ≠ 0 := by
    have := (PrimeSpectrum.mem_basicOpen _ _).mp hg0
    rwa [hP₀, RingHom.mem_ker] at this
  -- a nonzero point of the line in the basic open set
  let q : Polynomial K := eval₂Hom Polynomial.C (fun w => Polynomial.C (T w) * Polynomial.X) g
  have hq (t : K) : q.eval t = eval (fun w => t * T w) g := by
    have h1 : (Polynomial.evalRingHom t).comp
        (eval₂Hom Polynomial.C (fun w => Polynomial.C (T w) * Polynomial.X)) =
        eval₂Hom (RingHom.id K) (fun w => t * T w) := by
      apply MvPolynomial.ringHom_ext
      · intro a; simp
      · intro w; simp; ring
    exact congrArg (fun f => f g) h1
  have hq0 : q ≠ 0 := fun h => hg (by simpa [h] using (hq 0).symm)
  obtain ⟨t, ht⟩ := Infinite.exists_notMem_finset (insert 0 q.roots.toFinset)
  rw [Finset.mem_insert, not_or, Multiset.mem_toFinset, Polynomial.mem_roots hq0,
    Polynomial.IsRoot.def] at ht
  refine ⟨t, ht.1, ?_⟩
  let y : W → K := fun w => t * T w
  have hy : eval y g ≠ 0 := by rw [← hq]; exact ht.2
  let Py : PrimeSpectrum A := ⟨RingHom.ker (eval y), RingHom.ker_isPrime _⟩
  obtain ⟨Q, hQ⟩ := hgU ((PrimeSpectrum.mem_basicOpen g Py).mpr (by
    show g ∉ RingHom.ker (eval y); rwa [RingHom.mem_ker]))
  -- the fibre ideal is proper
  apply exists_eval_eq_of_fibre_ne_top Φ (c := c) y
  intro htop
  let π : MvPolynomial (V ⊕ Unit) A →+* Coord Φ c := Ideal.Quotient.mk I
  let θ : MvPolynomial (V ⊕ Unit) K →+* Coord Φ c :=
    eval₂Hom (π.comp (C.comp C)) (fun i => π (X i))
  have hθL (p : MvPolynomial V K) : θ (rename Sum.inl p) = π (liftK W p) := by
    have := congrArg (fun f => f p) (comp_liftK (V := V) (W := W) (K := K) (R := Coord Φ c) π)
    simp only [RingHom.comp_apply] at this
    rw [this]; simp [θ, eval₂_rename, Function.comp_def]
  have hπI (i) : π (rel Φ c i) = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span ⟨i, rfl⟩)
  have hπC (a : A) (ha : eval y a = 0) : π (C a) ∈ Q.asIdeal := by
    have hmem : a ∈ (PrimeSpectrum.comap (algebraMap A (Coord Φ c)) Q).asIdeal := by
      rw [hQ]; exact ha
    rw [PrimeSpectrum.comap_asIdeal, Ideal.mem_comap] at hmem
    exact hmem
  have hJ : fibre Φ (c := c) y ≤ Q.asIdeal.comap θ := by
    rw [fibre, Ideal.span_le, Set.range_subset_iff]
    rintro (w | u)
    · have h1 := hπI (.inl w)
      have h2 := hπC (X w - C (y w)) (by simp [y])
      simp only [rel, map_sub] at h1 h2
      simp only [SetLike.mem_coe, Ideal.mem_comap, map_sub, hθL]
      have h3 : θ (C (y w)) = π (C (C (y w))) := by simp [θ]
      rw [h3]
      convert h2 using 1
      linear_combination -h1
    · have h1 := hπI (.inr ())
      simp only [rel, map_sub, map_mul, map_one] at h1
      simp only [SetLike.mem_coe, Ideal.mem_comap, map_sub, map_mul, map_one, hθL]
      have h3 : θ (X (Sum.inr ())) = π (X (Sum.inr ())) := by simp [θ]
      rw [h3, h1]; exact Q.asIdeal.zero_mem
  have h1 := hJ (htop ▸ Submodule.mem_top : (1 : MvPolynomial (V ⊕ Unit) K) ∈ fibre Φ (c := c) y)
  rw [Ideal.mem_comap, map_one] at h1
  exact Q.2.ne_top ((Ideal.eq_top_iff_one _).mpr h1)

end BMAlg
end MaxrankLinearErrorFull
