module

public import MaxrankLinearErrorFull.BMAlg
public import TensorRankCore.Tensor3.RegularDecompositionOfZero
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Dimension.OrzechProperty
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# The Buczyński–Michałek criterion over algebraically closed fields

A regular decomposition of zero of length `r` gives `MaxRankLe K m n p r` over
every algebraically closed field `K`, of any characteristic.
-/

@[expose] public section
noncomputable section
set_option linter.unusedSectionVars false
namespace MaxrankLinearErrorFull
namespace BMAlg
open MvPolynomial TensorRankCore

/-- A surjective linear map between coordinate spaces has a nonzero maximal minor. -/
theorem exists_minor_ne_zero {K : Type*} [Field K] {V W : Type*} [Fintype V] [Fintype W]
    [DecidableEq V] [DecidableEq W] (L : (V → K) →ₗ[K] (W → K)) (hL : Function.Surjective L) :
    ∃ c : W → V, Function.Injective c ∧
      (Matrix.of fun w' w => L (Pi.single (c w') 1) w).det ≠ 0 := by
  classical
  let f : V → W → K := fun v => L (Pi.single v 1)
  have hspan : Submodule.span K (Set.range f) = ⊤ := by
    have : Set.range f = L '' Set.range (Pi.basisFun K V) := by
      ext y; simp [f, Pi.basisFun_apply]
    rw [this, Submodule.span_image, (Pi.basisFun K V).span_eq, Submodule.map_top,
      LinearMap.range_eq_top.mpr hL]
  obtain ⟨κ, a, ha, hsp, hli⟩ := exists_linearIndependent' K f
  haveI : Fintype κ := Fintype.ofInjective a ha
  have hcard : Fintype.card κ = Fintype.card W := by
    rw [linearIndependent_iff_card_eq_finrank_span.mp hli, Set.finrank, hsp, hspan,
      finrank_top, Module.finrank_fintype_fun_eq_card]
  let e : W ≃ κ := Fintype.equivOfCardEq hcard.symm
  refine ⟨a ∘ e, ha.comp e.injective, ?_⟩
  have hrow : LinearIndependent K (Matrix.of fun w' w => L (Pi.single ((a ∘ e) w') 1) w).row :=
    hli.comp e e.injective
  exact ((Matrix.isUnit_iff_isUnit_det _).mp
    (Matrix.linearIndependent_row_iff_isUnit.mp hrow)).ne_zero

variable {K : Type*} [Field K] {m n p r : ℕ}

/-- Coordinates of the factor space. -/
abbrev Var (m n p r : ℕ) := (Fin r × Fin m) ⊕ (Fin r × Fin n) ⊕ (Fin r × Fin p)

/-- Coordinates of the tensor space. -/
abbrev Ent (m n p : ℕ) := Fin p × Fin m × Fin n

/-- A coordinate vector as a factor family. -/
def ofV (z : Var m n p r → K) : FactorSpace K m n p r :=
  (fun l i => z (.inl (l, i)), fun l j => z (.inr (.inl (l, j))),
    fun l k => z (.inr (.inr (l, k))))

/-- A factor family as a coordinate vector. -/
def toV (x : FactorSpace K m n p r) : Var m n p r → K :=
  Sum.elim (fun q => x.1 q.1 q.2) (Sum.elim (fun q => x.2.1 q.1 q.2) fun q => x.2.2 q.1 q.2)

theorem ofV_toV (x : FactorSpace K m n p r) : ofV (toV x) = x := rfl

/-- `ofV` as a linear map. -/
def ofVₗ : (Var m n p r → K) →ₗ[K] FactorSpace K m n p r where
  toFun := ofV
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] theorem ofVₗ_apply (z : Var m n p r → K) : ofVₗ z = ofV z := rfl

theorem ofVₗ_surjective : Function.Surjective (ofVₗ (K := K) (m := m) (n := n) (p := p) (r := r)) :=
  fun x => ⟨toV x, rfl⟩

