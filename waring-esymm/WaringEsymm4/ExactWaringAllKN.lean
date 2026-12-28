module

public import WaringEsymm4.GeneralUpperBounds
public import WaringEsymm4.EvenLowerBound
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.CharZero.Infinite

/-!
# Exact Waring ranks of elementary symmetric polynomials

The ranks and decompositions below use the weighted definitions in `Basic`.
W9's odd parameter is the half degree rounded up: degree `2*k+1` has
length `U_odd n (k+1)`.
-/

@[expose] public section
namespace WaringEsymm4
open Finset MvPolynomial Matrix Module LinearMap

/-- Every even-degree decomposition has at least W9's number of terms. -/
public theorem waringRank_esymm_even_ge {K : Type*} [Field K] [CharZero K]
    {k n r : ℕ} (hk : 1 ≤ k) (hn : 2*k ≤ n)
    (h : HasWaringDecomp (2*k) r (esymm (Fin n) K (2*k))) :
    U_even n k ≤ r := by
  by_cases hk2 : 2 ≤ k
  · by_contra hr
    apply not_hasWaringDecomp_esymm_even_sharp hk2 hn _ h
    rw [evenEsymmRank_eq_U_even (by omega) hk]
    omega
  · have he : k = 1 := by omega
    subst k
    obtain ⟨w, a, hF⟩ := h
    change esymm (Fin n) K (2*1) = ∑ j, C (w j) * linearForm (a j) ^ (2*1) at hF
    have hfac := catalecticantMatrix_waringSum w a (k := 1)
    have hB := finrank_range_catalecticant_esymm (K := K) (k := 1) (by omega) hn
    have hle : (catalecticantMatrix K 1 (esymm (Fin n) K 2)).rank ≤ r := by
      rw [hF, hfac]
      calc
        _ ≤ ((evalMatrix (k := 1) a).transpose * diagonal w * evalMatrix a).rank :=
          le_of_eq (rank_smul_of_mem_nonZeroDivisors _ (mem_nonZeroDivisors_of_ne_zero (by norm_num)))
        _ ≤ (evalMatrix (k := 1) a).rank := rank_mul_le_right _ _
        _ ≤ r := by simpa using rank_le_card_height (evalMatrix (k := 1) a)
    change (catalecticantMatrix K 1 (esymm (Fin n) K 2)).rank = n.choose 1 at hB
    rw [hB, Nat.choose_one_right] at hle
    have hn1 : 1 ≤ n := by omega
    simp only [U_even, U_odd, sum_range_one, Nat.choose_zero_right, Nat.choose_one_right]
    omega

/-- W9's exact even rank, over every characteristic-zero field. -/
public theorem exact_waringRank_esymm_even (K : Type*) [Field K] [CharZero K]
    {k n : ℕ} (hk : 1 ≤ k) (hn : 2*k ≤ n) :
    ExactWaringRank (2*k) (U_even n k) (esymm (Fin n) K (2*k)) := by
  refine ⟨hasWaringDecomp_esymm_even_general K k n hk hn, ?_⟩
  intro r hr h
  exact (Nat.not_le_of_lt hr) (waringRank_esymm_even_ge hk hn h)

