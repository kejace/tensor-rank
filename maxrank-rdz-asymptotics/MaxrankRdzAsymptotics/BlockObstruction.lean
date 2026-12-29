module

public import TensorRankCore.Tensor3.RDZLowerBound
public import TensorRankCore.Tensor3.BMAmplification
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.RingTheory.Flat.Basic

/-!
# Block efficiency obstructions

The scalar inequalities use field subtraction after coercion. In particular,
none of the efficiency numerators use truncated natural subtraction.
-/

@[expose] public section

noncomputable section

namespace MaxrankRdzAsymptotics

open Module TensorRankCore

/-- Rectangular tangent dimension, as a polynomial over an ordered field. -/
def blockDimension (n x y z : ℚ) : ℚ :=
  n * (x * y + x * z + y * z) - 2 * x * y * z

/-- Dimension per term using the largest of the three local cost bounds. -/
def rectEfficiency (n x y z : ℚ) : ℚ :=
  blockDimension n x y z / (y * z + x)

/-- Efficiency of a cubic block. -/
def cubeEfficiency (n s : ℚ) : ℚ := s * (3 * n - 2 * s) / (s + 1)

private theorem rect_decrease_z {n x y z : ℚ}
    (hn : 0 ≤ n) (hx : 1 ≤ x) (hxy : x ≤ y) (hy : 2 ≤ y) (hyz : y ≤ z) :
    rectEfficiency n x y z ≤ rectEfficiency n x y y := by
  have hz : 0 ≤ z := by linarith
  have hp : 0 < y * z + x := by positivity
  have hq : 0 < y * y + x := by positivity
  rw [rectEfficiency, rectEfficiency, div_le_div_iff₀ hp hq]
  have h₁ : 0 ≤ y * y - x - y := by nlinarith
  have h₂ := mul_nonneg (sub_nonneg.mpr hyz)
    (mul_nonneg (show 0 ≤ x by linarith)
      (show 0 ≤ n * (y * y - x - y) + 2 * x * y by positivity))
  unfold blockDimension
  nlinarith only [h₂]

private theorem rect_increase_x {n x y : ℚ}
    (hx : 1 ≤ x) (hxy : x ≤ y) (hy : 2 ≤ y) (hyn : y ≤ n - 1) :
    rectEfficiency n x y y ≤ cubeEfficiency n y := by
  have hp : 0 < y * y + x := by positivity
  have hq : 0 < y + 1 := by positivity
  have h₁ := mul_nonneg (show 0 ≤ y - 1 by linarith)
    (show 0 ≤ n - y - 1 by linarith)
  have h₂ : 0 ≤ 2 * y * (n - y) - n := by nlinarith
  have h₃ := mul_nonneg (sub_nonneg.mpr hxy)
    (mul_nonneg (show 0 ≤ y by linarith) h₂)
  unfold rectEfficiency cubeEfficiency
  rw [div_le_div_iff₀ hp hq]
  unfold blockDimension
  nlinarith only [h₃]

private theorem rect_boundary_one {n z : ℚ} (hn : 8 ≤ n)
    (hz : 1 ≤ z) (hzn : z ≤ n) :
    rectEfficiency n 1 1 z ≤ cubeEfficiency n 2 := by
  have hp : 0 < z + 1 := by linarith
  have h₁ := mul_nonneg (show 0 ≤ n - 8 by linarith)
    (show 0 ≤ z by linarith)
  unfold rectEfficiency blockDimension cubeEfficiency
  norm_num
  apply (div_le_iff₀ hp).mpr
  nlinarith

private theorem rect_boundary_top {n x : ℚ} (hn : 8 ≤ n) (hx : 1 ≤ x) :
    rectEfficiency n x n n ≤ cubeEfficiency n 2 := by
  have hp : 0 < n * n + x := by positivity
  have h₁ := mul_nonneg (show 0 ≤ n - 8 by linarith)
    (show 0 ≤ n * n by positivity)
  have h₂ := mul_nonneg (show 0 ≤ 6 * n - 8 by linarith)
    (show 0 ≤ x by linarith)
  unfold rectEfficiency blockDimension cubeEfficiency
  norm_num
  apply (div_le_iff₀ hp).mpr
  nlinarith only [h₁, h₂]

