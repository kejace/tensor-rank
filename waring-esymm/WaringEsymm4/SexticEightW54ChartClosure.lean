module

public import WaringEsymm4.SexticEightCubicRigidity
public import WaringEsymm4.SexticEightW54LefschetzSealed

/-!
Coordinate spaces, binary reduction identities, and the rank-transfer bridge
for W54. The polynomial normal-form multiplication and its layer identities
are not established here. In particular, the rank-transfer result below
retains those identities as explicit hypotheses.
-/

@[expose] public section

namespace WaringEsymm4.SexticEightW54ChartClosure

open Finset MvPolynomial
open SexticEightCubicRigidity SexticEightW54Lefschetz
open scoped BigOperators

noncomputable section

/-- Non-binary coordinates, grouped by the exponent of the first variable. -/
abbrev Adic (d : ℕ) := (k : Fin (d + 1)) → SqFree7 (d - k.val)

/-- Standard coordinates: the non-binary layers and binary exponents at least two. -/
abbrev StdPoly (d : ℕ) := Adic d × (Fin (d - 1) → ℂ)

/-- Squarefree coordinates split according to the first variable. -/
abbrev SqFree8 (d : ℕ) := SqFree7 d × SqFree7 (d - 1)

/-- Projection onto a specified non-binary layer. -/
def layer (d : ℕ) (k : Fin (d + 1)) :
    StdPoly d →ₗ[ℂ] SqFree7 (d - k.val) where
  toFun p := p.1 k
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The squarefree part has exactly the first two non-binary layers. -/
def sf (d : ℕ) : StdPoly (d + 1) →ₗ[ℂ] SqFree8 (d + 1) :=
  (layer (d + 1) 0).prod (layer (d + 1) 1)

/-- The index zero is the second binary variable; successors are the z variables. -/
def parameters (lam : ℂ) (u v : Fin 6 → ℂ) : Fin 7 → ℂ :=
  Fin.cases lam (fun i => u i ^ 2 + lam * v i ^ 2)

@[simp] theorem parameters_zero (lam : ℂ) (u v : Fin 6 → ℂ) :
    parameters lam u v 0 = lam := rfl

@[simp] theorem parameters_succ (lam : ℂ) (u v : Fin 6 → ℂ) (i : Fin 6) :
    parameters lam u v i.succ = u i ^ 2 + lam * v i ^ 2 := rfl

/-- The polynomial represented by a seven-variable squarefree monomial. -/
def subsetPoly (F : Finset (Fin 7)) : S ℂ :=
  ∏ j ∈ F, X j.succ

/-- Polynomial realization of a homogeneous seven-variable coefficient vector. -/
def squarefreePoly (d : ℕ) : SqFree7 d →ₗ[ℂ] S ℂ where
  toFun f := ∑ M : Mon7 d, f M • subsetPoly M.val
  map_add' f g := by simp [add_smul, sum_add_distrib]
  map_smul' c f := by simp [Finset.smul_sum, smul_smul]

/-- Polynomial realization of all standard coordinates. -/
def toPoly (d : ℕ) : StdPoly d →ₗ[ℂ] S ℂ where
  toFun p :=
    (∑ k : Fin (d + 1), y0 ^ k.val * squarefreePoly (d - k.val) (p.1 k)) +
    ∑ b : Fin (d - 1), p.2 b • (y0 ^ (d - (b.val + 2)) * y1 ^ (b.val + 2))
  map_add' p q := by
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, map_add, mul_add,
      add_smul, sum_add_distrib]
    abel
  map_smul' c p := by
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, map_smul,
      mul_smul_comm, smul_smul, smul_add, Finset.smul_sum, RingHom.id_apply,
      smul_eq_mul]

/-- One multiplication by the sum of the eight variables in squarefree coordinates. -/
def raise8 (k : ℕ) :
    (SqFree7 (k + 1) × SqFree7 k) →ₗ[ℂ]
      (SqFree7 (k + 2) × SqFree7 (k + 1)) where
  toFun p := (L' p.1, p.1 + L' p.2)
  map_add' p q := by
    apply Prod.ext
    · exact map_add _ _ _
    · simp only [Prod.fst_add, Prod.snd_add, map_add]; module
  map_smul' c p := by
    apply Prod.ext
    · exact map_smul _ _ _
    · simp only [Prod.smul_fst, Prod.smul_snd, map_smul,
        smul_add, RingHom.id_apply]