private lemma sum_pderiv_esymm (K : Type*) [Field K] [CharZero K]
    {n d : ℕ} (hd : d ≤ n) :
    (∑ i : Fin n, pderiv i (esymm (Fin n) K (d+1))) =
      C ((n-d : ℕ) : K) * esymm (Fin n) K d := by
  classical
  ext γ
  simp only [coeff_sum, coeff_pderiv, coeff_C_mul]
  have hsum (i : Fin n) : (∑ j, (γ + Finsupp.single i 1 : Fin n →₀ ℕ) j) = (∑ j, γ j)+1 := by
    simp only [Finsupp.add_apply, sum_add_distrib]
    simp [Finsupp.single_apply]
  by_cases hγ : (∑ i, γ i) = d ∧ ∀ i, γ i ≤ 1
  · have ht (i : Fin n) :
        (esymm (Fin n) K (d+1)).coeff (γ + Finsupp.single i 1) * (γ i + 1) =
          if γ i = 0 then 1 else 0 := by
      rw [coeff_esymm_eq]
      by_cases hi : γ i = 0
      · have hs : ∀ j, (γ + Finsupp.single i 1 : Fin n →₀ ℕ) j ≤ 1 := by
          intro j
          by_cases hj : j = i
          · subst j; simp [hi]
          · simpa [Finsupp.single_apply, hj] using hγ.2 j
        rw [ite_eq_left ⟨by rw [hsum, hγ.1], hs⟩]
        simp [hi]
      · have hs : ¬ ∀ j, (γ + Finsupp.single i 1 : Fin n →₀ ℕ) j ≤ 1 := by
          intro h
          have := h i
          simp only [Finsupp.add_apply, Finsupp.single_eq_same] at this
          omega
        simp only [hs, and_false, ite_false, zero_mul, hi]
    simp_rw [ht]
    have hc : (univ.filter fun i : Fin n => γ i ≠ 0).card = d := by
      rw [← hγ.1, card_eq_sum_ones, sum_filter]
      apply sum_congr rfl
      intro i _
      have := hγ.2 i
      split_ifs with h
      · omega
      · simp_all
    have hz := card_filter_add_card_filter_not (s := (univ : Finset (Fin n)))
      (p := fun i => γ i = 0)
    simp only [card_univ, Fintype.card_fin] at hz
    rw [hc] at hz
    rw [coeff_esymm_eq, ite_eq_left hγ, mul_one, sum_boole]
    norm_cast
    omega
  · have ht (i : Fin n) : ¬ ((∑ j, (γ + Finsupp.single i 1 : Fin n →₀ ℕ) j) = d+1 ∧
        ∀ j, (γ + Finsupp.single i 1 : Fin n →₀ ℕ) j ≤ 1) := by
      rintro ⟨hdeg, hsf⟩
      apply hγ
      refine ⟨by have := hsum i; omega, fun j => ?_⟩
      have := hsf j
      simp only [Finsupp.add_apply] at this
      omega
    simp only [coeff_esymm_eq, ht, hγ, ite_false, zero_mul, mul_zero, sum_const_zero]

private lemma lower_even_decomposition {K : Type*} [Field K] [CharZero K]
    {S : Type*} [Fintype S] {n k : ℕ} (hn : 2*k+1 ≤ n)
    (w : S → K) (a : S → Fin n → K)
    (hF : esymm (Fin n) K (2*k+1) = ∑ j, C (w j) * linearForm (a j)^(2*k+1)) :
    ∃ v : S → K, esymm (Fin n) K (2*k) =
      ∑ j, C (v j) * linearForm (a j)^(2*k) := by
  classical
  let c : K := ((n-2*k : ℕ) : K)
  have hc : c ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hlin (i : Fin n) (j : S) : pderiv i (linearForm (a j)) = C (a j i) := by
    simp [linearForm, map_sum, pderiv_X, Pi.single_apply]
  have h := sum_pderiv_esymm K (n := n) (d := 2*k) (by omega)
  rw [hF] at h
  simp only [map_sum, pderiv_C_mul, pderiv_pow, hlin] at h
  have hs : ∑ i : Fin n, ∑ j : S,
      C (w j) * (((2*k+1 : ℕ) : MvPolynomial (Fin n) K) * linearForm (a j)^(2*k+1-1) * C (a j i)) =
      ∑ j : S, C (w j * ((2*k+1 : ℕ) : K) * ∑ i, a j i) * linearForm (a j)^(2*k) := by
    rw [sum_comm]
    apply sum_congr rfl
    intro j _
    simp only [show 2*k+1-1 = 2*k by omega, map_mul, map_sum, map_natCast]
    rw [mul_sum, sum_mul]
    apply sum_congr rfl
    intro i _
    ring
  rw [hs] at h
  refine ⟨fun j => (w j * ((2*k+1 : ℕ) : K) * ∑ i, a j i) / c, ?_⟩
  apply mul_left_cancel₀ (C_ne_zero.mpr hc)
  rw [mul_sum, ← h]
  apply sum_congr rfl
  intro j _
  rw [← mul_assoc, ← map_mul]
  congr 1
  field_simp

