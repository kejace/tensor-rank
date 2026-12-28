module

public import Maxrank444.Real.FourSliceRealAbsorptionFinal
public import Maxrank444.Real.DirectSumAbsorptionAndRank2PointRank8
public import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
# R42 hyperbolic blocks and compression; R50 fixed-triple absorption

The block-basis bound uses six fixed outer products and two updates. Lemma Z
uses an explicit split pencil and two orthogonal hyperplane spans. Six rational
charts find a nonzero quadratic pivot; odd-dimensional skew matrices instead
supply a nonzero kernel vector, including at the zero matrix.

The three rational absorption certificates and their disjoint root intervals
are the data of R50 §2.2 and §3.2, independently audited in Audit #65.
Every polynomial identity and endpoint sign is checked over the real field.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial
open scoped BigOperators
set_option maxHeartbeats 1600000

public def r48MonsterA : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,1,0,0; 0,1,0,0; 0,0,-1,1; 0,0,0,-1]
public def r48MonsterY : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,-1,0,1; 0,-1,1,0; -2,0,1,-1; 0,2,0,-1]
public def r48MonsterZ : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-1,1,2,-4; 0,1,0,-2; 7/2,0,-1,1; 1,-7/2,0,1]

/-- Independent conformal blocks, with the convention `J = [[0,-1],[1,0]]`. -/
public def hyperbolicKappaBlocks (a b c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a,-b,0,0; b,a,0,0; 0,0,c,-d; 0,0,d,c]

/-- R42 Lemma 4.2 in a block basis. The hypothesis allows the whole direct sum
of the two conformal algebras, hence in particular every polynomial in a
matrix with two conformal blocks. `P,Q` transport the explicit eight terms;
for similarity one takes `Q = P⁻¹`. -/
public theorem hyperbolic_kappa_six_plus_two_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (P Q : Matrix (Fin 4) (Fin 4) ℝ)
    (a₁ b₁ a₂ b₂ : Fin 4 → ℝ)
    (h : ∀ i, ∃ a b c d e f : ℝ,
      T i = P * (hyperbolicKappaBlocks a b c d +
        e • vecMulVec a₁ b₁ + f • vecMulVec a₂ b₂) * Q) : HasRankLe T 8 := by
  classical
  choose a b c d e f hh using h
  let S : Tensor3 ℝ 4 4 4 := fun i => hyperbolicKappaBlocks (a i) (b i) (c i) (d i) +
    e i • vecMulVec a₁ b₁ + f i • vecMulVec a₂ b₂
  have hs : HasRankLe S 8 := by
    refine ⟨![![1,0,0,0], ![0,1,0,0], ![1,1,0,0],
        ![0,0,1,0], ![0,0,0,1], ![0,0,1,1], a₁, a₂],
      ![![1,0,0,0], ![0,1,0,0], ![1,-1,0,0],
        ![0,0,1,0], ![0,0,0,1], ![0,0,1,-1], b₁, b₂],
      (fun j i => ![a i-b i,a i+b i,b i,c i-d i,c i+d i,d i,e i,f i] j), ?_⟩
    intro k i j
    fin_cases i <;> fin_cases j <;>
      simp [S, hyperbolicKappaBlocks, Pi.smul_apply, smul_eq_mul, vecMulVec, Matrix.vecHead, Matrix.vecTail, Fin.sum_univ_succ] <;> ring
  convert hasRankLe_mul_right Q (hasRankLe_mul_left P hs) using 1
  funext i
  exact hh i


/-- The four coefficient slices of the R42 compression normal form. -/
public def lemmaZTensor (Ω : Matrix (Fin 3) (Fin 3) ℝ) (o : Fin 3 → ℝ) :
    Tensor3 ℝ 4 4 4 := fun k =>
  let t := (![1,0,0,0] : Fin 4 → ℝ) k
  let x := (![0,1,0,0] : Fin 4 → ℝ) k
  let y := (![0,0,1,0] : Fin 4 → ℝ) k
  let z := (![0,0,0,1] : Fin 4 → ℝ) k
  !![t,0,0,Ω 0 0*x+Ω 0 1*y+Ω 0 2*z;
     0,t,0,Ω 1 0*x+Ω 1 1*y+Ω 1 2*z;
     0,0,t,Ω 2 0*x+Ω 2 1*y+Ω 2 2*z;
     x,y,z,t+o 0*x+o 1*y+o 2*z]