/-- The integer rectangular optimum is attained by a cube. The selected cube
has side `y` in the interior, and side two at either boundary. -/
theorem rect_efficiency_le_max_cube {n x y z : ℕ} (hn : 8 ≤ n)
    (hx : 1 ≤ x) (hxy : x ≤ y) (hyz : y ≤ z) (hzn : z ≤ n) :
    ∃ s : ℕ, 1 ≤ s ∧ s ≤ n ∧
      rectEfficiency n x y z ≤ cubeEfficiency n s := by
  have hnq : (8 : ℚ) ≤ n := by exact_mod_cast hn
  have hxq : (1 : ℚ) ≤ x := by exact_mod_cast hx
  have hxyq : (x : ℚ) ≤ y := by exact_mod_cast hxy
  have hyzq : (y : ℚ) ≤ z := by exact_mod_cast hyz
  have hznq : (z : ℚ) ≤ n := by exact_mod_cast hzn
  by_cases hy : y = 1
  · have hxe : x = 1 := by omega
    refine ⟨2, by omega, by omega, ?_⟩
    simpa [hy, hxe] using rect_boundary_one hnq
      (show (1 : ℚ) ≤ z by linarith) hznq
  have hy₂ : 2 ≤ y := by omega
  have hz := rect_decrease_z (show (0 : ℚ) ≤ n by linarith)
    hxq hxyq (by exact_mod_cast hy₂) hyzq
  by_cases hyn : y = n
  · refine ⟨2, by omega, by omega, ?_⟩
    exact hz.trans (by simpa [hyn] using rect_boundary_top hnq hxq)
  · refine ⟨y, by omega, by omega, ?_⟩
    exact hz.trans (rect_increase_x hxq hxyq (by exact_mod_cast hy₂)
      (by have h : (y : ℚ) + 1 ≤ n := by exact_mod_cast (show y + 1 ≤ n by omega)
          linarith))

/-- The continuous AM–GM upper bound for cubic efficiency. -/
theorem cube_efficiency_le_real {n s : ℕ} (_hn : 1 ≤ n) (_hs : 1 ≤ s)
    (_hsn : s ≤ n) :
    (s : ℝ) * (3 * n - 2 * s) / (s + 1) ≤
      (3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4) := by
  have ht : (0 : ℝ) < s + 1 := by positivity
  have hroot : (Real.sqrt (6 * (n : ℝ) + 4)) ^ 2 = 6 * n + 4 :=
    Real.sq_sqrt (by positivity)
  have hsq := sq_nonneg (2 * ((s : ℝ) + 1) - Real.sqrt (6 * n + 4))
  apply (div_le_iff₀ ht).mpr
  nlinarith only [hsq, hroot]

/-- The explicit square-root bound for every positive rectangular block. -/
theorem rect_efficiency_le_cube {n x y z : ℕ} (hn : 8 ≤ n)
    (hx : 1 ≤ x) (hxy : x ≤ y) (hyz : y ≤ z) (hzn : z ≤ n) :
    ((n : ℝ) * (x * y + x * z + y * z) - 2 * x * y * z) / (y * z + x) ≤
      (3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4) := by
  obtain ⟨s, hs, hsn, he⟩ := rect_efficiency_le_max_cube hn hx hxy hyz hzn
  have he' :
      ((n : ℝ) * (x * y + x * z + y * z) - 2 * x * y * z) / (y * z + x) ≤
        (s : ℝ) * (3 * n - 2 * s) / (s + 1) := by
    unfold rectEfficiency blockDimension cubeEfficiency at he
    exact_mod_cast he
  exact he'.trans (cube_efficiency_le_real (by omega) hs hsn)

/-- The universal efficiency bound is nonnegative in the obstruction range. -/
theorem block_efficiency_nonneg {n : ℕ} (hn : 8 ≤ n) :
    0 ≤ (3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4) := by
  have h := cube_efficiency_le_real (n := n) (s := 1) (by omega) (by omega) (by omega)
  have hp : (0 : ℝ) ≤ (1 : ℝ) * (3 * n - 2 * 1) / (1 + 1) := by
    have : (8 : ℝ) ≤ n := by exact_mod_cast hn
    norm_num
    linarith
  norm_num at h hp
  exact hp.trans h

/-- Scalar local costs and tangent dimensions imply a bound per block.
The geometric dimension and cost lemmas can feed this without disjointness. -/
theorem block_dimension_le_efficiency_mul_cost {n x y z r d : ℕ}
    (hn : 8 ≤ n) (hx : 1 ≤ x) (hxy : x ≤ y) (hyz : y ≤ z) (hzn : z ≤ n)
    (hcost : y * z + x ≤ r)
    (hdim : (d : ℝ) ≤ n * (x * y + x * z + y * z) - 2 * x * y * z) :
    (d : ℝ) ≤ ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) * r := by
  have hp : (0 : ℝ) < (y : ℝ) * z + x := by
    have : (1 : ℝ) ≤ x := by exact_mod_cast hx
    positivity
  have he := (div_le_iff₀ hp).mp (rect_efficiency_le_cube hn hx hxy hyz hzn)
  have hc : (y : ℝ) * z + x ≤ r := by exact_mod_cast hcost
  exact hdim.trans (he.trans (mul_le_mul_of_nonneg_left hc (block_efficiency_nonneg hn)))

section LocalCost

variable {K : Type*} [Field K]