private def liftDegree {n t k : ℕ} (htk : t ≤ k) (U : Finset (Fin n)) (hU : U.card = k - t)
    (α : ExpDeg n t) : ExpDeg n k :=
  ⟨fun i => ⟨(α.1 i : ℕ) + if i ∈ U then 1 else 0, by
      have hα : (α.1 i : ℕ) ≤ t := by
        have := Finset.single_le_sum (f := fun j : Fin n => (α.1 j : ℕ))
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
        omega
      by_cases hi : i ∈ U
      · have hpos : 0 < U.card := Finset.card_pos.2 ⟨i, hi⟩
        simp only [hi, ↓reduceIte]
        omega
      · simp only [hi, ↓reduceIte]
        omega⟩, by
    change (∑ i : Fin n, ((α.1 i : ℕ) + if i ∈ U then 1 else 0)) = k
    rw [Finset.sum_add_distrib, α.2, Finset.sum_boole, Finset.filter_mem_eq_inter,
      Finset.univ_inter]
    simp only [Nat.cast_id]
    omega⟩
private lemma liftDegree_injective {n t k : ℕ} (htk : t ≤ k) (U : Finset (Fin n))
    (hU : U.card = k - t) :
    Function.Injective (liftDegree htk U hU) := by
  intro α₁ α₂ h
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hi := congrArg (fun γ : ExpDeg n k => (γ.1 i : ℕ)) h
  simp only [liftDegree] at hi
  omega
private def addSquareDegree {n t : ℕ} (i : Fin n) (α : ExpDeg n t) : ExpDeg n (t + 2) :=
  ⟨fun j => ⟨(α.1 j : ℕ) + if j = i then 2 else 0, by
      have hα : (α.1 j : ℕ) ≤ t := by
        have := Finset.single_le_sum (f := fun j' : Fin n => (α.1 j' : ℕ))
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
        omega
      split_ifs <;> omega⟩, by
    change (∑ j : Fin n, ((α.1 j : ℕ) + if j = i then 2 else 0)) = t + 2
    rw [Finset.sum_add_distrib, α.2]
    simp⟩
private lemma not_isSquarefreeExp_addSquareDegree {n t : ℕ} (i : Fin n) (α : ExpDeg n t) :
    ¬ isSquarefreeExp (addSquareDegree i α) := by
  intro h
  have hi := h i
  change (α.1 i : ℕ) + (if i = i then 2 else 0) ≤ 1 at hi
  simp at hi
private lemma eval_kernel_squarefree {K : Type*} [Field K] [CharZero K]
    {S : Type*} [Fintype S] {n k t : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) (htk : t ≤ k)
    (w : S → K) (a : S → Fin n → K)
    (hF : esymm (Fin n) K (2 * k) = ∑ j : S, C (w j) * (linearForm (a j)) ^ (2 * k)) :
    (evalMatrix (k := t) a).mulVecLin.ker ≤ (squarefreeRestrict K n t).ker := by
  classical
  intro v hv
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv
  rw [LinearMap.mem_ker]
  funext ⟨α₀, hα₀⟩
  change v α₀ = 0
  let T : Finset (Fin n) := Finset.univ.filter (fun i : Fin n => (α₀.1 i : ℕ) = 1)
  have hT_card : T.card = t := by
    rw [← α₀.2, Finset.card_eq_sum_ones, Finset.sum_filter]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hi := hα₀ i
    by_cases h1 : (α₀.1 i : ℕ) = 1
    · simp [h1]
    · have h0 : (α₀.1 i : ℕ) = 0 := by omega
      simp [h0]
  have hcomp_ge : k - t ≤ (Finset.univ \ T).card := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ T), Finset.card_univ, Fintype.card_fin,
      hT_card]
    omega
  obtain ⟨U, hUsub, hUcard⟩ := Finset.exists_subset_card_eq hcomp_ge
  have hdisjTU : Disjoint T U := by
    rw [Finset.disjoint_left]
    intro i hiT hiU
    exact (Finset.mem_sdiff.1 (hUsub hiU)).2 hiT
  let lift := liftDegree htk U hUcard
  let u : ExpDeg n k → K := fun β => ∑ α : ExpDeg n t, if lift α = β then v α else 0
  have hu_kerE : (evalMatrix (k := k) a).mulVec u = 0 := by
    funext j
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply]
    have hswap :
        (∑ β : ExpDeg n k, evalMatrix (k := k) a j β * u β) =
          ∑ α : ExpDeg n t, evalMatrix (k := k) a j (lift α) * v α := by
      simp only [u, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun α _ => ?_
      simp [mul_ite]
    rw [hswap]
    have hlift_eval : ∀ α : ExpDeg n t,
        evalMatrix (k := k) a j (lift α) =
          (∏ i ∈ U, a j i) * evalMatrix (k := t) a j α := by
      intro α
      simp only [evalMatrix, lift, liftDegree, pow_add, prod_mul_distrib]
      rw [mul_comm]
      congr 1
      rw [← Finset.prod_subset (Finset.subset_univ U)]
      · exact Finset.prod_congr rfl fun i hi => by simp [hi]
      · intro i _ hi; simp [hi]
    simp_rw [hlift_eval, mul_assoc, ← Finset.mul_sum]
    have hj := congrFun hv j
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply] at hj
    rw [hj, mul_zero]
  have hu_kerC : u ∈ (catalecticantMatrix K k (esymm (Fin n) K (2 * k))).mulVecLin.ker := by
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, hF, catalecticantMatrix_waringSum,
      Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hu_kerE,
      Matrix.mulVec_zero, Matrix.mulVec_zero, smul_zero]
  have hsf_lift : isSquarefreeExp (lift α₀) := by
    intro i
    simp only [lift, liftDegree]
    by_cases hiU : i ∈ U
    · have hiT : i ∉ T := fun h => Finset.disjoint_left.1 hdisjTU h hiU
      have hle := hα₀ i
      have hne1 : (α₀.1 i : ℕ) ≠ 1 := fun h1 => hiT (Finset.mem_filter.2 ⟨Finset.mem_univ _, h1⟩)
      simp only [hiU, ↓reduceIte]
      omega
    · have hle := hα₀ i
      simp only [hiU, ↓reduceIte]
      omega
  have hu_zero : u (lift α₀) = 0 :=
    (mem_ker_catalecticant_esymm hk hn u).1 hu_kerC (lift α₀) hsf_lift
  have hu_eq : u (lift α₀) = v α₀ := by
    simp [u, lift, (liftDegree_injective htk U hUcard).eq_iff]
  rw [← hu_eq, hu_zero]
