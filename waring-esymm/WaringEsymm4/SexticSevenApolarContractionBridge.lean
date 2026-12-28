module

public import WaringEsymm4.SexticSevenPinchUnconditional
import WaringEsymm4.SexticSevenContractionKernelBound
import WaringEsymm4.SexticSevenRefinedQ45Final
import WaringEsymm4.SexticSevenW18SealedFinal
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Apolar contraction bridge and unconditional full-row forcing for `σ₆,₇` at rank 45

We identify `(Ann(σ₆,₇) / Q)₄` and `(Ann(σ₆,₇) / Q)₅` under set complementation
with the 14-dimensional boundary kernels
`V = ker (∂₃→₂ : (KSub 7 3 → ℂ) → (KSub 7 2 → ℂ))` and
`W = ker (∂₂→₁ : (KSub 7 2 → ℂ) → (Fin 7 → ℂ))`,
together with the seven coordinate-multiplication maps `μᵢ : V →ₗ[ℂ] W`.

Dualizing `μᵢ` identifies a nonzero functional `α ∈ W*` with a symmetric non-potential
edge weighting `w : Fin 7 → Fin 7 → ℂ`, and identifies `ker (v ↦ ∑ i, v i • (α ∘ μᵢ))`
with `coboundaryKernel w`. Rank-nullity and `coboundaryKernel_finrank_le_three` yield
`4 ≤ finrank (contractionSpan μ α)` for every `α ≠ 0`. Applying `shadow_eq_top_of_eleven_le`
to `S : SaturatedTheoremKData 7 45` seals `11 ≤ idealDimension S 4 → idealDimension S 5 = 14`,
the unconditional rank-45 pinch, and unconditional full-row forcing.
-/

namespace WaringEsymm4.SexticSevenApolarContractionBridge

open Finset MvPolynomial BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds SexticSevenPinchUnconditional
open SexticSevenPinchFinal SexticSevenContractionRank4 SexticSevenContractionKernelBound
open SexticSevenRefinedQ45Final SexticSevenW18SealedFinal FormulaFourProfileCapacity

/-! ### 1. Finite-dimensional dot-product duality and incidence operators -/