/-- Flattening a tensor. -/
def flatₗ : Tensor3 K m n p →ₗ[K] (Ent m n p → K) where
  toFun T w := T w.1 w.2.1 w.2.2
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] theorem flatₗ_apply (T : Tensor3 K m n p) (w : Ent m n p) :
    flatₗ T w = T w.1 w.2.1 w.2.2 := rfl

theorem flatₗ_surjective : Function.Surjective (flatₗ (K := K) (m := m) (n := n) (p := p)) :=
  fun y => ⟨fun k => Matrix.of fun i j => y (k, i, j), rfl⟩

variable (K m n p r) in
/-- The tensor addition map as polynomials. -/
def addPoly : Ent m n p → MvPolynomial (Var m n p r) K := fun w =>
  ∑ l : Fin r, X (.inl (l, w.2.1)) * X (.inr (.inl (l, w.2.2))) * X (.inr (.inr (l, w.1)))

theorem eval_addPoly (z : Var m n p r → K) (w : Ent m n p) :
    eval z (addPoly K m n p r w) = addMap (ofV z) w.1 w.2.1 w.2.2 := by
  simp [addPoly, addMap, ofV]

theorem eval_pderiv_addPoly (z : Var m n p r → K) (v : Var m n p r) (w : Ent m n p) :
    eval z (pderiv v (addPoly K m n p r w)) =
      flatₗ (addMapDerivLin (ofV z) (ofVₗ (Pi.single v 1))) w := by
  have hs (u : Var m n p r) :
      eval z (Pi.single (M := fun _ => MvPolynomial (Var m n p r) K) v 1 u) =
        Pi.single (M := fun _ => K) v 1 u := by
    by_cases h : u = v
    · subst h; simp
    · simp [Pi.single_apply, h]
  simp only [addPoly, map_sum, Derivation.leibniz, pderiv_X, smul_eq_mul, map_add, map_mul, hs, eval_X]
  simp only [flatₗ_apply, addMapDerivLin, ofVₗ_apply, ofV, LinearMap.coe_mk, AddHom.coe_mk]
  refine Finset.sum_congr rfl fun l _ => ?_
  ring

/-- **Buczyński–Michałek over algebraically closed fields of any characteristic.** -/
theorem maxRankLe_of_rdz_algClosed [IsAlgClosed K] (x : FactorSpace K m n p r)
    (hzero : addMap x = 0) (hsurj : Function.Surjective (addMapDerivLin x)) :
    MaxRankLe K m n p r := by
  classical
  let L : (Var m n p r → K) →ₗ[K] (Ent m n p → K) :=
    flatₗ ∘ₗ addMapDerivLin x ∘ₗ ofVₗ
  have hL : Function.Surjective L :=
    flatₗ_surjective.comp (hsurj.comp ofVₗ_surjective)
  obtain ⟨c, hc, hdet⟩ := exists_minor_ne_zero L hL
  have hΔ : eval (toV x) (jacDet (addPoly K m n p r) c) ≠ 0 := by
    rw [jacDet, RingHom.map_det]
    convert hdet using 2
    ext w' w
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, jac, Matrix.of_apply]
    rw [eval_pderiv_addPoly, ofV_toV]; rfl
  have hx₀ (w : Ent m n p) : eval (toV x) (addPoly K m n p r w) = 0 := by
    rw [eval_addPoly, ofV_toV, hzero]; rfl
  intro T
  obtain ⟨t, ht, z, hz⟩ := exists_smul_mem_range hc (toV x) hx₀ hΔ (flatₗ T)
  refine hasRankLe_iff_exists_addMap.mpr ⟨(t⁻¹ • (ofV z).1, (ofV z).2), ?_⟩
  rw [addMap_smul_first]
  have : addMap (ofV z) = t • T := by
    ext k i j
    have := hz (k, i, j)
    rw [eval_addPoly] at this
    simpa [flatₗ_apply] using this
  rw [this, smul_smul, inv_mul_cancel₀ ht, one_smul]

end BMAlg
end MaxrankLinearErrorFull