private def pairMap {a b : ℕ} (U : Submodule K (Fin a → K))
    (V : Submodule K (Fin b → K)) :
    U →ₗ[K] V →ₗ[K] (Fin a → Fin b → K) where
  toFun u :=
    { toFun := fun v i j => u.val i * v.val j
      map_add' := by intros; ext; simp [mul_add]
      map_smul' := by intros; ext; simp [mul_left_comm] }
  map_add' := by intros; ext; simp [add_mul]
  map_smul' := by intros; ext; simp [mul_assoc]

/-- The rank of a family of pair products is bounded by the product of
any two containing subspace dimensions. -/
theorem finrank_pairSpan_le_mul {a b r : ℕ}
    (u : Fin r → Fin a → K) (v : Fin r → Fin b → K)
    (U : Submodule K (Fin a → K)) (V : Submodule K (Fin b → K))
    (hu : ∀ t, u t ∈ U) (hv : ∀ t, v t ∈ V) :
    finrank K (rdzPairSpan u v) ≤ finrank K U * finrank K V := by
  let f := TensorProduct.lift (pairMap U V)
  have hle : rdzPairSpan u v ≤ LinearMap.range f := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t, rfl⟩
    exact ⟨TensorProduct.tmul K (⟨u t, hu t⟩ : U) (⟨v t, hv t⟩ : V), rfl⟩
  exact (Submodule.finrank_mono hle).trans
    (by simpa using LinearMap.finrank_range_le f)

/-- Full dimension of one pair span forces the opposite factor family
in that pair to span its entire containing subspace. -/
theorem factorSpan_eq_of_pairSpan_full {a b r : ℕ}
    (u : Fin r → Fin a → K) (v : Fin r → Fin b → K)
    (U : Submodule K (Fin a → K)) (V : Submodule K (Fin b → K))
    (hu : ∀ t, u t ∈ U) (hv : ∀ t, v t ∈ V)
    (hV : 1 ≤ finrank K V)
    (hpair : finrank K (rdzPairSpan u v) = finrank K U * finrank K V) :
    Submodule.span K (Set.range u) = U := by
  have hle : Submodule.span K (Set.range u) ≤ U :=
    Submodule.span_le.mpr (by rintro _ ⟨t, rfl⟩; exact hu t)
  have hdim := finrank_pairSpan_le_mul u v
    (Submodule.span K (Set.range u)) V
    (fun t => Submodule.subset_span ⟨t, rfl⟩) hv
  rw [hpair] at hdim
  have heq : finrank K (Submodule.span K (Set.range u)) = finrank K U := by
    have hmono := Submodule.finrank_mono hle
    nlinarith
  exact Submodule.eq_of_le_of_finrank_eq hle heq

/-- Pair-spanning local zero configurations pay each of the three
pair dimension plus opposite factor dimension costs. -/
theorem pairSpanning_block_cost {n r : ℕ} (P : FactorSpace K n n n r)
    (U V W : Submodule K (Fin n → K))
    (hu : ∀ t, P.1 t ∈ U) (hv : ∀ t, P.2.1 t ∈ V)
    (hw : ∀ t, P.2.2 t ∈ W)
    (hU : 1 ≤ finrank K U) (_hV : 1 ≤ finrank K V) (hW : 1 ≤ finrank K W)
    (hzero : addMap P = 0)
    (hBC : finrank K (rdzPairSpan P.2.1 P.2.2) = finrank K V * finrank K W)
    (hAC : finrank K (rdzPairSpan P.1 P.2.2) = finrank K U * finrank K W)
    (hAB : finrank K (rdzPairSpan P.1 P.2.1) = finrank K U * finrank K V) :
    finrank K V * finrank K W + finrank K U ≤ r ∧
    finrank K U * finrank K W + finrank K V ≤ r ∧
    finrank K U * finrank K V + finrank K W ≤ r := by
  have hu' := factorSpan_eq_of_pairSpan_full P.1 P.2.2 U W hu hw hW hAC
  have hv' := factorSpan_eq_of_pairSpan_full P.2.1 P.2.2 V W hv hw hW hBC
  have hw' : Submodule.span K (Set.range P.2.2) = W := by
    have hle : Submodule.span K (Set.range P.2.2) ≤ W :=
      Submodule.span_le.mpr (by rintro _ ⟨t, rfl⟩; exact hw t)
    have hdim := finrank_pairSpan_le_mul P.1 P.2.2 U
      (Submodule.span K (Set.range P.2.2)) hu
      (fun t => Submodule.subset_span ⟨t, rfl⟩)
    rw [hAC] at hdim
    apply Submodule.eq_of_le_of_finrank_eq hle
    have hmono := Submodule.finrank_mono hle
    nlinarith
  have hc₁ := finrank_pairSpan_add_finrank_factorSpan_le P hzero
  have hc₂ := finrank_pairSpan_add_finrank_factorSpan_le
    (P.2.1, P.1, P.2.2) (by
      ext k i j
      simpa [addMap, mul_comm, mul_left_comm, mul_assoc] using
        congrFun (congrFun (congrFun hzero k) j) i)
  have hc₃ := finrank_pairSpan_add_finrank_factorSpan_le
    (P.2.2, P.1, P.2.1) (by
      ext k i j
      simpa [addMap, mul_comm, mul_left_comm, mul_assoc] using
        congrFun (congrFun (congrFun hzero i) j) k)
  have hUF := congrArg (fun S : Submodule K (Fin n → K) => finrank K S) hu'
  have hVF := congrArg (fun S : Submodule K (Fin n → K) => finrank K S) hv'
  have hWF := congrArg (fun S : Submodule K (Fin n → K) => finrank K S) hw'
  change finrank K (rdzPairSpan P.1 P.2.2) +
    finrank K (Submodule.span K (Set.range P.2.1)) ≤ r at hc₂
  change finrank K (rdzPairSpan P.1 P.2.1) +
    finrank K (Submodule.span K (Set.range P.2.2)) ≤ r at hc₃
  omega

end LocalCost

/-- Finite covers have dimension at most the sum of their dimensions. -/
theorem finrank_iSup_le_sum {K E ι : Type*} [Field K] [AddCommGroup E]
    [Module K E] [Module.Finite K E] [Fintype ι] (S : ι → Submodule K E) :
    finrank K ↥(⨆ i, S i) ≤ ∑ i, finrank K (S i) := by
  classical
  have h (t : Finset ι) : finrank K ↥(⨆ i ∈ t, S i) ≤ ∑ i ∈ t, finrank K (S i) := by
    induction t using Finset.induction_on with
    | empty => simp
    | @insert a t ha ih =>
      have he : (⨆ i ∈ insert a t, S i) = S a ⊔ (⨆ i ∈ t, S i) :=
        Finset.iSup_insert a t S
      rw [he, Finset.sum_insert ha]
      have hd := Submodule.finrank_sup_add_finrank_inf_eq (S a) (⨆ i ∈ t, S i)
      omega
  have hh := h Finset.univ
  have he : (⨆ i ∈ Finset.univ, S i) = ⨆ i, S i := by simp
  rw [he] at hh
  simpa using hh

/-- The concatenation argument from numerical local bounds. -/
theorem block_cover_bound_of_local_bounds {K ι : Type*} [Field K] [Fintype ι]
    {n : ℕ} (_hn : 8 ≤ n) (r : ι → ℕ)
    (S : ι → Submodule K (Tensor3 K n n n))
    (hcover : (⨆ i, S i) = ⊤)
    (hlocal : ∀ i, (finrank K (S i) : ℝ) ≤
      ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) * r i) :
    (n : ℝ) ^ 3 ≤ ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) *
      (∑ i, (r i : ℝ)) := by
  have hd := finrank_iSup_le_sum S
  rw [hcover, finrank_top] at hd
  have hd' : (n : ℝ) ^ 3 ≤ ∑ i, (finrank K (S i) : ℝ) := by
    have hdmat : finrank K (Tensor3 K n n n) = n ^ 3 := by
      change finrank K (Fin n → Fin n → Fin n → K) = n ^ 3
      simp [Module.finrank_pi_fintype, pow_succ, mul_assoc]
    have hh : n ^ 3 ≤ ∑ i, finrank K (S i) := by rwa [hdmat] at hd
    exact_mod_cast hh
  calc
    (n : ℝ) ^ 3 ≤ ∑ i, (finrank K (S i) : ℝ) := hd'
    _ ≤ ∑ i, ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) * r i :=
      Finset.sum_le_sum (fun i _ => hlocal i)
    _ = _ := by rw [Finset.mul_sum]

