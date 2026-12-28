module

public import WaringEsymm4.SexticEightW48ThreeAnnihilator
public import WaringEsymm4.UnconditionalTheoremK
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

@[expose] public section

/-!
# W47 Algebraic Four-Layer Decomposition & Shadow Lower Bounds for `σ₆,₈`

Formalizes the audited Astra W47 algebraic four-layer decomposition, multiplication inequality,
and shadow lower bounds (REPORT.md §§1, 4–6), combined with W48's full-shadow theorem:
1. **Eight-Variable Squarefree Algebra & Four-Layer Split (§1)**:
   `SqFree8 K (k + 2) ≃ₗ[K] D_k × D_{k+1} × D_{k+1} × D_{k+2}` splits degree 4 and degree 5
   into four `(y₀, y₁)`-layers. On `E4_8 K = ker(Z₈² : D₄(8) → D₆(8))` (identified over `ℂ`
   with `(Ann(σ₆,₈) / Q)₄`), the weight filtration yields `β ≤ V₆`, `Π₁ ≤ W₆`, `Π₀ ≤ W₆`, with
   `dim Π₀ + dim Π₁ + dim β = dim B₄` (using injectivity of `Z₆² : D₂ → D₄` in char 0).
2. **Exact Four-Layer Multiplication Inequality (`four_layer_dim_inequality`, §4.1)**:
   For any `B₄ ≤ SqFree8 K 4`, `B₅ ≤ SqFree8 K 5` with `X_j · B₄ ⊆ B₅`:
   `dim(Π₀ ⊔ Π₁) + dim(β ⊔ shadowW6 Π₀) + dim(β ⊔ shadowW6 Π₁) + dim(shadowV6 β) ≤ dim B₅`.
3. **Exact Shadow Lower Bounds (`sW_lower_bound`, `sW_w48_lower_bound`, `sV_lower_bound`, §4.2)**:
   Leading-monomial passage gives `leadMasks6 (W6 K) ⊆ pivW` and `leadMasks6 (V6 K) ⊆ pivV`.
   A binary-tree shadow certificate on `pivW` yields `sW (dim U) ≤ dim (shadowW6 U)` (upgraded
   to `14` for `11 ≤ dim U` by W48), while edge-vertex incidence yields `sV (dim B) ≤ dim (shadowV6 B)`.
4. **Combined W47+W48 Algebraic Lower Bound & Border-Apolar Bridge**:
   Proves `L_w48 (dim Π₀) (dim Π₁) (dim β) ≤ dim B₅`, excluding `(31, 35, 43)`, `(31, 35, 44)`,
   and `(32, 36, 44)` realizations unconditionally over `ℂ` and for `S : SaturatedTheoremKData 8 r`.
-/

namespace WaringEsymm4.SexticEightW47FourLayerAlgebraic

open Finset MvPolynomial BorderApolarity
open SexticEightFourLayerShadow SexticEightW48ThreeAnnihilator
open scoped BigOperators

/-! ### Section 1: Eight-Variable Squarefree Algebra & Four-Layer Split -/

section EightVarSquarefree

variable {K : Type*} [Field K]