private noncomputable def dotEquiv (A : Type*) [Fintype A] [DecidableEq A] :
    (A → ℂ) ≃ₗ[ℂ] Module.Dual ℂ (A → ℂ) where
  toFun f := {
    toFun := fun x => ∑ a, f a * x a
    map_add' := fun x y => by simp [mul_add, Finset.sum_add_distrib]
    map_smul' := fun c x => by simp [Finset.mul_sum, mul_left_comm] }
  invFun α a := α (Pi.single a 1)
  left_inv f := by funext a; simp [Pi.single_apply]
  right_inv α := by
    apply LinearMap.ext; intro x
    have hx : x = ∑ a, x a • Pi.single a (1 : ℂ) := by
      funext b; simp [Finset.sum_apply, Pi.single_apply]
    conv_rhs => rw [hx]
    simp [map_sum, map_smul, mul_comm]
  map_add' f g := LinearMap.ext fun x => by simp [add_mul, Finset.sum_add_distrib]
  map_smul' c f := LinearMap.ext fun x => by simp [Finset.mul_sum, mul_assoc]

private theorem annihilator_ker_iff_mem_range_adjoint
    {A B : Type*} [Fintype A] [Fintype B] [DecidableEq A] [DecidableEq B]
    (L : (A → ℂ) →ₗ[ℂ] (B → ℂ)) (Lt : (B → ℂ) →ₗ[ℂ] (A → ℂ))
    (hadj : ∀ y x, ∑ a, Lt y a * x a = ∑ b, y b * L x b) (f : A → ℂ) :
    (∀ x ∈ LinearMap.ker L, ∑ a, f a * x a = 0) ↔ ∃ y : B → ℂ, Lt y = f := by
  have hker : LinearMap.ker Lt =
      (LinearMap.range L).dualAnnihilator.comap (dotEquiv B).toLinearMap := by
    ext y
    simp only [LinearMap.mem_ker, Submodule.mem_comap, LinearEquiv.coe_coe,
      Submodule.mem_dualAnnihilator, LinearMap.mem_range]
    constructor
    · rintro hy _ ⟨x, rfl⟩
      change ∑ b, y b * L x b = 0
      rw [← hadj, hy]; simp
    · intro hy; funext a
      have h0 := hy (L (Pi.single a 1)) ⟨Pi.single a 1, rfl⟩
      change ∑ b, y b * L (Pi.single a 1) b = 0 at h0
      rw [← hadj] at h0
      simpa [Pi.single_apply] using h0
  have hker_dim : Module.finrank ℂ (LinearMap.ker Lt) =
      Module.finrank ℂ (LinearMap.range L).dualAnnihilator := by
    rw [hker]
    have hmap : ((LinearMap.range L).dualAnnihilator.comap (dotEquiv B).toLinearMap).map
        (dotEquiv B).toLinearMap = (LinearMap.range L).dualAnnihilator :=
      Submodule.map_comap_eq_self (by rw [LinearEquiv.range]; exact le_top)
    have hfin := (Submodule.equivMapOfInjective (dotEquiv B).toLinearMap
      (dotEquiv B).injective
      ((LinearMap.range L).dualAnnihilator.comap (dotEquiv B).toLinearMap)).finrank_eq
    rwa [hmap] at hfin
  have hB1 := Subspace.finrank_add_finrank_dualAnnihilator_eq (LinearMap.range L)
  have hB2 := Lt.finrank_range_add_finrank_ker
  have hA1 := Subspace.finrank_add_finrank_dualAnnihilator_eq (LinearMap.ker L)
  have hA2 := L.finrank_range_add_finrank_ker
  let M : Submodule ℂ (Module.Dual ℂ (A → ℂ)) :=
    (LinearMap.range Lt).map (dotEquiv A).toLinearMap
  have hM_le : M ≤ (LinearMap.ker L).dualAnnihilator := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    rw [Submodule.mem_dualAnnihilator]; intro x hx
    change ∑ a, Lt y a * x a = 0
    rw [hadj, LinearMap.mem_ker.mp hx]; simp
  have hM_dim : Module.finrank ℂ M = Module.finrank ℂ (LinearMap.range Lt) :=
    (Submodule.equivMapOfInjective (dotEquiv A).toLinearMap
      (dotEquiv A).injective (LinearMap.range Lt)).finrank_eq.symm
  have hM_eq : M = (LinearMap.ker L).dualAnnihilator :=
    Submodule.eq_of_le_of_finrank_le hM_le (by omega)
  have hmem : (∀ x ∈ LinearMap.ker L, ∑ a, f a * x a = 0) ↔
      dotEquiv A f ∈ (LinearMap.ker L).dualAnnihilator := by
    simp [Submodule.mem_dualAnnihilator, dotEquiv]
  rw [hmem, ← hM_eq]
  simp only [M, Submodule.mem_map, LinearMap.mem_range, LinearEquiv.coe_coe]
  constructor
  · rintro ⟨_, ⟨y, rfl⟩, hy⟩
    exact ⟨y, (dotEquiv A).injective hy⟩
  · rintro ⟨y, rfl⟩
    exact ⟨Lt y, ⟨y, rfl⟩, rfl⟩

private noncomputable def incidenceMap {A B : Type*} [Fintype A]
    (R : A → B → Prop) [DecidableRel R] : (A → ℂ) →ₗ[ℂ] (B → ℂ) where
  toFun g b := ∑ a : A, if R a b then g a else 0
  map_add' g₁ g₂ := by
    ext b; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun a _ => by split_ifs <;> simp
  map_smul' c g := by
    ext b; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => by split_ifs <;> simp

private theorem incidenceMap_adj {A B : Type*} [Fintype A] [Fintype B]
    (R : A → B → Prop) [DecidableRel R] (y : B → ℂ) (x : A → ℂ) :
    ∑ a : A, incidenceMap (fun b a => R a b) y a * x a =
      ∑ b : B, y b * incidenceMap R x b := by
  calc
    ∑ a : A, (∑ b : B, if R a b then y b else 0) * x a
        = ∑ a : A, ∑ b : B, if R a b then y b * x a else 0 :=
          Finset.sum_congr rfl fun a _ => by
            rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun b _ => by split_ifs <;> simp
    _ = ∑ b : B, ∑ a : A, if R a b then y b * x a else 0 := Finset.sum_comm
    _ = ∑ b : B, y b * ∑ a : A, if R a b then x a else 0 :=
          Finset.sum_congr rfl fun b _ => by
            rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun a _ => by split_ifs <;> simp

/-! ### 2. Boundary/coboundary operators and symmetric edge weightings -/

private noncomputable def bdry32 : (KSub 7 3 → ℂ) →ₗ[ℂ] (KSub 7 2 → ℂ) :=
  incidenceMap fun (T : KSub 7 3) (U : KSub 7 2) => U.1 ⊆ T.1

private noncomputable def cobdry23 : (KSub 7 2 → ℂ) →ₗ[ℂ] (KSub 7 3 → ℂ) :=
  incidenceMap fun (U : KSub 7 2) (T : KSub 7 3) => U.1 ⊆ T.1

private noncomputable def bdry21 : (KSub 7 2 → ℂ) →ₗ[ℂ] (Fin 7 → ℂ) :=
  incidenceMap fun (E : KSub 7 2) (i : Fin 7) => i ∈ E.1

private noncomputable def cobdry12 : (Fin 7 → ℂ) →ₗ[ℂ] (KSub 7 2 → ℂ) :=
  incidenceMap fun (i : Fin 7) (E : KSub 7 2) => i ∈ E.1

private def edgeWeight (f : KSub 7 2 → ℂ) (i j : Fin 7) : ℂ :=
  if h : i ≠ j then f ⟨{i, j}, Finset.card_pair h⟩ else 0

private theorem edgeWeight_symm (f : KSub 7 2 → ℂ) (i j : Fin 7) :
    edgeWeight f i j = edgeWeight f j i := by
  by_cases h : i ≠ j
  · simp only [edgeWeight, dite_eq_left h, dite_eq_left h.symm]
    exact congrArg f (Subtype.ext (Finset.pair_comm i j))
  · have h' : ¬ j ≠ i := fun hji => h hji.symm
    simp [edgeWeight, h, h']

private noncomputable def ofSymmWeight (u : Fin 7 → Fin 7 → ℂ) : KSub 7 2 → ℂ :=
  fun E => (∑ a ∈ E.1, ∑ b ∈ E.1.erase a, u a b) / 2

private theorem edgeWeight_ofSymmWeight (u : Fin 7 → Fin 7 → ℂ)
    (hs : ∀ i j, u i j = u j i) {i j : Fin 7} (hij : i ≠ j) :
    edgeWeight (ofSymmWeight u) i j = u i j := by
  simp only [edgeWeight, dite_eq_left hij, ofSymmWeight]
  rw [Finset.sum_pair hij]
  have hi : ({i, j} : Finset (Fin 7)).erase i = {j} := by
    ext x; simp only [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]; grind
  have hj : ({i, j} : Finset (Fin 7)).erase j = {i} := by
    ext x; simp only [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]; grind
  rw [hi, hj, Finset.sum_singleton, Finset.sum_singleton, hs j i]; ring

private theorem cobdry12_eq_iff (f : KSub 7 2 → ℂ) (p : Fin 7 → ℂ) :
    cobdry12 p = f ↔ ∀ i j, i ≠ j → edgeWeight f i j = p i + p j := by
  have heval (E : KSub 7 2) : cobdry12 p E = ∑ a ∈ E.1, p a := by
    change (∑ a : Fin 7, if a ∈ E.1 then p a else 0) = _
    rw [← Finset.sum_filter]; exact Finset.sum_congr (by ext a; simp) fun _ _ => rfl
  constructor
  · rintro rfl i j hij
    simp only [edgeWeight, dite_eq_left hij, heval]
    exact Finset.sum_pair hij
  · intro h; funext E
    obtain ⟨i, j, hij, hE⟩ := Finset.card_eq_two.mp E.2
    have hE' : E = ⟨{i, j}, Finset.card_pair hij⟩ := Subtype.ext hE
    rw [hE', heval, Finset.sum_pair hij]
    have hw := h i j hij
    simp only [edgeWeight, dite_eq_left hij] at hw
    exact hw.symm

private theorem cobdry23_apply_triple (u : KSub 7 2 → ℂ) {i j k : Fin 7}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (T : KSub 7 3) (hT : T.1 = {i, j, k}) :
    cobdry23 u T = edgeCoboundary (edgeWeight u) i j k := by
  let e1 : KSub 7 2 := ⟨{i, j}, Finset.card_pair hij⟩
  let e2 : KSub 7 2 := ⟨{i, k}, Finset.card_pair hik⟩
  let e3 : KSub 7 2 := ⟨{j, k}, Finset.card_pair hjk⟩
  have h12 : e1 ≠ e2 := fun h => by
    have hj : j ∈ e2.1 := h ▸ (by simp [e1] : j ∈ e1.1); simp [e2, hij.symm, hjk] at hj
  have h13 : e1 ≠ e3 := fun h => by
    have hi : i ∈ e3.1 := h ▸ (by simp [e1] : i ∈ e1.1); simp [e3, hij, hik] at hi
  have h23 : e2 ≠ e3 := fun h => by
    have hi : i ∈ e3.1 := h ▸ (by simp [e2] : i ∈ e2.1); simp [e3, hij, hik] at hi
  have hfilt : (Finset.univ.filter fun U : KSub 7 2 => U.1 ⊆ T.1) = {e1, e2, e3} := by
    ext U
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Finset.mem_singleton, hT]
    constructor
    · intro hsub
      obtain ⟨a, b, hab, hU⟩ := Finset.card_eq_two.mp U.2
      have ha : a ∈ ({i, j, k} : Finset (Fin 7)) := hsub (hU ▸ by simp)
      have hb : b ∈ ({i, j, k} : Finset (Fin 7)) := hsub (hU ▸ by simp)
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
      · exact False.elim (hab rfl)
      · exact Or.inl (Subtype.ext hU)
      · exact Or.inr (Or.inl (Subtype.ext hU))
      · exact Or.inl (Subtype.ext (hU.trans (Finset.pair_comm _ _)))
      · exact False.elim (hab rfl)
      · exact Or.inr (Or.inr (Subtype.ext hU))
      · exact Or.inr (Or.inl (Subtype.ext (hU.trans (Finset.pair_comm _ _))))
      · exact Or.inr (Or.inr (Subtype.ext (hU.trans (Finset.pair_comm _ _))))
      · exact False.elim (hab rfl)
    · rintro (rfl | rfl | rfl) <;>
      · intro x hx; simp only [e1, e2, e3, Finset.mem_insert, Finset.mem_singleton] at hx
        rcases hx with rfl | rfl <;> simp
  change (∑ U : KSub 7 2, if U.1 ⊆ T.1 then u U else 0) = _
  rw [← Finset.sum_filter, hfilt, Finset.sum_insert (by simp [h12, h13]),
    Finset.sum_insert (by simp [h23]), Finset.sum_singleton]
  simp only [edgeCoboundary, edgeWeight, dite_eq_left hij, dite_eq_left hik, dite_eq_left hjk,
    e1, e2, e3]
  ring

/-! ### 3. The 14-dimensional apolar spaces `V`, `W`, multiplication `μ`, and rank ≥ 4 -/

/-- The 14-dimensional quartic apolar space `(Ann(σ₆,₇) / Q)₄`, represented on 3-subset
complements as `ker (∂₃→₂)`. -/
public noncomputable def apolarQuarticSpace : Submodule ℂ (KSub 7 3 → ℂ) :=
  LinearMap.ker bdry32

/-- The 14-dimensional quintic apolar space `(Ann(σ₆,₇) / Q)₅`, represented on 2-subset
complements as `ker (∂₂→₁)`. -/
public noncomputable def apolarQuinticSpace : Submodule ℂ (KSub 7 2 → ℂ) :=
  LinearMap.ker bdry21

private noncomputable def complMul (i : Fin 7) : (KSub 7 3 → ℂ) →ₗ[ℂ] (KSub 7 2 → ℂ) where
  toFun g E := if h : i ∉ E.1 then
    g ⟨insert i E.1, by rw [Finset.card_insert_of_notMem h, E.2]⟩ else 0
  map_add' g₁ g₂ := by ext E; dsimp; split_ifs <;> simp
  map_smul' c g := by ext E; dsimp; split_ifs <;> simp

private theorem complMul_mem_ker (i : Fin 7) {g : KSub 7 3 → ℂ}
    (hg : g ∈ apolarQuarticSpace) : complMul i g ∈ apolarQuinticSpace := by
  change bdry21 (complMul i g) = 0; ext a
  change (∑ E : KSub 7 2, if a ∈ E.1 then complMul i g E else 0) = 0
  by_cases hai : a = i
  · subst hai
    exact Finset.sum_eq_zero fun E _ => by by_cases h : a ∈ E.1 <;> simp [complMul, h]
  · have h0 := congrFun (LinearMap.mem_ker.mp hg) ⟨{a, i}, Finset.card_pair hai⟩
    change (∑ T : KSub 7 3, if ({a, i} : Finset (Fin 7)) ⊆ T.1 then g T else 0) = 0 at h0
    suffices hEq : (∑ E : KSub 7 2, if a ∈ E.1 then complMul i g E else 0) =
        ∑ T : KSub 7 3, if ({a, i} : Finset (Fin 7)) ⊆ T.1 then g T else 0 by rw [hEq, h0]
    have hL : (∑ E : KSub 7 2, if a ∈ E.1 then complMul i g E else 0) =
        ∑ E ∈ Finset.univ.filter (fun E : KSub 7 2 => a ∈ E.1 ∧ i ∉ E.1), complMul i g E := by
      rw [Finset.sum_filter]
      exact Finset.sum_congr rfl fun E _ => by
        by_cases ha : a ∈ E.1 <;> by_cases hi : i ∉ E.1 <;> simp [complMul, ha, hi]
    rw [hL, ← Finset.sum_filter]
    refine Finset.sum_bij
      (fun E hE => ⟨insert i E.1, by
        rw [Finset.card_insert_of_notMem (Finset.mem_filter.mp hE).2.2, E.2]⟩)
      ?_ ?_ ?_ ?_
    · intro E hE
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun x hx => ?_⟩
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact Finset.mem_insert_of_mem (Finset.mem_filter.mp hE).2.1
      · exact Finset.mem_insert_self _ E.1
    · intro E₁ hE₁ E₂ hE₂ heq
      have her := congrArg (fun s => Finset.erase s i) (congrArg Subtype.val heq)
      rw [Finset.erase_insert (Finset.mem_filter.mp hE₁).2.2,
        Finset.erase_insert (Finset.mem_filter.mp hE₂).2.2] at her
      exact Subtype.ext her
    · intro T hT
      have hsub : ({a, i} : Finset (Fin 7)) ⊆ T.1 := (Finset.mem_filter.mp hT).2
      have hiT : i ∈ T.1 := hsub (by simp)
      refine ⟨⟨T.1.erase i, by rw [Finset.card_erase_of_mem hiT, T.2]⟩,
        Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          Finset.mem_erase.mpr ⟨hai, hsub (by simp)⟩, Finset.notMem_erase i T.1⟩,
        Subtype.ext (Finset.insert_erase hiT)⟩
    · intro E hE; simp [complMul, (Finset.mem_filter.mp hE).2.2]

/-- Multiplication by the `i`-th variable from `(Ann(σ₆,₇) / Q)₄` to `(Ann(σ₆,₇) / Q)₅`. -/
public noncomputable def apolarMul (i : Fin 7) :
    apolarQuarticSpace →ₗ[ℂ] apolarQuinticSpace where
  toFun g := ⟨complMul i g.1, complMul_mem_ker i g.2⟩
  map_add' g₁ g₂ := Subtype.ext ((complMul i).map_add g₁.1 g₂.1)
  map_smul' c g := Subtype.ext ((complMul i).map_smul c g.1)

private noncomputable def tripleCoeff (f : KSub 7 2 → ℂ) (v : Fin 7 → ℂ) (T : KSub 7 3) : ℂ :=
  ∑ i : Fin 7, if h : i ∈ T.1 then
    v i * f ⟨T.1.erase i, by rw [Finset.card_erase_of_mem h, T.2]⟩ else 0

private theorem tripleCoeff_dot (f : KSub 7 2 → ℂ) (v : Fin 7 → ℂ) (g : KSub 7 3 → ℂ) :
    ∑ i : Fin 7, v i * (∑ E : KSub 7 2, f E * complMul i g E) =
      ∑ T : KSub 7 3, tripleCoeff f v T * g T := by
  have hsingle (i : Fin 7) :
      ∑ E : KSub 7 2, f E * complMul i g E =
        ∑ T : KSub 7 3, (if h : i ∈ T.1 then
          f ⟨T.1.erase i, by rw [Finset.card_erase_of_mem h, T.2]⟩ else 0) * g T := by
    have hL : (∑ E : KSub 7 2, f E * complMul i g E) =
        ∑ E ∈ Finset.univ.filter (fun E : KSub 7 2 => i ∉ E.1), f E * complMul i g E := by
      rw [Finset.sum_filter]
      exact Finset.sum_congr rfl fun E _ => by by_cases hi : i ∉ E.1 <;> simp [complMul, hi]
    have hR : (∑ T : KSub 7 3, (if h : i ∈ T.1 then
          f ⟨T.1.erase i, by rw [Finset.card_erase_of_mem h, T.2]⟩ else 0) * g T) =
        ∑ T ∈ Finset.univ.filter (fun T : KSub 7 3 => i ∈ T.1),
          (if h : i ∈ T.1 then
            f ⟨T.1.erase i, by rw [Finset.card_erase_of_mem h, T.2]⟩ else 0) * g T := by
      rw [Finset.sum_filter]
      exact Finset.sum_congr rfl fun T _ => by by_cases hi : i ∈ T.1 <;> simp [hi]
    rw [hL, hR]
    refine Finset.sum_bij
      (fun E hE => ⟨insert i E.1, by
        rw [Finset.card_insert_of_notMem (Finset.mem_filter.mp hE).2, E.2]⟩)
      (fun _ _ => Finset.mem_filter.mpr ⟨Finset.mem_univ _, Finset.mem_insert_self i _⟩)
      (fun E₁ hE₁ E₂ hE₂ heq => by
        have her := congrArg (fun s => Finset.erase s i) (congrArg Subtype.val heq)
        rw [Finset.erase_insert (Finset.mem_filter.mp hE₁).2,
          Finset.erase_insert (Finset.mem_filter.mp hE₂).2] at her
        exact Subtype.ext her)
      (fun T hT => by
        have hiT : i ∈ T.1 := (Finset.mem_filter.mp hT).2
        exact ⟨⟨T.1.erase i, by rw [Finset.card_erase_of_mem hiT, T.2]⟩,
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, Finset.notMem_erase i T.1⟩,
          Subtype.ext (Finset.insert_erase hiT)⟩)
      (fun E hE => by
        have hiE : i ∉ E.1 := (Finset.mem_filter.mp hE).2
        have hmem : i ∈ insert i E.1 := Finset.mem_insert_self i E.1
        simp only [complMul, LinearMap.coe_mk, AddHom.coe_mk, dite_eq_left hiE, dite_eq_left hmem]
        have hEr : (⟨(insert i E.1).erase i, by
            rw [Finset.card_erase_of_mem hmem, Finset.card_insert_of_notMem hiE, E.2]⟩ : KSub 7 2) = E :=
          Subtype.ext (Finset.erase_insert hiE)
        rw [hEr])
  simp_rw [hsingle, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun T _ => ?_
  simp only [tripleCoeff, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by by_cases hi : i ∈ T.1 <;> simp [hi, mul_assoc]

private theorem tripleCoeff_apply_triple (f : KSub 7 2 → ℂ) (v : Fin 7 → ℂ)
    {a b c : Fin 7} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (T : KSub 7 3) (hT : T.1 = {a, b, c}) :
    tripleCoeff f v T = tripleEvaluation (edgeWeight f) v a b c := by
  have hL : tripleCoeff f v T = ∑ i ∈ T.1,
      if h : i ∈ T.1 then v i * f ⟨T.1.erase i, by rw [Finset.card_erase_of_mem h, T.2]⟩ else 0 :=
    (Finset.sum_subset (Finset.subset_univ _) fun i _ hi => by simp [hi]).symm
  rw [hL]
  have hT_sub : T = ⟨{a, b, c}, by
      rw [Finset.card_insert_of_notMem (by simp [hab, hac]), Finset.card_pair hbc]⟩ :=
    Subtype.ext hT
  subst hT_sub
  rw [Finset.sum_insert (by simp [hab, hac]), Finset.sum_pair hbc]
  have ha : a ∈ ({a, b, c} : Finset (Fin 7)) := by simp
  have hb : b ∈ ({a, b, c} : Finset (Fin 7)) := by simp
  have hc : c ∈ ({a, b, c} : Finset (Fin 7)) := by simp
  simp only [dite_eq_left ha, dite_eq_left hb, dite_eq_left hc]
  have h1 : (⟨({a, b, c} : Finset (Fin 7)).erase a, by
      rw [Finset.card_erase_of_mem ha, Finset.card_insert_of_notMem (by simp [hab, hac]),
        Finset.card_pair hbc]⟩ : KSub 7 2) = ⟨{b, c}, Finset.card_pair hbc⟩ :=
    Subtype.ext (by ext x; simp only [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]; grind)
  have h2 : (⟨({a, b, c} : Finset (Fin 7)).erase b, by
      rw [Finset.card_erase_of_mem hb, Finset.card_insert_of_notMem (by simp [hab, hac]),
        Finset.card_pair hbc]⟩ : KSub 7 2) = ⟨{a, c}, Finset.card_pair hac⟩ :=
    Subtype.ext (by ext x; simp only [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]; grind)
  have h3 : (⟨({a, b, c} : Finset (Fin 7)).erase c, by
      rw [Finset.card_erase_of_mem hc, Finset.card_insert_of_notMem (by simp [hab, hac]),
        Finset.card_pair hbc]⟩ : KSub 7 2) = ⟨{a, b}, Finset.card_pair hab⟩ :=
    Subtype.ext (by ext x; simp only [Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]; grind)
  rw [h1, h2, h3]
  simp only [tripleEvaluation, edgeWeight, dite_eq_left hbc, dite_eq_left hac, dite_eq_left hab]
  ring

private theorem cobdry23_eq_tripleCoeff_iff (f : KSub 7 2 → ℂ) (v : Fin 7 → ℂ) :
    (∃ u : KSub 7 2 → ℂ, cobdry23 u = tripleCoeff f v) ↔ HasCoboundary (edgeWeight f) v := by
  constructor
  · rintro ⟨u, hu⟩
    refine ⟨edgeWeight u, edgeWeight_symm u, fun a b c hab hac hbc => ?_⟩
    let T : KSub 7 3 := ⟨{a, b, c}, by
      rw [Finset.card_insert_of_notMem (by simp [hab, hac]), Finset.card_pair hbc]⟩
    rw [← tripleCoeff_apply_triple f v hab hac hbc T rfl, ← hu,
      cobdry23_apply_triple u hab hac hbc T rfl]
  · rintro ⟨u, hus, hu⟩
    refine ⟨ofSymmWeight u, ?_⟩
    funext T
    obtain ⟨a, b, c, hab, hac, hbc, hT⟩ := Finset.card_eq_three.mp T.2
    rw [cobdry23_apply_triple (ofSymmWeight u) hab hac hbc T hT,
      tripleCoeff_apply_triple f v hab hac hbc T hT, hu a b c hab hac hbc]
    simp only [edgeCoboundary, edgeWeight_ofSymmWeight u hus hab,
      edgeWeight_ofSymmWeight u hus hac, edgeWeight_ofSymmWeight u hus hbc]

/-- Every nonzero dual functional on `(Ann(σ₆,₇) / Q)₅` has contraction span of
dimension at least 4 in `(Ann(σ₆,₇) / Q)₄*`. -/
public theorem apolar_contractionSpan_finrank_ge_four
    (α : Module.Dual ℂ apolarQuinticSpace) (hα : α ≠ 0) :
    4 ≤ Module.finrank ℂ (contractionSpan apolarMul α) := by
  obtain ⟨r, hr⟩ := LinearMap.exists_leftInverse_of_injective
    apolarQuinticSpace.subtype (Submodule.ker_subtype apolarQuinticSpace)
  let f : KSub 7 2 → ℂ := (dotEquiv (KSub 7 2)).symm (α.comp r)
  have hf (h : apolarQuinticSpace) : α h = ∑ E : KSub 7 2, f E * h.1 E := by
    have hcomp : α h = (α.comp r) h.1 := by
      change α h = α (r (apolarQuinticSpace.subtype h))
      have hrh : r (apolarQuinticSpace.subtype h) = h := LinearMap.congr_fun hr h
      rw [hrh]
    rw [hcomp]
    exact (LinearMap.congr_fun ((dotEquiv (KSub 7 2)).apply_symm_apply (α.comp r)) h.1).symm
  have hnopot : ¬ ∃ p : Fin 7 → ℂ, ∀ i j, i ≠ j → edgeWeight f i j = p i + p j := by
    rintro ⟨p, hp⟩; apply hα; apply LinearMap.ext; intro h; rw [hf h]
    exact ((annihilator_ker_iff_mem_range_adjoint bdry21 cobdry12
      (incidenceMap_adj fun (E : KSub 7 2) (i : Fin 7) => i ∈ E.1) f).mpr
      ⟨p, (cobdry12_eq_iff f p).mpr hp⟩) h.1 h.2
  let Φ : (Fin 7 → ℂ) →ₗ[ℂ] Module.Dual ℂ apolarQuarticSpace := {
    toFun := fun v => ∑ i : Fin 7, v i • (α.comp (apolarMul i))
    map_add' := fun v₁ v₂ => by simp [add_smul, Finset.sum_add_distrib]
    map_smul' := fun c v => by simp [Finset.smul_sum, smul_smul] }
  have hrange : LinearMap.range Φ = contractionSpan apolarMul α := by
    apply le_antisymm
    · rintro _ ⟨v, rfl⟩
      change (∑ i : Fin 7, v i • (α.comp (apolarMul i))) ∈ contractionSpan apolarMul α
      exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
    · apply Submodule.span_le.mpr
      rintro _ ⟨i, rfl⟩
      refine ⟨Pi.single i (1 : ℂ), ?_⟩
      change (∑ j : Fin 7, (Pi.single i (1 : ℂ) : Fin 7 → ℂ) j • (α.comp (apolarMul j))) = _
      simp [Pi.single_apply]
  have hker : LinearMap.ker Φ = coboundaryKernel (edgeWeight f) := by
    ext v
    change Φ v = 0 ↔ HasCoboundary (edgeWeight f) v
    rw [← cobdry23_eq_tripleCoeff_iff f v,
      ← annihilator_ker_iff_mem_range_adjoint bdry32 cobdry23
        (incidenceMap_adj fun (T : KSub 7 3) (U : KSub 7 2) => U.1 ⊆ T.1) (tripleCoeff f v)]
    constructor
    · intro hv g hg
      have h0 := LinearMap.congr_fun hv ⟨g, hg⟩
      change (∑ i : Fin 7, v i * α (apolarMul i ⟨g, hg⟩)) = 0 at h0
      simp_rw [hf] at h0
      change (∑ i : Fin 7, v i * ∑ E : KSub 7 2, f E * complMul i g E) = 0 at h0
      rwa [tripleCoeff_dot] at h0
    · intro hv; apply LinearMap.ext; intro g
      change (∑ i : Fin 7, v i * α (apolarMul i g)) = 0
      simp_rw [hf]
      change (∑ i : Fin 7, v i * ∑ E : KSub 7 2, f E * complMul i g.1 E) = 0
      rw [tripleCoeff_dot]; exact hv g.1 g.2
  have hle3 : Module.finrank ℂ (LinearMap.ker Φ) ≤ 3 := by
    rw [hker]
    exact coboundaryKernel_finrank_le_three (edgeWeight f) (edgeWeight_symm f) hnopot
  have hrn := Φ.finrank_range_add_finrank_ker
  rw [hrange, Module.finrank_pi, Fintype.card_fin] at hrn
  omega

/-! ### 4. Complement projection from `HomogPoly 7 d` and exact dimensions -/

private def complSub {d : ℕ} (hd : d ≤ 7) (T : KSub 7 (7 - d)) : KSub 7 d :=
  ⟨T.1ᶜ, by rw [Finset.card_compl, Fintype.card_fin, T.2]; omega⟩

private theorem sfExp_injective {d : ℕ} : Function.Injective (sfExp (n := 7) (d := d)) := by
  intro S₁ S₂ h; apply Subtype.ext; ext i
  have hi : ((sfExp S₁).1 i : ℕ) = ((sfExp S₂).1 i : ℕ) :=
    congrArg (fun a : OrderedExp 7 d => (a.1 i : ℕ)) h
  simp only [sfExp] at hi
  by_cases h1 : i ∈ S₁.1 <;> by_cases h2 : i ∈ S₂.1 <;> simp_all

private theorem complSub_injective {d : ℕ} (hd : d ≤ 7) :
    Function.Injective (complSub hd) :=
  fun _ _ h => Subtype.ext (compl_injective (congrArg Subtype.val h))

private theorem isSquarefreeExp_sfExp {d : ℕ} (S : KSub 7 d) :
    isSquarefreeExp (sfExp S) := fun i => by simp only [sfExp]; split_ifs <;> omega

private theorem eq_sfExp_complSub_of_squarefree {d : ℕ} (hd : d ≤ 7)
    (α : OrderedExp 7 d) (hsf : isSquarefreeExp α) :
    ∃ T : KSub 7 (7 - d), sfExp (complSub hd T) = α := by
  let S : Finset (Fin 7) := Finset.univ.filter fun i => (α.1 i : ℕ) = 1
  have hScard : S.card = d := by
    have hsum : (∑ i : Fin 7, (α.1 i : ℕ)) = ∑ i : Fin 7, if (α.1 i : ℕ) = 1 then 1 else 0 :=
      Finset.sum_congr rfl fun i _ => by
        rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [hi]
    calc S.card = ∑ i : Fin 7, if (α.1 i : ℕ) = 1 then 1 else 0 := by simp [S]
      _ = ∑ i : Fin 7, (α.1 i : ℕ) := hsum.symm
      _ = d := α.2
  refine ⟨⟨Sᶜ, by rw [Finset.card_compl, Fintype.card_fin, hScard]⟩, ?_⟩
  apply Subtype.ext; funext i; apply Fin.ext
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;>
    simp [sfExp, complSub, S, hi]

private noncomputable def complProj (d : ℕ) (hd : d ≤ 7) :
    HomogPoly (K := ℂ) 7 d →ₗ[ℂ] (KSub 7 (7 - d) → ℂ) where
  toFun p T := p (sfExp (complSub hd T))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem complProj_surjective (d : ℕ) (hd : d ≤ 7) :
    Function.Surjective (complProj d hd) := by
  classical
  intro g
  refine ⟨∑ T : KSub 7 (7 - d), g T • Pi.single (sfExp (complSub hd T)) (1 : ℂ), ?_⟩
  ext T₀
  simp only [complProj, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single T₀]
  · simp
  · intro T _ hne
    have hne' : sfExp (complSub hd T₀) ≠ sfExp (complSub hd T) :=
      fun h => hne (complSub_injective hd (sfExp_injective h)).symm
    simp [hne']
  · simp

private theorem ker_complProj (d : ℕ) (hd : d ≤ 7) :
    LinearMap.ker (complProj d hd) = Q (K := ℂ) 7 d := by
  classical
  ext p; constructor
  · intro hp α hα
    have hsf : isSquarefreeExp α := by
      simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not] at hα; exact hα
    obtain ⟨T, rfl⟩ := eq_sfExp_complSub_of_squarefree hd α hsf
    exact congrFun (LinearMap.mem_ker.mp hp) T
  · intro hp; ext T
    exact hp _ (by simp [Q_monoms, isSquarefreeExp_sfExp])

private theorem finrank_map_complProj {r d : ℕ} (S : SaturatedTheoremKData 7 r) (hd : d ≤ 7) :
    Module.finrank ℂ ((S.fullI d).map (complProj d hd)) = idealDimension S d := by
  let f := (complProj d hd).comp (S.fullI d).subtype
  have hrange : LinearMap.range f = (S.fullI d).map (complProj d hd) := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  have hker : LinearMap.ker f = (S.fullI d ⊓ Q (K := ℂ) 7 d).comap (S.fullI d).subtype := by
    ext ⟨p, hp⟩
    simp only [f, LinearMap.mem_ker, LinearMap.comp_apply, Submodule.coe_subtype,
      Submodule.mem_comap, Submodule.mem_inf, hp, true_and]
    change p ∈ LinearMap.ker (complProj d hd) ↔ p ∈ Q (K := ℂ) 7 d
    rw [ker_complProj]
  have hker_dim : Module.finrank ℂ (LinearMap.ker f) =
      Module.finrank ℂ (S.fullI d ⊓ Q (K := ℂ) 7 d : Submodule ℂ (HomogPoly (K := ℂ) 7 d)) := by
    rw [hker]; exact (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq
  have hrn := f.finrank_range_add_finrank_ker
  rw [hrange, hker_dim] at hrn
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq (S.fullI d) (Q (K := ℂ) 7 d)
  have hQ := (Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ
  have hIQ := (S.fullI d ⊔ Q (K := ℂ) 7 d).finrank_quotient_add_finrank
  have hle := squarefreeDimension_le_choose S d
  unfold idealDimension squarefreeDimension at *
  omega

section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private theorem esymm_entry_six {d : ℕ} (hd : d ≤ 6)
    (α : OrderedExp 7 d) (β : OrderedExp 7 (6 - d)) :
    (∏ i : Fin 7, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (esymm (Fin 7) ℂ 6).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin 7, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 6 := by
    rw [Finset.sum_add_distrib, α.2, β.2]; omega
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin 7, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 :=
      Finset.prod_eq_one fun i _ => by
        rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
end

private theorem apolarPair_eq_sum_complProj {d : ℕ} (hd : d ≤ 6)
    (p : HomogPoly (K := ℂ) 7 d) (U : KSub 7 (6 - d)) :
    apolarPair p (esymm (Fin 7) ℂ 6) (sfExp U) =
      ∑ T : KSub 7 (7 - d), if U.1 ⊆ T.1 then complProj d (by omega) p T else 0 := by
  classical
  unfold apolarPair; simp_rw [esymm_entry_six hd]
  have hL : (∑ α : OrderedExp 7 d,
      p α * (if ∀ i, (α.1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1 then (1 : ℂ) else 0)) =
      ∑ α ∈ Finset.univ.filter (fun α : OrderedExp 7 d =>
        ∀ i, (α.1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1), p α := by
    rw [Finset.sum_filter]; exact Finset.sum_congr rfl fun α _ => by split_ifs <;> simp
  rw [hL, ← Finset.sum_filter]; symm
  refine Finset.sum_bij (fun T _ => sfExp (complSub (by omega) T)) ?_
    (fun _ _ _ _ h => complSub_injective (by omega) (sfExp_injective h)) ?_ (fun _ _ => rfl)
  · intro T hT
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun i => ?_⟩
    simp only [sfExp, complSub, Finset.mem_compl]
    by_cases hiU : i ∈ U.1
    · simp [hiU, (Finset.mem_filter.mp hT).2 hiU]
    · by_cases hiT : i ∈ T.1 <;> simp [hiU, hiT]
  · intro α hα
    have hle : ∀ i, (α.1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1 := (Finset.mem_filter.mp hα).2
    obtain ⟨T, hT⟩ := eq_sfExp_complSub_of_squarefree (by omega) α fun i => by have := hle i; omega
    refine ⟨T, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun i hiU => ?_⟩, hT⟩
    by_contra hiT; have h1 := hle i; rw [← hT] at h1
    simp [sfExp, complSub, hiU, hiT] at h1

private theorem apolarPair_four_eq_bdry32 (p : HomogPoly (K := ℂ) 7 4) (U : KSub 7 2) :
    apolarPair p (esymm (Fin 7) ℂ 6) (sfExp U) =
      bdry32 (complProj 4 (by decide) p) U :=
  apolarPair_eq_sum_complProj (by decide : 4 ≤ 6) p U

private theorem apolarPair_five_eq_bdry21 (p : HomogPoly (K := ℂ) 7 5) (a : Fin 7) :
    apolarPair p (esymm (Fin 7) ℂ 6) (sfExp ⟨{a}, Finset.card_singleton a⟩) =
      bdry21 (complProj 5 (by decide) p) a := by
  rw [apolarPair_eq_sum_complProj (by decide : 5 ≤ 6) p ⟨{a}, Finset.card_singleton a⟩]
  change (∑ E : KSub 7 2, if ({a} : Finset (Fin 7)) ⊆ E.1 then _ else 0) =
    ∑ E : KSub 7 2, if a ∈ E.1 then _ else 0
  exact Finset.sum_congr rfl fun E _ => by simp

private theorem mem_apolarIdeal_esymm_iff {d : ℕ} (hd : d ≤ 6)
    (p : HomogPoly (K := ℂ) 7 d) :
    p ∈ apolarIdeal 6 (esymm (Fin 7) ℂ 6) d ↔
      ∀ U : KSub 7 (6 - d), apolarPair p (esymm (Fin 7) ℂ 6) (sfExp U) = 0 := by
  rw [apolarIdeal_esymm_eq_tests hd]
  constructor
  · intro hp U
    have hU : (∑ α : OrderedExp 7 d, esymmTestMatrix 7 6 d (6 - d) U α * p α) = 0 :=
      congrFun hp U
    unfold apolarPair; convert hU using 1
    exact Finset.sum_congr rfl fun α _ => mul_comm _ _
  · intro hp; ext U
    have hU := hp U; unfold apolarPair at hU
    change (∑ α : OrderedExp 7 d, esymmTestMatrix 7 6 d (6 - d) U α * p α) = 0
    convert hU using 1
    exact Finset.sum_congr rfl fun α _ => mul_comm _ _

private theorem apolarIdeal_four_eq_comap :
    apolarIdeal 6 (esymm (Fin 7) ℂ 6) 4 =
      apolarQuarticSpace.comap (complProj 4 (by decide)) := by
  ext p
  rw [mem_apolarIdeal_esymm_iff (by decide : 4 ≤ 6)]
  change (∀ U : KSub 7 2, apolarPair p (esymm (Fin 7) ℂ 6) (sfExp U) = 0) ↔
    bdry32 (complProj 4 (by decide) p) = 0
  simp_rw [apolarPair_four_eq_bdry32, funext_iff]; rfl

private theorem apolarIdeal_five_eq_comap :
    apolarIdeal 6 (esymm (Fin 7) ℂ 6) 5 =
      apolarQuinticSpace.comap (complProj 5 (by decide)) := by
  ext p
  rw [mem_apolarIdeal_esymm_iff (by decide : 5 ≤ 6)]
  change (∀ U : KSub 7 1, apolarPair p (esymm (Fin 7) ℂ 6) (sfExp U) = 0) ↔
    bdry21 (complProj 5 (by decide) p) = 0
  constructor
  · intro hp; ext a
    rw [← apolarPair_five_eq_bdry21]; exact hp ⟨{a}, Finset.card_singleton a⟩
  · intro hp U
    obtain ⟨a, hU⟩ := Finset.card_eq_one.mp U.2
    rw [show U = ⟨{a}, Finset.card_singleton a⟩ from Subtype.ext hU,
      apolarPair_five_eq_bdry21]
    exact congrFun hp a

private theorem finrank_quotient_comap_of_surjective {E F : Type*}
    [AddCommGroup E] [Module ℂ E] [AddCommGroup F] [Module ℂ F]
    (f : E →ₗ[ℂ] F) (hf : Function.Surjective f) (U : Submodule ℂ F) :
    Module.finrank ℂ (E ⧸ U.comap f) = Module.finrank ℂ (F ⧸ U) := by
  let g : E →ₗ[ℂ] F ⧸ U := U.mkQ.comp f
  have hker : LinearMap.ker g = U.comap f := by ext x; simp [g]
  exact ((Submodule.quotEquivOfEq _ _ hker.symm).trans
    (g.quotKerEquivOfSurjective ((Submodule.mkQ_surjective U).comp hf))).finrank_eq

/-- The quartic squarefree apolar space `(Ann(σ₆,₇) / Q)₄` has dimension 14. -/
public theorem apolarQuarticSpace_finrank :
    Module.finrank ℂ apolarQuarticSpace = 14 := by
  have hcod : Module.finrank ℂ ((KSub 7 3 → ℂ) ⧸ apolarQuarticSpace) = 21 := by
    rw [← finrank_quotient_comap_of_surjective (complProj 4 (by decide))
      (complProj_surjective 4 (by decide)) apolarQuarticSpace,
      ← apolarIdeal_four_eq_comap,
      apolarIdeal_esymm_codim (by decide : 4 ≤ 6) (by decide : 6 ≤ 7)]
    norm_num [catalecticantRankEsymm, Nat.choose]
  have htot : Module.finrank ℂ (KSub 7 3 → ℂ) = 35 := by
    rw [Module.finrank_fintype_fun_eq_card, show Fintype.card (KSub 7 3) = Nat.choose 7 3 by
      simp [KSub]]; decide
  have hadd := apolarQuarticSpace.finrank_quotient_add_finrank
  omega

/-- The quintic squarefree apolar space `(Ann(σ₆,₇) / Q)₅` has dimension 14. -/
public theorem apolarQuinticSpace_finrank :
    Module.finrank ℂ apolarQuinticSpace = 14 := by
  have hcod : Module.finrank ℂ ((KSub 7 2 → ℂ) ⧸ apolarQuinticSpace) = 7 := by
    rw [← finrank_quotient_comap_of_surjective (complProj 5 (by decide))
      (complProj_surjective 5 (by decide)) apolarQuinticSpace,
      ← apolarIdeal_five_eq_comap,
      apolarIdeal_esymm_codim (by decide : 5 ≤ 6) (by decide : 6 ≤ 7)]
    norm_num [catalecticantRankEsymm, Nat.choose]
  have htot : Module.finrank ℂ (KSub 7 2 → ℂ) = 21 := by
    rw [Module.finrank_fintype_fun_eq_card, show Fintype.card (KSub 7 2) = Nat.choose 7 2 by
      simp [KSub]]; decide
  have hadd := apolarQuinticSpace.finrank_quotient_add_finrank
  omega

private theorem complProj_mulCoordinate (i : Fin 7) (p : HomogPoly (K := ℂ) 7 4) :
    complProj 5 (by decide) (mulCoordinate i p) =
      complMul i (complProj 4 (by decide) p) := by
  classical
  ext E
  change (∑ α : OrderedExp 7 4,
    if mulExponent i α = sfExp (complSub (by decide : 5 ≤ 7) E) then p α else 0) =
    complMul i (complProj 4 (by decide) p) E
  by_cases hi : i ∉ E.1
  · let T : KSub 7 3 := ⟨insert i E.1, by rw [Finset.card_insert_of_notMem hi, E.2]⟩
    let α₀ : OrderedExp 7 4 := sfExp (complSub (by decide : 4 ≤ 7) T)
    have hmul : mulExponent i α₀ = sfExp (complSub (by decide : 5 ≤ 7) E) := by
      apply Subtype.ext; funext j; apply Fin.ext
      change ((α₀.1 j : ℕ) + if j = i then 1 else 0) = _
      simp only [α₀, T, sfExp, complSub, Finset.mem_compl, Finset.mem_insert]
      by_cases hji : j = i
      · subst hji; simp [hi]
      · by_cases hjE : j ∈ E.1 <;> simp [hji, hjE]
    rw [Finset.sum_eq_single α₀]
    · simp [hmul, complMul, hi, complProj, α₀, T]
    · intro α _ hne
      have hne' : mulExponent i α ≠ sfExp (complSub (by decide : 5 ≤ 7) E) := by
        rw [← hmul]; exact fun h => hne ((mulExponent_strictMono i).injective h)
      simp [hne']
    · simp
  · simp only [complMul, LinearMap.coe_mk, AddHom.coe_mk, dite_eq_right hi]
    refine Finset.sum_eq_zero fun α _ => ?_
    have hne : mulExponent i α ≠ sfExp (complSub (by decide : 5 ≤ 7) E) := fun h => by
      have hval := congrArg (fun a : OrderedExp 7 5 => (a.1 i : ℕ)) h
      simp [mulExponent, sfExp, complSub, not_not.mp hi] at hval
    simp [hne]

/-! ### 5. Unconditional full-shadow, rank-45 pinch, and full-row forcing -/

/-- Any rank-45 extracted ideal with `idealDimension S 4 ≥ 11` has full quintic
squarefree image `idealDimension S 5 = 14`. -/
public theorem extracted_b5_eq_fourteen_of_b4_ge_eleven
    (S : SaturatedTheoremKData 7 45) (h4 : 11 ≤ idealDimension S 4) :
    idealDimension S 5 = 14 := by
  have hle4 : (S.fullI 4).map (complProj 4 (by decide)) ≤ apolarQuarticSpace := by
    rintro _ ⟨p, hp, rfl⟩; change bdry32 (complProj 4 (by decide) p) = 0; ext U
    rw [← apolarPair_four_eq_bdry32]; exact S.apolar 4 (by decide) p hp (sfExp U)
  have hle5 : (S.fullI 5).map (complProj 5 (by decide)) ≤ apolarQuinticSpace := by
    rintro _ ⟨p, hp, rfl⟩; change bdry21 (complProj 5 (by decide) p) = 0; ext a
    rw [← apolarPair_five_eq_bdry21]
    exact S.apolar 5 (by decide) p hp (sfExp ⟨{a}, Finset.card_singleton a⟩)
  let B : Submodule ℂ apolarQuarticSpace :=
    ((S.fullI 4).map (complProj 4 (by decide))).comap apolarQuarticSpace.subtype
  let C : Submodule ℂ apolarQuinticSpace :=
    ((S.fullI 5).map (complProj 5 (by decide))).comap apolarQuinticSpace.subtype
  have hBdim : Module.finrank ℂ B = idealDimension S 4 := by
    rw [← finrank_map_complProj S (by decide : 4 ≤ 7)]
    exact (Submodule.comapSubtypeEquivOfLe hle4).finrank_eq
  have hCdim : Module.finrank ℂ C = idealDimension S 5 := by
    rw [← finrank_map_complProj S (by decide : 5 ≤ 7)]
    exact (Submodule.comapSubtypeEquivOfLe hle5).finrank_eq
  have hμ : ∀ i, ∀ v ∈ B, apolarMul i v ∈ C := by
    rintro i v ⟨p, hp, hv⟩
    refine ⟨mulCoordinate i p, S.fullGraded 4 i p hp, ?_⟩
    change complProj 5 (by decide) (mulCoordinate i p) = complMul i v.1
    rw [complProj_mulCoordinate, hv]; rfl
  have hCtop : C = ⊤ :=
    shadow_eq_top_of_eleven_le apolarMul B C hμ
      apolarQuarticSpace_finrank (by omega) apolar_contractionSpan_finrank_ge_four
  rw [← hCdim, hCtop, finrank_top, apolarQuinticSpace_finrank]

/-- Unconditional three-triple pinch for every rank-45 border-apolar extraction of `σ₆,₇`. -/
public theorem extracted_rank45_pinch_unconditional
    (S : SaturatedTheoremKData 7 45) :
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (12, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (13, 14, 6) ∨
    (idealDimension S 4, idealDimension S 5, idealDimension S 6) = (14, 14, 6) :=
  extracted_rank45_pinch_of_refined_growth_and_full_shadow S
    (extracted_b5_eq_fourteen_of_b4_ge_eleven S)
    (extracted_refined_q45_growth S)

/-- Unconditional full-row forcing for every rank-45 border-apolar extraction of `σ₆,₇`. -/
public theorem extracted_fullRow_unconditional
    (S : SaturatedTheoremKData 7 45) :
    7 ∈ rowProfile (initialQExponents S) := by
  have hb5 : idealDimension S 5 = 14 := by
    rcases extracted_rank45_pinch_unconditional S with h | h | h <;>
      exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) h
  have hM5 := (extracted_rank45_dimensions S).2.2.1
  exact extracted_fullRow_of_M5 S (by omega)

end WaringEsymm4.SexticSevenApolarContractionBridge