/-- Arithmetic consequence of the splitting dimension estimate.
The split count is expressed by `r = n + k`, avoiding truncated subtraction. -/
theorem diagonal_splitting_length_bound {n r k : ℕ} (hn : 2 ≤ n)
    (hr : r = n + k)
    (hdim : n ^ 3 ≤ 3 * n ^ 2 - 2 * n + k * (2 * n - 2)) :
    n ^ 2 ≤ 2 * r := by
  have h₁ : 2 * n - 2 + 2 = 2 * n := by omega
  have h₂ : 3 * n ^ 2 - 2 * n + 2 * n = 3 * n ^ 2 := by
    apply Nat.sub_add_cancel
    nlinarith [sq_nonneg (n : ℤ)]
  have he := congrArg (k * ·) h₁
  have hpoly : (n - 1) * (n ^ 2) ≤ (n - 1) * (2 * r) := by
    have he' : n - 1 + 1 = n := by omega
    have hp₁ := congrArg (· * n ^ 2) he'
    have hp₂ := congrArg (· * (2 * r)) he'
    nlinarith [hdim]
  exact (Nat.le_of_mul_le_mul_left hpoly (by omega : 0 < n - 1))

open scoped TensorProduct

section Boxes

variable {K : Type*} [Field K] {n : ℕ}

private def boxEquiv :
    ((Fin n → K) ⊗[K] (Fin n → K)) ⊗[K] (Fin n → K) ≃ₗ[K]
      Tensor3 K n n n :=
  (TensorProduct.piScalarRight K K _ (Fin n)).trans
    (LinearEquiv.piCongrRight fun _ => TensorProduct.piScalarRight K K _ (Fin n))

private def boxMap (U V W : Submodule K (Fin n → K)) :
    (V ⊗[K] U) ⊗[K] W →ₗ[K] Tensor3 K n n n :=
  boxEquiv.toLinearMap.comp
    (TensorProduct.map (TensorProduct.map V.subtype U.subtype) W.subtype)

private theorem boxMap_injective (U V W : Submodule K (Fin n → K)) :
    Function.Injective (boxMap U V W) := by
  apply boxEquiv.injective.comp
  exact TensorProduct.map_injective_of_flat_flat _ _
    (TensorProduct.map_injective_of_flat_flat _ _ V.subtype_injective U.subtype_injective)
    W.subtype_injective

