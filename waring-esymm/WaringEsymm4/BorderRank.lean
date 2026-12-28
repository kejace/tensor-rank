module

public import WaringEsymm4.LowerBound
public import Mathlib.Topology.Instances.Complex
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Tactic.Ring

/-!
# Exact complex border Waring rank of `σ_{4, n}`

We prove that for every `n ≥ 4`, the complex border Waring rank of the quartic elementary
symmetric polynomial `σ_{4, n}` equals `Nat.choose n 2 + 2`.

## Proof outline
1. **Upper bound**: every unweighted complex Waring decomposition of length `r` gives a
   constant-sequence border Waring decomposition (`HasUnweightedWaringDecomp.toBorderℂ`).
2. **Lower bound** (`not_hasBorderWaringDecompℂ_esymm_four`): suppose `σ_{4, n}` is the
   coefficientwise limit of length-`r` complex Waring sums `F_m = ∑_{j : Fin r} L_{a_m(j)}^4`
   with `r < Nat.choose n 2 + 2`. Set `B'_m := (1 / 24) • C_{F_m} = E_mᵀ * E_m`, which
   converges entrywise to `B' := (1 / 24) • C_{σ_{4, n}}`.
   - The `c × c` squarefree submatrix (`c = Nat.choose n 2 ≥ 6`) of `B'_m` converges to
     `(1 / 24) • D_{n, 2}`, whose determinant is nonzero by `kneserDisjointMatrix_mulVec_eq_zero`.
     Hence for all sufficiently large `m`, at least `c ≥ 2` linear forms `a_m(j)` are nonzero,
     supplying distinct nonzero vectors `a_m(j₁(m))`, `a_m(j₂(m))` in `ℂ^n`.
   - Normalizing both onto the compact unit sphere in `Fin n → ℂ` and passing to a convergent
     subsequence yields unit limits `x*, y* ∈ ℂ^n` with nonzero coordinates `x* i₁ ≠ 0`,
     `y* i₂ ≠ 0`.
   - Bordering the `(c + 1) × (c + 1)` submatrix of `B'_m` (squarefree indices plus pure squares
     `2 e_{i₁}`, `2 e_{i₂}`) by the normalized evaluation column/row for `j₁, j₂` yields a
     `(c + 2) × (c + 2)` matrix `H_m` that factors through `Fin r` (because `j₁ ≠ j₂`), forcing
     `det H_m = 0` for `r < c + 2`.
   - In the limit, the off-block entries involving pure squares vanish, leaving a block-triangular
     matrix with `det H* = det ((1 / 24) • D_{n, 2}) * (y* i₂)^2 * (x* i₁)^2 ≠ 0`, contradicting
     continuity of `Matrix.det`.
-/

@[expose] public section

namespace WaringEsymm4

open Finset Filter Matrix MvPolynomial Topology

/-- `HasBorderWaringDecompℂ d r F` asserts that `F ∈ ℂ[x₀, …, x_{n-1}]` is the coefficientwise
limit of a sequence of length-`r` unweighted complex Waring sums of degree `d`. Since the space
of homogeneous degree-`d` polynomials is finite-dimensional, this coincides with membership in
the Euclidean closure of the length-`r` Waring locus (and over `ℂ`, weighted and unweighted
sums coincide). -/
def HasBorderWaringDecompℂ {n : ℕ} (d r : ℕ) (F : MvPolynomial (Fin n) ℂ) : Prop :=
  ∃ (a : ℕ → Fin r → Fin n → ℂ), ∀ γ : Fin n →₀ ℕ,
    Tendsto
      (fun m => (∑ j : Fin r, (∑ i : Fin n, C (a m j i) * X i) ^ d).coeff γ)
      atTop (nhds (F.coeff γ))

/-- `ExactBorderWaringRankℂ d r F` asserts that `F` has a complex border Waring decomposition
of length `r` and no complex border Waring decomposition of strictly smaller length. -/
def ExactBorderWaringRankℂ {n : ℕ} (d r : ℕ) (F : MvPolynomial (Fin n) ℂ) : Prop :=
  HasBorderWaringDecompℂ d r F ∧ ∀ r' < r, ¬ HasBorderWaringDecompℂ d r' F