abbrev Mon8 (k : ℕ) := {S : Finset (Fin 8) // S.card = k}
abbrev SqFree8 (K : Type*) (k : ℕ) := Mon8 k → K

/-- Multiplication by the `j`-th variable in `D(8) = K[y₀, y₁, z₀, …, z₅]/(y₀², y₁², z_j²)`. -/
def mulVar8 {k : ℕ} (j : Fin 8) : SqFree8 K k →ₗ[K] SqFree8 K (k + 1) where
  toFun f S := if h : j ∈ S.1 then f ⟨S.1.erase j, by rw [card_erase_of_mem h, S.2]; omega⟩ else 0
  map_add' _ _ := by ext S; dsimp; split_ifs <;> simp
  map_smul' _ _ := by ext S; dsimp; split_ifs <;> simp

def Z8 {k : ℕ} : SqFree8 K k →ₗ[K] SqFree8 K (k + 1) := ∑ j : Fin 8, mulVar8 j
def Z8sq {k : ℕ} : SqFree8 K k →ₗ[K] SqFree8 K (k + 2) := Z8.comp Z8
def E4_8 (K : Type*) [Field K] : Submodule K (SqFree8 K 4) := LinearMap.ker Z8sq
def E5_8 (K : Type*) [Field K] : Submodule K (SqFree8 K 5) := LinearMap.ker Z8sq

/-- Multiplication shadow `D₁ B = ∑ j, z_j B ⊂ D₅` of a quartic 6-variable subspace `B`. -/
def shadowV6 (B : Submodule K (SqFree6 K 4)) : Submodule K (SqFree6 K 5) :=
  ⨆ j : Fin 6, B.map (mulVar6 j)

/-- Embedding of the six `z`-variables into `Fin 8` (after `y₀ = 0`, `y₁ = 1`). -/
def zIdx (j : Fin 6) : Fin 8 := ⟨j.val + 2, by omega⟩

private lemma zIdx_inj : Function.Injective zIdx := fun _ _ h =>
  Fin.ext (by have := congrArg Fin.val h; simp [zIdx] at this; omega)
private lemma zIdx_ne_zero (j : Fin 6) : zIdx j ≠ 0 := fun h => by
  have := congrArg Fin.val h; simp [zIdx] at this
private lemma zIdx_ne_one (j : Fin 6) : zIdx j ≠ 1 := fun h => by
  have := congrArg Fin.val h; simp [zIdx] at this

/-- Eight-variable support associated to `(y₀^a, y₁^b, z^T)`. -/
def embedSet (a b : Bool) (T : Finset (Fin 6)) : Finset (Fin 8) :=
  (if a then {0} else ∅) ∪ ((if b then {1} else ∅) ∪ T.image zIdx)

private lemma mem_embedSet_zero (a b : Bool) (T : Finset (Fin 6)) :
    (0 : Fin 8) ∈ embedSet a b T ↔ a = true := by
  have h01 : (0 : Fin 8) ≠ 1 := by decide
  cases a <;> cases b <;> simp [embedSet, h01, fun j => (zIdx_ne_zero j)]

private lemma mem_embedSet_one (a b : Bool) (T : Finset (Fin 6)) :
    (1 : Fin 8) ∈ embedSet a b T ↔ b = true := by
  have h10 : (1 : Fin 8) ≠ 0 := by decide
  cases a <;> cases b <;> simp [embedSet, h10, fun j => (zIdx_ne_one j)]

private lemma mem_embedSet_zIdx (a b : Bool) (T : Finset (Fin 6)) (j : Fin 6) :
    zIdx j ∈ embedSet a b T ↔ j ∈ T := by
  cases a <;> cases b <;> simp [embedSet, zIdx_ne_zero, zIdx_ne_one, zIdx_inj.eq_iff]

lemma card_embedSet (a b : Bool) (T : Finset (Fin 6)) :
    (embedSet a b T).card = a.toNat + b.toNat + T.card := by
  have h01 : (0 : Fin 8) ≠ 1 := by decide
  have h1 : Disjoint (if b then ({1} : Finset (Fin 8)) else ∅) (T.image zIdx) := by
    cases b <;> simp [zIdx_ne_one]
  have h0 : Disjoint (if a then ({0} : Finset (Fin 8)) else ∅)
      ((if b then ({1} : Finset (Fin 8)) else ∅) ∪ T.image zIdx) := by
    cases a <;> cases b <;> simp [h01, zIdx_ne_zero]
  rw [embedSet, card_union_of_disjoint h0, card_union_of_disjoint h1, card_image_of_injective _ zIdx_inj]
  cases a <;> cases b <;> simp; omega

private lemma erase_embedSet_zero (b : Bool) (T : Finset (Fin 6)) :
    (embedSet true b T).erase 0 = embedSet false b T := by
  ext x; by_cases hx : x = 0
  · subst hx; simp [mem_embedSet_zero]
  · cases b <;> simp [embedSet, hx]

private lemma erase_embedSet_one (a : Bool) (T : Finset (Fin 6)) :
    (embedSet a true T).erase 1 = embedSet a false T := by
  ext x; by_cases hx : x = 1
  · subst hx; simp [mem_embedSet_one]
  · cases a <;> simp [embedSet, hx]

private lemma erase_embedSet_zIdx (a b : Bool) (T : Finset (Fin 6)) (j : Fin 6) :
    (embedSet a b T).erase (zIdx j) = embedSet a b (T.erase j) := by
  ext x; simp only [mem_erase, embedSet, mem_union, mem_image]
  constructor
  · rintro ⟨hneq, ha | hb | ⟨k, hk, rfl⟩⟩
    · exact Or.inl ha
    · exact Or.inr (Or.inl hb)
    · exact Or.inr (Or.inr ⟨k, ⟨fun h => hneq (congrArg zIdx h), hk⟩, rfl⟩)
  · rintro (ha | hb | ⟨k, ⟨hkj, hk⟩, rfl⟩)
    · refine ⟨?_, Or.inl ha⟩; cases a <;> simp at ha; subst ha; exact (zIdx_ne_zero j).symm
    · refine ⟨?_, Or.inr (Or.inl hb)⟩; cases b <;> simp at hb; subst hb; exact (zIdx_ne_one j).symm
    · exact ⟨fun h => hkj (zIdx_inj h), Or.inr (Or.inr ⟨k, hk, rfl⟩)⟩

/-- Extract the `y₀^a y₁^b`-layer of a degree-`k` squarefree polynomial in eight variables. -/
def projLayer (a b : Bool) {r k : ℕ} (hk : a.toNat + b.toNat + r = k) :
    SqFree8 K k →ₗ[K] SqFree6 K r where
  toFun f T := f ⟨embedSet a b T.1, by rw [card_embedSet, T.2, hk]⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

abbrev proj4_00 : SqFree8 K 4 →ₗ[K] SqFree6 K 4 := projLayer false false (by decide)
abbrev proj4_01 : SqFree8 K 4 →ₗ[K] SqFree6 K 3 := projLayer false true  (by decide)
abbrev proj4_10 : SqFree8 K 4 →ₗ[K] SqFree6 K 3 := projLayer true  false (by decide)
abbrev proj4_11 : SqFree8 K 4 →ₗ[K] SqFree6 K 2 := projLayer true  true  (by decide)
abbrev proj5_00 : SqFree8 K 5 →ₗ[K] SqFree6 K 5 := projLayer false false (by decide)
abbrev proj5_01 : SqFree8 K 5 →ₗ[K] SqFree6 K 4 := projLayer false true  (by decide)
abbrev proj5_10 : SqFree8 K 5 →ₗ[K] SqFree6 K 4 := projLayer true  false (by decide)
abbrev proj5_11 : SqFree8 K 5 →ₗ[K] SqFree6 K 3 := projLayer true  true  (by decide)

lemma decompose_mon8 {k : ℕ} (S : Mon8 k) :
    let a : Bool := decide ((0 : Fin 8) ∈ S.1)
    let b : Bool := decide ((1 : Fin 8) ∈ S.1)
    let T : Finset (Fin 6) := univ.filter fun j => zIdx j ∈ S.1
    S.1 = embedSet a b T ∧ a.toNat + b.toNat + T.card = k := by
  intro a b T
  have heq : S.1 = embedSet a b T := by
    ext x
    have hx : x = 0 ∨ x = 1 ∨ ∃ j : Fin 6, x = zIdx j := by
      by_cases h0 : x.val = 0; · exact Or.inl (Fin.ext h0)
      · by_cases h1 : x.val = 1; · exact Or.inr (Or.inl (Fin.ext h1))
        · exact Or.inr (Or.inr ⟨⟨x.val - 2, by omega⟩, Fin.ext (by simp [zIdx]; omega)⟩)
    rcases hx with rfl | rfl | ⟨j, rfl⟩
    · rw [mem_embedSet_zero]; simp [a]
    · rw [mem_embedSet_one]; simp [b]
    · rw [mem_embedSet_zIdx]; simp [T]
  exact ⟨heq, by rw [← card_embedSet a b T, ← heq, S.2]⟩

/-- Four-layer direct-sum equivalence `D_{k+2}(8) ≃ₗ[K] D_k(z) × D_{k+1}(z) × D_{k+1}(z) × D_{k+2}(z)`. -/
def sqFree8Decomp (K : Type*) [Field K] (k : ℕ) :
    SqFree8 K (k + 2) ≃ₗ[K] SqFree6 K k × SqFree6 K (k + 1) × SqFree6 K (k + 1) × SqFree6 K (k + 2) where
  toFun f :=
    (projLayer true true (by simp; omega) f, projLayer true false (by simp; omega) f,
     projLayer false true (by simp; omega) f, projLayer false false (by simp) f)
  invFun q S :=
    if h0 : (0 : Fin 8) ∈ S.1 then
      if h1 : (1 : Fin 8) ∈ S.1 then
        q.1 ⟨univ.filter (fun j : Fin 6 => zIdx j ∈ S.1), by have := (decompose_mon8 S).2; simp [h0, h1] at this; omega⟩
      else q.2.1 ⟨univ.filter (fun j : Fin 6 => zIdx j ∈ S.1), by have := (decompose_mon8 S).2; simp [h0, h1] at this; omega⟩
    else
      if h1 : (1 : Fin 8) ∈ S.1 then
        q.2.2.1 ⟨univ.filter (fun j : Fin 6 => zIdx j ∈ S.1), by have := (decompose_mon8 S).2; simp [h0, h1] at this; omega⟩
      else q.2.2.2 ⟨univ.filter (fun j : Fin 6 => zIdx j ∈ S.1), by have := (decompose_mon8 S).2; simp [h0, h1] at this; omega⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := by
    ext S; dsimp only; obtain ⟨heq, _⟩ := decompose_mon8 S
    by_cases h0 : (0 : Fin 8) ∈ S.1 <;> by_cases h1 : (1 : Fin 8) ∈ S.1 <;>
      simp only [h0, h1, ↓reduceDIte, projLayer, LinearMap.coe_mk, AddHom.coe_mk] <;>
      exact congrArg f (Subtype.ext (by simpa [h0, h1] using heq.symm))
  right_inv q := by
    rcases q with ⟨f11, f10, f01, f00⟩
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;>
      (ext T; simp [projLayer, mem_embedSet_zero, mem_embedSet_one, mem_embedSet_zIdx])

abbrev sqFree8Decomp4 (K : Type*) [Field K] := sqFree8Decomp K 2
abbrev sqFree8Decomp5 (K : Type*) [Field K] := sqFree8Decomp K 3

private lemma eq_zero_of_projLayer_eq_zero {k : ℕ} (f : SqFree8 K (k + 2))
    (h00 : projLayer false false (r := k + 2) (by simp) f = 0)
    (h01 : projLayer false true  (r := k + 1) (by simp; omega) f = 0)
    (h10 : projLayer true  false (r := k + 1) (by simp; omega) f = 0)
    (h11 : projLayer true  true  (r := k) (by simp; omega) f = 0) : f = 0 :=
  (sqFree8Decomp K k).injective (by
    change (projLayer true true _ f, projLayer true false _ f, projLayer false true _ f,
      projLayer false false _ f) = (0, 0, 0, 0)
    rw [h11, h10, h01, h00])

/-! ### Multiplication, `Z₈²` Commutation, and `Z₆²` Formula -/

private lemma projLayer_mulVar8_zIdx (a b : Bool) {r k : ℕ}
    (hk : a.toNat + b.toNat + r = k) (j : Fin 6) (f : SqFree8 K k) :
    projLayer a b (by omega : a.toNat + b.toNat + (r + 1) = k + 1) (mulVar8 (zIdx j) f) =
      mulVar6 j (projLayer a b hk f) := by
  ext T; simp only [projLayer, mulVar8, mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hj : j ∈ T.1
  · have hzj : zIdx j ∈ embedSet a b T.1 := (mem_embedSet_zIdx a b T.1 j).mpr hj
    simp only [hj, hzj, ↓reduceDIte]; exact congrArg f (Subtype.ext (erase_embedSet_zIdx a b T.1 j))
  · have hzj : zIdx j ∉ embedSet a b T.1 := fun h => hj ((mem_embedSet_zIdx a b T.1 j).mp h)
    simp only [hj, hzj, ↓reduceDIte]

private lemma projLayer_mulVar8_zero_false (b : Bool) {r k : ℕ}
    (hk : (false).toNat + b.toNat + r = k + 1) (f : SqFree8 K k) :
    projLayer false b hk (mulVar8 0 f) = 0 := by
  ext T; simp [projLayer, mulVar8, mem_embedSet_zero]

private lemma projLayer_mulVar8_zero_true (b : Bool) {r k : ℕ}
    (hk : (false).toNat + b.toNat + r = k) (f : SqFree8 K k) :
    projLayer true b (by simp at hk ⊢; omega : (true).toNat + b.toNat + r = k + 1) (mulVar8 0 f) =
      projLayer false b hk f := by
  ext T; simp only [projLayer, mulVar8, LinearMap.coe_mk, AddHom.coe_mk, mem_embedSet_zero, ↓reduceDIte]
  exact congrArg f (Subtype.ext (erase_embedSet_zero b T.1))

private lemma projLayer_mulVar8_one_false (a : Bool) {r k : ℕ}
    (hk : a.toNat + (false).toNat + r = k + 1) (f : SqFree8 K k) :
    projLayer a false hk (mulVar8 1 f) = 0 := by
  ext T; simp [projLayer, mulVar8, mem_embedSet_one]

private lemma projLayer_mulVar8_one_true (a : Bool) {r k : ℕ}
    (hk : a.toNat + (false).toNat + r = k) (f : SqFree8 K k) :
    projLayer a true (by simp at hk ⊢; omega : a.toNat + (true).toNat + r = k + 1) (mulVar8 1 f) =
      projLayer a false hk f := by
  ext T; simp only [projLayer, mulVar8, LinearMap.coe_mk, AddHom.coe_mk, mem_embedSet_one, ↓reduceDIte]
  exact congrArg f (Subtype.ext (erase_embedSet_one a T.1))

private lemma Z8_eq_split {k : ℕ} (f : SqFree8 K k) :
    Z8 f = mulVar8 0 f + mulVar8 1 f + ∑ j : Fin 6, mulVar8 (zIdx j) f := by
  change (∑ i : Fin 8, mulVar8 i f) = _; rw [Fin.sum_univ_succ, Fin.sum_univ_succ, ← add_assoc]; rfl

private lemma projLayer_Z8_00 {k : ℕ} (f : SqFree8 K k) :
    projLayer false false (r := k + 1) (by simp) (Z8 f) =
      Z6 (projLayer false false (r := k) (by simp) f) := by
  rw [Z8_eq_split, map_add, map_add, map_sum, projLayer_mulVar8_zero_false, projLayer_mulVar8_one_false,
    zero_add, zero_add]
  change (∑ j : Fin 6, _) = ∑ j : Fin 6, mulVar6 j _
  exact sum_congr rfl fun j _ => projLayer_mulVar8_zIdx false false (by simp) j f

private lemma projLayer_Z8_01 {k : ℕ} (f : SqFree8 K (k + 1)) :
    projLayer false true (r := k + 1) (by simp; omega) (Z8 f) =
      projLayer false false (r := k + 1) (by simp) f +
        Z6 (projLayer false true (r := k) (by simp; omega) f) := by
  rw [Z8_eq_split, map_add, map_add, map_sum, projLayer_mulVar8_zero_false,
    projLayer_mulVar8_one_true false (by simp), zero_add]
  congr 1; change (∑ j : Fin 6, _) = ∑ j : Fin 6, mulVar6 j _
  exact sum_congr rfl fun j _ => projLayer_mulVar8_zIdx false true (by simp; omega) j f

private lemma projLayer_Z8_10 {k : ℕ} (f : SqFree8 K (k + 1)) :
    projLayer true false (r := k + 1) (by simp; omega) (Z8 f) =
      projLayer false false (r := k + 1) (by simp) f +
        Z6 (projLayer true false (r := k) (by simp; omega) f) := by
  rw [Z8_eq_split, map_add, map_add, map_sum, projLayer_mulVar8_zero_true false (by simp),
    projLayer_mulVar8_one_false, add_zero]
  congr 1; change (∑ j : Fin 6, _) = ∑ j : Fin 6, mulVar6 j _
  exact sum_congr rfl fun j _ => projLayer_mulVar8_zIdx true false (by simp; omega) j f

private lemma projLayer_Z8_11 {k : ℕ} (f : SqFree8 K (k + 2)) :
    projLayer true true (r := k + 1) (by simp; omega) (Z8 f) =
      projLayer false true (r := k + 1) (by simp; omega) f +
        projLayer true false (r := k + 1) (by simp; omega) f +
        Z6 (projLayer true true (r := k) (by simp; omega) f) := by
  rw [Z8_eq_split, map_add, map_add, map_sum, projLayer_mulVar8_zero_true true (by simp; omega),
    projLayer_mulVar8_one_true true (by simp; omega)]
  congr 1; change (∑ j : Fin 6, _) = ∑ j : Fin 6, mulVar6 j _
  exact sum_congr rfl fun j _ => projLayer_mulVar8_zIdx true true (by simp; omega) j f

/-- The four explicit `Z₈²` equations in degree 4 on the four `(y₀, y₁)`-layers. -/
theorem Z8sq_deg4_layers (f : SqFree8 K 4) :
    projLayer false false (by decide : 0 + 0 + 6 = 6) (Z8sq f) = Z6sq (proj4_00 f) ∧
    projLayer false true  (by decide : 0 + 1 + 5 = 6) (Z8sq f) =
      (2 : K) • Z6 (proj4_00 f) + Z6sq (proj4_01 f) ∧
    projLayer true  false (by decide : 1 + 0 + 5 = 6) (Z8sq f) =
      (2 : K) • Z6 (proj4_00 f) + Z6sq (proj4_10 f) ∧
    projLayer true  true  (by decide : 1 + 1 + 4 = 6) (Z8sq f) =
      (2 : K) • proj4_00 f + (2 : K) • Z6 (proj4_01 f) +
        (2 : K) • Z6 (proj4_10 f) + Z6sq (proj4_11 f) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change projLayer false false _ (Z8 (Z8 f)) = Z6 (Z6 (proj4_00 f))
    rw [projLayer_Z8_00 (k := 5), projLayer_Z8_00 (k := 4)]
  · change projLayer false true _ (Z8 (Z8 f)) = (2 : K) • Z6 (proj4_00 f) + Z6 (Z6 (proj4_01 f))
    rw [projLayer_Z8_01 (k := 4), projLayer_Z8_00 (k := 4), projLayer_Z8_01 (k := 3), map_add]; module
  · change projLayer true false _ (Z8 (Z8 f)) = (2 : K) • Z6 (proj4_00 f) + Z6 (Z6 (proj4_10 f))
    rw [projLayer_Z8_10 (k := 4), projLayer_Z8_00 (k := 4), projLayer_Z8_10 (k := 3), map_add]; module
  · change projLayer true true _ (Z8 (Z8 f)) =
      (2 : K) • proj4_00 f + (2 : K) • Z6 (proj4_01 f) + (2 : K) • Z6 (proj4_10 f) + Z6 (Z6 (proj4_11 f))
    rw [projLayer_Z8_11 (k := 3), projLayer_Z8_01 (k := 3), projLayer_Z8_10 (k := 3),
      projLayer_Z8_11 (k := 2), map_add, map_add]; module

/-- Unified `Z²` subset-sum identity on any `n`-variable squarefree monomial space. -/
private lemma Zsq_apply_general {n k : ℕ}
    (mulV : ∀ {d}, Fin n → ({S : Finset (Fin n) // S.card = d} → K) →
      ({S : Finset (Fin n) // S.card = d + 1} → K))
    (hmul : ∀ {d} (j : Fin n) (f : {S : Finset (Fin n) // S.card = d} → K)
      (S : {S : Finset (Fin n) // S.card = d + 1}),
      mulV j f S = if h : j ∈ S.1 then f ⟨S.1.erase j, by rw [card_erase_of_mem h, S.2]; omega⟩ else 0)
    (f : {S : Finset (Fin n) // S.card = k} → K) (R : {S : Finset (Fin n) // S.card = k + 2}) :
    (∑ i : Fin n, ∑ j : Fin n, mulV i (mulV j f) R) =
      2 * ∑ P : {S : Finset (Fin n) // S.card = k}, if P.1 ⊆ R.1 then f P else 0 := by
  have h1 : ∀ i j : Fin n, mulV i (mulV j f) R =
      if h : i ∈ R.1 ∧ j ∈ R.1 ∧ j ≠ i then
        f ⟨(R.1.erase i).erase j, by
          rw [card_erase_of_mem (mem_erase.mpr ⟨h.2.2, h.2.1⟩), card_erase_of_mem h.1, R.2]; omega⟩
      else 0 := fun i j => by
    rw [hmul i]; by_cases hi : i ∈ R.1
    · rw [dite_eq_left hi, hmul j]
      by_cases hj : j ∈ R.1.erase i
      · have hji := mem_erase.mp hj
        rw [dite_eq_left hj, dite_eq_left ⟨hi, hji.2, hji.1⟩]
      · have hnot : ¬ (i ∈ R.1 ∧ j ∈ R.1 ∧ j ≠ i) := fun h => hj (mem_erase.mpr ⟨h.2.2, h.2.1⟩)
        rw [dite_eq_right hj, dite_eq_right hnot]
    · have hnot : ¬ (i ∈ R.1 ∧ j ∈ R.1 ∧ j ≠ i) := fun h => hi h.1
      rw [dite_eq_right hi, dite_eq_right hnot]
  simp_rw [h1]
  have hR : (∑ i : Fin n, ∑ j : Fin n, if h : i ∈ R.1 ∧ j ∈ R.1 ∧ j ≠ i then
      f ⟨(R.1.erase i).erase j, by
        rw [card_erase_of_mem (mem_erase.mpr ⟨h.2.2, h.2.1⟩), card_erase_of_mem h.1, R.2]; omega⟩ else 0) =
      ∑ P : {S : Finset (Fin n) // S.card = k},
        ∑ i : Fin n, ∑ j : Fin n, if i ∈ R.1 \ P.1 ∧ j ∈ R.1 \ P.1 ∧ j ≠ i ∧ P.1 ⊆ R.1 then f P else 0 := by
    conv_rhs => rw [sum_comm]; arg 2; ext i; rw [sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    by_cases h : i ∈ R.1 ∧ j ∈ R.1 ∧ j ≠ i
    · let P₀ : {S : Finset (Fin n) // S.card = k} :=
        ⟨(R.1.erase i).erase j, by
          rw [card_erase_of_mem (mem_erase.mpr ⟨h.2.2, h.2.1⟩), card_erase_of_mem h.1, R.2]; omega⟩
      rw [dite_eq_left h, sum_eq_single P₀]
      · have hsub : P₀.1 ⊆ R.1 := fun x hx => (mem_erase.mp (mem_erase.mp hx).2).2
        have hiP : i ∉ P₀.1 := fun hx => (mem_erase.mp (mem_erase.mp hx).2).1 rfl
        have hjP : j ∉ P₀.1 := fun hx => (mem_erase.mp hx).1 rfl
        simp [mem_sdiff, h.1, h.2.1, h.2.2, hsub, hiP, hjP]; rfl
      · intro P _ hne; refine ite_eq_right_iff.mpr fun ⟨hiP, hjP, _, hsub⟩ => (hne ?_).elim
        apply Subtype.ext; apply (eq_of_subset_of_card_le ?_ (by rw [P.2, P₀.2])).symm
        intro x hx; have hxj := mem_erase.mp hx; have hxi := mem_erase.mp hxj.2; by_contra hxP
        have h3 : ({i, j, x} : Finset (Fin n)) ⊆ R.1 \ P.1 := by
          intro y hy; simp only [mem_insert, mem_singleton] at hy
          rcases hy with rfl | rfl | rfl
          · exact hiP
          · exact hjP
          · exact mem_sdiff.mpr ⟨hxi.2, hxP⟩
        have hc3 := card_le_card h3
        rw [card_insert_of_notMem (by simp [h.2.2.symm, hxi.1.symm]),
          card_insert_of_notMem (by simp [hxj.1.symm]), card_singleton,
          card_sdiff_of_subset hsub, R.2, P.2] at hc3; omega
      · simp
    · rw [dite_eq_right h]; symm; refine sum_eq_zero fun P _ => ite_eq_right_iff.mpr ?_
      rintro ⟨hiP, hjP, hji, _⟩; exact (h ⟨(mem_sdiff.mp hiP).1, (mem_sdiff.mp hjP).1, hji⟩).elim
  rw [hR, mul_sum]; refine sum_congr rfl fun P _ => ?_
  by_cases hsub : P.1 ⊆ R.1
  · simp only [hsub, and_true, ↓reduceIte]
    obtain ⟨a, b, hab, hdiff⟩ := card_eq_two.mp (by rw [card_sdiff_of_subset hsub, R.2, P.2]; omega : (R.1 \ P.1).card = 2)
    simp only [hdiff, mem_insert, mem_singleton]
    have hinner : ∀ i : Fin n, (∑ j : Fin n, if (i = a ∨ i = b) ∧ (j = a ∨ j = b) ∧ j ≠ i then f P else 0) =
        if i = a ∨ i = b then f P else 0 := fun i => by
      by_cases hia : i = a
      · subst hia
        rw [sum_congr rfl fun j _ => show (if (i = i ∨ i = b) ∧ (j = i ∨ j = b) ∧ j ≠ i then f P else 0) =
          if j = b then f P else 0 by by_cases hjb : j = b <;> by_cases hji : j = i <;> simp [hjb, hji, hab, Ne.symm hab]]
        simp
      · by_cases hib : i = b
        · subst hib
          rw [sum_congr rfl fun j _ => show (if (i = a ∨ i = i) ∧ (j = a ∨ j = i) ∧ j ≠ i then f P else 0) =
            if j = a then f P else 0 by by_cases hja : j = a <;> by_cases hji : j = i <;> simp [hja, hji, hab, Ne.symm hab]]
          simp
        · simp [hia, hib]
    simp_rw [hinner, ← sum_filter]
    have hf : univ.filter (fun i : Fin n => i = a ∨ i = b) = {a, b} := by ext i; simp
    rw [hf, sum_pair hab]; ring
  · simp [hsub]

private lemma Z6sq_apply_eq_two_mul_sum {k : ℕ} (f : SqFree6 K k) (R : Mon6 (k + 2)) :
    Z6sq f R = 2 * ∑ P : Mon6 k, if P.1 ⊆ R.1 then f P else 0 := by
  have hZ : Z6sq f R = ∑ i : Fin 6, ∑ j : Fin 6, mulVar6 i (mulVar6 j f) R := by
    simp [Z6sq, Z6, map_sum, Finset.sum_apply]
  rw [hZ]; exact Zsq_apply_general (fun j g => mulVar6 j g) (fun _ _ _ => rfl) f R

private lemma Z8sq_apply_eq_two_mul_sum {k : ℕ} (f : SqFree8 K k) (R : Mon8 (k + 2)) :
    Z8sq f R = 2 * ∑ P : Mon8 k, if P.1 ⊆ R.1 then f P else 0 := by
  have hZ : Z8sq f R = ∑ i : Fin 8, ∑ j : Fin 8, mulVar8 i (mulVar8 j f) R := by
    simp [Z8sq, Z8, map_sum, Finset.sum_apply]
  rw [hZ]; exact Zsq_apply_general (fun j g => mulVar8 j g) (fun _ _ _ => rfl) f R

/-- `Z₆² : D₂(z) → D₄(z)` is injective in characteristic zero. -/
theorem Z6sq_deg2_injective [CharZero K] : Function.Injective (Z6sq (K := K) (k := 2)) := by
  suffices hker : ∀ g : SqFree6 K 2, Z6sq g = 0 → g = 0 from
    fun a b hab => sub_eq_zero.mp (hker (a - b) (by rw [map_sub, hab, sub_self]))
  intro g hg
  have hsum4 : ∀ S : Mon6 4, ∑ P : Mon6 2, (if P.1 ⊆ S.1 then g P else 0) = 0 := fun S => by
    have h0 := congrFun hg S; rw [Z6sq_apply_eq_two_mul_sum] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  let T : K := ∑ P : Mon6 2, g P
  let s : Fin 6 → K := fun x => ∑ P : Mon6 2, if x ∈ P.1 then g P else 0
  have hpair : ∀ (p q : Fin 6) (hpq : p ≠ q),
      g ⟨{p, q}, card_pair hpq⟩ = s p + s q - T := fun p q hpq => by
    let S : Mon6 4 := ⟨univ \ {p, q}, by rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, card_pair hpq]⟩
    have hpt : ∀ P : Mon6 2, g P = (if P.1 ⊆ S.1 then g P else 0) + (if p ∈ P.1 then g P else 0) +
        (if q ∈ P.1 then g P else 0) - (if P = ⟨{p, q}, card_pair hpq⟩ then g P else 0) := fun P => by
      by_cases hp : p ∈ P.1 <;> by_cases hq : q ∈ P.1
      · have hPeq : P = ⟨{p, q}, card_pair hpq⟩ := Subtype.ext (symm (eq_of_subset_of_card_le
          (fun x hx => by rcases mem_insert.mp hx with rfl | hx'; exact hp; exact mem_singleton.mp hx' ▸ hq)
          (by rw [P.2, card_pair hpq])))
        have hnotS : ¬ P.1 ⊆ S.1 := fun h => by have := mem_sdiff.mp (h hp); simp at this
        subst hPeq; simp [hnotS]
      · have hnotS : ¬ P.1 ⊆ S.1 := fun h => by have := mem_sdiff.mp (h hp); simp at this
        have hne : P ≠ ⟨{p, q}, card_pair hpq⟩ := fun h => hq (by rw [h]; simp)
        simp [hp, hq, hnotS, hne]
      · have hnotS : ¬ P.1 ⊆ S.1 := fun h => by have := mem_sdiff.mp (h hq); simp at this
        have hne : P ≠ ⟨{p, q}, card_pair hpq⟩ := fun h => hp (by rw [h]; simp)
        simp [hp, hq, hnotS, hne]
      · have hsubS : P.1 ⊆ S.1 := fun x hx => mem_sdiff.mpr ⟨mem_univ _, by
          simp only [mem_insert, mem_singleton, not_or]; exact ⟨fun h => hp (h ▸ hx), fun h => hq (h ▸ hx)⟩⟩
        have hne : P ≠ ⟨{p, q}, card_pair hpq⟩ := fun h => hp (by rw [h]; simp)
        simp [hp, hq, hsubS, hne]
    have hT : T = (∑ P : Mon6 2, if P.1 ⊆ S.1 then g P else 0) + s p + s q - g ⟨{p, q}, card_pair hpq⟩ := by
      calc T = ∑ P : Mon6 2, ((if P.1 ⊆ S.1 then g P else 0) + (if p ∈ P.1 then g P else 0) +
              (if q ∈ P.1 then g P else 0) - (if P = ⟨{p, q}, card_pair hpq⟩ then g P else 0)) :=
            sum_congr rfl fun P _ => hpt P
        _ = _ := by simp only [sum_sub_distrib, sum_add_distrib, sum_ite_eq', mem_univ, ↓reduceIte, s]
    rw [hsum4 S] at hT; linear_combination hT
  have hsum_s : ∑ x : Fin 6, s x = 2 * T := by
    simp only [s, T]; rw [sum_comm, mul_sum]; refine sum_congr rfl fun P _ => ?_
    rw [← sum_filter, sum_const, show (univ.filter (fun x : Fin 6 => x ∈ P.1)).card = 2 by
      simpa using P.2, nsmul_eq_mul]; norm_num
  have hs_eq : ∀ p : Fin 6, s p = T := fun p => by
    have hsp : s p = ∑ q ∈ univ.erase p, (s p + s q - T) := by
      rw [show s p = ∑ P ∈ univ.filter (fun P : Mon6 2 => p ∈ P.1), g P by simp [s, sum_filter]]
      symm; refine sum_bij (fun q hq => ⟨{p, q}, card_pair (mem_erase.mp hq).1.symm⟩)
        (fun q _ => mem_filter.mpr ⟨mem_univ _, by simp⟩)
        (fun q₁ hq₁ q₂ _ heq => by
          have hv : ({p, q₁} : Finset (Fin 6)) = {p, q₂} := congrArg Subtype.val heq
          have hmem : q₁ ∈ ({p, q₂} : Finset (Fin 6)) := hv ▸ by simp
          exact mem_singleton.mp ((mem_insert.mp hmem).resolve_left (mem_erase.mp hq₁).1))
        (fun P hP => by
          have hpP : p ∈ P.1 := (mem_filter.mp hP).2
          obtain ⟨q, hq⟩ := card_eq_one.mp (by rw [card_erase_of_mem hpP, P.2] : (P.1.erase p).card = 1)
          have hqp : q ≠ p := (mem_erase.mp (by rw [hq]; simp : q ∈ P.1.erase p)).1
          refine ⟨q, mem_erase.mpr ⟨hqp, mem_univ _⟩, Subtype.ext ?_⟩
          ext x; have hx : x ∈ P.1.erase p ↔ x = q := by rw [hq]; simp
          by_cases hxp : x = p; · subst hxp; simp [hpP]
          · simpa [hxp] using hx.symm)
        (fun q hq => by
          have := (hpair p q (mem_erase.mp hq).1.symm).symm
          simpa [s, sum_filter] using this)
    have herase : ∑ q ∈ univ.erase p, s q = 2 * T - s p := by
      have := add_sum_erase univ s (mem_univ p); linear_combination this + hsum_s
    have hcard5 : (univ.erase p).card = 5 := by rw [card_erase_of_mem (mem_univ p), card_univ, Fintype.card_fin]
    simp only [sum_sub_distrib, sum_add_distrib, sum_const, hcard5, nsmul_eq_mul] at hsp
    rw [herase] at hsp
    exact sub_eq_zero.mp ((mul_eq_zero.mp (show (3 : K) * (s p - T) = 0 by linear_combination -hsp)).resolve_left (by norm_num))
  have hT0 : T = 0 := (mul_eq_zero.mp (show (4 : K) * T = 0 by
    have h6 : ∑ x : Fin 6, s x = 6 * T := by simp [hs_eq]
    linear_combination hsum_s - h6)).resolve_left (by norm_num)
  ext P; obtain ⟨p, q, hpq, hP⟩ := card_eq_two.mp P.2
  simp only [Pi.zero_apply]
  rw [show P = ⟨{p, q}, card_pair hpq⟩ from Subtype.ext hP, hpair p q hpq, hs_eq p, hs_eq q, hT0]; ring

/-! ### Weight Filtration of `B₄ ≤ E4_8 K` and Exact Layer Dimensions -/

def layerF14 (B₄ : Submodule K (SqFree8 K 4)) : Submodule K (SqFree8 K 4) := B₄ ⊓ LinearMap.ker proj4_00
def layerF13 (B₄ : Submodule K (SqFree8 K 4)) : Submodule K (SqFree8 K 4) := layerF14 B₄ ⊓ LinearMap.ker proj4_01
def layerBeta (B₄ : Submodule K (SqFree8 K 4)) : Submodule K (SqFree6 K 4) := B₄.map proj4_00
def layerPi1 (B₄ : Submodule K (SqFree8 K 4)) : Submodule K (SqFree6 K 3) := (layerF14 B₄).map proj4_01
def layerPi0 (B₄ : Submodule K (SqFree8 K 4)) : Submodule K (SqFree6 K 3) := (layerF13 B₄).map proj4_10

theorem layerBeta_le_V6 {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K) : layerBeta B₄ ≤ V6 K := by
  rintro _ ⟨f, hf, rfl⟩; change Z6sq (proj4_00 f) = 0
  rw [← (Z8sq_deg4_layers f).1, show Z8sq f = 0 from hB₄ hf, map_zero]

theorem layerPi1_le_W6 {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K) : layerPi1 B₄ ≤ W6 K := by
  rintro _ ⟨f, ⟨hf, hf00⟩, rfl⟩; have h2 := (Z8sq_deg4_layers f).2.1
  rw [show Z8sq f = 0 from hB₄ hf, map_zero, LinearMap.mem_ker.mp hf00, map_zero, smul_zero, zero_add] at h2
  exact h2.symm

theorem layerPi0_le_W6 {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K) : layerPi0 B₄ ≤ W6 K := by
  rintro _ ⟨f, ⟨⟨hf, hf00⟩, _⟩, rfl⟩; have h3 := (Z8sq_deg4_layers f).2.2.1
  rw [show Z8sq f = 0 from hB₄ hf, map_zero, LinearMap.mem_ker.mp hf00, map_zero, smul_zero, zero_add] at h3
  exact h3.symm

theorem layerF13_inf_ker_proj4_10_eq_bot [CharZero K]
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K) :
    layerF13 B₄ ⊓ LinearMap.ker proj4_10 = ⊥ := by
  rw [eq_bot_iff]; rintro f ⟨⟨⟨hf, hf00⟩, hf01⟩, hf10⟩
  have h00 : proj4_00 f = 0 := hf00; have h01 : proj4_01 f = 0 := hf01; have h10 : proj4_10 f = 0 := hf10
  have h4 := (Z8sq_deg4_layers f).2.2.2
  rw [show Z8sq f = 0 from hB₄ hf, map_zero, h00, h01, h10, map_zero, smul_zero,
    zero_add, zero_add, zero_add] at h4
  exact eq_zero_of_projLayer_eq_zero (k := 2) f h00 h01 h10 (Z6sq_deg2_injective (by rw [← h4, map_zero]))

private lemma finrank_map_add_finrank_inf_ker {E F : Type*} [AddCommGroup E] [Module K E]
    [FiniteDimensional K E] [AddCommGroup F] [Module K F]
    (U : Submodule K E) (φ : E →ₗ[K] F) :
    Module.finrank K (U.map φ) + Module.finrank K (U ⊓ LinearMap.ker φ : Submodule K E) =
      Module.finrank K U := by
  have hrn := (φ.comp U.subtype).finrank_range_add_finrank_ker
  have hrange : LinearMap.range (φ.comp U.subtype) = U.map φ := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  have hker : LinearMap.ker (φ.comp U.subtype) = (U ⊓ LinearMap.ker φ).comap U.subtype := by
    ext ⟨x, _⟩; simp
  rw [hrange, hker, (Submodule.comapSubtypeEquivOfLe inf_le_left).finrank_eq] at hrn; exact hrn

/-- **Four-Layer Dimension Sum**: For any `B₄ ≤ E4_8 K` in characteristic zero,
`dim Π₀ + dim Π₁ + dim β = dim B₄` and each layer has dimension at most `14`. -/
theorem four_layer_dim_sum [CharZero K] {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K) :
    Module.finrank K (layerPi0 B₄) + Module.finrank K (layerPi1 B₄) +
        Module.finrank K (layerBeta B₄) = Module.finrank K B₄ ∧
      Module.finrank K (layerPi0 B₄) ≤ 14 ∧ Module.finrank K (layerPi1 B₄) ≤ 14 ∧
      Module.finrank K (layerBeta B₄) ≤ 14 := by
  have h1 : Module.finrank K (layerBeta B₄) + Module.finrank K (layerF14 B₄) = Module.finrank K B₄ :=
    finrank_map_add_finrank_inf_ker B₄ proj4_00
  have h2 : Module.finrank K (layerPi1 B₄) + Module.finrank K (layerF13 B₄) = Module.finrank K (layerF14 B₄) :=
    finrank_map_add_finrank_inf_ker (layerF14 B₄) proj4_01
  have h3 : Module.finrank K (layerPi0 B₄) = Module.finrank K (layerF13 B₄) := by
    have := finrank_map_add_finrank_inf_ker (layerF13 B₄) proj4_10
    rw [layerF13_inf_ker_proj4_10_eq_bot hB₄, finrank_bot, add_zero] at this; exact this
  exact ⟨by omega, (Submodule.finrank_mono (layerPi0_le_W6 hB₄)).trans_eq finrank_W6,
    (Submodule.finrank_mono (layerPi1_le_W6 hB₄)).trans_eq finrank_W6,
    (Submodule.finrank_mono (layerBeta_le_V6 hB₄)).trans_eq finrank_V6⟩

/-! ### Section 2: Exact Four-Layer Multiplication Inequality (§4.1) -/

/-- **Exact Four-Layer Multiplication Inequality (W47 §4.1)**. -/
theorem four_layer_dim_inequality
    (B₄ : Submodule K (SqFree8 K 4)) (B₅ : Submodule K (SqFree8 K 5))
    (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅) :
    Module.finrank K ↥(layerPi0 B₄ ⊔ layerPi1 B₄) +
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi0 B₄)) +
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi1 B₄)) +
      Module.finrank K (shadowV6 (layerBeta B₄)) ≤ Module.finrank K B₅ := by
  let G18 : Submodule K (SqFree8 K 5) := B₅ ⊓ LinearMap.ker proj5_00
  let G17 : Submodule K (SqFree8 K 5) := G18 ⊓ LinearMap.ker proj5_01
  let G15 : Submodule K (SqFree8 K 5) := G17 ⊓ LinearMap.ker proj5_10
  have hbot : G15 ⊓ LinearMap.ker proj5_11 = ⊥ := by
    rw [eq_bot_iff]; rintro g ⟨⟨⟨⟨_, h00⟩, h01⟩, h10⟩, h11⟩
    exact eq_zero_of_projLayer_eq_zero (k := 3) g h00 h01 h10 h11
  have h1 : Module.finrank K (B₅.map proj5_00) + Module.finrank K G18 = Module.finrank K B₅ :=
    finrank_map_add_finrank_inf_ker B₅ proj5_00
  have h2 : Module.finrank K (G18.map proj5_01) + Module.finrank K G17 = Module.finrank K G18 :=
    finrank_map_add_finrank_inf_ker G18 proj5_01
  have h3 : Module.finrank K (G17.map proj5_10) + Module.finrank K G15 = Module.finrank K G17 :=
    finrank_map_add_finrank_inf_ker G17 proj5_10
  have h4 : Module.finrank K (G15.map proj5_11) = Module.finrank K G15 := by
    have := finrank_map_add_finrank_inf_ker G15 proj5_11
    rw [hbot, finrank_bot, add_zero] at this; exact this
  have h20 : shadowV6 (layerBeta B₄) ≤ B₅.map proj5_00 := iSup_le fun j => by
    rintro _ ⟨_, ⟨f, hf, rfl⟩, rfl⟩
    exact ⟨mulVar8 (zIdx j) f, hMul (zIdx j) f hf, projLayer_mulVar8_zIdx false false (by decide) j f⟩
  have h18 : layerBeta B₄ ⊔ shadowW6 (layerPi1 B₄) ≤ G18.map proj5_01 := by
    refine sup_le ?_ (iSup_le fun j => ?_)
    · rintro _ ⟨f, hf, rfl⟩
      exact ⟨mulVar8 1 f, ⟨hMul 1 f hf, projLayer_mulVar8_one_false false (by decide) f⟩,
        projLayer_mulVar8_one_true false (by decide) f⟩
    · rintro _ ⟨_, ⟨f, ⟨hf, hf00⟩, rfl⟩, rfl⟩
      refine ⟨mulVar8 (zIdx j) f, ⟨hMul (zIdx j) f hf, ?_⟩, projLayer_mulVar8_zIdx false true (by decide) j f⟩
      change proj5_00 (mulVar8 (zIdx j) f) = 0
      rw [projLayer_mulVar8_zIdx false false (by decide) j f, LinearMap.mem_ker.mp hf00, map_zero]
  have h17 : layerBeta B₄ ⊔ shadowW6 (layerPi0 B₄) ≤ G17.map proj5_10 := by
    refine sup_le ?_ (iSup_le fun j => ?_)
    · rintro _ ⟨f, hf, rfl⟩
      exact ⟨mulVar8 0 f, ⟨⟨hMul 0 f hf, projLayer_mulVar8_zero_false false (by decide) f⟩,
        projLayer_mulVar8_zero_false true (by decide) f⟩, projLayer_mulVar8_zero_true false (by decide) f⟩
    · rintro _ ⟨_, ⟨f, ⟨⟨hf, hf00⟩, hf01⟩, rfl⟩, rfl⟩
      refine ⟨mulVar8 (zIdx j) f, ⟨⟨hMul (zIdx j) f hf, ?_⟩, ?_⟩, projLayer_mulVar8_zIdx true false (by decide) j f⟩
      · change proj5_00 (mulVar8 (zIdx j) f) = 0
        rw [projLayer_mulVar8_zIdx false false (by decide) j f, LinearMap.mem_ker.mp hf00, map_zero]
      · change proj5_01 (mulVar8 (zIdx j) f) = 0
        rw [projLayer_mulVar8_zIdx false true (by decide) j f, LinearMap.mem_ker.mp hf01, map_zero]
  have h15 : layerPi0 B₄ ⊔ layerPi1 B₄ ≤ G15.map proj5_11 := by
    refine sup_le ?_ ?_
    · rintro _ ⟨f, ⟨⟨hf, hf00⟩, _⟩, rfl⟩
      refine ⟨mulVar8 1 f, ⟨⟨⟨hMul 1 f hf, projLayer_mulVar8_one_false false (by decide) f⟩, ?_⟩,
        projLayer_mulVar8_one_false true (by decide) f⟩, projLayer_mulVar8_one_true true (by decide) f⟩
      change proj5_01 (mulVar8 1 f) = 0
      rw [projLayer_mulVar8_one_true false (by decide) f, LinearMap.mem_ker.mp hf00]
    · rintro _ ⟨f, ⟨hf, hf00⟩, rfl⟩
      refine ⟨mulVar8 0 f, ⟨⟨⟨hMul 0 f hf, projLayer_mulVar8_zero_false false (by decide) f⟩,
        projLayer_mulVar8_zero_false true (by decide) f⟩, ?_⟩, projLayer_mulVar8_zero_true true (by decide) f⟩
      change proj5_10 (mulVar8 0 f) = 0
      rw [projLayer_mulVar8_zero_true false (by decide) f, LinearMap.mem_ker.mp hf00]
  have d20 := Submodule.finrank_mono h20; have d18 := Submodule.finrank_mono h18
  have d17 := Submodule.finrank_mono h17; have d15 := Submodule.finrank_mono h15
  omega

end EightVarSquarefree

/-! ### Section 3: Exact Shadow Lower Bounds via Leading Monomials (§4.2) -/

section ShadowLowerBounds

def bitmask6Nat (S : Finset (Fin 6)) : ℕ := ∑ i ∈ S, 2 ^ i.val

lemma bitmask6Nat_lt (S : Finset (Fin 6)) : bitmask6Nat S < 64 :=
  (show ∀ T : Finset (Fin 6), bitmask6Nat T < 64 by decide +kernel) S

def bitmask6 (S : Finset (Fin 6)) : Fin 64 := ⟨bitmask6Nat S, bitmask6Nat_lt S⟩

private lemma bitmask6Nat_inj : Function.Injective bitmask6Nat := by decide +kernel
private lemma bitmask6_inj : Function.Injective bitmask6 := fun _ _ h => bitmask6Nat_inj (congrArg Fin.val h)

private lemma notMem_iff_bitmask6_and_zero (S : Finset (Fin 6)) (j : Fin 6) :
    j ∉ S ↔ (bitmask6 S).val &&& (1 <<< j.val) = 0 := by revert S j; decide +kernel

private lemma bitmask6_insert_eq (S : Finset (Fin 6)) (j : Fin 6) (hj : j ∉ S) :
    bitmask6 (insert j S) = ⟨((bitmask6 S).val ||| (1 <<< j.val)) % 64, Nat.mod_lt _ (by decide)⟩ := by
  revert S j hj; decide +kernel

private lemma mem_sqShadow_iff_exists (S : Finset (Fin 64)) (y : Fin 64) :
    y ∈ sqShadow S ↔ ∃ m ∈ S, ∃ j : Fin 6, m.val &&& (1 <<< j.val) = 0 ∧
      ⟨(m.val ||| (1 <<< j.val)) % 64, Nat.mod_lt _ (by decide)⟩ = y := by
  simp only [sqShadow, mem_image, mem_filter]
  exact ⟨fun ⟨⟨m, j⟩, ⟨hmj, hb⟩, hy⟩ => ⟨m, (Finset.mem_product.mp hmj).1, j, hb, hy⟩,
    fun ⟨m, hm, j, hb, hy⟩ => ⟨⟨m, j⟩, ⟨Finset.mem_product.mpr ⟨hm, mem_univ j⟩, hb⟩, hy⟩⟩

section LeadingMonomials

variable {K : Type*} [Field K]

def IsLead6 {k : ℕ} (v : SqFree6 K k) (S : Mon6 k) : Prop :=
  v S ≠ 0 ∧ ∀ T : Mon6 k, bitmask6Nat S.1 < bitmask6Nat T.1 → v T = 0

noncomputable def leadSet6 {k : ℕ} (U : Submodule K (SqFree6 K k)) : Finset (Mon6 k) :=
  by classical exact univ.filter fun S => ∃ v ∈ U, IsLead6 v S

noncomputable def leadMasks6 {k : ℕ} (U : Submodule K (SqFree6 K k)) : Finset (Fin 64) :=
  (leadSet6 U).image fun S => bitmask6 S.1

private lemma mem_leadSet6_iff {k : ℕ} {U : Submodule K (SqFree6 K k)} {S : Mon6 k} :
    S ∈ leadSet6 U ↔ ∃ v ∈ U, IsLead6 v S := by classical simp [leadSet6]

private lemma exists_lead6 {k : ℕ} {v : SqFree6 K k} (hv : v ≠ 0) : ∃ S : Mon6 k, IsLead6 v S := by
  classical
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  obtain ⟨S, hS, hmax⟩ := (univ.filter fun T : Mon6 k => v T ≠ 0).exists_max_image
    (fun T => bitmask6Nat T.1) ⟨i, by simpa using hi⟩
  refine ⟨S, (mem_filter.mp hS).2, fun T hT => ?_⟩; by_contra hn; have := hmax T (by simp [hn]); omega

theorem leadSet6_card {k : ℕ} (U : Submodule K (SqFree6 K k)) :
    (leadSet6 U).card = Module.finrank K U := by
  classical
  have hex (i : leadSet6 U) : ∃ v : U, IsLead6 v.1 i.1 := by
    obtain ⟨v, hv, hl⟩ := mem_leadSet6_iff.mp i.2; exact ⟨⟨v, hv⟩, hl⟩
  let v (i : leadSet6 U) : U := Classical.choose (hex i)
  have hv (i : leadSet6 U) : IsLead6 (v i).1 i.1 := Classical.choose_spec (hex i)
  apply Nat.le_antisymm
  · have hlin : LinearIndependent K v := by
      apply Fintype.linearIndependent_iff.mpr; intro c hc i; by_contra hi
      obtain ⟨j, hj, hmax⟩ := (univ.filter fun r => c r ≠ 0).exists_max_image
        (fun r => bitmask6Nat r.1.1) ⟨i, by simp [hi]⟩
      have hz : ∑ r, c r * (v r).1 j.1 = 0 := by simpa using congrArg (fun z : U => z.1 j.1) hc
      rw [sum_eq_single j] at hz
      · exact mul_ne_zero (mem_filter.mp hj).2 (hv j).1 hz
      · intro r _ hr; by_cases hcr : c r = 0; · simp [hcr]
        have hle := hmax r (by simp [hcr])
        have hne : bitmask6Nat r.1.1 ≠ bitmask6Nat j.1.1 := fun he => hr (Subtype.ext (Subtype.ext (bitmask6Nat_inj he)))
        rw [(hv r).2 j.1 (lt_of_le_of_ne hle hne), mul_zero]
      · simp
    simpa using hlin.fintype_card_le_finrank
  · let ev : U →ₗ[K] (leadSet6 U → K) :=
      { toFun := fun u i => u.1 i.1, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have hinj : Function.Injective ev := by
      intro x y hxy; by_contra hn
      obtain ⟨S, hS⟩ := exists_lead6 (show x.1 - y.1 ≠ 0 from fun h => hn (Subtype.ext (sub_eq_zero.mp h)))
      exact hS.1 (sub_eq_zero.mpr (congrFun hxy ⟨S, mem_leadSet6_iff.mpr ⟨x.1 - y.1, U.sub_mem x.2 y.2, hS⟩⟩))
    simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_coe] using
      LinearMap.finrank_le_finrank_of_injective hinj

theorem leadMasks6_card {k : ℕ} (U : Submodule K (SqFree6 K k)) :
    (leadMasks6 U).card = Module.finrank K U := by
  rw [leadMasks6, card_image_of_injective _ (fun _ _ h => Subtype.ext (bitmask6_inj h)), leadSet6_card]

private lemma lead6_mulVar6 {k : ℕ} {v : SqFree6 K k} {S : Mon6 k}
    (hv : IsLead6 v S) {j : Fin 6} (hj : j ∉ S.1) :
    IsLead6 (mulVar6 j v) ⟨insert j S.1, by rw [card_insert_of_notMem hj, S.2]⟩ := by
  constructor
  · simpa [mulVar6, hj] using hv.1
  · intro T hT; by_cases hjT : j ∈ T.1
    · simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk, hjT, ↓reduceDIte]; apply hv.2
      have h1 : bitmask6Nat (insert j S.1) = 2 ^ j.val + bitmask6Nat S.1 := by simp [bitmask6Nat, hj]
      have h2 : bitmask6Nat T.1 = 2 ^ j.val + bitmask6Nat (T.1.erase j) := by
        calc bitmask6Nat T.1 = bitmask6Nat (insert j (T.1.erase j)) := congrArg bitmask6Nat (insert_erase hjT).symm
          _ = 2 ^ j.val + bitmask6Nat (T.1.erase j) := sum_insert (by simp)
      change bitmask6Nat (insert j S.1) < bitmask6Nat T.1 at hT
      change bitmask6Nat S.1 < bitmask6Nat (T.1.erase j); omega
    · simp [mulVar6, hjT]

theorem sqShadow_leadMasks6_subset_shadowW6 (U : Submodule K (SqFree6 K 3)) :
    sqShadow (leadMasks6 U) ⊆ leadMasks6 (shadowW6 U) := by
  intro y hy
  obtain ⟨m, hm, j, hbit, rfl⟩ := (mem_sqShadow_iff_exists _ _).mp hy
  obtain ⟨S, hS, rfl⟩ := mem_image.mp hm
  obtain ⟨v, hv, hlead⟩ := mem_leadSet6_iff.mp hS
  have hj : j ∉ S.1 := (notMem_iff_bitmask6_and_zero S.1 j).mpr hbit
  exact mem_image.mpr ⟨⟨insert j S.1, by rw [card_insert_of_notMem hj, S.2]⟩,
    mem_leadSet6_iff.mpr ⟨mulVar6 j v, Submodule.mem_iSup_of_mem j ⟨v, hv, rfl⟩,
      lead6_mulVar6 hlead hj⟩, bitmask6_insert_eq S.1 j hj⟩

theorem sqShadow_leadMasks6_subset_shadowV6 (B : Submodule K (SqFree6 K 4)) :
    sqShadow (leadMasks6 B) ⊆ leadMasks6 (shadowV6 B) := by
  intro y hy
  obtain ⟨m, hm, j, hbit, rfl⟩ := (mem_sqShadow_iff_exists _ _).mp hy
  obtain ⟨S, hS, rfl⟩ := mem_image.mp hm
  obtain ⟨v, hv, hlead⟩ := mem_leadSet6_iff.mp hS
  have hj : j ∉ S.1 := (notMem_iff_bitmask6_and_zero S.1 j).mpr hbit
  exact mem_image.mpr ⟨⟨insert j S.1, by rw [card_insert_of_notMem hj, S.2]⟩,
    mem_leadSet6_iff.mpr ⟨mulVar6 j v, Submodule.mem_iSup_of_mem j ⟨v, hv, rfl⟩,
      lead6_mulVar6 hlead hj⟩, bitmask6_insert_eq S.1 j hj⟩

private lemma non_pivV_lt :
    ∀ A B : Finset (Fin 6), A.card = 4 → B.card = 4 →
      bitmask6 A ∉ pivV → B ≠ A → bitmask6Nat A < bitmask6Nat B := by decide +kernel

/-- Every leading monomial of `V6 K` lies in `pivV`. -/
theorem leadMasks6_V6_subset_pivV [CharZero K] : leadMasks6 (V6 K) ⊆ pivV := by
  intro m hm; obtain ⟨S, hS, rfl⟩ := mem_image.mp hm; obtain ⟨v, hv, hlead⟩ := mem_leadSet6_iff.mp hS
  by_contra hnot
  have h0 : Z6sq v ⟨univ, by decide⟩ = 0 := congrFun (show Z6sq v = 0 from hv) _
  rw [Z6sq_apply_eq_two_mul_sum] at h0
  have hsum0 : ∑ T : Mon6 4, v T = 0 := by
    simpa only [subset_univ, ↓reduceIte] using (mul_eq_zero.mp h0).resolve_left (by norm_num)
  rw [sum_eq_single S (fun T _ hT => hlead.2 T (non_pivV_lt S.1 T.1 S.2 T.2 hnot (fun h => hT (Subtype.ext h)))) (by simp)] at hsum0
  exact hlead.1 hsum0

private def pivotWitnessCoeff (S : Finset (Fin 6)) : Fin 6 → ℤ :=
  if S = {0, 1, 2} then fun x => if x = 3 then 1 else 0
  else if S = {0, 1, 3} then fun x => if x = 2 then 1 else 0
  else if S = {0, 2, 3} then fun x => if x = 1 then 1 else 0
  else if S = {1, 2, 3} then fun x => if x = 0 then 1 else 0
  else if S = {0, 1, 4} then ![1, 1, 1, 1, 0, -1]
  else ![1, 1, 1, 1, 1, -2]

private lemma pivotWitness_spec :
    ∀ S : Finset (Fin 6), S.card = 3 → bitmask6 S ∉ pivW →
      (∑ x : Fin 6, if x ∉ S then pivotWitnessCoeff S x else 0) ≠ 0 ∧
      ∀ T : Finset (Fin 6), T.card = 3 → bitmask6Nat T < bitmask6Nat S →
        (∑ x : Fin 6, if x ∉ T then pivotWitnessCoeff S x else 0) = 0 := by decide +kernel

/-- Every leading monomial of `W6 K` lies in `pivW`. -/
theorem leadMasks6_W6_subset_pivW [CharZero K] : leadMasks6 (W6 K) ⊆ pivW := by
  intro m hm; obtain ⟨S, hS, rfl⟩ := mem_image.mp hm; obtain ⟨v, hv, hlead⟩ := mem_leadSet6_iff.mp hS
  by_contra hnot; obtain ⟨hS_nz, hlt_zero⟩ := pivotWitness_spec S.1 S.2 hnot
  have hEx : ∀ x : Fin 6, ∑ T : Mon6 3, (if x ∉ T.1 then v T else 0) = 0 := fun x => by
    let U : Mon6 5 := ⟨univ.erase x, by rw [card_erase_of_mem (mem_univ x), card_univ, Fintype.card_fin]⟩
    have h0 := congrFun (show Z6sq v = 0 from hv) U; rw [Z6sq_apply_eq_two_mul_sum] at h0
    refine (sum_congr rfl fun T _ => ?_).trans ((mul_eq_zero.mp h0).resolve_left (by norm_num))
    have hiff : x ∉ T.1 ↔ T.1 ⊆ U.1 := by
      simp only [U, subset_iff, mem_erase, mem_univ, and_true]
      exact ⟨fun hx y hy hyx => hx (hyx ▸ hy), fun h hx => h hx rfl⟩
    simp only [hiff]
  have hcomb : ∑ x : Fin 6, (pivotWitnessCoeff S.1 x : K) * (∑ T : Mon6 3, if x ∉ T.1 then v T else 0) = 0 :=
    sum_eq_zero fun x _ => by rw [hEx x, mul_zero]
  have hswap : (∑ x : Fin 6, (pivotWitnessCoeff S.1 x : K) * (∑ T : Mon6 3, if x ∉ T.1 then v T else 0)) =
      ∑ T : Mon6 3, ((∑ x : Fin 6, if x ∉ T.1 then pivotWitnessCoeff S.1 x else 0 : ℤ) : K) * v T := by
    simp_rw [mul_sum]; rw [sum_comm]; refine sum_congr rfl fun T _ => ?_
    rw [Int.cast_sum, sum_mul]; exact sum_congr rfl fun x _ => by split_ifs <;> simp
  rw [hswap, sum_eq_single S] at hcomb
  · exact mul_ne_zero (Int.cast_ne_zero.mpr hS_nz) hlead.1 hcomb
  · intro T _ hTS
    rcases lt_or_gt_of_ne (fun he => hTS (Subtype.ext (bitmask6Nat_inj he))) with hlt | hgt
    · rw [hlt_zero T.1 T.2 hlt, Int.cast_zero, zero_mul]
    · rw [hlead.2 T hgt, mul_zero]
  · simp

end LeadingMonomials

/-! ### Finite Shadow Certificates for `Mon6 4` and `pivW` -/

/-- Exact edge-vertex incidence bound for 4-subsets of `Fin 6`: `|F| ≤ C(|sqShadow F|, 2)`. -/
theorem card_le_choose_two_sqShadow_deg4 (F : Finset (Mon6 4)) :
    F.card ≤ (sqShadow (F.image fun S => bitmask6 S.1)).card.choose 2 := by
  classical
  let sh := sqShadow (F.image fun S => bitmask6 S.1)
  let V : Finset (Fin 6) := univ.filter fun x => bitmask6 (univ.erase x) ∈ sh
  have hVle : V.card ≤ sh.card := by
    have hsub : V.image (fun x : Fin 6 => bitmask6 (univ.erase x)) ⊆ sh := by
      intro y hy; obtain ⟨x, hx, rfl⟩ := mem_image.mp hy; exact (mem_filter.mp hx).2
    have hinj : Function.Injective (fun x : Fin 6 => bitmask6 (univ.erase x)) := fun a b h => by
      have he := bitmask6_inj h; by_contra hab
      have ha : a ∈ (univ : Finset (Fin 6)).erase b := mem_erase.mpr ⟨hab, mem_univ _⟩
      rw [← he] at ha; exact (mem_erase.mp ha).1 rfl
    exact (card_image_of_injective V hinj).symm.le.trans (card_le_card hsub)
  have hFsub : F.image (fun S : Mon6 4 => S.1ᶜ) ⊆ V.powersetCard 2 := by
    intro C hC; obtain ⟨S, hSF, rfl⟩ := mem_image.mp hC
    refine mem_powersetCard.mpr ⟨?_, by rw [card_compl, Fintype.card_fin, S.2]⟩
    intro x hx
    obtain ⟨y, hy⟩ := card_eq_one.mp (by rw [card_erase_of_mem hx, card_compl, Fintype.card_fin, S.2] : (S.1ᶜ.erase x).card = 1)
    have hyx : y ≠ x := (mem_erase.mp (by rw [hy]; simp : y ∈ S.1ᶜ.erase x)).1
    have hyS : y ∉ S.1 := mem_compl.mp (mem_erase.mp (by rw [hy]; simp : y ∈ S.1ᶜ.erase x)).2
    have hins : insert y S.1 = univ.erase x := by
      ext z; simp only [mem_insert, mem_erase, mem_univ, and_true]
      by_cases hzx : z = x
      · subst hzx; simp [hyx.symm, mem_compl.mp hx]
      · refine ⟨fun _ => hzx, fun _ => ?_⟩
        by_cases hzS : z ∈ S.1; · exact Or.inr hzS
        · have hzC : z ∈ S.1ᶜ.erase x := mem_erase.mpr ⟨hzx, mem_compl.mpr hzS⟩
          rw [hy, mem_singleton] at hzC; exact Or.inl hzC
    refine mem_filter.mpr ⟨mem_univ _, (mem_sqShadow_iff_exists _ _).mpr ?_⟩
    exact ⟨bitmask6 S.1, mem_image.mpr ⟨S, hSF, rfl⟩, y,
      (notMem_iff_bitmask6_and_zero S.1 y).mp hyS, by rw [← bitmask6_insert_eq S.1 y hyS, hins]⟩
  calc F.card = (F.image fun S : Mon6 4 => S.1ᶜ).card :=
        (card_image_of_injective F fun _ _ h => Subtype.ext (compl_injective h)).symm
    _ ≤ (V.powersetCard 2).card := card_le_card hFsub
    _ = V.card.choose 2 := card_powersetCard 2 V
    _ ≤ sh.card.choose 2 := Nat.choose_le_choose 2 hVle

private lemma sV_le_of_le_choose_two {d m : ℕ} (hd : d ≤ 14) (hm : m ≤ 6) (h : d ≤ m.choose 2) :
    sV d ≤ m :=
  (show ∀ a : Fin 15, ∀ b : Fin 7, a.val ≤ b.val.choose 2 → sV a.val ≤ b.val by decide +kernel)
    ⟨d, by omega⟩ ⟨m, by omega⟩ h

/-- **Exact Quartic Shadow Bound (`sV_lower_bound`)**: `sV (dim B) ≤ dim (shadowV6 B)` for `B ≤ V6 K`. -/
theorem sV_lower_bound {K : Type*} [Field K] [CharZero K]
    {B : Submodule K (SqFree6 K 4)} (hB : B ≤ V6 K) :
    sV (Module.finrank K B) ≤ Module.finrank K (shadowV6 B) := by
  have hd : Module.finrank K B ≤ 14 := (Submodule.finrank_mono hB).trans_eq finrank_V6
  have hm : Module.finrank K (shadowV6 B) ≤ 6 := by
    have := Submodule.finrank_le (shadowV6 B); rw [finrank_SqFree6] at this; norm_num [Nat.choose] at this; exact this
  have h1 := card_le_choose_two_sqShadow_deg4 (leadSet6 B); rw [leadSet6_card] at h1
  have h2 : (sqShadow (leadMasks6 B)).card ≤ Module.finrank K (shadowV6 B) := by
    rw [← leadMasks6_card (shadowV6 B)]; exact card_le_card (sqShadow_leadMasks6_subset_shadowV6 B)
  exact sV_le_of_le_choose_two hd hm (h1.trans (Nat.choose_le_choose 2 h2))

/-! #### 14-Element Binary-Tree Shadow Certificate for `pivW` -/

private def pivWList : List (Fin 64) := [21, 22, 25, 26, 28, 37, 38, 41, 42, 44, 49, 50, 52, 56]
private def deg4List : List (Fin 64) := [15, 23, 27, 29, 30, 39, 43, 45, 46, 51, 53, 54, 57, 58, 60]
private def shBits15 (x : Fin 64) : ℕ :=
  (List.finRange 15).foldl (fun acc i => if deg4List[i.val] ∈ sqShadow {x} then acc ||| (1 <<< i.val) else acc) 0
private def pivWShadowBits : List ℕ :=
  [1034, 2066, 4108, 8212, 16408, 1184, 2336, 4288, 8512, 16768, 5632, 10752, 19456, 28672]
private def popcountN : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n + 1, x => (x &&& 1) + popcountN n (x >>> 1)
private def checkSubsets : List ℕ → ℕ → ℕ → Bool
  | [], k, acc => decide (sW k ≤ popcountN 15 acc)
  | s :: rest, k, acc => checkSubsets rest k acc && checkSubsets rest (k + 1) (acc ||| s)
private def tail11 : List ℕ := [8212, 16408, 1184, 2336, 4288, 8512, 16768, 5632, 10752, 19456, 28672]

private theorem check_t000 : checkSubsets tail11 0 0 = true := by decide +kernel
private theorem check_t001 : checkSubsets tail11 1 4108 = true := by decide +kernel
private theorem check_t010 : checkSubsets tail11 1 2066 = true := by decide +kernel
private theorem check_t011 : checkSubsets tail11 2 (2066 ||| 4108) = true := by decide +kernel
private theorem check_t100 : checkSubsets tail11 1 1034 = true := by decide +kernel
private theorem check_t101 : checkSubsets tail11 2 (1034 ||| 4108) = true := by decide +kernel
private theorem check_t110 : checkSubsets tail11 2 (1034 ||| 2066) = true := by decide +kernel
private theorem check_t111 : checkSubsets tail11 3 (1034 ||| 2066 ||| 4108) = true := by decide +kernel
private theorem pivW_shBits15_eq : pivWList.map shBits15 = pivWShadowBits := by decide +kernel

private theorem checkSubsets_pivW : checkSubsets (pivWList.map shBits15) 0 0 = true := by
  rw [pivW_shBits15_eq]; change checkSubsets (1034 :: 2066 :: 4108 :: tail11) 0 0 = true
  simp only [checkSubsets, Nat.zero_or, zero_add]
  rw [check_t000, check_t001, check_t010, check_t011, check_t100, check_t101, check_t110, check_t111]; rfl

private def maskOfList (S : Finset (Fin 64)) : List (Fin 64) → ℕ
  | [] => 0
  | x :: xs => if x ∈ S then shBits15 x ||| maskOfList S xs else maskOfList S xs

private lemma maskOfList_erase_of_notMem {S : Finset (Fin 64)} {x : Fin 64} {xs : List (Fin 64)}
    (hx : x ∉ xs) : maskOfList (S.erase x) xs = maskOfList S xs := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    simp [maskOfList, mem_erase, show y ≠ x from fun h => hx (h ▸ List.mem_cons_self),
      ih fun h => hx (List.mem_cons_of_mem y h)]

private lemma checkSubsets_sound (l : List (Fin 64)) (hl : l.Nodup)
    (S : Finset (Fin 64)) (hS : S ⊆ l.toFinset) (k acc : ℕ)
    (hcheck : checkSubsets (l.map shBits15) k acc = true) :
    sW (k + S.card) ≤ popcountN 15 (acc ||| maskOfList S l) := by
  induction l generalizing S k acc with
  | nil =>
    have hSe : S = ∅ := subset_empty.mp (by simpa using hS); subst hSe
    simpa [maskOfList, checkSubsets] using hcheck
  | cons x xs ih =>
    simp only [List.nodup_cons] at hl; simp only [List.map_cons, checkSubsets, Bool.and_eq_true] at hcheck
    by_cases hx : x ∈ S
    · have hS' : S.erase x ⊆ xs.toFinset := fun y hy => by
        have hmem := hS (mem_erase.mp hy).2; simp only [List.toFinset_cons, mem_insert] at hmem
        exact hmem.resolve_left (mem_erase.mp hy).1
      have hrec := ih hl.2 (S.erase x) hS' (k + 1) (acc ||| shBits15 x) hcheck.2
      rw [maskOfList_erase_of_notMem hl.1] at hrec
      have hcard : k + 1 + (S.erase x).card = k + S.card := by have := card_erase_add_one hx; omega
      rw [hcard, Nat.or_assoc] at hrec; simpa [maskOfList, hx] using hrec
    · have hS' : S ⊆ xs.toFinset := fun y hy => by
        have hmem := hS hy; simp only [List.toFinset_cons, mem_insert] at hmem
        exact hmem.resolve_left (fun h => hx (h ▸ hy))
      simpa [maskOfList, hx] using ih hl.2 S hS' k acc hcheck.1

private lemma testBit_maskOfList (S : Finset (Fin 64)) (l : List (Fin 64)) (i : ℕ) :
    (maskOfList S l).testBit i = true ↔ ∃ x ∈ l, x ∈ S ∧ (shBits15 x).testBit i = true := by
  induction l with
  | nil => simp [maskOfList]
  | cons y ys ih =>
    simp only [maskOfList]; by_cases hy : y ∈ S
    · simp only [hy, ↓reduceIte, Nat.testBit_or, Bool.or_eq_true, ih, List.mem_cons]
      exact ⟨fun h => h.elim (fun h => ⟨y, Or.inl rfl, hy, h⟩) (fun ⟨x, hx, hxS, hb⟩ => ⟨x, Or.inr hx, hxS, hb⟩),
        fun ⟨x, hx, hxS, hb⟩ => hx.elim (fun h => Or.inl (h ▸ hb)) (fun h => Or.inr ⟨x, h, hxS, hb⟩)⟩
    · simp only [hy, ↓reduceIte, ih, List.mem_cons]
      exact ⟨fun ⟨x, hx, hxS, hb⟩ => ⟨x, Or.inr hx, hxS, hb⟩,
        fun ⟨x, hx, hxS, hb⟩ => hx.elim (fun h => absurd (h ▸ hxS) hy) (fun h => ⟨x, h, hxS, hb⟩)⟩

private lemma popcountN_eq_card (n m : ℕ) :
    popcountN n m = (univ.filter fun i : Fin n => m.testBit i.val = true).card := by
  induction n generalizing m with
  | zero => simp [popcountN]
  | succ n ih =>
    rw [popcountN, ih (m >>> 1), card_filter, card_filter, Fin.sum_univ_succ]; congr 1
    · simp only [Fin.val_zero, Nat.testBit_zero, Nat.and_one_is_mod]
      by_cases h : m % 2 = 1 <;> simp [h]; omega
    · refine sum_congr rfl fun i _ => ?_
      have : (m >>> 1).testBit i.val = m.testBit (i.val + 1) := by rw [Nat.testBit_shiftRight, add_comm]
      simp [Fin.val_succ, this]

private lemma pivW_props :
    pivWList.Nodup ∧ pivWList.toFinset = pivW ∧ deg4List.Nodup ∧
    (∀ x ∈ pivW, sqShadow {x} ⊆ deg4List.toFinset) ∧
    (∀ x ∈ pivW, ∀ i : Fin 15, (shBits15 x).testBit i.val = true ↔ deg4List[i.val] ∈ sqShadow {x}) := by
  decide +kernel

private lemma mem_sqShadow_singleton_iff (S : Finset (Fin 64)) (y : Fin 64) :
    y ∈ sqShadow S ↔ ∃ x ∈ S, y ∈ sqShadow {x} := by
  simp only [mem_sqShadow_iff_exists, mem_singleton]
  exact ⟨fun ⟨x, hxS, j, hb, hy⟩ => ⟨x, hxS, x, rfl, j, hb, hy⟩,
    fun ⟨x, hxS, _, rfl, j, hb, hy⟩ => ⟨x, hxS, j, hb, hy⟩⟩

/-- **Exact Finite `pivW` Shadow Certificate (W47 §4.2)**: `sW S.card ≤ (sqShadow S).card` for `S ⊆ pivW`. -/
theorem pivW_shadow_min (S : Finset (Fin 64)) (hS : S ⊆ pivW) : sW S.card ≤ (sqShadow S).card := by
  obtain ⟨hNodup, htoFin, hdeg4Nodup, hsubDeg4, hbitIff⟩ := pivW_props
  have h1 := checkSubsets_sound pivWList hNodup S (by rwa [htoFin]) 0 0 checkSubsets_pivW
  simp only [zero_add, Nat.zero_or] at h1; rw [popcountN_eq_card] at h1
  have hcard : (univ.filter fun i : Fin 15 => (maskOfList S pivWList).testBit i.val = true).card =
      (sqShadow S).card := by
    refine card_bij (fun i _ => deg4List[i.val]) ?_ ?_ ?_
    · intro i hi
      obtain ⟨x, _, hxS, hbx⟩ := (testBit_maskOfList S pivWList i.val).mp (mem_filter.mp hi).2
      exact (mem_sqShadow_singleton_iff S _).mpr ⟨x, hxS, (hbitIff x (hS hxS) i).mp hbx⟩
    · intro _ _ _ _ heq; exact Fin.ext ((List.Nodup.getElem_inj_iff hdeg4Nodup).mp heq)
    · intro y hy
      obtain ⟨x, hxS, hyx⟩ := (mem_sqShadow_singleton_iff S y).mp hy
      obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem (List.mem_toFinset.mp (hsubDeg4 x (hS hxS) hyx))
      have hk15 : k < 15 := hk
      refine ⟨⟨k, hk15⟩, mem_filter.mpr ⟨mem_univ _, (testBit_maskOfList S pivWList k).mpr ?_⟩, rfl⟩
      exact ⟨x, List.mem_toFinset.mp (htoFin.symm ▸ hS hxS), hxS, (hbitIff x (hS hxS) ⟨k, hk15⟩).mpr hyx⟩
  rwa [hcard] at h1

/-- **Exact Cubic Shadow Bound (`sW_lower_bound`)**: `sW (dim U) ≤ dim (shadowW6 U)` for `U ≤ W6 K`. -/
theorem sW_lower_bound {K : Type*} [Field K] [CharZero K]
    {U : Submodule K (SqFree6 K 3)} (hU : U ≤ W6 K) :
    sW (Module.finrank K U) ≤ Module.finrank K (shadowW6 U) := by
  have hsub : leadMasks6 U ⊆ pivW := fun m hm => by
    obtain ⟨S, hS, rfl⟩ := mem_image.mp hm; obtain ⟨v, hv, hl⟩ := mem_leadSet6_iff.mp hS
    exact leadMasks6_W6_subset_pivW (mem_image.mpr ⟨S, mem_leadSet6_iff.mpr ⟨v, hU hv, hl⟩, rfl⟩)
  calc sW (Module.finrank K U) = sW (leadMasks6 U).card := by rw [leadMasks6_card]
    _ ≤ (sqShadow (leadMasks6 U)).card := pivW_shadow_min (leadMasks6 U) hsub
    _ ≤ (leadMasks6 (shadowW6 U)).card := card_le_card (sqShadow_leadMasks6_subset_shadowW6 U)
    _ = Module.finrank K (shadowW6 U) := leadMasks6_card (shadowW6 U)

/-- **Combined W47+W48 Cubic Shadow Bound (`sW_w48_lower_bound`)**: `sW_w48 (dim U) ≤ dim (shadowW6 U)`. -/
theorem sW_w48_lower_bound {K : Type*} [Field K] [CharZero K]
    {U : Submodule K (SqFree6 K 3)} (hU : U ≤ W6 K) :
    sW_w48 (Module.finrank K U) ≤ Module.finrank K (shadowW6 U) := by
  unfold sW_w48; split_ifs with h11
  · rw [finrank_shadowW6_eq_14_of_finrank_ge_eleven hU h11]
  · exact sW_lower_bound hU

end ShadowLowerBounds

/-! ### Section 4: Combined W47+W48 Algebraic Lower Bound & Border-Apolar Bridge -/

section CombinedBound

variable {K : Type*} [Field K] [CharZero K]

/-- **W47 Algebraic Four-Layer Lower Bound**: `L (dim Π₀) (dim Π₁) (dim β) ≤ dim B₅`. -/
theorem w47_four_layer_bound
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K)
    (B₅ : Submodule K (SqFree8 K 5)) (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅) :
    L (Module.finrank K (layerPi0 B₄)) (Module.finrank K (layerPi1 B₄))
        (Module.finrank K (layerBeta B₄)) ≤ Module.finrank K B₅ := by
  have hineq := four_layer_dim_inequality B₄ B₅ hMul
  have h1 : max (Module.finrank K (layerPi0 B₄)) (Module.finrank K (layerPi1 B₄)) ≤
      Module.finrank K ↥(layerPi0 B₄ ⊔ layerPi1 B₄) :=
    max_le (Submodule.finrank_mono le_sup_left) (Submodule.finrank_mono le_sup_right)
  have h2 : max (Module.finrank K (layerBeta B₄)) (sW (Module.finrank K (layerPi0 B₄))) ≤
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi0 B₄)) :=
    max_le (Submodule.finrank_mono le_sup_left)
      ((sW_lower_bound (layerPi0_le_W6 hB₄)).trans (Submodule.finrank_mono le_sup_right))
  have h3 : max (Module.finrank K (layerBeta B₄)) (sW (Module.finrank K (layerPi1 B₄))) ≤
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi1 B₄)) :=
    max_le (Submodule.finrank_mono le_sup_left)
      ((sW_lower_bound (layerPi1_le_W6 hB₄)).trans (Submodule.finrank_mono le_sup_right))
  have h4 := sV_lower_bound (layerBeta_le_V6 hB₄)
  unfold L; omega

/-- **Combined W47+W48 Algebraic Four-Layer Lower Bound (`w47_w48_four_layer_bound`)**:
`L_w48 (dim Π₀) (dim Π₁) (dim β) ≤ dim B₅`. -/
theorem w47_w48_four_layer_bound
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K)
    (B₅ : Submodule K (SqFree8 K 5)) (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅) :
    L_w48 (Module.finrank K (layerPi0 B₄)) (Module.finrank K (layerPi1 B₄))
        (Module.finrank K (layerBeta B₄)) ≤ Module.finrank K B₅ := by
  have hineq := four_layer_dim_inequality B₄ B₅ hMul
  have h1 : max (Module.finrank K (layerPi0 B₄)) (Module.finrank K (layerPi1 B₄)) ≤
      Module.finrank K ↥(layerPi0 B₄ ⊔ layerPi1 B₄) :=
    max_le (Submodule.finrank_mono le_sup_left) (Submodule.finrank_mono le_sup_right)
  have h2 : max (Module.finrank K (layerBeta B₄)) (sW_w48 (Module.finrank K (layerPi0 B₄))) ≤
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi0 B₄)) :=
    max_le (Submodule.finrank_mono le_sup_left)
      ((sW_w48_lower_bound (layerPi0_le_W6 hB₄)).trans (Submodule.finrank_mono le_sup_right))
  have h3 : max (Module.finrank K (layerBeta B₄)) (sW_w48 (Module.finrank K (layerPi1 B₄))) ≤
      Module.finrank K ↥(layerBeta B₄ ⊔ shadowW6 (layerPi1 B₄)) :=
    max_le (Submodule.finrank_mono le_sup_left)
      ((sW_w48_lower_bound (layerPi1_le_W6 hB₄)).trans (Submodule.finrank_mono le_sup_right))
  have h4 := sV_lower_bound (layerBeta_le_V6 hB₄)
  unfold L_w48; omega

/-- **Unconditional `b₄ ≥ 35 → b₅ ≥ 45` Bound** for any `B₄ ≤ E4_8 K` and `B₅` closed under `X_j`. -/
theorem finrank_B5_ge_45_of_finrank_B4_ge_35
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K)
    (B₅ : Submodule K (SqFree8 K 5)) (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅)
    (h35 : 35 ≤ Module.finrank K B₄) : 45 ≤ Module.finrank K B₅ := by
  obtain ⟨hsum, hp0, hp1, hd⟩ := four_layer_dim_sum hB₄
  exact (L_w48_ge_45_of_sum_ge_35 hp0 hp1 hd (by omega)).trans (w47_w48_four_layer_bound hB₄ B₅ hMul)

/-- **Exclusion of `(31, 35, 43)`, `(31, 35, 44)`, and `(32, 36, 44)` Realizations**. -/
theorem w47_w48_excludes_31_43_31_44_32_44
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K)
    (B₅ : Submodule K (SqFree8 K 5)) (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅) :
    (Module.finrank K B₄, Module.finrank K B₅) ≠ (35, 43) ∧
    (Module.finrank K B₄, Module.finrank K B₅) ≠ (35, 44) ∧
    (Module.finrank K B₄, Module.finrank K B₅) ≠ (36, 44) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;>
  · have h4 := congrArg Prod.fst h; have h5 := congrArg Prod.snd h
    have := finrank_B5_ge_45_of_finrank_B4_ge_35 hB₄ B₅ hMul (by omega); omega

/-- Direct link to `w48_excludes_31_43_and_31_44_and_32_44` under the inherited W46 Q-bound. -/
theorem w47_w48_admissible_of_realization {M : ℕ}
    {B₄ : Submodule K (SqFree8 K 4)} (hB₄ : B₄ ≤ E4_8 K)
    (B₅ : Submodule K (SqFree8 K 5)) (hMul : ∀ j : Fin 8, ∀ f ∈ B₄, mulVar8 j f ∈ B₅)
    (hb4 : Module.finrank K B₄ = M + 4)
    (hQ : Module.finrank K (layerPi0 B₄) + delta (32 - M) + 2 * (32 - M) ≤ 58 - Module.finrank K B₅) :
    admissible_w48 M (Module.finrank K B₅)
      (Module.finrank K (layerPi0 B₄)) (Module.finrank K (layerPi1 B₄))
      (Module.finrank K (layerBeta B₄)) := by
  obtain ⟨hsum, hp0, hp1, hd⟩ := four_layer_dim_sum hB₄
  exact ⟨hp0, hp1, hd, by omega, hQ, w47_w48_four_layer_bound hB₄ B₅ hMul⟩

end CombinedBound

/-! ### Bridge to `HomogPoly 8 d`, `Q`, and `SaturatedTheoremKData 8 r` over `ℂ` -/

section SaturatedBridge

/-- Squarefree projection `HomogPoly 8 d →ₗ[ℂ] SqFree8 ℂ d` (quotient by `Q 8 d`). -/
noncomputable def sfProj8 (d : ℕ) : HomogPoly (K := ℂ) 8 d →ₗ[ℂ] SqFree8 ℂ d where
  toFun p S := p (Cactus.sfExp S)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private lemma sfExp8_inj {d : ℕ} : Function.Injective (Cactus.sfExp (n := 8) (d := d)) := by
  intro S₁ S₂ h; apply Subtype.ext; ext i
  have hi : ((Cactus.sfExp S₁).1 i : ℕ) = ((Cactus.sfExp S₂).1 i : ℕ) :=
    congrArg (fun a : OrderedExp 8 d => (a.1 i : ℕ)) h
  simp only [Cactus.sfExp] at hi; by_cases h1 : i ∈ S₁.1 <;> by_cases h2 : i ∈ S₂.1 <;> simp_all

private lemma isSquarefreeExp_sfExp8 {d : ℕ} (S : Mon8 d) :
    isSquarefreeExp (Cactus.sfExp S) := fun i => by simp only [Cactus.sfExp]; split_ifs <;> omega

private lemma eq_sfExp8_of_squarefree {d : ℕ} (α : OrderedExp 8 d) (hsf : isSquarefreeExp α) :
    ∃ S : Mon8 d, Cactus.sfExp S = α := by
  let S : Finset (Fin 8) := univ.filter fun i => (α.1 i : ℕ) = 1
  have hScard : S.card = d := by
    have hsum : (∑ i : Fin 8, (α.1 i : ℕ)) = ∑ i : Fin 8, if (α.1 i : ℕ) = 1 then 1 else 0 :=
      sum_congr rfl fun i _ => by rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [hi]
    calc S.card = ∑ i : Fin 8, if (α.1 i : ℕ) = 1 then 1 else 0 := by simp [S]
      _ = ∑ i : Fin 8, (α.1 i : ℕ) := hsum.symm
      _ = d := α.2
  refine ⟨⟨S, hScard⟩, Subtype.ext (funext fun i => Fin.ext ?_)⟩
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (hsf i) with hi | hi <;> simp [Cactus.sfExp, S, hi]

theorem ker_sfProj8 (d : ℕ) : LinearMap.ker (sfProj8 d) = Q (K := ℂ) 8 d := by
  classical
  ext p; constructor
  · intro hp α hα
    have hsf : isSquarefreeExp α := by simp only [Q_monoms, mem_filter, mem_univ, true_and, not_not] at hα; exact hα
    obtain ⟨S, rfl⟩ := eq_sfExp8_of_squarefree α hsf; exact congrFun (LinearMap.mem_ker.mp hp) S
  · intro hp; ext S; exact hp _ (by simp [Q_monoms, isSquarefreeExp_sfExp8])

theorem sfProj8_mulCoordinate {d : ℕ} (i : Fin 8) (p : HomogPoly (K := ℂ) 8 d) :
    sfProj8 (d + 1) (mulCoordinate i p) = mulVar8 i (sfProj8 d p) := by
  classical
  ext S; change (∑ α : OrderedExp 8 d, if mulExponent i α = Cactus.sfExp S then p α else 0) = mulVar8 i (sfProj8 d p) S
  by_cases hi : i ∈ S.1
  · let T : Mon8 d := ⟨S.1.erase i, by rw [card_erase_of_mem hi, S.2]; omega⟩
    let α₀ : OrderedExp 8 d := Cactus.sfExp T
    have hmul : mulExponent i α₀ = Cactus.sfExp S := by
      apply Subtype.ext; funext j; apply Fin.ext; change ((α₀.1 j : ℕ) + if j = i then 1 else 0) = _
      simp only [α₀, T, Cactus.sfExp, mem_erase]
      by_cases hji : j = i; · subst hji; simp [hi]
      · by_cases hjS : j ∈ S.1 <;> simp [hji, hjS]
    rw [sum_eq_single α₀]
    · simp only [hmul, ↓reduceIte, mulVar8, LinearMap.coe_mk, AddHom.coe_mk, hi, ↓reduceDIte, sfProj8, α₀, T]
    · intro α _ hne
      have hne' : mulExponent i α ≠ Cactus.sfExp S := by rw [← hmul]; exact fun h => hne ((mulExponent_strictMono i).injective h)
      simp [hne']
    · simp
  · simp only [mulVar8, LinearMap.coe_mk, AddHom.coe_mk, hi, ↓reduceDIte]
    refine sum_eq_zero fun α _ => ?_
    have hne : mulExponent i α ≠ Cactus.sfExp S := fun h => by
      have hval := congrArg (fun a : OrderedExp 8 (d + 1) => (a.1 i : ℕ)) h
      simp [mulExponent, Cactus.sfExp, hi] at hval
    simp [hne]

section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private lemma esymm_entry_six_8 {d : ℕ} (hd : d ≤ 6) (α : OrderedExp 8 d) (β : OrderedExp 8 (6 - d)) :
    (∏ i : Fin 8, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (esymm (Fin 8) ℂ 6).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin 8, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 6 := by rw [sum_add_distrib, α.2, β.2]; omega
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin 8, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 :=
      prod_eq_one fun i _ => by rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp [h, hp]
  · simp [h]
end

/-- Exact apolar identification: `Z₈² (sfProj8 d p) R = 2 * apolarPair p σ₆,₈ (sfExp Rᶜ)`. -/
theorem Z8sq_sfProj8_eq_two_mul_apolarPair {d : ℕ} (hd : d ≤ 6)
    (p : HomogPoly (K := ℂ) 8 d) (R : Mon8 (d + 2)) :
    Z8sq (sfProj8 d p) R =
      2 * apolarPair p (esymm (Fin 8) ℂ 6)
        (Cactus.sfExp (n := 8) (d := 6 - d) ⟨R.1ᶜ, by rw [card_compl, Fintype.card_fin, R.2]; omega⟩) := by
  classical
  rw [Z8sq_apply_eq_two_mul_sum]; congr 1
  unfold apolarPair; simp_rw [esymm_entry_six_8 hd]
  let U : Mon8 (6 - d) := ⟨R.1ᶜ, by rw [card_compl, Fintype.card_fin, R.2]; omega⟩
  have hR : (∑ α : OrderedExp 8 d,
      p α * (if ∀ i, (α.1 i : ℕ) + ((Cactus.sfExp U).1 i : ℕ) ≤ 1 then (1 : ℂ) else 0)) =
      ∑ α ∈ univ.filter (fun α : OrderedExp 8 d =>
        ∀ i, (α.1 i : ℕ) + ((Cactus.sfExp U).1 i : ℕ) ≤ 1), p α := by
    rw [sum_filter]; exact sum_congr rfl fun α _ => by split_ifs <;> simp
  rw [hR, ← sum_filter]
  refine sum_bij (fun S _ => Cactus.sfExp S) ?_ (fun _ _ _ _ h => sfExp8_inj h) ?_ (fun _ _ => rfl)
  · intro S hS; refine mem_filter.mpr ⟨mem_univ _, fun i => ?_⟩
    simp only [Cactus.sfExp, U, mem_compl]
    by_cases hiR : i ∈ R.1
    · by_cases hiS : i ∈ S.1 <;> simp [hiR, hiS]
    · have hiS : i ∉ S.1 := fun h => hiR ((mem_filter.mp hS).2 h); simp [hiR, hiS]
  · intro α hα
    have hle : ∀ i, (α.1 i : ℕ) + ((Cactus.sfExp U).1 i : ℕ) ≤ 1 := (mem_filter.mp hα).2
    obtain ⟨S, hS⟩ := eq_sfExp8_of_squarefree α fun i => by have := hle i; omega
    refine ⟨S, mem_filter.mpr ⟨mem_univ _, fun i hiS => ?_⟩, hS⟩
    by_contra hiR; have h1 := hle i; rw [← hS] at h1; simp [Cactus.sfExp, U, hiS, hiR] at h1

/-- Squarefree dimension `b_d = dim ((fullI d + Q) / Q)` of an 8-variable `SaturatedTheoremKData`. -/
noncomputable def idealDimension8 {r : ℕ} (S : SaturatedTheoremKData 8 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ ((S.fullI d).map (sfProj8 d))

theorem saturated_map_sfProj8_le_E4 {r : ℕ} (S : SaturatedTheoremKData 8 r) :
    (S.fullI 4).map (sfProj8 4) ≤ E4_8 ℂ := by
  rintro _ ⟨p, hp, rfl⟩; change Z8sq (sfProj8 4 p) = 0; ext R
  rw [Z8sq_sfProj8_eq_two_mul_apolarPair (by decide), S.apolar 4 (by decide) p hp, mul_zero]; rfl

theorem saturated_map_sfProj8_le_E5 {r : ℕ} (S : SaturatedTheoremKData 8 r) :
    (S.fullI 5).map (sfProj8 5) ≤ E5_8 ℂ := by
  rintro _ ⟨p, hp, rfl⟩; change Z8sq (sfProj8 5 p) = 0; ext R
  rw [Z8sq_sfProj8_eq_two_mul_apolarPair (by decide), S.apolar 5 (by decide) p hp, mul_zero]; rfl

theorem saturated_map_sfProj8_mul {r : ℕ} (S : SaturatedTheoremKData 8 r) :
    ∀ (j : Fin 8), ∀ f ∈ (S.fullI 4).map (sfProj8 4), mulVar8 j f ∈ (S.fullI 5).map (sfProj8 5) := by
  rintro j _ ⟨p, hp, rfl⟩; exact ⟨mulCoordinate j p, S.fullGraded 4 j p hp, sfProj8_mulCoordinate j p⟩

/-- **Unconditional Border-Apolar `b₄ ≥ 35 → b₅ ≥ 45` Theorem for `σ₆,₈`**. -/
theorem saturated_b5_ge_45_of_b4_ge_35 {r : ℕ} (S : SaturatedTheoremKData 8 r)
    (h35 : 35 ≤ idealDimension8 S 4) : 45 ≤ idealDimension8 S 5 :=
  finrank_B5_ge_45_of_finrank_B4_ge_35
    (saturated_map_sfProj8_le_E4 S) ((S.fullI 5).map (sfProj8 5)) (saturated_map_sfProj8_mul S) h35

theorem saturated_excludes_35_43_35_44_36_44 {r : ℕ} (S : SaturatedTheoremKData 8 r) :
    (idealDimension8 S 4, idealDimension8 S 5) ≠ (35, 43) ∧
    (idealDimension8 S 4, idealDimension8 S 5) ≠ (35, 44) ∧
    (idealDimension8 S 4, idealDimension8 S 5) ≠ (36, 44) :=
  w47_w48_excludes_31_43_31_44_32_44
    (saturated_map_sfProj8_le_E4 S) ((S.fullI 5).map (sfProj8 5)) (saturated_map_sfProj8_mul S)

end SaturatedBridge

end WaringEsymm4.SexticEightW47FourLayerAlgebraic