/-- The square of the eight-variable raising operator. -/
def raiseSquare8 (k : ℕ) := (raise8 (k + 1)).comp (raise8 k)

/-- The first variable squares to zero, so there are exactly two output equations. -/
theorem raiseSquare8_apply (k : ℕ) (p : SqFree7 (k + 1) × SqFree7 k) :
    raiseSquare8 k p = (L2 p.1, L2 p.2 + (2 : ℂ) • L' p.1) := by
  apply Prod.ext
  · rfl
  · change L' p.1 + L' (p.1 + L' p.2) = _
    rw [map_add]
    change L' p.1 + (L' p.1 + L2 p.2) = _
    module

/-- Lemma B, expressed as annihilation by the actual squarefree raising square. -/
theorem apolar_y0_adic {V : Type*} [AddCommGroup V] [Module ℂ V]
    (f0 : V →ₗ[ℂ] SqFree7 4) (f1 : V →ₗ[ℂ] SqFree7 3) (f : V) :
    raiseSquare8 3 (f0 f, f1 f) = 0 ↔ Apolar f0 f1 f := by
  rw [raiseSquare8_apply]
  constructor
  · intro h
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  · rintro ⟨h0, h1⟩
    exact Prod.ext h0 h1

/-- Each displayed quadric belongs to the family ideal. -/
theorem q_mem_family (lam : ℂ) (u v : Fin 6 → ℂ) (i : Fin 6) :
    q u v i ∈ familyIdeal lam u v :=
  Ideal.subset_span (Or.inl (Set.mem_range_self i))

/-- Each displayed common-factor cubic belongs to the family ideal. -/
theorem g_mem_family (lam : ℂ) (u v : Fin 6 → ℂ) (i : Fin 6) :
    g lam u v i ∈ familyIdeal lam u v :=
  Ideal.subset_span (Or.inr (Set.mem_range_self i))

/-- The diagonal equation gives the quadratic replacement without a cross term. -/
theorem square_replacement (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (i : Fin 6) :
    z i ^ 2 - (C (u i ^ 2) * y0 ^ 2 + C (v i ^ 2) * y1 ^ 2) ∈
      familyIdeal lam u v := by
  have h := q_mem_family lam u v i
  rw [q_diagonal u v i (huv i)] at h
  convert h using 1; ring

/-- A common binary factor replaces an arbitrary squarefree z support at once. -/
theorem support_replacement (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Finset (Fin 6)) :
    T lam * ((∏ i ∈ F, z i) - ∏ i ∈ F, s u v i) ∈ familyIdeal lam u v := by
  classical
  induction F using Finset.induction_on with
  | empty => simp
  | @insert i F hi ih =>
    rw [prod_insert hi, prod_insert hi]
    have h₁ := (familyIdeal lam u v).mul_mem_right (∏ j ∈ F, z j)
      (g_mem_family lam u v i)
    have h₂ := (familyIdeal lam u v).mul_mem_left (s u v i) ih
    convert (familyIdeal lam u v).add_mem h₁ h₂ using 1; simp only [g]; ring

/-- The cubic replacement separates its non-binary term from its binary correction. -/
theorem y1_square_support_replacement (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Finset (Fin 6)) :
    y1 ^ 2 * (∏ i ∈ F, z i) -
      (C lam * y0 ^ 2 * (∏ i ∈ F, z i) + T lam * ∏ i ∈ F, s u v i) ∈
      familyIdeal lam u v := by
  convert support_replacement lam u v F using 1; simp only [T]; ring

section RankTransfer

variable {V : Type*} [AddCommGroup V] [Module ℂ V]
variable {W : Type*} [AddCommGroup W] [Module ℂ W]

/-- Multiplication of the eight input slots, for any specified variable maps. -/
def slotMult (m : Fin 8 → V →ₗ[ℂ] W) : (Fin 8 → V) →ₗ[ℂ] W where
  toFun g := ∑ j, m j (g j)
  map_add' g h := by simp only [Pi.add_apply, map_add, sum_add_distrib]
  map_smul' c g := by
    simp only [Pi.smul_apply, map_smul, Finset.smul_sum, RingHom.id_apply]

/-- The image of the complete squarefree syzygy kernel. -/
def relationSpace (m : Fin 8 → V →ₗ[ℂ] W) (s : W →ₗ[ℂ] SqFree8 5) :
    Submodule ℂ W := (LinearMap.ker (s.comp (slotMult m))).map (slotMult m)

/-- The joint cubic layer extracted from that image. -/
def relationLayer (m : Fin 8 → V →ₗ[ℂ] W) (s : W →ₗ[ℂ] SqFree8 5)
    (ell : W →ₗ[ℂ] SqFree7 3) : Submodule ℂ (SqFree7 3) :=
  (relationSpace m s).map ell

/-- A linear projection cannot increase the relation-space dimension. -/
theorem relationLayer_finrank_le [FiniteDimensional ℂ W] (m : Fin 8 → V →ₗ[ℂ] W)
    (s : W →ₗ[ℂ] SqFree8 5) (ell : W →ₗ[ℂ] SqFree7 3) :
    Module.finrank ℂ (relationLayer m s ell) ≤ Module.finrank ℂ (relationSpace m s) := by
  exact Submodule.finrank_map_le _ _

/-- Embed a first-variable slot and seven remaining slots in the eight-slot source. -/
def sourceTuple (g0 : V) (g : Fin 7 → V) : Fin 8 → V := Fin.cases g0 g

omit [AddCommGroup V] [Module ℂ V] in
@[simp] theorem sourceTuple_zero (g0 : V) (g : Fin 7 → V) :
    sourceTuple g0 g 0 = g0 := rfl

omit [AddCommGroup V] [Module ℂ V] in
@[simp] theorem sourceTuple_succ (g0 : V) (g : Fin 7 → V) (j : Fin 7) :
    sourceTuple g0 g j.succ = g j := rfl

/-- The two product identities sufficient to transfer the sealed theorem.
These are explicit hypotheses, pending polynomial normal-form construction. -/
structure ProductLayers (m : Fin 8 → V →ₗ[ℂ] W)
    (s : W →ₗ[ℂ] SqFree8 5) (ell : W →ₗ[ℂ] SqFree7 3)
    (f0 : V →ₗ[ℂ] SqFree7 4) (f1 : V →ₗ[ℂ] SqFree7 3)
    (f2 : V →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) : Prop where
  squarefree : ∀ g0 g, s (slotMult m (sourceTuple g0 g)) =
    (∑ j, mulVar j (f0 (g j)), f0 g0 + ∑ j, mulVar j (f1 (g j)))
  cubic : ∀ g0 g, ell (slotMult m (sourceTuple g0 g)) = jointLayer f0 f1 f2 a g0 g

/-- Product identities place every squarefree syzygy's cubic layer in the image. -/
theorem layerCondition_of_products (m : Fin 8 → V →ₗ[ℂ] W)
    (s : W →ₗ[ℂ] SqFree8 5) (ell : W →ₗ[ℂ] SqFree7 3)
    (f0 : V →ₗ[ℂ] SqFree7 4) (f1 : V →ₗ[ℂ] SqFree7 3)
    (f2 : V →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ)
    (h : ProductLayers m s ell f0 f1 f2 a) :
    LayerCondition f0 f1 f2 a (relationLayer m s ell) := by
  intro g0 g h0 h1
  refine ⟨slotMult m (sourceTuple g0 g), ?_, h.cubic g0 g⟩
  refine ⟨sourceTuple g0 g, ?_, rfl⟩
  change s (slotMult m (sourceTuple g0 g)) = 0
  rw [h.squarefree, h0, h1]
  rfl

variable [FiniteDimensional ℂ V] [FiniteDimensional ℂ W]

/-- Rank transfer from verified product identities to the complete relation image. -/
theorem chart_finrank_ge_18_of_products (m : Fin 8 → V →ₗ[ℂ] W)
    (s : W →ₗ[ℂ] SqFree8 5) (ell : W →ₗ[ℂ] SqFree7 3)
    (f0 : V →ₗ[ℂ] SqFree7 4) (f1 : V →ₗ[ℂ] SqFree7 3)
    (f2 : V →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ)
    (hH1 : Module.finrank ℂ V = 36)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f)
    (h : ProductLayers m s ell f0 f1 f2 a) :
    18 ≤ Module.finrank ℂ (relationSpace m s) := by
  exact le_trans
    (w54_lefschetz_obstruction_ge_18 f0 f1 f2 a (relationLayer m s ell)
      hH1 hH2 hH3 (layerCondition_of_products m s ell f0 f1 f2 a h))
    (relationLayer_finrank_le m s ell)

/-- The corresponding contradiction, with the product identities retained. -/
theorem chart_excluded_of_products (m : Fin 8 → V →ₗ[ℂ] W)
    (s : W →ₗ[ℂ] SqFree8 5) (ell : W →ₗ[ℂ] SqFree7 3)
    (f0 : V →ₗ[ℂ] SqFree7 4) (f1 : V →ₗ[ℂ] SqFree7 3)
    (f2 : V →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ)
    (hH1 : Module.finrank ℂ V = 36)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f)
    (h : ProductLayers m s ell f0 f1 f2 a)
    (hH4 : Module.finrank ℂ (relationSpace m s) ≤ 17) : False := by
  have hdim := chart_finrank_ge_18_of_products m s ell f0 f1 f2 a hH1 hH2 hH3 h
  omega