/-- Every unweighted complex Waring decomposition gives a constant-sequence border decomposition. -/
lemma HasUnweightedWaringDecomp.toBorderℂ {n d r : ℕ} {F : MvPolynomial (Fin n) ℂ}
    (h : HasUnweightedWaringDecomp d r F) :
    HasBorderWaringDecompℂ d r F := by
  rcases h with ⟨a, hF⟩
  refine ⟨fun _ => a, fun γ => ?_⟩
  rw [hF]
  exact tendsto_const_nhds

/-! ### Linear-algebra and continuity helpers -/

/-- The Kneser disjointness matrix `D_{n, k}` has nonzero determinant over any char-0 field. -/
lemma det_kneserDisjointMatrix_ne_zero {K : Type*} [Field K] [CharZero K]
    {n k : ℕ} (hn : 2 * k ≤ n) :
    (kneserDisjointMatrix K n k).det ≠ 0 := by
  intro hdet
  obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hdet
  exact hv0 (kneserDisjointMatrix_mulVec_eq_zero hn v hv)

/-- Any square matrix factoring through a strictly smaller index type has determinant zero. -/
private lemma det_eq_zero_of_mul_factor_lt {K I S : Type*} [Field K]
    [Fintype I] [DecidableEq I] [Fintype S]
    (L : Matrix I S K) (R : Matrix S I K) (hlt : Fintype.card S < Fintype.card I) :
    (L * R).det = 0 := by
  by_contra hdet
  have hunit : IsUnit (L * R).det := isUnit_iff_ne_zero.2 hdet
  have hfull : (L * R).rank = Fintype.card I := by
    have h1 := Matrix.rank_mul_eq_right_of_isUnit_det (L * R) (1 : Matrix I I K) hunit
    rw [Matrix.mul_one, Matrix.rank_one] at h1
    exact h1
  have hle1 : (L * R).rank ≤ L.rank := Matrix.rank_mul_le_left L R
  have hle2 : L.rank ≤ Fintype.card S := by
    have hdom := LinearMap.finrank_range_add_finrank_ker L.mulVecLin
    rw [Module.finrank_pi] at hdom
    change Module.finrank K L.mulVecLin.range ≤ Fintype.card S
    omega
  omega

/-- Entrywise convergence of matrices implies convergence of their determinants. -/
private lemma tendsto_det_of_entrywise {I : Type*} [Fintype I] [DecidableEq I]
    (A : ℕ → Matrix I I ℂ) (B : Matrix I I ℂ)
    (h : ∀ i j, Tendsto (fun m => A m i j) atTop (nhds (B i j))) :
    Tendsto (fun m => (A m).det) atTop (nhds B.det) := by
  have hmat : Tendsto A atTop (nhds B) :=
    tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => h i j
  exact (continuous_id.matrix_det.tendsto B).comp hmat

/-- Monomial evaluation `x ↦ ∏ i, x i ^ (α i)` is continuous on `Fin n → ℂ`. -/
private lemma tendsto_monomialEval {n k : ℕ} (x : ℕ → Fin n → ℂ) (x₀ : Fin n → ℂ)
    (hx : Tendsto x atTop (nhds x₀)) (α : ExpDeg n k) :
    Tendsto (fun m => ∏ i : Fin n, x m i ^ (α.1 i : ℕ)) atTop
      (nhds (∏ i : Fin n, x₀ i ^ (α.1 i : ℕ))) := by
  have hprod : ∀ s : Finset (Fin n),
      Tendsto (fun m => ∏ i ∈ s, x m i ^ (α.1 i : ℕ)) atTop
        (nhds (∏ i ∈ s, x₀ i ^ (α.1 i : ℕ))) := by
    intro s
    induction s using Finset.induction with
    | empty => simp
    | insert a s ha ih =>
      simp_rw [Finset.prod_insert ha]
      exact ((tendsto_pi_nhds.1 hx a).pow (α.1 a : ℕ)).mul ih
  exact hprod Finset.univ

/-- A scaled vector `λ • a` scales degree-2 monomial evaluations by `λ^2`. -/
private lemma monomialEval_smul_two {n : ℕ} (c : ℂ) (v : Fin n → ℂ) (α : ExpDeg n 2) :
    (∏ i : Fin n, (c * v i) ^ (α.1 i : ℕ)) = c ^ 2 * ∏ i : Fin n, v i ^ (α.1 i : ℕ) := by
  simp_rw [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, α.2]