private theorem block_hyperplane_rank_three (t x y : Fin 4 → ℝ) (a α : ℝ) (ha : a ≠ 0) :
    HasRankLe (fun k => (!![t k,y k; x k,a*t k+α*x k] : Matrix (Fin 2) (Fin 2) ℝ)) 3 := by
  let Ξ : Matrix (Fin 2) (Fin 2) ℝ := !![-a,0; -α,1]
  have hn : Ξ.det ≠ 0 := by simpa [Ξ, Matrix.det_fin_two] using ha
  have hh (k : Fin 4) : blockPairing Ξ (!![t k,y k; x k,a*t k+α*x k]) = 0 := by
    simp [Ξ, blockPairing, Fin.sum_univ_two]
  choose c hc using fun k => orthogonal_hyperplane_three_rankOne_generators Ξ hn _ (hh k)
  refine ⟨fun j => (blockJ * Ξ) *ᵥ blockDirections j, blockDirections, fun j k => c k j, ?_⟩
  intro k i j
  have he := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ => M i j) (hc k)
  simpa [Matrix.sum_apply, Matrix.smul_apply, vecMulVec, mul_comm, mul_left_comm] using he

private theorem block_split_rank_two (t x : Fin 4 → ℝ) (ell α : ℝ) (hell : ell ≠ 0) :
    ∃ c : ℝ, HasRankLe
      (fun k => (!![t k,ell*x k; x k,c*t k+α*x k] : Matrix (Fin 2) (Fin 2) ℝ)) 2 := by
  let s : ℝ := if α = 2*ell then 2 else 1
  let c := (ell-α*s)/s^2
  let δ := 2*c*s+α
  have hs : s ≠ 0 := by dsimp [s]; split <;> norm_num
  have hrel : c*s^2+α*s = ell := by dsimp [c]; field_simp [hs]; ring
  have hd : δ ≠ 0 := by
    dsimp [δ, c, s]
    split_ifs with h
    · rw [h]; field_simp; intro hz; apply hell; linarith
    · norm_num; intro hz; apply h; linarith
  refine ⟨c, ?_⟩
  refine ⟨![![s,1], ![ell/(s*δ),-c/δ]], ![![1,ell/s], ![1,-c*s]],
    (fun j k => ![c*t k/δ+(1-s*c/δ)*x k,t k-s*x k] j), ?_⟩
  intro k i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_two] <;> (try rw [← hrel]) <;>
      field_simp [hs, hd] <;> dsimp only [δ] <;> ring

private theorem lemmaZ_pivot (Ω : Matrix (Fin 3) (Fin 3) ℝ) (o : Fin 3 → ℝ)
    (hell : Ω 0 0 ≠ 0) : HasRankLe (lemmaZTensor Ω o) 8 := by
  let t : Fin 4 → ℝ := ![1,0,0,0]
  let x : Fin 4 → ℝ := ![0,1,0,0]
  let y : Fin 4 → ℝ := ![0,0,1,0]
  let z : Fin 4 → ℝ := ![0,0,0,1]
  let p := Ω 0 1 / Ω 0 0
  let q := Ω 0 2 / Ω 0 0
  let ξ := fun k => x k+p*y k+q*z k
  let η₂ := fun k => Ω 1 0*x k+Ω 1 1*y k+Ω 1 2*z k-
    p*(Ω 0 0*x k+Ω 0 1*y k+Ω 0 2*z k)
  let η₃ := fun k => Ω 2 0*x k+Ω 2 1*y k+Ω 2 2*z k-
    q*(Ω 0 0*x k+Ω 0 1*y k+Ω 0 2*z k)
  obtain ⟨c, h₁⟩ := block_split_rank_two t ξ (Ω 0 0) (o 0) hell
  let a : ℝ := if c = 0 then 2 else 1
  have ha : a ≠ 0 := by dsimp [a]; split <;> norm_num
  have hb : 1-c-a ≠ 0 := by
    dsimp [a]; split_ifs with hc
    · norm_num [hc]
    · simpa using hc
  have h₂ := block_hyperplane_rank_three t y η₂ a (o 1-o 0*p) ha
  have h₃ := block_hyperplane_rank_three t z η₃ (1-c-a) (o 2-o 0*q) hb
  let P₁ : Matrix (Fin 4) (Fin 2) ℝ := !![1,0; p,0; q,0; 0,1]
  let Q₁ : Matrix (Fin 2) (Fin 4) ℝ := !![1,0,0,0; 0,0,0,1]
  let P₂ : Matrix (Fin 4) (Fin 2) ℝ := !![0,0; 1,0; 0,0; 0,1]
  let Q₂ : Matrix (Fin 2) (Fin 4) ℝ := !![-p,1,0,0; 0,0,0,1]
  let P₃ : Matrix (Fin 4) (Fin 2) ℝ := !![0,0; 0,0; 1,0; 0,1]
  let Q₃ : Matrix (Fin 2) (Fin 4) ℝ := !![-q,0,1,0; 0,0,0,1]
  have hh := hasRankLe_add (hasRankLe_add
    (hasRankLe_mul_right Q₁ (hasRankLe_mul_left P₁ h₁))
    (hasRankLe_mul_right Q₂ (hasRankLe_mul_left P₂ h₂)))
    (hasRankLe_mul_right Q₃ (hasRankLe_mul_left P₃ h₃))
  convert hh using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [lemmaZTensor, P₁, Q₁, P₂, Q₂, P₃, Q₃, t, x, y, z, ξ, η₂, η₃,
      p, q] <;> field_simp [hell] <;> ring