end RankTransfer

/-- Coordinate version of squarefree injectivity on an actual quartic subspace. -/
theorem sf_injective_iff (F : Submodule ℂ (StdPoly 4)) :
    Function.Injective ((sf 3).comp F.subtype) ↔
      ∀ f : F, layer 4 0 f = 0 → layer 4 1 f = 0 → f = 0 := by
  constructor
  · intro h f h0 h1
    apply h
    change (layer 4 0 f, layer 4 1 f) = _
    simp only [h0, h1, map_zero]
    rfl
  · intro h f g he
    apply sub_eq_zero.mp
    apply h
    · have hh := congrArg Prod.fst he
      change layer 4 0 f = layer 4 0 g at hh
      simpa only [Submodule.coe_sub, map_sub] using sub_eq_zero.mpr hh
    · have hh := congrArg Prod.snd he
      change layer 4 1 f = layer 4 1 g at hh
      simpa only [Submodule.coe_sub, map_sub] using sub_eq_zero.mpr hh

/-- Specialization of rank transfer to a subspace of the standard quartic coordinates.
The remaining task is to construct the polynomial multiplication maps and discharge
`ProductLayers` for them, rather than postulate those formulas for a chart.
-/
theorem standard_chart_finrank_ge_18_of_products
    (F : Submodule ℂ (StdPoly 4))
    (m : Fin 8 → StdPoly 4 →ₗ[ℂ] StdPoly 5) (a : Fin 7 → ℂ)
    (hH1 : Module.finrank ℂ F = 36)
    (hH2 : Function.Injective ((sf 3).comp F.subtype))
    (hH3 : ∀ f : F, raiseSquare8 3 (sf 3 f) = 0)
    (h : ProductLayers (fun j => (m j).comp F.subtype) (sf 4) (layer 5 2)
      ((layer 4 0).comp F.subtype) ((layer 4 1).comp F.subtype)
      ((layer 4 2).comp F.subtype) a) :
    18 ≤ Module.finrank ℂ
      (relationSpace (fun j => (m j).comp F.subtype) (sf 4)) := by
  apply chart_finrank_ge_18_of_products _ _ _ _ _ _ a hH1
    ((sf_injective_iff F).mp hH2) _ h
  intro f
  exact (apolar_y0_adic _ _ f).mp (hH3 f)

end

end WaringEsymm4.SexticEightW54ChartClosure