/-- Pure-square evaluation `purePowExp i` at `v` equals `v i ^ 2`. -/
private lemma monomialEval_purePowExp_two {n : ℕ} (v : Fin n → ℂ) (i : Fin n) :
    (∏ j : Fin n, v j ^ ((purePowExp (n := n) (k := 2) i).1 j : ℕ)) = v i ^ 2 := by
  rw [Finset.prod_eq_single i]
  · simp [purePowExp]
  · intro j _ hj; simp [purePowExp, hj]
  · intro habs; exact (habs (Finset.mem_univ i)).elim

/-! ### Main complex quartic border rank lower bound -/

/-- For every `n ≥ 4`, `σ_{4, n}` admits no complex border Waring decomposition of length
strictly less than `Nat.choose n 2 + 2`. -/
theorem not_hasBorderWaringDecompℂ_esymm_four {n r : ℕ} (hn : 4 ≤ n)
    (hr : r < Nat.choose n 2 + 2) :
    ¬ HasBorderWaringDecompℂ 4 r (esymm (Fin n) ℂ 4) := by
  classical
  rintro ⟨a, hconv⟩
  let sfEquiv := squarefreeExpEquivKSub (n := n) (k := 2) (by decide)
  let sf : KSub n 2 → ExpDeg n 2 := fun s => (sfEquiv.symm s).1
  let Fseq : ℕ → MvPolynomial (Fin n) ℂ :=
    fun m => ∑ j : Fin r, (linearForm (a m j)) ^ 4
  let B' : ℕ → Matrix (ExpDeg n 2) (ExpDeg n 2) ℂ :=
    fun m => ((1 : ℂ) / 24) • catalecticantMatrix ℂ 2 (Fseq m)
  let Blim : Matrix (ExpDeg n 2) (ExpDeg n 2) ℂ :=
    ((1 : ℂ) / 24) • catalecticantMatrix ℂ 2 (esymm (Fin n) ℂ 4)
  -- Entrywise convergence B' m → Blim.
  have hB'_conv : ∀ α β : ExpDeg n 2,
      Tendsto (fun m => B' m α β) atTop (nhds (Blim α β)) := by
    intro α β
    have hcoeff := hconv (expDegToFinsupp α + expDegToFinsupp β)
    have hmul := (hcoeff.const_mul
      (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ))).const_mul ((1 : ℂ) / 24)
    simpa [B', Blim, catalecticantMatrix, Fseq, linearForm, smul_eq_mul, mul_assoc] using hmul
  -- Factorization B' m = E_mᵀ * E_m.
  have hB'_fac : ∀ m : ℕ, B' m = (evalMatrix (k := 2) (a m))ᵀ * evalMatrix (k := 2) (a m) := by
    intro m
    have hcat := catalecticantMatrix_waringSum (K := ℂ) (k := 2) (fun _ : Fin r => (1 : ℂ)) (a m)
    have hFseq : (∑ j : Fin r, C (1 : ℂ) * (linearForm (a m j)) ^ (2 * 2)) = Fseq m := by
      simp [Fseq]
    rw [hFseq] at hcat
    simp only [B', hcat, Matrix.diagonal_one, Matrix.mul_one, smul_smul]
    have h24 : ((1 : ℂ) / 24) * (((2 * 2).factorial : ℕ) : ℂ) = 1 := by
      have : (2 * 2).factorial = 24 := by decide
      rw [this]; norm_num
    rw [h24, one_smul]
  -- Step 1: The c × c squarefree submatrix converges to (1/24) • D_{n,2}, which has nonzero det.
  let M : ℕ → Matrix (KSub n 2) (KSub n 2) ℂ := fun m s t => B' m (sf s) (sf t)
  let Mlim : Matrix (KSub n 2) (KSub n 2) ℂ := ((1 : ℂ) / 24) • kneserDisjointMatrix ℂ n 2
  have hM_lim_eq : ∀ s t : KSub n 2, Blim (sf s) (sf t) = Mlim s t := by
    intro s t
    simp only [Blim, Mlim, Matrix.smul_apply, smul_eq_mul, kneserDisjointMatrix]
    congr 1
    have hcat : catalecticantMatrix ℂ 2 (esymm (Fin n) ℂ 4) (sf s) (sf t) =
        if ∀ i : Fin n, ((sf s).1 i : ℕ) + ((sf t).1 i : ℕ) ≤ 1 then 1 else 0 :=
      catalecticantMatrix_esymm ℂ (k := 2) (sf s) (sf t)
    rw [hcat]
    have hiff : (∀ i : Fin n, ((sf s).1 i : ℕ) + ((sf t).1 i : ℕ) ≤ 1) ↔ Disjoint s.1 t.1 := by
      rw [Finset.disjoint_left]
      constructor
      · intro h i his hit
        have h1 : ((sf s).1 i : ℕ) = 1 := by simp [sf, sfEquiv, squarefreeExpEquivKSub, his]
        have h2 : ((sf t).1 i : ℕ) = 1 := by simp [sf, sfEquiv, squarefreeExpEquivKSub, hit]
        have hi := h i
        omega
      · intro h i
        by_cases his : i ∈ s.1
        · have hit : i ∉ t.1 := h his
          simp [sf, sfEquiv, squarefreeExpEquivKSub, his, hit]
        · by_cases hit : i ∈ t.1 <;> simp [sf, sfEquiv, squarefreeExpEquivKSub, his, hit]
    simp [hiff]
  have hM_conv : Tendsto (fun m => (M m).det) atTop (nhds Mlim.det) :=
    tendsto_det_of_entrywise M Mlim fun s t => by
      rw [← hM_lim_eq s t]; exact hB'_conv (sf s) (sf t)
  have hMlim_det_ne : Mlim.det ≠ 0 := by
    simp only [Mlim, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ (by norm_num)) (det_kneserDisjointMatrix_ne_zero (by omega))
  -- Eventually det (M m) ≠ 0.
  have hev_det : ∀ᶠ m in atTop, (M m).det ≠ 0 :=
    hM_conv.eventually (isOpen_ne.mem_nhds hMlim_det_ne)
  rw [Filter.eventually_atTop] at hev_det
  obtain ⟨N, hN⟩ := hev_det
  -- For every m ≥ N, at least 2 distinct indices j₁ ≠ j₂ in Fin r have a m j ≠ 0.
  have htwo_nz : ∀ m ≥ N, ∃ j₁ j₂ : Fin r, j₁ ≠ j₂ ∧ a m j₁ ≠ 0 ∧ a m j₂ ≠ 0 := by
    intro m hm
    let Active := { j : Fin r // a m j ≠ 0 }
    -- M m factors through Active because zero rows of a m give zero rows of E_m.
    let L₀ : Matrix (KSub n 2) Active ℂ := fun s j => evalMatrix (k := 2) (a m) j.1 (sf s)
    let R₀ : Matrix Active (KSub n 2) ℂ := fun j t => evalMatrix (k := 2) (a m) j.1 (sf t)
    have hM_fac : M m = L₀ * R₀ := by
      ext s t
      rw [Matrix.mul_apply]
      simp only [M, hB'_fac m, Matrix.mul_apply, Matrix.transpose_apply, L₀, R₀]
      symm
      rw [show (∑ j : Active, evalMatrix (k := 2) (a m) j.1 (sf s) *
            evalMatrix (k := 2) (a m) j.1 (sf t)) =
          ∑ j ∈ Finset.univ.filter (fun j : Fin r => a m j ≠ 0),
            evalMatrix (k := 2) (a m) j (sf s) * evalMatrix (k := 2) (a m) j (sf t) from
        (Finset.sum_subtype (Finset.univ.filter (fun j : Fin r => a m j ≠ 0))
          (fun _ => by simp)
          (fun j => evalMatrix (k := 2) (a m) j (sf s) *
            evalMatrix (k := 2) (a m) j (sf t))).symm]
      refine Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_
      have hj0 : a m j = 0 := by simpa using hj
      have heval0 : evalMatrix (k := 2) (a m) j (sf s) = 0 := by
        unfold evalMatrix
        have hpos : ∃ i : Fin n, 0 < ((sf s).1 i : ℕ) := by
          by_contra hall
          push Not at hall
          have hsum0 : (∑ i : Fin n, ((sf s).1 i : ℕ)) = 0 :=
            Finset.sum_eq_zero fun i _ => Nat.eq_zero_of_le_zero (hall i)
          have hsum2 := (sf s).2
          omega
        rcases hpos with ⟨i, hi⟩
        exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hj0, zero_pow hi.ne'])
      rw [heval0, zero_mul]
    have hcard_ge : Fintype.card (KSub n 2) ≤ Fintype.card Active := by
      by_contra hlt
      push Not at hlt
      exact hN m hm (hM_fac ▸ det_eq_zero_of_mul_factor_lt L₀ R₀ hlt)
    have hc_ge2 : 2 ≤ Fintype.card (KSub n 2) := by
      rw [card_kSub]
      have h4 : Nat.choose 4 2 ≤ Nat.choose n 2 := Nat.choose_le_choose 2 hn
      have h4val : Nat.choose 4 2 = 6 := by decide
      omega
    have hcard2 : 1 < Fintype.card Active := by omega
    obtain ⟨x₁, x₂, hne⟩ := Fintype.one_lt_card_iff.1 hcard2
    exact ⟨x₁.1, x₂.1, fun h => hne (Subtype.ext h), x₁.2, x₂.2⟩
  -- Choose distinct nonzero vectors for all shifted indices m + N and normalize onto the unit sphere.
  choose j₁ j₂ hj_ne hj₁_nz hj₂_nz using fun m : ℕ => htwo_nz (m + N) (Nat.le_add_left N m)
  let c₁ : ℕ → ℂ := fun m => ((‖a (m + N) (j₁ m)‖ : ℝ) : ℂ)⁻¹
  let c₂ : ℕ → ℂ := fun m => ((‖a (m + N) (j₂ m)‖ : ℝ) : ℂ)⁻¹
  let xSeq : ℕ → Fin n → ℂ := fun m => fun i => c₁ m * a (m + N) (j₁ m) i
  let ySeq : ℕ → Fin n → ℂ := fun m => fun i => c₂ m * a (m + N) (j₂ m) i
  have hx_norm : ∀ m : ℕ, ‖xSeq m‖ = 1 := by
    intro m
    have hpos : ‖a (m + N) (j₁ m)‖ ≠ 0 := norm_ne_zero_iff.2 (hj₁_nz m)
    have hsmul : xSeq m = c₁ m • a (m + N) (j₁ m) := rfl
    rw [hsmul, norm_smul, norm_inv, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]
    exact inv_mul_cancel₀ hpos
  have hy_norm : ∀ m : ℕ, ‖ySeq m‖ = 1 := by
    intro m
    have hpos : ‖a (m + N) (j₂ m)‖ ≠ 0 := norm_ne_zero_iff.2 (hj₂_nz m)
    have hsmul : ySeq m = c₂ m • a (m + N) (j₂ m) := rfl
    rw [hsmul, norm_smul, norm_inv, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]
    exact inv_mul_cancel₀ hpos
  -- Step 2: Compactness of sphere × sphere in (Fin n → ℂ) × (Fin n → ℂ) yields a convergent subseq.
  let Sprod : Set ((Fin n → ℂ) × (Fin n → ℂ)) :=
    Metric.sphere (0 : Fin n → ℂ) 1 ×ˢ Metric.sphere (0 : Fin n → ℂ) 1
  have hcomp : IsCompact Sprod := (isCompact_sphere 0 1).prod (isCompact_sphere 0 1)
  have hmem : ∀ m : ℕ, (xSeq m, ySeq m) ∈ Sprod := fun m =>
    ⟨by simp [hx_norm m], by simp [hy_norm m]⟩
  obtain ⟨⟨xLim, yLim⟩, hlim_mem, φ, hφ_mono, hφ_tendsto⟩ := hcomp.tendsto_subseq hmem
  have hxLim_norm : ‖xLim‖ = 1 := by simpa [Sprod, Metric.mem_sphere] using hlim_mem.1
  have hyLim_norm : ‖yLim‖ = 1 := by simpa [Sprod, Metric.mem_sphere] using hlim_mem.2
  have hxLim_nz : xLim ≠ 0 := by intro h; simp [h] at hxLim_norm
  have hyLim_nz : yLim ≠ 0 := by intro h; simp [h] at hyLim_norm
  have hx_coord : ∃ i₁ : Fin n, xLim i₁ ≠ 0 := by
    by_contra hall; push Not at hall; exact hxLim_nz (funext hall)
  have hy_coord : ∃ i₂ : Fin n, yLim i₂ ≠ 0 := by
    by_contra hall; push Not at hall; exact hyLim_nz (funext hall)
  obtain ⟨i₁, hi₁⟩ := hx_coord
  obtain ⟨i₂, hi₂⟩ := hy_coord
  have hx_tendsto : Tendsto (fun m => xSeq (φ m)) atTop (nhds xLim) :=
    (continuous_fst.tendsto _).comp hφ_tendsto
  have hy_tendsto : Tendsto (fun m => ySeq (φ m)) atTop (nhds yLim) :=
    (continuous_snd.tendsto _).comp hφ_tendsto
  -- Step 3: Build the (c + 2) × (c + 2) bordered matrix H_m along the subsequence.
  let p₁ : ExpDeg n 2 := purePowExp i₁
  let p₂ : ExpDeg n 2 := purePowExp i₂
  let uEval : (Fin n → ℂ) → ExpDeg n 2 → ℂ := fun v α => ∏ i : Fin n, v i ^ (α.1 i : ℕ)
  -- Index type: ((KSub n 2 ⊕ Unit) ⊕ Unit) has cardinality c + 2.
  -- Rows: [sf, border (y), p₁]; Cols: [sf, p₂, border (x)].
  let H : ℕ → Matrix ((KSub n 2 ⊕ Unit) ⊕ Unit) ((KSub n 2 ⊕ Unit) ⊕ Unit) ℂ := fun m =>
    let k := φ m + N
    let u := uEval (xSeq (φ m))
    let w := uEval (ySeq (φ m))
    Matrix.fromBlocks
      (Matrix.fromBlocks
        (fun s t => B' k (sf s) (sf t))
        (fun s _ => B' k (sf s) p₂)
        (fun _ t => w (sf t))
        (fun _ _ => w p₂))
      (Matrix.of fun r _ => match r with | Sum.inl s => u (sf s) | Sum.inr () => 0)
      (Matrix.of fun _ c => match c with | Sum.inl t => B' k p₁ (sf t) | Sum.inr () => B' k p₁ p₂)
      (Matrix.of fun _ _ => u p₁)
  let Hlim : Matrix ((KSub n 2 ⊕ Unit) ⊕ Unit) ((KSub n 2 ⊕ Unit) ⊕ Unit) ℂ :=
    Matrix.fromBlocks
      (Matrix.fromBlocks
        Mlim
        (0 : Matrix (KSub n 2) Unit ℂ)
        (fun _ t => uEval yLim (sf t))
        (Matrix.of fun _ _ => yLim i₂ ^ 2))
      (Matrix.of fun r _ => match r with | Sum.inl s => uEval xLim (sf s) | Sum.inr () => 0)
      (0 : Matrix Unit (KSub n 2 ⊕ Unit) ℂ)
      (Matrix.of fun _ _ => xLim i₁ ^ 2)
  -- Helper: Blim vanishes whenever either index is a pure square.
  have hBlim_p₁ : ∀ β : ExpDeg n 2, Blim p₁ β = 0 := by
    intro β
    simp only [Blim, Matrix.smul_apply, smul_eq_mul]
    rw [show catalecticantMatrix ℂ 2 (esymm (Fin n) ℂ 4) p₁ β =
        if ∀ i : Fin n, (p₁.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 from
      catalecticantMatrix_esymm ℂ (k := 2) p₁ β]
    have hnot : ¬ ∀ i : Fin n, (p₁.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
      intro hall
      have h := hall i₁
      have hp₁_val : (p₁.1 i₁ : ℕ) = 2 := by simp [p₁, purePowExp]
      omega
    simp [hnot]
  have hBlim_p₂ : ∀ α : ExpDeg n 2, Blim α p₂ = 0 := by
    intro α
    simp only [Blim, Matrix.smul_apply, smul_eq_mul]
    rw [show catalecticantMatrix ℂ 2 (esymm (Fin n) ℂ 4) α p₂ =
        if ∀ i : Fin n, (α.1 i : ℕ) + (p₂.1 i : ℕ) ≤ 1 then 1 else 0 from
      catalecticantMatrix_esymm ℂ (k := 2) α p₂]
    have hnot : ¬ ∀ i : Fin n, (α.1 i : ℕ) + (p₂.1 i : ℕ) ≤ 1 := by
      intro hall
      have h := hall i₂
      have hp₂_val : (p₂.1 i₂ : ℕ) = 2 := by simp [p₂, purePowExp]
      omega
    simp [hnot]
  -- Entrywise convergence H m → Hlim.
  have hshift : Tendsto (fun m => φ m + N) atTop atTop :=
    (tendsto_add_atTop_nat N).comp hφ_mono.tendsto_atTop
  have hH_conv : ∀ ridx cidx, Tendsto (fun m => H m ridx cidx) atTop (nhds (Hlim ridx cidx)) := by
    rintro ((s | ⟨⟩) | ⟨⟩) ((t | ⟨⟩) | ⟨⟩)
    · -- (sf s, sf t)
      have h := (hB'_conv (sf s) (sf t)).comp hshift
      rw [hM_lim_eq s t] at h
      exact h
    · -- (sf s, p₂)
      have h := (hB'_conv (sf s) p₂).comp hshift
      rw [hBlim_p₂ (sf s)] at h
      exact h
    · -- (sf s, border)
      exact tendsto_monomialEval (fun m => xSeq (φ m)) xLim hx_tendsto (sf s)
    · -- (border, sf t)
      exact tendsto_monomialEval (fun m => ySeq (φ m)) yLim hy_tendsto (sf t)
    · -- (border, p₂)
      have h := tendsto_monomialEval (fun m => ySeq (φ m)) yLim hy_tendsto p₂
      rw [monomialEval_purePowExp_two yLim i₂] at h
      exact h
    · -- (border, border)
      exact tendsto_const_nhds
    · -- (p₁, sf t)
      have h := (hB'_conv p₁ (sf t)).comp hshift
      rw [hBlim_p₁ (sf t)] at h
      exact h
    · -- (p₁, p₂)
      have h := (hB'_conv p₁ p₂).comp hshift
      rw [hBlim_p₁ p₂] at h
      exact h
    · -- (p₁, border)
      have h := tendsto_monomialEval (fun m => xSeq (φ m)) xLim hx_tendsto p₁
      rw [monomialEval_purePowExp_two xLim i₁] at h
      exact h
  -- Compute det Hlim ≠ 0 via two block-triangular determinant formulas.
  have hHlim_det_ne : Hlim.det ≠ 0 := by
    have h1 : Hlim.det =
        (Matrix.fromBlocks Mlim (0 : Matrix (KSub n 2) Unit ℂ)
          (fun _ t => uEval yLim (sf t)) (Matrix.of fun _ _ => yLim i₂ ^ 2)).det *
        (Matrix.of fun (_ _ : Unit) => xLim i₁ ^ 2).det :=
      Matrix.det_fromBlocks_zero₂₁ _ _ _
    have h2 :
        (Matrix.fromBlocks Mlim (0 : Matrix (KSub n 2) Unit ℂ)
          (fun _ t => uEval yLim (sf t)) (Matrix.of fun _ _ => yLim i₂ ^ 2)).det =
        Mlim.det * (Matrix.of fun (_ _ : Unit) => yLim i₂ ^ 2).det :=
      Matrix.det_fromBlocks_zero₁₂ _ _ _
    have hdet1 : (Matrix.of fun (_ _ : Unit) => xLim i₁ ^ 2).det = xLim i₁ ^ 2 := by
      rw [Matrix.det_unique]; rfl
    have hdet2 : (Matrix.of fun (_ _ : Unit) => yLim i₂ ^ 2).det = yLim i₂ ^ 2 := by
      rw [Matrix.det_unique]; rfl
    rw [h1, h2, hdet1, hdet2]
    exact mul_ne_zero (mul_ne_zero hMlim_det_ne (pow_ne_zero 2 hi₂)) (pow_ne_zero 2 hi₁)
  -- For every m, H m factors through Fin r (size r < c + 2), so det (H m) = 0.
  have hH_det_zero : ∀ m : ℕ, (H m).det = 0 := by
    intro m
    let k := φ m + N
    let L : Matrix ((KSub n 2 ⊕ Unit) ⊕ Unit) (Fin r) ℂ := fun row j =>
      match row with
      | Sum.inl (Sum.inl s) => evalMatrix (k := 2) (a k) j (sf s)
      | Sum.inl (Sum.inr ()) => if j = j₂ (φ m) then c₂ (φ m) ^ 2 else 0
      | Sum.inr () => evalMatrix (k := 2) (a k) j p₁
    let R : Matrix (Fin r) ((KSub n 2 ⊕ Unit) ⊕ Unit) ℂ := fun j col =>
      match col with
      | Sum.inl (Sum.inl t) => evalMatrix (k := 2) (a k) j (sf t)
      | Sum.inl (Sum.inr ()) => evalMatrix (k := 2) (a k) j p₂
      | Sum.inr () => if j = j₁ (φ m) then c₁ (φ m) ^ 2 else 0
    have hfac : H m = L * R := by
      ext row col
      rw [Matrix.mul_apply]
      rcases row with (s | ⟨⟩) | ⟨⟩ <;> rcases col with (t | ⟨⟩) | ⟨⟩
      · -- (sf s, sf t)
        change B' k (sf s) (sf t) = _
        rw [hB'_fac k, Matrix.mul_apply]
        rfl
      · -- (sf s, p₂)
        change B' k (sf s) p₂ = _
        rw [hB'_fac k, Matrix.mul_apply]
        rfl
      · -- (sf s, border)
        change uEval (xSeq (φ m)) (sf s) =
          ∑ j : Fin r, evalMatrix (k := 2) (a k) j (sf s) *
            (if j = j₁ (φ m) then c₁ (φ m) ^ 2 else 0)
        simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
          uEval, xSeq, k]
        rw [monomialEval_smul_two, mul_comm]
        rfl
      · -- (border, sf t)
        change uEval (ySeq (φ m)) (sf t) =
          ∑ j : Fin r, (if j = j₂ (φ m) then c₂ (φ m) ^ 2 else 0) *
            evalMatrix (k := 2) (a k) j (sf t)
        simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
          uEval, ySeq, k]
        rw [monomialEval_smul_two]
        rfl
      · -- (border, p₂)
        change uEval (ySeq (φ m)) p₂ =
          ∑ j : Fin r, (if j = j₂ (φ m) then c₂ (φ m) ^ 2 else 0) *
            evalMatrix (k := 2) (a k) j p₂
        simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
          uEval, ySeq, k]
        rw [monomialEval_smul_two]
        rfl
      · -- (border, border): 0 because j₁ (φ m) ≠ j₂ (φ m)!
        change (0 : ℂ) = ∑ j : Fin r,
          (if j = j₂ (φ m) then c₂ (φ m) ^ 2 else 0) *
            (if j = j₁ (φ m) then c₁ (φ m) ^ 2 else 0)
        symm
        refine Finset.sum_eq_zero fun j _ => ?_
        by_cases h2 : j = j₂ (φ m)
        · subst h2
          have h1 : j₂ (φ m) ≠ j₁ (φ m) := (hj_ne (φ m)).symm
          simp [h1]
        · simp [h2]
      · -- (p₁, sf t)
        change B' k p₁ (sf t) = _
        rw [hB'_fac k, Matrix.mul_apply]
        rfl
      · -- (p₁, p₂)
        change B' k p₁ p₂ = _
        rw [hB'_fac k, Matrix.mul_apply]
        rfl
      · -- (p₁, border)
        change uEval (xSeq (φ m)) p₁ =
          ∑ j : Fin r, evalMatrix (k := 2) (a k) j p₁ *
            (if j = j₁ (φ m) then c₁ (φ m) ^ 2 else 0)
        simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
          uEval, xSeq, k]
        rw [monomialEval_smul_two, mul_comm]
        rfl
    have hcard_lt : Fintype.card (Fin r) < Fintype.card ((KSub n 2 ⊕ Unit) ⊕ Unit) := by
      simp only [Fintype.card_fin, Fintype.card_sum, Fintype.card_unique, card_kSub]
      omega
    rw [hfac]
    exact det_eq_zero_of_mul_factor_lt L R hcard_lt
  -- Continuity of det forces Hlim.det = 0, contradiction!
  have hdet_tendsto : Tendsto (fun m => (H m).det) atTop (nhds Hlim.det) :=
    tendsto_det_of_entrywise H Hlim hH_conv
  have hdet_zero_tendsto : Tendsto (fun m => (H m).det) atTop (nhds (0 : ℂ)) := by
    simp_rw [hH_det_zero]
    exact tendsto_const_nhds
  exact hHlim_det_ne (tendsto_nhds_unique hdet_tendsto hdet_zero_tendsto)

end WaringEsymm4