private theorem boxMap_tmul (U V W : Submodule K (Fin n → K))
    (u : U) (v : V) (w : W) :
    boxMap U V W ((v ⊗ₜ[K] u) ⊗ₜ[K] w) =
      (fun k i j => u.val i * v.val j * w.val k) := by
  ext k i j
  change ((TensorProduct.piScalarRight K K _ (Fin n))
    (TensorProduct.map (TensorProduct.map V.subtype U.subtype) W.subtype
      ((v ⊗ₜ[K] u) ⊗ₜ[K] w)) k |> TensorProduct.piScalarRight K K _ (Fin n)) i j = _
  simp [TensorProduct.piScalarRightHom_tmul, mul_comm]


private def box (U V W : Submodule K (Fin n → K)) :
    Submodule K (Tensor3 K n n n) := LinearMap.range (boxMap U V W)

private theorem finrank_box (U V W : Submodule K (Fin n → K)) :
    finrank K (box U V W) = finrank K U * finrank K V * finrank K W := by
  rw [box, LinearMap.finrank_range_of_inj (boxMap_injective U V W)]
  simp [Module.finrank_tensorProduct, mul_comm]

private theorem pure_mem_box (U V W : Submodule K (Fin n → K))
    (u v w : Fin n → K) (hu : u ∈ U) (hv : v ∈ V) (hw : w ∈ W) :
    (fun k i j => u i * v j * w k) ∈ box U V W :=
  ⟨((⟨v, hv⟩ ⊗ₜ[K] ⟨u, hu⟩) ⊗ₜ[K] ⟨w, hw⟩), boxMap_tmul U V W _ _ _⟩

private theorem box_mono {U V W U' V' W' : Submodule K (Fin n → K)}
    (hu : U ≤ U') (hv : V ≤ V') (hw : W ≤ W') :
    box U V W ≤ box U' V' W' := by
  rintro _ ⟨t, rfl⟩
  induction t using TensorProduct.inductionOn with
  | add x y hx hy => simpa only [map_add] using Submodule.add_mem _ hx hy
  | tmul t w =>
    induction t using TensorProduct.inductionOn with
    | add x y hx hy => simpa [TensorProduct.add_tmul] using Submodule.add_mem _ hx hy
    | tmul v u =>
      rw [boxMap_tmul]
      exact pure_mem_box _ _ _ _ _ _ (hu u.property) (hv v.property) (hw w.property)

/-- A block tangent lies in the sum of its three two-factor boxes. -/
theorem pairSpanning_block_tangent_le {r : ℕ} (P : FactorSpace K n n n r)
    (U V W : Submodule K (Fin n → K))
    (hu : ∀ t, P.1 t ∈ U) (hv : ∀ t, P.2.1 t ∈ V) (hw : ∀ t, P.2.2 t ∈ W) :
    finrank K (rdzTangentSubmodule P) + 2 * finrank K U * finrank K V * finrank K W ≤
      n * (finrank K U * finrank K V + finrank K U * finrank K W +
        finrank K V * finrank K W) := by
  let S := box ⊤ V W
  let T := box U ⊤ W
  let R := box U V ⊤
  let Z := box U V W
  have hs : Z ≤ S := box_mono le_top le_rfl le_rfl
  have ht : Z ≤ T := box_mono le_rfl le_top le_rfl
  have hr : Z ≤ R := box_mono le_rfl le_rfl le_top
  have hle : rdzTangentSubmodule P ≤ S ⊔ T ⊔ R := by
    rintro _ ⟨d, rfl⟩
    have he : addMapDerivLin P d = ∑ t,
        ((fun k i j => d.1 t i * P.2.1 t j * P.2.2 t k) +
         (fun k i j => P.1 t i * d.2.1 t j * P.2.2 t k) +
         (fun k i j => P.1 t i * P.2.1 t j * d.2.2 t k)) := by
      ext k i j
      change (∑ t, (d.1 t i * P.2.1 t j * P.2.2 t k +
        P.1 t i * d.2.1 t j * P.2.2 t k + P.1 t i * P.2.1 t j * d.2.2 t k)) = _
      simp [Finset.sum_apply]
    rw [he]
    apply Submodule.sum_mem
    intro t _
    exact Submodule.add_mem _ (Submodule.add_mem _
      ((le_sup_left.trans le_sup_left : S ≤ S ⊔ T ⊔ R)
        (pure_mem_box _ _ _ _ _ _ (Submodule.mem_top) (hv t) (hw t)))
      ((le_sup_right.trans le_sup_left : T ≤ S ⊔ T ⊔ R)
        (pure_mem_box _ _ _ _ _ _ (hu t) (Submodule.mem_top) (hw t))))
      ((le_sup_right : R ≤ S ⊔ T ⊔ R)
        (pure_mem_box _ _ _ _ _ _ (hu t) (hv t) (Submodule.mem_top)))
  have h₁ := Submodule.finrank_sup_add_finrank_inf_eq S T
  have h₂ := Submodule.finrank_sup_add_finrank_inf_eq (S ⊔ T) R
  have h₃ := Submodule.finrank_mono (le_inf hs ht)
  have h₄ := Submodule.finrank_mono
    (show Z ≤ (S ⊔ T) ⊓ R from le_inf (hs.trans le_sup_left) hr)
  have h₅ := Submodule.finrank_mono hle
  have hdim : finrank K (rdzTangentSubmodule P) + 2 * finrank K Z ≤
      finrank K S + finrank K T + finrank K R := by omega
  simpa [S, T, R, Z, finrank_box, finrank_top, Module.finrank_pi,
    mul_add, mul_assoc, mul_comm, mul_left_comm, add_comm, add_left_comm, add_assoc] using hdim

private theorem block_local_bound {r : ℕ} (P : FactorSpace K n n n r)
    (U V W : Submodule K (Fin n → K)) (hn : 8 ≤ n)
    (hu : ∀ t, P.1 t ∈ U) (hv : ∀ t, P.2.1 t ∈ V) (hw : ∀ t, P.2.2 t ∈ W)
    (hU : 1 ≤ finrank K U) (hV : 1 ≤ finrank K V) (hW : 1 ≤ finrank K W)
    (hzero : addMap P = 0)
    (hBC : finrank K (rdzPairSpan P.2.1 P.2.2) = finrank K V * finrank K W)
    (hAC : finrank K (rdzPairSpan P.1 P.2.2) = finrank K U * finrank K W)
    (hAB : finrank K (rdzPairSpan P.1 P.2.1) = finrank K U * finrank K V) :
    (finrank K (rdzTangentSubmodule P) : ℝ) ≤
      ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) * r := by
  have hc := pairSpanning_block_cost P U V W hu hv hw hU hV hW hzero hBC hAC hAB
  have hd := pairSpanning_block_tangent_le P U V W hu hv hw
  have huN : finrank K U ≤ n := by simpa using Submodule.finrank_le U
  have hvN : finrank K V ≤ n := by simpa using Submodule.finrank_le V
  have hwN : finrank K W ≤ n := by simpa using Submodule.finrank_le W
  have hdR : (finrank K (rdzTangentSubmodule P) : ℝ) +
      2 * finrank K U * finrank K V * finrank K W ≤
      n * (finrank K U * finrank K V + finrank K U * finrank K W +
        finrank K V * finrank K W) := by exact_mod_cast hd
  rcases le_total (finrank K U) (finrank K V) with h | h <;>
    rcases le_total (finrank K V) (finrank K W) with h' | h' <;>
    rcases le_total (finrank K U) (finrank K W) with h'' | h''
  all_goals first
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K U)
        (y := finrank K V) (z := finrank K W) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K U)
        (y := finrank K W) (z := finrank K V) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K V)
        (y := finrank K U) (z := finrank K W) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K V)
        (y := finrank K W) (z := finrank K U) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K W)
        (y := finrank K U) (z := finrank K V) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])
    | exact block_dimension_le_efficiency_mul_cost (x := finrank K W)
        (y := finrank K V) (z := finrank K U) hn (by omega) (by omega)
        (by omega) (by omega) (by nlinarith only [hc.1, hc.2.1, hc.2.2]) (by nlinarith only [hdR])

