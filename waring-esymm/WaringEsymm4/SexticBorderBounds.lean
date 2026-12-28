module

public import WaringEsymm4.BorderRemovalCubicFinal

@[expose] public section
namespace WaringEsymm4
open Matrix MvPolynomial Filter Topology
private theorem transverse_chart {S K : Type*} [Fintype S] [Fintype K] [DecidableEq S] [DecidableEq K] (e : K → S → ℂ)
    (he : LinearIndependent ℂ e) (V : Submodule ℂ (S → ℂ))
    (hd : Submodule.span ℂ (Set.range e) ⊓ V = ⊥) :
    ∃ R : Matrix K S ℂ, R * (Matrix.of fun s k => e k s) = 1 ∧ ∀ x ∈ V, R *ᵥ x = 0 := by
  let E : (K → ℂ) →ₗ[ℂ] (S → ℂ) := Matrix.toLin' (fun s k => e k s)
  have hrange : LinearMap.range E = Submodule.span ℂ (Set.range e) := Matrix.range_toLin' _
  have hinj : Function.Injective E := by
    intro x y h
    apply (linearIndependent_iff_injective_fintypeLinearCombination.mp he)
    ext s
    have hs := congrFun h s
    change (Matrix.of (fun s k => e k s) *ᵥ x) s =
      (Matrix.of (fun s k => e k s) *ᵥ y) s at hs
    simpa [E, Matrix.mulVec, dotProduct,
      Fintype.linearCombination_apply, Finset.sum_apply, smul_eq_mul, mul_comm] using hs
  have hq : LinearMap.ker (V.mkQ.comp E) = ⊥ := by
    rw [LinearMap.ker_eq_bot]
    intro x y h; apply hinj
    have hv : E (x - y) ∈ V := by
      apply (Submodule.Quotient.mk_eq_zero V).mp
      simpa using sub_eq_zero.mpr h
    have hz : E (x - y) ∈ Submodule.span ℂ (Set.range e) ⊓ V :=
      ⟨hrange ▸ ⟨x - y, rfl⟩, hv⟩
    rw [hd, Submodule.mem_bot] at hz
    exact sub_eq_zero.mp (by simpa using hz)
  obtain ⟨L, hL⟩ := (V.mkQ.comp E).exists_leftInverse_of_injective hq
  refine ⟨LinearMap.toMatrix' (L.comp V.mkQ), ?_, ?_⟩
  · have hE : LinearMap.toMatrix' E = Matrix.of (fun s k => e k s) :=
      LinearMap.toMatrix'_toLin' _
    rw [← hE, ← LinearMap.toMatrix'_comp]
    change LinearMap.toMatrix' (L.comp (V.mkQ.comp E)) = 1
    rw [hL]; simp
  · intro x hx
    rw [LinearMap.toMatrix'_mulVec]
    simp [(Submodule.Quotient.mk_eq_zero V).mpr hx]
private theorem cubic_projectors {n r : ℕ} (hr : r ≤ 3) (a : ℕ → Fin r → Fin n → ℂ) :
    ∃ (φ : ℕ → ℕ) (P : ℕ → Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ)
      (P₀ : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ),
      StrictMono φ ∧ Tendsto P atTop (nhds P₀) ∧
      (∀ x ∈ squarefreeSubspace n 3, P₀ *ᵥ x = x) ∧
      (∀ᶠ t in atTop, ∀ j, P t *ᵥ cubicCoefficientVector (a (φ t) j) = 0) := by
  classical
  let c := EuclideanSpace.equiv (ExpDeg n 3) ℂ
  let E t := Submodule.span ℂ (Set.range (fun j => c.symm (cubicCoefficientVector (a t j))))
  obtain ⟨k, _, e, e₀, φ, hφ, _, hs, ht, he₀⟩ :=
    exists_small_spanning_frame_subsequence E (fun t =>
      (finrank_range_le_card _).trans (by simpa using hr))
  let f t i := c (e t i)
  let f₀ i := c (e₀ i)
  have hspan t : Submodule.span ℂ (Set.range (f t)) =
      Submodule.span ℂ (Set.range (fun j => cubicCoefficientVector (a (φ t) j))) := by
    have h := congrArg (Submodule.map c.toLinearMap) (hs t)
    simpa [E, f, Submodule.map_span, ← Set.range_comp, Function.comp_def] using h
  have hf : Tendsto f atTop (nhds f₀) :=
    tendsto_pi_nhds.mpr fun i => c.continuous.tendsto _ |>.comp (tendsto_pi_nhds.mp ht i)
  have hd := limit_span_disjoint_squarefree_three hr (fun t => a (φ t)) f f₀
    (fun t i => hspan t ▸ Submodule.subset_span (Set.mem_range_self i)) hf
  obtain ⟨R, hR, hRV⟩ := transverse_chart f₀
    (he₀.linearIndependent.map' c.toLinearMap (LinearMap.ker_eq_bot.mpr c.injective)) (squarefreeSubspace n 3) hd
  let B t : Matrix (ExpDeg n 3) (Fin k) ℂ := Matrix.of fun s i => f t i s
  let B₀ : Matrix (ExpDeg n 3) (Fin k) ℂ := Matrix.of fun s i => f₀ i s
  have hB : Tendsto B atTop (nhds B₀) := tendsto_pi_nhds.mpr fun s =>
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hf i) s
  have hdet : (R * B₀).det ≠ 0 := by rw [show R * B₀ = 1 from hR]; simp
  refine ⟨φ, fun t => frameProjector (B t) R, frameProjector B₀ R, hφ,
    tendsto_frameProjector B B₀ R hB hdet, ?_, ?_⟩
  · intro x hx
    change (1 - B₀ * (R * B₀)⁻¹ * R) *ᵥ x = x
    simp only [Matrix.sub_mulVec, Matrix.one_mulVec, ← Matrix.mulVec_mulVec,
      hRV x hx, Matrix.mulVec_zero, sub_zero]
  · filter_upwards [eventually_frame_chart B B₀ R hB hdet] with t ht j
    have hm : cubicCoefficientVector (a (φ t) j) ∈ Submodule.span ℂ (Set.range (f t)) :=
      (hspan t).symm ▸ Submodule.subset_span (Set.mem_range_self j)
    obtain ⟨v, hv⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp hm
    have hv' : B t *ᵥ v = cubicCoefficientVector (a (φ t) j) := by
      ext s
      change (∑ i, f t i s * v i) = _
      have hvs := congrFun hv s
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hvs
      rw [← hvs]
      exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
    rw [← hv', Matrix.mulVec_mulVec, frameProjector_kill _ _ ht, Matrix.zero_mulVec]
private noncomputable def cubicWeight {n : ℕ} (α : ExpDeg n 3) : ℂ := ∏ i, ((α.1 i : ℕ).factorial : ℂ)
private theorem cubicWeight_ne_zero {n : ℕ} (α : ExpDeg n 3) : cubicWeight α ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun _ _ => Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
private theorem cubic_eval {n : ℕ} (v : Fin n → ℂ) (α : ExpDeg n 3) :
    symmetricEval v α = cubicWeight α * cubicCoefficientVector v α / 6 := by
  have h := factorial_mul_coeff_linearForm_pow v 3 (expDegToFinsupp α) α.2
  change cubicWeight α * cubicCoefficientVector v α = 6 * symmetricEval v α at h
  rw [h]; ring
private noncomputable def cubicLift {n : ℕ} {U : Type*} [DecidableEq U]
    (P : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ) : Matrix (ExpDeg n 3 × U) (ExpDeg n 3 × U) ℂ :=
  Matrix.of fun (row col : ExpDeg n 3 × U) => if row.2 = col.2 then
    cubicWeight row.1 * P row.1 col.1 / cubicWeight col.1 else 0
private theorem cubicLift_mul {n : ℕ} {U J : Type*} [Fintype U] [DecidableEq U]
    (P : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ)
    (M : Matrix (ExpDeg n 3 × U) J ℂ) (α : ExpDeg n 3) (u : U) (j : J) :
    (cubicLift (U := U) P * M) (α, u) j =
      cubicWeight α * (P *ᵥ (fun β => M (β, u) j / cubicWeight β)) α := by
  classical
  simp [cubicLift, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mulVec,
    dotProduct, Finset.mul_sum, div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm]
private theorem cubicLift_fix {n : ℕ} {U J : Type*} [Fintype U] [DecidableEq U]
    (P : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ)
    (hP : ∀ x ∈ squarefreeSubspace n 3, P *ᵥ x = x)
    (M : Matrix (ExpDeg n 3 × U) J ℂ) (hM : ∀ α, ¬ isSquarefreeExp α → ∀ u j, M (α, u) j = 0) :
    cubicLift (U := U) P * M = M := by
  ext ⟨α, u⟩ j
  rw [cubicLift_mul, hP _ (show (fun β => M (β, u) j / cubicWeight β) ∈
      squarefreeSubspace n 3 from fun β hβ => by simp [hM β hβ])]
  exact mul_div_cancel₀ _ (cubicWeight_ne_zero α)
private theorem cubicLift_kill {n d a D : ℕ} {U W : Type*} [Fintype U] [Fintype W] [DecidableEq U]
    (Φ : SymmetricFlattening n d a 3 D U W)
    (P : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ) (v : Fin n → ℂ)
    (hP : P *ᵥ cubicCoefficientVector v = 0) : cubicLift (U := U) P * Φ.toLinearMap (linearForm v ^ d) = 0 := by
  obtain ⟨T, hT⟩ := Φ.pureFactor v
  ext ⟨α, u⟩ ⟨β, w⟩
  rw [cubicLift_mul]
  have heq : (fun γ => Φ.toLinearMap (linearForm v ^ d) (γ, u) (β, w) /
      cubicWeight γ) = (T u w * symmetricEval v β / 6) • cubicCoefficientVector v := by
    funext γ; rw [hT, cubic_eval]
    simp only [Pi.smul_apply, smul_eq_mul]
    field_simp [cubicWeight_ne_zero γ]
  rw [heq, Matrix.mulVec_smul, hP]; simp
private theorem tendsto_cubicLift {n : ℕ} {U : Type*} [DecidableEq U]
    (P : ℕ → Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ)
    (P₀ : Matrix (ExpDeg n 3) (ExpDeg n 3) ℂ) (h : Tendsto P atTop (nhds P₀)) :
    Tendsto (fun t => cubicLift (U := U) (P t)) atTop (nhds (cubicLift P₀)) := by
  apply tendsto_pi_nhds.mpr fun row => tendsto_pi_nhds.mpr fun col => ?_
  simp only [cubicLift, Matrix.of_apply]
  split_ifs
  · exact ((tendsto_pi_nhds.mp (tendsto_pi_nhds.mp h row.1) col.1).const_mul _).div_const _
  · exact tendsto_const_nhds
namespace SymmetricFlattening
/-- Six-summand removal for a flattening with cubic symmetric factors. -/
public theorem border_removal_cubic {n d D r : ℕ} {U W : Type*}
    [Fintype U] [Fintype W] [DecidableEq U] [DecidableEq W]
    (Φ : SymmetricFlattening n d 3 3 D U W) (F : MvPolynomial (Fin n) ℂ)
    (hrows : ∀ α, ¬ isSquarefreeExp α → ∀ u col, Φ.toLinearMap F (α, u) col = 0)
    (hcols : ∀ β, ¬ isSquarefreeExp β → ∀ row w, Φ.toLinearMap F row (β, w) = 0)
    (hborder : HasBorderWaringDecompℂ d r F) : (Φ.toLinearMap F).rank ≤ (r - 6) * D := by
  classical
  obtain ⟨A, hA⟩ := hborder
  let l : Fin (min r 3) → Fin r := fun j => ⟨j, lt_of_lt_of_le j.2 (min_le_left _ _)⟩
  let q : Fin (min (r - 3) 3) → Fin r := fun j => ⟨j.val + 3, by have := j.2; omega⟩
  obtain ⟨φ, P, P₀, hφ, hP, hPfix, hPk⟩ := cubic_projectors (min_le_right _ _) (fun t j => A t (l j))
  obtain ⟨ψ, Q, Q₀, hψ, hQ, hQfix, hQk⟩ := cubic_projectors (min_le_right _ _) (fun t j => A (φ t) (q j))
  let M t j := Φ.toLinearMap (linearForm (A (φ (ψ t)) j) ^ d)
  let LP t := cubicLift (U := U) (P (ψ t))
  let RQ t := (cubicLift (U := W) (Q t))ᵀ
  let LP₀ := cubicLift (U := U) P₀
  let RQ₀ := (cubicLift (U := W) Q₀)ᵀ
  have hLP := tendsto_cubicLift (U := U) _ _ (hP.comp hψ.tendsto_atTop)
  have hRQ : Tendsto RQ atTop (nhds RQ₀) :=
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j =>
      tendsto_pi_nhds.mp (tendsto_pi_nhds.mp (tendsto_cubicLift (U := W) _ _ hQ) j) i
  have hpfix : LP₀ * Φ.toLinearMap F = Φ.toLinearMap F := cubicLift_fix _ hPfix _ hrows
  have hqfix : Φ.toLinearMap F * RQ₀ = Φ.toLinearMap F := by
    have h := cubicLift_fix Q₀ hQfix (Φ.toLinearMap F)ᵀ (fun β hβ w row => hcols β hβ row w)
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose] using congrArg Matrix.transpose h
  let rem : Fin (min r 6) ↪ Fin r := ⟨fun j => ⟨j, lt_of_lt_of_le j.2 (min_le_left _ _)⟩,
    fun i j h => Fin.ext (congrArg (fun x : Fin r => x.val) h)⟩
  have hk : ∀ᶠ t in atTop, ∀ j ∈ Finset.univ.map rem, LP t * M t j * RQ t = 0 := by
    filter_upwards [hψ.tendsto_atTop.eventually hPk, hQk] with t hpt hqt j hj
    obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hj
    by_cases hi : i.val < 3
    · have he : rem i = l ⟨i.val, by have := i.2; omega⟩ := Fin.ext rfl
      rw [he]
      change cubicLift (P (ψ t)) * Φ.toLinearMap (linearForm _ ^ d) * RQ t = 0
      rw [cubicLift_kill Φ _ _ (hpt _), Matrix.zero_mul]
    · have he : rem i = q ⟨i.val - 3, by have := i.2; omega⟩ := Fin.ext (by change i.val = i.val - 3 + 3; omega)
      rw [he, Matrix.mul_assoc]
      have hz := cubicLift_kill Φ.transpose (Q t) _ (hqt ⟨i.val - 3, by have := i.2; omega⟩)
      have hz' := congrArg Matrix.transpose hz
      simp only [transpose_apply, Matrix.transpose_mul, Matrix.transpose_transpose,
        Matrix.transpose_zero] at hz'
      change LP t * (Φ.toLinearMap (linearForm _ ^ d) * (cubicLift (Q t))ᵀ) = 0
      rw [hz', Matrix.mul_zero]
  have hM : Tendsto (fun t => ∑ j, M t j) atTop (nhds (Φ.toLinearMap F)) := by
    have hh := Φ.tendsto_of_coeff (fun t => ∑ j, linearForm (A t j) ^ d) F hA
    simpa only [map_sum, M, Function.comp_def] using hh.comp (hφ.comp hψ).tendsto_atTop
  have hb := matrix_border_removal_of_projectors M (Φ.toLinearMap F) LP LP₀ RQ RQ₀
    (Finset.univ.map rem) D hM hLP hRQ (by rw [hpfix, hqfix])
    (fun t j => Φ.pureRank _) hk
  have hc : r - min r 6 = r - 6 := by omega
  simpa only [Finset.card_map, Finset.card_univ, Fintype.card_fin, hc] using hb
end SymmetricFlattening
public theorem esymm_six_borderRank_ge (n : ℕ) (hn : 6 ≤ n) :
    ∀ r < Nat.choose n 3 + 6, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin n) ℂ 6) := by
  intro r hr hb
  have h := (middleSymmetricFlattening n 3).border_removal_cubic _
    (fun α hα u col => catalecticantMatrix_esymm_nonsquarefree_row α col.1 hα)
    (fun β hβ row w => catalecticantMatrix_esymm_nonsquarefree_col row.1 β hβ) hb
  rw [middleSymmetricFlattening_esymm_rank (by decide) hn, Nat.mul_one] at h
  have hp : 0 < Nat.choose n 3 := Nat.choose_pos (by omega)
  omega
public theorem esymm_six_seven_borderRank_ge_41 :
    ∀ r < 41, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 7) ℂ 6) := by
  simpa [Nat.choose] using esymm_six_borderRank_ge 7 (by decide)
public theorem esymm_six_eight_borderRank_ge_62 :
    ∀ r < 62, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6) := by
  simpa [Nat.choose] using esymm_six_borderRank_ge 8 (by decide)
public theorem esymm_six_nine_borderRank_ge_90 :
    ∀ r < 90, ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 9) ℂ 6) := by
  simpa [Nat.choose] using esymm_six_borderRank_ge 9 (by decide)


end WaringEsymm4