private def lemmaZChart (q : Fin 6) : Matrix (Fin 3) (Fin 3) ℝ :=
  ![!![1,0,0; 0,1,0; 0,0,1],
    !![0,1,0; 1,0,0; 0,0,1],
    !![0,0,1; 0,1,0; 1,0,0],
    !![1,1,0; 0,1,0; 0,0,1],
    !![1,0,1; 0,1,0; 0,0,1],
    !![0,1,1; 1,0,0; 0,0,1]] q

private def lemmaZChartInv (q : Fin 6) : Matrix (Fin 3) (Fin 3) ℝ :=
  ![!![1,0,0; 0,1,0; 0,0,1],
    !![0,1,0; 1,0,0; 0,0,1],
    !![0,0,1; 0,1,0; 1,0,0],
    !![1,-1,0; 0,1,0; 0,0,1],
    !![1,0,-1; 0,1,0; 0,0,1],
    !![0,1,0; 1,0,-1; 0,0,1]] q

private def lemmaZLift (P : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![P 0 0,P 0 1,P 0 2,0; P 1 0,P 1 1,P 1 2,0;
     P 2 0,P 2 1,P 2 2,0; 0,0,0,1]
private def lemmaZSlice (V : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,0,0; 0,V 0 0,V 0 1,V 0 2; 0,V 1 0,V 1 1,V 1 2; 0,V 2 0,V 2 1,V 2 2]

set_option maxHeartbeats 4000000 in
private theorem lemmaZ_chart_transport (Ω : Matrix (Fin 3) (Fin 3) ℝ) (o : Fin 3 → ℝ)
    (q : Fin 6)
    (hh : HasRankLe (lemmaZTensor (lemmaZChart q * Ω * (lemmaZChart q).transpose)
      (lemmaZChart q *ᵥ o)) 8) : HasRankLe (lemmaZTensor Ω o) 8 := by
  have h := hasRankLe_mul_right (lemmaZLift (lemmaZChart q))
    (hasRankLe_mul_left (lemmaZLift (lemmaZChartInv q))
      (hasRankLe_slice_map (lemmaZSlice (lemmaZChartInv q)) hh))
  convert h using 1
  fin_cases q <;>
    norm_num [lemmaZTensor, lemmaZLift, lemmaZSlice, lemmaZChart, lemmaZChartInv,
      Matrix.mul_apply, Matrix.vecMul, mulVec, dotProduct, Fin.sum_univ_three,
      Fin.sum_univ_four, Matrix.sum_apply, Matrix.smul_apply] <;>
    ext k i j <;> fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [lemmaZTensor, Matrix.vecHead, Matrix.vecTail, Pi.smul_apply, smul_eq_mul,
      Matrix.mul_apply, Matrix.vecMul, dotProduct, Matrix.sum_apply, Matrix.smul_apply,
      Fin.sum_univ_three, Fin.sum_univ_four] <;> ring

private theorem lemmaZ_skew (Ω : Matrix (Fin 3) (Fin 3) ℝ) (o : Fin 3 → ℝ)
    (hsk : Ω.transpose = -Ω) : HasRankLe (lemmaZTensor Ω o) 8 := by
  have hd : Ω.det = 0 := by
    have h := congrArg Matrix.det hsk
    rw [Matrix.det_transpose, Matrix.det_neg] at h
    norm_num at h
    linarith
  obtain ⟨v, hv, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
  have hc : (![0,v 0,v 1,v 2] : Fin 4 → ℝ) ≠ 0 := by
    intro h
    apply hv
    ext i
    fin_cases i
    · exact congrFun h 1
    · exact congrFun h 2
    · exact congrFun h 3
  let R := vecMulVec (![0,0,0,1] : Fin 4 → ℝ) ![v 0,v 1,v 2,o ⬝ᵥ v]
  have he : (∑ k, (![0,v 0,v 1,v 2] : Fin 4 → ℝ) k • lemmaZTensor Ω o k) = R := by
    have h0 := congrFun hker 0
    have h1 := congrFun hker 1
    have h2 := congrFun hker 2
    simp [mulVec, dotProduct, Fin.sum_univ_three] at h0 h1 h2
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [lemmaZTensor, R, smul_eq_mul,
        dotProduct, Fin.sum_univ_three, Fin.sum_univ_four] <;> linarith
  have hr : R.rank = 1 := by
    have hup : R.rank ≤ 1 := Matrix.rank_vecMulVec_le _ _
    obtain ⟨j, hj⟩ : ∃ j, v j ≠ 0 := Function.ne_iff.mp hv
    have hentry : R 3 j.castSucc ≠ 0 := by
      fin_cases j <;> simpa [R, vecMulVec] using hj
    have hsub := Matrix.rank_submatrix_le R (fun _ : Fin 1 => 3) (fun _ : Fin 1 => j.castSucc)
    have hdsub : (R.submatrix (fun _ : Fin 1 => 3) (fun _ : Fin 1 => j.castSucc)).det ≠ 0 := by
      simpa [Matrix.det_fin_one] using hentry
    rw [Matrix.rank_of_det_ne_zero hdsub] at hsub
    norm_num at hsub
    omega
  exact rank_le_eight_of_rankOne_slice (lemmaZTensor Ω o) (Or.inl ⟨_, hc, by rwa [he]⟩)

/-- R42 Lemma Z, including the skew-zero case. -/
public theorem lemmaZ_hyperplane_compression_hasRankLe_eight
    (Ω' : Matrix (Fin 3) (Fin 3) ℝ) (o : Fin 3 → ℝ) :
    HasRankLe (lemmaZTensor Ω' o) 8 := by
  by_cases hsk : Ω'.transpose = -Ω'
  · exact lemmaZ_skew Ω' o hsk
  · have hp : ∃ q : Fin 6, (lemmaZChart q * Ω' * (lemmaZChart q).transpose) 0 0 ≠ 0 := by
      by_contra h
      push Not at h
      have h0 := h 0
      have h1 := h 1
      have h2 := h 2
      have h3 := h 3
      have h4 := h 4
      have h5 := h 5
      norm_num [lemmaZChart, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_three] at h0 h1 h2 h3 h4 h5
      apply hsk
      ext i j
      fin_cases i <;> fin_cases j <;> simp <;> linarith
    obtain ⟨q, hq⟩ := hp
    exact lemmaZ_chart_transport Ω' o q (lemmaZ_pivot _ _ hq)


private theorem monic_cubic_eq_prod_of_three_roots (q : Polynomial ℝ)
    (hmon : q.Monic) (hdeg : q.natDegree = 3)
    (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hr₀ : q.eval r₀ = 0) (hr₁ : q.eval r₁ = 0) (hr₂ : q.eval r₂ = 0) :
    q = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  have hdvd₀ : X - C r₀ ∣ q := Polynomial.dvd_iff_isRoot.mpr hr₀
  obtain ⟨q₁, hq₁⟩ := hdvd₀
  have hq₁_ne : q₁ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₁; exact hmon.ne_zero hq₁
  have hq₁_mon : q₁.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₁
    rw [hmon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₀).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁
    rw [hdeg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₀).ne_zero hq₁_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₁' : q₁.eval r₁ = 0 := by
    have := congrArg (fun p => p.eval r₁) hq₁
    simp only [hr₁, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h01.ne')
  have hr₂' : q₁.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₁
    simp only [hr₂, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr (lt_trans h01 h12).ne')
  obtain ⟨q₂, hq₂⟩ := Polynomial.dvd_iff_isRoot.mpr hr₁'
  have hq₂_ne : q₂ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₂; exact hq₁_mon.ne_zero hq₂
  have hq₂_mon : q₂.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₂
    rw [hq₁_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₁).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₂_deg : q₂.natDegree = 1 := by
    have := congrArg Polynomial.natDegree hq₂
    rw [hq₁_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₁).ne_zero hq₂_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₂'' : q₂.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₂
    simp only [hr₂', Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h12.ne')
  obtain ⟨q₃, hq₃⟩ := Polynomial.dvd_iff_isRoot.mpr hr₂''
  have hq₃_ne : q₃ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₃; exact hq₂_mon.ne_zero hq₃
  have hq₃_mon : q₃.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₃
    rw [hq₂_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₂).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₃_deg : q₃.natDegree = 0 := by
    have := congrArg Polynomial.natDegree hq₃
    rw [hq₂_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₂).ne_zero hq₃_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hq₃_one : q₃ = 1 := Polynomial.eq_one_of_monic_natDegree_zero hq₃_mon hq₃_deg
  rw [hq₁, hq₂, hq₃, hq₃_one, mul_one, mul_assoc]

private theorem root_between (p : Polynomial ℝ) (a b : ℝ) (hab : a < b)
    (hs : (p.eval a < 0 ∧ 0 < p.eval b) ∨
      (p.eval b < 0 ∧ 0 < p.eval a)) :
    ∃ r, a < r ∧ r < b ∧ p.eval r = 0 := by
  have hex : ∃ r ∈ Set.Icc a b, p.eval r = 0 := by
    rcases hs with hs | hs
    · exact intermediate_value_Icc hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
    · exact intermediate_value_Icc' hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
  obtain ⟨r, hr, he⟩ := hex
  have hleft : a ≠ r := by
    intro h
    rw [← h] at he
    rcases hs with hs | hs <;> linarith
  have hright : r ≠ b := by
    intro h
    rw [h] at he
    rcases hs with hs | hs <;> linarith
  exact ⟨r, lt_of_le_of_ne hr.1 hleft, lt_of_le_of_ne hr.2 hright, he⟩


private theorem roots_in_intervals {n : ℕ} (p : ℝ[X]) (a b : Fin n → ℝ)
    (hab : ∀ i, a i < b i) (hsep : ∀ i j, i < j → b i ≤ a j)
    (hs : ∀ i, (p.eval (a i) < 0 ∧ 0 < p.eval (b i)) ∨
      (p.eval (b i) < 0 ∧ 0 < p.eval (a i))) :
    ∃ r : Fin n → ℝ, StrictMono r ∧ ∀ i, p.eval (r i) = 0 := by
  choose r hr using fun i => root_between p (a i) (b i) (hab i) (hs i)
  exact ⟨r, fun i j hij => lt_trans (hr i).2.1
    (lt_of_le_of_lt (hsep i j hij) (hr j).1), fun i => (hr i).2.2⟩

private def omega (q : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![0,-1,0,0; -1,0,0,0; 0,0,0,-1; 0,0,-1,-1/2],
    !![0,-1,0,0; -1,1,0,0; 0,0,0,-1; 0,0,-1,-3/2],
    !![0,-1,0,0; -1,-1,0,0; 0,0,0,-1; 0,0,-1,1/2]] q

private def u (q : Fin 3) : Fin 4 → ℝ :=
  ![![0,1/2,0,1/2],
    ![0,1/4,0,1/4],
    ![0,1/2,0,1/2]] q

private def w (q : Fin 3) : Fin 4 → ℝ :=
  ![![-1,-1/2,-1,0],
    ![-3,-1,-2,0],
    ![-1/2,-1/2,-1,0]] q

private def k (q : Fin 3) : Fin 4 → ℝ :=
  ![![0,1,0,1],
    ![1,1,0,1],
    ![-1,1,0,1]] q

private def feedback (q : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![1,1,0,0; 1/4,1,1/4,1/8; 0,0,-1,1; 1/4,0,1/4,-7/8],
    !![1,1,0,0; 1/16,15/16,1/16,3/32; 0,0,-1,1; 1/16,-1/16,1/16,-29/32],
    !![1,1,0,0; 1/4,5/4,1/4,-1/8; 0,0,-1,1; 1/4,1/4,1/4,-9/8]] q

private def krylovInverse (q : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![-11/16,7/8,11/16,9/8; -3/4,27/16,-5/8,-27/16; 7/16,1/16,-9/16,-1/16; 1/2,-1/2,1/2,1/2],
    !![-31/32,31/16,31/32,33/16; -1,95/32,-15/16,-95/32; 31/32,1/32,-33/32,-1/32; 1,-1,1,1],
    !![-15/16,7/8,15/16,9/8; -1,31/16,-7/8,-31/16; 7/16,1/16,-9/16,-1/16; 1/2,-1/2,1/2,1/2]] q

private def residual (q : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![1/8,51/16,-55/32,-9/16; 0,11/4,-11/8,-3/8; -1/2,-29/8,37/16,-7/16; 3/4,7/8,-19/16,2],
    !![1/8,355/16,-361/32,-53/16; 0,17/2,-17/4,-3/8; -5/4,-123/8,153/16,-139/16; 3/4,9/8,-27/16,31/4],
    !![1/8,27/16,-29/32,-13/16; 0,3,-3/2,-3/8; 1/4,-35/8,33/16,37/16; 3/4,5/8,-11/16,9/4]] q

private def quartic (q : Fin 3) : ℝ[X] :=
  ![X^4 - C (1/8)*X^3 - C (19/8)*X^2 + C (1/8)*X + C (3/8),
    X^4 - C (1/32)*X^3 - C (63/32)*X^2 + C (1/32)*X + C (23/32),
    X^4 - C (1/8)*X^3 - C (23/8)*X^2 + C (1/8)*X + C (7/8)] q
private def cubic (q : Fin 3) : ℝ[X] :=
  ![X^3 - C (115/16)*X^2 + C (3009/256)*X - C (127/64),
    X^3 - C (415/16)*X^2 + C (34123/256)*X - C (2965/64),
    X^3 - C (119/16)*X^2 + C (3735/256)*X - C (285/64)] q

private def quarticLeft (q : Fin 3) : Fin 4 → ℝ :=
  ![![-16/11,-2/5,3/7,35/23], ![-17/14,-9/13,7/10,11/9],
    ![-14/9,-4/7,3/5,13/8]] q
private def quarticRight (q : Fin 3) : Fin 4 → ℝ :=
  ![![-13/9,-5/13,4/9,32/21], ![-23/19,-11/16,5/7,16/13],
    ![-17/11,-5/9,14/23,18/11]] q
private def cubicLeft (q : Fin 3) : Fin 3 → ℝ :=
  ![![3/16,15/7,63/13], ![4/11,188/29,248/13], ![4/11,14/5,17/4]] q
private def cubicRight (q : Fin 3) : Fin 3 → ℝ :=
  ![![1/5,28/13,34/7], ![3/8,13/2,229/12], ![3/8,45/16,115/27]] q

private theorem feedback_eq (q : Fin 3) :
    r48MonsterA - vecMulVec (u q) (omega q *ᵥ u q) = feedback q := by
  ext i j
  fin_cases q <;> fin_cases i <;> fin_cases j <;>
    norm_num [r48MonsterA, u, omega, feedback, vecMulVec, mulVec, dotProduct,
      Fin.sum_univ_four]

private theorem feedback_charpoly (q : Fin 3) : (feedback q).charpoly = quartic q := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he (t : ℝ) : (feedback q).charpoly.eval t = (quartic q).eval t := by
    rw [Matrix.eval_charpoly]
    fin_cases q <;>
      norm_num [feedback, quartic, Matrix.scalar_apply, Matrix.det_succ_row_zero,
        Matrix.one_apply, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove] <;> ring
  simpa only [he, Set.ofPred_true] using (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

private theorem krylov_det (q : Fin 3) :
    (Div443.realKrylov (feedback q) (u q)).det ≠ 0 ∧
    (Div443.realKrylov (feedback q) (w q)).det ≠ 0 := by
  fin_cases q <;>
    norm_num [Div443.realKrylov, feedback, u, w, pow_succ, Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply,
      mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero,
      Matrix.one_apply, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]

private theorem krylov_inv (q : Fin 3) :
    (Div443.realKrylov (feedback q) (u q))⁻¹ = krylovInverse q := by
  apply Matrix.inv_eq_left_inv
  ext i j
  fin_cases q <;> fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, feedback, u, krylovInverse, pow_succ,
      Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_four]

private theorem residual_eq (q : Fin 3) :
    Div443.krylovOperator (feedback q) (u q) (w q) * r48MonsterY -
      Div443.krylovOperator (feedback q) (u q) (r48MonsterY *ᵥ w q) = residual q := by
  rw [Div443.krylovOperator_eq_quotient _ _ _ (krylov_det q).1,
    Div443.krylovOperator_eq_quotient _ _ _ (krylov_det q).1, krylov_inv]
  ext i j
  fin_cases q <;> fin_cases i <;> fin_cases j <;>
    norm_num [Div443.realKrylov, feedback, w, krylovInverse, residual, r48MonsterY,
      pow_succ, Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_four]

private theorem residual_charpoly (q : Fin 3) : (residual q).charpoly = cubic q * X := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he (t : ℝ) : (residual q).charpoly.eval t = (cubic q * X).eval t := by
    rw [Matrix.eval_charpoly]
    fin_cases q <;>
      norm_num [residual, cubic, Matrix.scalar_apply, Matrix.det_succ_row_zero,
        Matrix.one_apply, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove] <;> ring
  simpa only [he, Set.ofPred_true] using (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

private theorem quartic_roots (q : Fin 3) :
    ∃ r : Fin 4 → ℝ, StrictMono r ∧ ∀ i, (feedback q).charpoly.eval (r i) = 0 := by
  rw [feedback_charpoly]
  apply roots_in_intervals _ (quarticLeft q) (quarticRight q)
  · intro i
    fin_cases q <;> fin_cases i <;> norm_num [quarticLeft, quarticRight]
  · intro i j hij
    fin_cases q <;> fin_cases i <;> fin_cases j <;>
      norm_num [quarticLeft, quarticRight] at *
  · intro i
    fin_cases q <;> fin_cases i <;> norm_num [quartic, quarticLeft, quarticRight]

private theorem cubic_factor (q : Fin 3) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      cubic q = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  have hr : ∃ r : Fin 3 → ℝ, StrictMono r ∧ ∀ i, (cubic q).eval (r i) = 0 := by
    apply roots_in_intervals _ (cubicLeft q) (cubicRight q)
    · intro i
      fin_cases q <;> fin_cases i <;> norm_num [cubicLeft, cubicRight]
    · intro i j hij
      fin_cases q <;> fin_cases i <;> fin_cases j <;>
        norm_num [cubicLeft, cubicRight] at *
    · intro i
      fin_cases q <;> fin_cases i <;> norm_num [cubic, cubicLeft, cubicRight]
  obtain ⟨r, hm, hz⟩ := hr
  refine ⟨r 0, r 1, r 2, hm (by decide), hm (by decide),
    monic_cubic_eq_prod_of_three_roots _ ?_ ?_ _ _ _
      (hm (by decide)) (hm (by decide)) (hz 0) (hz 1) (hz 2)⟩
  · have hd : (cubic q).natDegree = 3 := by
      fin_cases q <;> norm_num only [cubic, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two] <;> compute_degree! <;> compute_degree!
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hd]
    fin_cases q <;> norm_num [cubic]
  · fin_cases q <;> norm_num only [cubic, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two] <;> compute_degree! <;> compute_degree!

private def transverse (q : Fin 3) (D : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  k q ⬝ᵥ ((omega q * D - D.transpose * omega q) *ᵥ w q)

private theorem witness_bound (q : Fin 3) (D : Matrix (Fin 4) (Fin 4) ℝ)
    (ht : transverse q D ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, r48MonsterA, r48MonsterY, D] i) 8 := by
  obtain ⟨μ, hμ, hr⟩ := quartic_roots q
  have he (i : Fin 4) : Module.End.HasEigenvalue (feedback q).toLin' (μ i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    exact hr i
  choose v hv using fun i => (he i).exists_hasEigenvector
  apply FourSlice.fourSlice_real_absorption_hasRankLe_eight
    (omega q) r48MonsterA r48MonsterY D (u q) (w q) (k q) μ v
  · ext i j
    fin_cases q <;> fin_cases i <;> fin_cases j <;> norm_num [omega]
  · fin_cases q <;> norm_num [omega, Matrix.det_succ_row_zero,
      Matrix.one_apply, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  · ext i j
    fin_cases q <;> fin_cases i <;> fin_cases j <;>
      norm_num [omega, r48MonsterA, Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply, Fin.sum_univ_four]
  · exact hμ.injective
  · rw [feedback_eq]
    exact fun i => (hv i).apply_eq_smul
  · exact fun i => (hv i).2
  · rw [feedback_eq]; exact (krylov_det q).1
  · rw [feedback_eq]; exact (krylov_det q).2
  · fin_cases q <;> norm_num [omega, u, w, mulVec, dotProduct, Fin.sum_univ_four]
  · ext i
    fin_cases q <;> fin_cases i <;>
      norm_num [omega, r48MonsterY, w, Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_four]
  · ext i
    fin_cases q <;> fin_cases i <;>
      norm_num [omega, r48MonsterY, k, Matrix.one_apply, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_four]
  · exact ht
  · refine ⟨![(k q) 0,1,0,0], ![-1,0,1,0], ?_⟩
    fin_cases q <;>
      norm_num [omega, u, w, k, r48MonsterY, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct,
        Fin.sum_univ_four]
    · change (!![-1,-(1/2),-1,0; 0,1,0,1; 0,1,0,0; -1,0,1,0] : Matrix (Fin 4) (Fin 4) ℝ).det ≠ 0
      norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    · change (!![-3,-1,-2,0; 1,1,0,1; 1,1,0,0; -1,0,1,0] : Matrix (Fin 4) (Fin 4) ℝ).det ≠ 0
      norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    · change (!![-(1/2),-(1/2),-1,0; -1,1,0,1; -1,1,0,0; -1,0,1,0] : Matrix (Fin 4) (Fin 4) ℝ).det ≠ 0
      norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  · rw [feedback_eq, residual_eq, residual_charpoly, mul_div_cancel_right₀ _ (X_ne_zero : (X : ℝ[X]) ≠ 0)]
    exact cubic_factor q

/-- The three audited transverse forms cover every nonzero `(4,1)` entry. -/
public theorem r50_fixedTriple_all_D41_ne_zero_hasRankLe_eight
    (D : Matrix (Fin 4) (Fin 4) ℝ) (hD : D 3 0 ≠ 0) :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ), r48MonsterA, r48MonsterY, D] i) 8 := by
  have hcover : transverse 1 D + 2 * transverse 2 D - 4 * transverse 0 D = 2 * D 3 0 := by
    simp [transverse, omega, k, w, Matrix.vecMul, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_four]
    ring
  by_cases h0 : transverse 0 D = 0
  · by_cases h1 : transverse 1 D = 0
    · apply witness_bound 2 D
      intro h2
      rw [h0, h1, h2] at hcover
      apply hD
      linarith
    · exact witness_bound 1 D h1
  · exact witness_bound 0 D h0

/-- R48 (6.1) is a member of the universal R50 extension class. -/
public theorem r48_monster61_hasRankLe_eight :
    HasRankLe (fun i => ![(1 : Matrix (Fin 4) (Fin 4) ℝ), r48MonsterA, r48MonsterY, r48MonsterZ] i) 8 := by
  apply witness_bound 0 r48MonsterZ
  norm_num [transverse, omega, k, w, r48MonsterZ, Matrix.mul_apply,
    Matrix.vecMul, mulVec, dotProduct, Fin.sum_univ_four]


end Maxrank444.Real