/-- Pair-spanning zero blocks covering the ambient tensor space obey the
universal square-root efficiency obstruction, with no disjointness assumption. -/
theorem block_rdz_obstruction {ι : Type*} [Fintype ι] (hn : 8 ≤ n)
    (r : ι → ℕ) (P : ∀ i, FactorSpace K n n n (r i))
    (U V W : ι → Submodule K (Fin n → K))
    (hu : ∀ i t, (P i).1 t ∈ U i) (hv : ∀ i t, (P i).2.1 t ∈ V i)
    (hw : ∀ i t, (P i).2.2 t ∈ W i)
    (hU : ∀ i, 1 ≤ finrank K (U i)) (hV : ∀ i, 1 ≤ finrank K (V i))
    (hW : ∀ i, 1 ≤ finrank K (W i)) (hzero : ∀ i, addMap (P i) = 0)
    (hBC : ∀ i, finrank K (rdzPairSpan (P i).2.1 (P i).2.2) =
      finrank K (V i) * finrank K (W i))
    (hAC : ∀ i, finrank K (rdzPairSpan (P i).1 (P i).2.2) =
      finrank K (U i) * finrank K (W i))
    (hAB : ∀ i, finrank K (rdzPairSpan (P i).1 (P i).2.1) =
      finrank K (U i) * finrank K (V i))
    (hcover : (⨆ i, rdzTangentSubmodule (P i)) = ⊤) :
    (n : ℝ) ^ 3 ≤ ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) *
      (∑ i, (r i : ℝ)) :=
  block_cover_bound_of_local_bounds hn r _ hcover fun i =>
    block_local_bound (P i) (U i) (V i) (W i) hn (hu i) (hv i) (hw i)
      (hU i) (hV i) (hW i) (hzero i) (hBC i) (hAC i) (hAB i)

/-- The ordered diagonal configuration. -/
def diagonalFactors (K : Type*) [Field K] (n : ℕ) : FactorSpace K n n n n :=
  (fun t => Pi.single t 1, fun t => Pi.single t 1, fun t => Pi.single t 1)