private lemma eval_parity_bound {K : Type*} [Field K] [CharZero K]
    {S : Type*} [Fintype S] [DecidableEq S] {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n)
    (w : S → K) (a : S → Fin n → K) (ha : ∀ j : S, ∃ i : Fin n, a j i ≠ 0)
    (hF : esymm (Fin n) K (2 * k) = ∑ j : S, C (w j) * (linearForm (a j)) ^ (2 * k)) :
    ∀ t : ℕ, t ≤ k → parityBinomSum n t ≤ (evalMatrix (k := t) a).rank := by
  classical
  obtain ⟨b, hb⟩ := avoiding_squares a ha
  intro t
  induction t using Nat.strong_induction_on with
  | ind t ih =>
    intro htk
    match t with
    | 0 =>
      have hle := eval_kernel_squarefree hk hn htk w a hF
      have hdef := finrank_range_add_map_ker_of_ker_le
        (evalMatrix (k := 0) a).mulVecLin (squarefreeRestrict K n 0) hle
      rw [finrank_range_squarefreeRestrict, Nat.choose_zero_right] at hdef
      change 1 ≤ finrank K (evalMatrix (k := 0) a).mulVecLin.range
      omega
    | 1 =>
      have hle := eval_kernel_squarefree hk hn htk w a hF
      have hdef := finrank_range_add_map_ker_of_ker_le
        (evalMatrix (k := 1) a).mulVecLin (squarefreeRestrict K n 1) hle
      rw [finrank_range_squarefreeRestrict, Nat.choose_one_right] at hdef
      change n ≤ finrank K (evalMatrix (k := 1) a).mulVecLin.range
      omega
    | t + 2 =>
      let Q : Matrix (ExpDeg n (t + 2)) (ExpDeg n t) K :=
        fun β α => ∑ i : Fin n, if addSquareDegree i α = β then b i else 0
      let qVal : S → K := fun j => ∑ i : Fin n, a j i ^ 2 * b i
      let D : Matrix S S K := Matrix.diagonal qVal
      have hD : IsUnit D.det := by
        rw [isUnit_iff_ne_zero, Matrix.det_diagonal, Finset.prod_ne_zero_iff]
        exact fun j _ => hb j
      have hle := eval_kernel_squarefree hk hn htk w a hF
      have hQ : Q.mulVecLin.range ≤ (squarefreeRestrict K n (t + 2)).ker := by
        rintro _ ⟨u, rfl⟩
        rw [LinearMap.mem_ker]
        funext ⟨β, hβ⟩
        simp only [squarefreeRestrict, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVecLin_apply,
          Matrix.mulVec, dotProduct, Pi.zero_apply]
        refine Finset.sum_eq_zero fun α _ => ?_
        have hzero : Q β α = 0 := by
          refine Finset.sum_eq_zero fun i _ => ?_
          have hne : addSquareDegree i α ≠ β := fun heq =>
            not_isSquarefreeExp_addSquareDegree i α (heq ▸ hβ)
          simp [hne]
        rw [hzero, zero_mul]
      have hEQ : evalMatrix (k := t + 2) a * Q = D * evalMatrix (k := t) a := by
        ext j α
        rw [Matrix.mul_apply, Matrix.mul_apply]
        simp only [Q, D, Matrix.diagonal_apply, ite_mul, zero_mul,
          Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte, qVal]
        have hswap :
            (∑ β : ExpDeg n (t + 2),
              evalMatrix (k := t + 2) a j β * ∑ i : Fin n, if addSquareDegree i α = β then b i else 0) =
              ∑ i : Fin n, evalMatrix (k := t + 2) a j (addSquareDegree i α) * b i := by
          simp_rw [Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => ?_
          simp [mul_ite]
        rw [hswap, Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ => ?_
        have hadd2 :
            evalMatrix (k := t + 2) a j (addSquareDegree i α) =
              a j i ^ 2 * evalMatrix (k := t) a j α := by
          unfold evalMatrix
          simp only [addSquareDegree, pow_add, prod_mul_distrib]
          have hs : (∏ i' : Fin n, a j i' ^ (if i' = i then 2 else 0)) = a j i ^ 2 := by
            simp
          rw [hs]
          ring
        rw [hadd2]
        ring
      have hstep := evaluation_step_of_ker_le (squarefreeRestrict K n (t + 2))
        (evalMatrix (k := t + 2) a) (evalMatrix (k := t) a) Q D hD hle hQ hEQ
      rw [finrank_range_squarefreeRestrict] at hstep
      have hprev := ih t (by omega) (by omega)
      simp only [parityBinomSum]
      omega

/-- A square in the apolar ideal forces the corresponding weighted moment to vanish. -/
private lemma square_moment_zero {K : Type*} [Field K] [CharZero K]
    {S : Type*} [Fintype S] {n k : ℕ} (hk : 1 ≤ k)
    (w : S → K) (a : S → Fin n → K)
    (hF : esymm (Fin n) K (2*k+1) = ∑ j, C (w j) * linearForm (a j)^(2*k+1))
    (α : ExpDeg n k) (β : ExpDeg n (k-1)) (i : Fin n) :
    (∑ j, evalMatrix a j α * w j * (a j i ^ 2 * evalMatrix a j β)) = 0 := by
  classical
  let γ : Fin n →₀ ℕ := expDegToFinsupp α + expDegToFinsupp β + Finsupp.single i 2
  have hdeg : (∑ l : Fin n, γ l) = 2*k+1 := by
    simp only [γ, Finsupp.add_apply, sum_add_distrib, expDegToFinsupp_apply, α.2, β.2]
    simp only [Finsupp.single_apply, sum_ite_eq, mem_univ, ite_true]
    omega
  have hnsf : ¬ ∀ l : Fin n, γ l ≤ 1 := by
    intro h
    have := h i
    simp only [γ, Finsupp.add_apply, Finsupp.single_eq_same] at this
    omega
  have hzero : (esymm (Fin n) K (2*k+1)).coeff γ = 0 := by
    simp only [coeff_esymm_eq, hnsf, and_false, ite_false]
  have hprod (j : S) : (∏ l : Fin n, a j l ^ γ l) =
      evalMatrix a j α * (a j i ^ 2 * evalMatrix a j β) := by
    simp only [γ, Finsupp.add_apply, expDegToFinsupp_apply, pow_add,
      prod_mul_distrib, evalMatrix]
    have hs : (∏ l : Fin n, a j l ^ (Finsupp.single i 2) l) = a j i ^ 2 := by
      simp [Finsupp.single_apply]
    rw [hs]
    ring
  have ht (j : S) : (∏ l : Fin n, ((γ l).factorial : K)) *
      (C (w j) * linearForm (a j)^(2*k+1)).coeff γ =
        ((2*k+1).factorial : K) *
          (evalMatrix a j α * w j * (a j i ^ 2 * evalMatrix a j β)) := by
    rw [coeff_C_mul, ← mul_assoc, mul_comm _ (w j), mul_assoc,
      factorial_mul_coeff_linearForm_pow (a j) (2*k+1) γ hdeg, hprod]
    ring
  rw [hF, coeff_sum] at hzero
  have hh := congrArg (fun x : K => (∏ l : Fin n, ((γ l).factorial : K)) * x) hzero
  rw [mul_sum] at hh
  simp_rw [ht, ← mul_sum] at hh
  exact (mul_eq_zero.mp (by simpa using hh)).resolve_left
    (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _))

private lemma odd_evaluation_bound {K : Type*} [Field K] [CharZero K]
    {S : Type*} [Fintype S] [DecidableEq S] {n k : ℕ} (hk : 1 ≤ k)
    (w : S → K) (a : S → Fin n → K) (hw : ∀ j, w j ≠ 0)
    (ha : ∀ j, ∃ i, a j i ≠ 0)
    (hF : esymm (Fin n) K (2*k+1) = ∑ j, C (w j) * linearForm (a j)^(2*k+1)) :
    (evalMatrix (k := k) a).rank + (evalMatrix (k := k-1) a).rank ≤ Fintype.card S := by
  classical
  obtain ⟨b, hb⟩ := avoiding_squares a ha
  let q : S → K := fun j => ∑ i, a j i ^ 2 * b i
  have hW : IsUnit (diagonal w).det := by
    rw [isUnit_iff_ne_zero, det_diagonal, prod_ne_zero_iff]
    exact fun j _ => hw j
  have hQ : IsUnit (diagonal q).det := by
    rw [isUnit_iff_ne_zero, det_diagonal, prod_ne_zero_iff]
    exact fun j _ => hb j
  have hz : ((evalMatrix (k := k) a).transpose * diagonal w) *
      (diagonal q * evalMatrix (k := k-1) a) = 0 := by
    ext α β
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.transpose_apply,
      Matrix.zero_apply, q, sum_mul, mul_sum]
    rw [sum_comm]
    apply sum_eq_zero
    intro i _
    have h := square_moment_zero hk w a hF α β i
    calc
      _ = (∑ j, evalMatrix a j α * w j * (a j i ^ 2 * evalMatrix a j β)) * b i := by
        rw [sum_mul]
        apply sum_congr rfl
        intro j _
        ring
      _ = 0 := by rw [h, zero_mul]
  have h := rank_mul_ge ((evalMatrix (k := k) a).transpose * diagonal w)
    (diagonal q * evalMatrix (k := k-1) a)
  rw [hz, Matrix.rank_zero, zero_add, rank_mul_eq_left_of_isUnit_det _ _ hW,
    rank_transpose, rank_mul_eq_right_of_isUnit_det _ _ hQ] at h
  exact h

private lemma parity_pair (n k : ℕ) :
    parityBinomSum n (k+1) + parityBinomSum n k = U_odd n (k+2) := by
  induction k with
  | zero => simp [parityBinomSum, U_odd, sum_range_succ, Nat.add_comm]
  | succ k ih =>
    rw [show k+1+1 = k+2 by omega, parityBinomSum]
    unfold U_odd at *
    rw [show k+1+2 = (k+2)+1 by omega, sum_range_succ]
    omega

/-- Sharp odd lower bound. With the imported convention, degree `2*k+1`
corresponds to `U_odd n (k+1)`. -/
public theorem waringRank_esymm_odd_ge {K : Type*} [Field K] [CharZero K]
    {k n r : ℕ} (hk : 1 ≤ k) (hn : 2*k+1 ≤ n)
    (h : HasWaringDecomp (2*k+1) r (esymm (Fin n) K (2*k+1))) :
    U_odd n (k+1) ≤ r := by
  classical
  obtain ⟨w, a, hF⟩ := h
  let P : Fin r → Prop := fun j => w j ≠ 0 ∧ ∃ i : Fin n, a j i ≠ 0
  let S := { j : Fin r // P j }
  let w' : S → K := fun j => w j.1
  let a' : S → Fin n → K := fun j => a j.1
  have hF' : esymm (Fin n) K (2 * k + 1) =
      ∑ j : S, C (w' j) * (linearForm (a' j)) ^ (2 * k + 1) := by
    rw [hF]
    change (∑ j : Fin r, C (w j) * (linearForm (a j)) ^ (2 * k + 1)) =
      ∑ j : S, C (w j.1) * (linearForm (a j.1)) ^ (2 * k + 1)
    symm
    rw [show (∑ j : S, C (w j.1) * (linearForm (a j.1)) ^ (2 * k + 1)) =
        ∑ j ∈ Finset.univ.filter P, C (w j) * (linearForm (a j)) ^ (2 * k + 1) from
      (Finset.sum_subtype (Finset.univ.filter P) (fun _ => by simp)
        (fun j => C (w j) * (linearForm (a j)) ^ (2 * k + 1))).symm]
    refine Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_
    have hnotP : ¬ P j := by simpa using hj
    by_cases hw : w j = 0
    · simp [hw]
    · have ha0 : ∀ i : Fin n, a j i = 0 := by
        intro i
        by_contra hne
        exact hnotP ⟨hw, i, hne⟩
      have hlin0 : linearForm (a j) = 0 := by
        unfold linearForm
        refine Finset.sum_eq_zero fun i _ => ?_
        simp [ha0 i]
      have h2k : 2 * k + 1 ≠ 0 := by omega
      rw [hlin0, zero_pow h2k, mul_zero]
  have hcardS : Fintype.card S ≤ r := by
    calc
      Fintype.card S ≤ Fintype.card (Fin r) := Fintype.card_subtype_le P
      _ = r := Fintype.card_fin r
  obtain ⟨v, hv⟩ := lower_even_decomposition hn w' a' hF'
  have h₁ := eval_parity_bound hk (by omega) v a' (fun j => j.2.2) hv k le_rfl
  have h₀ := eval_parity_bound hk (by omega) v a' (fun j => j.2.2) hv (k-1) (by omega)
  have hsum := odd_evaluation_bound hk w' a' (fun j => j.2.1) (fun j => j.2.2) hF'
  have hp : parityBinomSum n k + parityBinomSum n (k-1) = U_odd n (k+1) := by
    obtain ⟨t, rfl⟩ : ∃ t, k = t+1 := ⟨k-1, by omega⟩
    simpa using parity_pair n t
  omega

/-- Exact odd Waring rank, over every characteristic-zero field. -/
public theorem exact_waringRank_esymm_odd (K : Type*) [Field K] [CharZero K]
    {k n : ℕ} (hk : 1 ≤ k) (hn : 2*k+1 ≤ n) :
    ExactWaringRank (2*k+1) (U_odd n (k+1)) (esymm (Fin n) K (2*k+1)) := by
  refine ⟨?_, ?_⟩
  · simpa only [show 2*(k+1)-1 = 2*k+1 by omega] using
      hasWaringDecomp_esymm_odd_general K (k+1) n (by omega) (by omega)
  · intro r hr h
    exact (Nat.not_le_of_lt hr) (waringRank_esymm_odd_ge hk hn h)

/-- The sextic in seven variables has complex Waring rank 49. -/
public theorem exact_waringRank_esymm_six_seven :
    ExactWaringRank 6 49 (esymm (Fin 7) ℂ 6) := by
  convert exact_waringRank_esymm_even ℂ (k := 3) (n := 7) (by decide) (by decide) using 1
  decide +kernel

/-- The sextic in eight variables has complex Waring rank 72. -/
public theorem exact_waringRank_esymm_six_eight :
    ExactWaringRank 6 72 (esymm (Fin 8) ℂ 6) := by
  convert exact_waringRank_esymm_even ℂ (k := 3) (n := 8) (by decide) (by decide) using 1
  decide +kernel

/-- The septic in eight variables has complex Waring rank 93. -/
public theorem exact_waringRank_esymm_seven_eight :
    ExactWaringRank 7 93 (esymm (Fin 8) ℂ 7) := by
  convert exact_waringRank_esymm_odd ℂ (k := 3) (n := 8) (by decide) (by decide) using 1
  decide +kernel

/-- The octic in nine variables has complex Waring rank 200. -/
public theorem exact_waringRank_esymm_eight_nine :
    ExactWaringRank 8 200 (esymm (Fin 9) ℂ 8) := by
  convert exact_waringRank_esymm_even ℂ (k := 4) (n := 9) (by decide) (by decide) using 1
  decide +kernel

/-- The octic in ten variables has complex Waring rank 302. -/
public theorem exact_waringRank_esymm_eight_ten :
    ExactWaringRank 8 302 (esymm (Fin 10) ℂ 8) := by
  convert exact_waringRank_esymm_even ℂ (k := 4) (n := 10) (by decide) (by decide) using 1
  decide +kernel

end WaringEsymm4