/-- The diagonal tangent has dimension at most `3n² - 2n`. -/
theorem finrank_tangent_diagonal :
    finrank K (rdzTangentSubmodule (diagonalFactors K n)) ≤ 3 * n ^ 2 - 2 * n := by
  classical
  let e (t : Fin n) : Fin n → K := Pi.single t 1
  let P (t : Fin n) : FactorSpace K n n n 1 := (fun _ => e t, fun _ => e t, fun _ => e t)
  let S (t : Fin n) := rdzTangentSubmodule (P t)
  have hle : rdzTangentSubmodule (diagonalFactors K n) ≤ ⨆ t, S t := by
    rintro _ ⟨d, rfl⟩
    have he : addMapDerivLin (diagonalFactors K n) d =
        ∑ t, addMapDerivLin (P t) (fun _ => d.1 t, fun _ => d.2.1 t, fun _ => d.2.2 t) := by
      ext k i j
      change (∑ t, (d.1 t i * e t j * e t k + e t i * d.2.1 t j * e t k +
        e t i * e t j * d.2.2 t k)) = _
      simp only [Finset.sum_apply, Matrix.sum_apply]
      change (∑ t, _) = ∑ t, ∑ _l : Fin 1,
        (d.1 t i * e t j * e t k + e t i * d.2.1 t j * e t k +
          e t i * e t j * d.2.2 t k)
      simp
    rw [he]
    exact Submodule.sum_mem _ fun t _ =>
      (le_iSup S t) ⟨(fun _ => d.1 t, fun _ => d.2.1 t, fun _ => d.2.2 t), rfl⟩
  have hlocal (t : Fin n) : finrank K (S t) + 2 ≤ 3 * n := by
    have hnz : e t ≠ 0 := by
      intro h
      have hh := congrFun h t
      simp [e] at hh
    have hd := pairSpanning_block_tangent_le (P t) (K ∙ e t) (K ∙ e t) (K ∙ e t)
      (fun _ => Submodule.mem_span_singleton_self _) (fun _ => Submodule.mem_span_singleton_self _)
      (fun _ => Submodule.mem_span_singleton_self _)
    simpa [S, finrank_span_singleton hnz, mul_comm] using hd
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun t _ => hlocal t)
  have hdim := (Submodule.finrank_mono hle).trans (finrank_iSup_le_sum S)
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul] at hsum
  apply Nat.le_sub_of_add_le
  nlinarith only [hsum, hdim]

end Boxes

section Modes

variable {K : Type*} [Field K] {a b c r : ℕ}

def modeALin (P : FactorSpace K a b c r) :
    (Fin r → Fin a → K) →ₗ[K] Tensor3 K a b c :=
  (addMapDerivLin P).comp
    (LinearMap.inl K (Fin r → Fin a → K)
      ((Fin r → Fin b → K) × (Fin r → Fin c → K)))

/-- The image of perturbations in the first mode. -/
def tangentModeA (P : FactorSpace K a b c r) : Submodule K (Tensor3 K a b c) :=
  LinearMap.range (modeALin P)

def swapAB : Tensor3 K b a c ≃ₗ[K] Tensor3 K a b c where
  toFun T k i j := T k j i
  invFun T k i j := T k j i
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def rotateCAB : Tensor3 K c a b ≃ₗ[K] Tensor3 K a b c where
  toFun T k i j := T j k i
  invFun T k i j := T i j k
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The image of perturbations in the second mode. -/
def tangentModeB (P : FactorSpace K a b c r) : Submodule K (Tensor3 K a b c) :=
  (tangentModeA (P.2.1, P.1, P.2.2)).map swapAB.toLinearMap

/-- The image of perturbations in the third mode. -/
def tangentModeC (P : FactorSpace K a b c r) : Submodule K (Tensor3 K a b c) :=
  (tangentModeA (P.2.2, P.1, P.2.1)).map rotateCAB.toLinearMap

private theorem modeB_apply (P : FactorSpace K a b c r) (d : Fin r → Fin b → K) :
    swapAB (modeALin (P.2.1, P.1, P.2.2) d) = addMapDerivLin P (0, d, 0) := by
  ext k i j
  change (∑ t, (d t j * P.1 t i * P.2.2 t k + P.2.1 t j * 0 * P.2.2 t k +
    P.2.1 t j * P.1 t i * 0)) = ∑ t, (0 * P.2.1 t j * P.2.2 t k +
    P.1 t i * d t j * P.2.2 t k + P.1 t i * P.2.1 t j * 0)
  simp [mul_comm]

private theorem modeC_apply (P : FactorSpace K a b c r) (d : Fin r → Fin c → K) :
    rotateCAB (modeALin (P.2.2, P.1, P.2.1) d) = addMapDerivLin P (0, 0, d) := by
  ext k i j
  change (∑ t, (d t k * P.1 t i * P.2.1 t j + P.2.2 t k * 0 * P.2.1 t j +
    P.2.2 t k * P.1 t i * 0)) = ∑ t, (0 * P.2.1 t j * P.2.2 t k +
    P.1 t i * 0 * P.2.2 t k + P.1 t i * P.2.1 t j * d t k)
  simp [mul_comm, mul_assoc]

/-- The tangent image is the sum of its three mode images. -/
theorem rdzTangentSubmodule_eq_modes (P : FactorSpace K a b c r) :
    rdzTangentSubmodule P = tangentModeA P ⊔ tangentModeB P ⊔ tangentModeC P := by
  apply le_antisymm
  · rintro _ ⟨d, rfl⟩
    have he : addMapDerivLin P d = modeALin P d.1 +
        swapAB (modeALin (P.2.1, P.1, P.2.2) d.2.1) +
        rotateCAB (modeALin (P.2.2, P.1, P.2.1) d.2.2) := by
      rw [modeB_apply, modeC_apply]
      change addMapDerivLin P d = addMapDerivLin P (d.1, 0, 0) +
        addMapDerivLin P (0, d.2.1, 0) + addMapDerivLin P (0, 0, d.2.2)
      rw [← map_add, ← map_add]
      congr 1
      ext <;> simp
    rw [he]
    exact Submodule.add_mem _ (Submodule.add_mem _
      ((le_sup_left.trans le_sup_left : tangentModeA P ≤ _ ) ⟨d.1, rfl⟩)
      ((le_sup_right.trans le_sup_left : tangentModeB P ≤ _ )
        ⟨_, ⟨d.2.1, rfl⟩, rfl⟩))
      ((le_sup_right : tangentModeC P ≤ _) ⟨_, ⟨d.2.2, rfl⟩, rfl⟩)
  · refine sup_le (sup_le ?_ ?_) ?_
    · rintro _ ⟨d, rfl⟩
      exact ⟨(d, 0, 0), rfl⟩
    · rintro _ ⟨_, ⟨d, rfl⟩, rfl⟩
      exact ⟨(0, d, 0), (modeB_apply P d).symm⟩
    · rintro _ ⟨_, ⟨d, rfl⟩, rfl⟩
      exact ⟨(0, 0, d), (modeC_apply P d).symm⟩

private def modeASlices (P : FactorSpace K a b c r) :
    tangentModeA P →ₗ[K] (Fin a → rdzPairSpan P.2.1 P.2.2) where
  toFun T i := ⟨fun j k => T.val k i j, by
    obtain ⟨d, hd⟩ := T.property
    have he : (fun j k => T.val k i j) =
        ∑ t, d t i • (fun j k => P.2.1 t j * P.2.2 t k) := by
      ext j k
      rw [← hd]
      change (∑ t, (d t i * P.2.1 t j * P.2.2 t k +
        P.1 t i * 0 * P.2.2 t k + P.1 t i * P.2.1 t j * 0)) = _
      simp [Finset.sum_apply, mul_assoc]
    rw [he]
    exact Submodule.sum_mem _ fun t _ =>
      Submodule.smul_mem _ _ (Submodule.subset_span ⟨t, rfl⟩)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- A mode tangent is bounded by the opposite pair span times its mode size. -/
theorem finrank_tangentModeA_le_pairSpan (P : FactorSpace K a b c r) :
    finrank K (tangentModeA P) ≤ a * finrank K (rdzPairSpan P.2.1 P.2.2) := by
  have hi : Function.Injective (modeASlices P) := by
    intro T S h
    apply Subtype.ext
    ext k i j
    exact congrFun (congrFun (congrArg Subtype.val (congrFun h i)) j) k
  simpa [Module.finrank_pi_fintype] using LinearMap.finrank_le_finrank_of_injective hi

/-- All three efficient mode bounds for a zero configuration. -/
theorem finrank_tangentModes_le_of_zero (P : FactorSpace K a b c r)
    (hz : addMap P = 0) :
    finrank K (tangentModeA P) ≤
      a * (r - finrank K (Submodule.span K (Set.range P.1))) ∧
    finrank K (tangentModeB P) ≤
      b * (r - finrank K (Submodule.span K (Set.range P.2.1))) ∧
    finrank K (tangentModeC P) ≤
      c * (r - finrank K (Submodule.span K (Set.range P.2.2))) := by
  have hp := finrank_pairSpan_bounds P hz
  refine ⟨(finrank_tangentModeA_le_pairSpan P).trans (Nat.mul_le_mul_left a hp.1), ?_, ?_⟩
  · have h := finrank_tangentModeA_le_pairSpan (P.2.1, P.1, P.2.2)
    change finrank K ((tangentModeA (P.2.1, P.1, P.2.2)).map swapAB.toLinearMap) ≤ _
    rw [LinearEquiv.finrank_map_eq]
    exact
      h.trans (Nat.mul_le_mul_left b hp.2.1)
  · have h := finrank_tangentModeA_le_pairSpan (P.2.2, P.1, P.2.1)
    change finrank K ((tangentModeA (P.2.2, P.1, P.2.1)).map rotateCAB.toLinearMap) ≤ _
    rw [LinearEquiv.finrank_map_eq]
    exact
      h.trans (Nat.mul_le_mul_left c hp.2.2)

end Modes


end MaxrankRdzAsymptotics
