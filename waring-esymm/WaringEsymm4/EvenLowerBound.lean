module

public import WaringEsymm4.LowerBound
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

/-!
# Sharp all-even-degree Waring rank lower bound for `σ_{2k, n}`

We prove that over any field `K` of characteristic zero, for all `k ≥ 2` and `n ≥ 2 * k`,
`σ_{2k, n}` admits no weighted Waring decomposition of length strictly smaller than
`evenEsymmRank n k = Nat.choose n k + 2 * ∑ i ∈ Finset.range (k - 1), Nat.choose (n - 1) i`.

## Proof outline
1. **Middle radical inequality** (`rank_defect`, `weighted_middle`, `waring_middle`):
   for an active Waring decomposition of `F` of degree `2k` over `S` with nonzero weights `w`,
   the middle catalecticant `B = (2k)! • (Eᵀ · diag(w) · E)` satisfies
   `B.rank + finrank (ker B).map E = E.rank` and `B.rank + 2 * finrank (ker B).map E ≤ |S|`.
2. **Kernel inclusion below the middle** (`ker_evalMatrix_le_ker_squarefreeRestrict`):
   for every `t ≤ k`, multiplying any putative linear relation among degree-`t` monomial
   evaluations by a complementary squarefree monomial of degree `k - t` produces a relation
   in `ker E_k ≤ ker B`, forcing all squarefree coefficients to vanish.
3. **Avoiding-squares recursion** (`avoiding_squares`, `evaluation_step_of_ker_le`,
   `parityBinomSum_le_rank_evalMatrix`): since `K` is infinite (characteristic zero), there is
   a linear combination `q = ∑ b_i x_i^2` of the apolar squares nonvanishing at all active points.
   Multiplication by `q` maps `E_{t}` injectively into the non-squarefree evaluation space
   in degree `t + 2`, giving `Nat.choose n (t + 2) + E_t.rank ≤ E_{t+2}.rank`.
   Induction yields `parityBinomSum n t ≤ E_t.rank` for all `t ≤ k`, and combining `t = k`
   with `waring_middle` and `rank_defect` proves `evenEsymmRank n k ≤ r`.
-/

@[expose] public section

namespace WaringEsymm4

open Finset Matrix LinearMap Module MvPolynomial

/-! ### Abstract linear-algebra lemmas for weighted middle factorizations -/

section AbstractRank

variable {K I J S : Type*} [Field K] [Fintype I] [Fintype S]

/-- Rank-defect identity for a matrix product `A * E`:
`(A * E).rank + finrank K (((A * E).mulVecLin.ker).map E.mulVecLin) = E.rank`. -/
theorem rank_defect (A : Matrix J S K) (E : Matrix S I K) :
    (A * E).rank + finrank K (((A * E).mulVecLin.ker).map E.mulVecLin) = E.rank := by
  have h := (A.mulVecLin.domRestrict E.mulVecLin.range).finrank_range_add_finrank_ker
  rw [range_domRestrict, ← Submodule.finrank_map_subtype_eq _ (ker _), ker_domRestrict,
    Submodule.map_comap_subtype] at h
  rw [Matrix.rank, Matrix.mulVecLin_mul, LinearMap.range_comp, LinearMap.ker_comp,
    Submodule.map_comap_eq]
  exact h

/-- Symmetric-like middle factorization inequality: for any invertible `D`,
`(Eᵀ * D * E).rank + 2 * finrank K (((Eᵀ * D * E).mulVecLin.ker).map E.mulVecLin) ≤ |S|`. -/
theorem weighted_middle (E : Matrix S I K) (D : Matrix S S K) [DecidableEq S]
    (hD : IsUnit D.det) :
    (Eᵀ * D * E).rank +
      2 * finrank K (((Eᵀ * D * E).mulVecLin.ker).map E.mulVecLin) ≤ Fintype.card S := by
  have h := Matrix.rank_mul_ge (Eᵀ * D) E
  rw [rank_mul_eq_left_of_isUnit_det _ _ hD, rank_transpose] at h
  have e := rank_defect (Eᵀ * D) E
  omega

/-- Waring specialization of `weighted_middle`: for nonzero weights `w : S → K`,
`B.rank + 2 * finrank K (B.mulVecLin.ker.map (evalMatrix a).mulVecLin) ≤ |S|`. -/
theorem waring_middle [CharZero K] {n k : ℕ} [DecidableEq S]
    (w : S → K) (a : S → Fin n → K) (hw : ∀ j, w j ≠ 0) :
    let B := catalecticantMatrix K k (∑ j, MvPolynomial.C (w j) * linearForm (a j) ^ (2 * k))
    B.rank + 2 * finrank K (B.mulVecLin.ker.map (evalMatrix (k := k) a).mulVecLin)
      ≤ Fintype.card S := by
  dsimp only
  rw [catalecticantMatrix_waringSum, ← Matrix.smul_mul, ← Matrix.mul_smul, ← Matrix.diagonal_smul]
  apply weighted_middle
  rw [isUnit_iff_ne_zero, Matrix.det_diagonal, Finset.prod_ne_zero_iff]
  exact fun j _ => mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)) (hw j)

/-- Rank-defect identity from kernel inclusion alone: if `ker E ≤ ker R`, then
`finrank (range R) + finrank ((ker R).map E) = finrank (range E)`. -/
theorem finrank_range_add_map_ker_of_ker_le {V U W : Type*}
    [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup U] [Module K U]
    [AddCommGroup W] [Module K W]
    (E : V →ₗ[K] U) (R : V →ₗ[K] W) (hle : LinearMap.ker E ≤ LinearMap.ker R) :
    finrank K (LinearMap.range R) + finrank K ((LinearMap.ker R).map E) =
      finrank K (LinearMap.range E) := by
  have hE := LinearMap.finrank_range_add_finrank_ker E
  have hR := LinearMap.finrank_range_add_finrank_ker R
  have hdom := (E.domRestrict (LinearMap.ker R)).finrank_range_add_finrank_ker
  rw [range_domRestrict] at hdom
  have hker_dom :
      finrank K (LinearMap.ker (E.domRestrict (LinearMap.ker R))) = finrank K (LinearMap.ker E) := by
    rw [← Submodule.finrank_map_subtype_eq (LinearMap.ker R)
      (LinearMap.ker (E.domRestrict (LinearMap.ker R))), ker_domRestrict,
      Submodule.map_comap_subtype, inf_eq_right.2 hle]
  omega

/-- Evaluation step from kernel inclusion: if `ker E ≤ ker R`, `range Q ≤ ker R`,
`E * Q = D * F` with `IsUnit D.det`, then `finrank (range R) + F.rank ≤ E.rank`. -/
theorem evaluation_step_of_ker_le {L W : Type*} [Fintype L] [DecidableEq S]
    [AddCommGroup W] [Module K W]
    (R : (I → K) →ₗ[K] W) (E : Matrix S I K) (F : Matrix S L K)
    (Q : Matrix I L K) (D : Matrix S S K) (hD : IsUnit D.det)
    (hle : E.mulVecLin.ker ≤ R.ker)
    (hQ : Q.mulVecLin.range ≤ R.ker)
    (he : E * Q = D * F) :
    finrank K R.range + F.rank ≤ E.rank := by
  have hdef := finrank_range_add_map_ker_of_ker_le E.mulVecLin R hle
  have hstep : F.rank ≤ finrank K (R.ker.map E.mulVecLin) := by
    rw [← Matrix.rank_mul_eq_right_of_isUnit_det D F hD, ← he, Matrix.rank,
      Matrix.mulVecLin_mul, LinearMap.range_comp]
    exact Submodule.finrank_mono (Submodule.map_mono hQ)
  change finrank K R.range + F.rank ≤ finrank K E.mulVecLin.range
  omega

/-- Over an infinite field, given finitely many nonzero rows `a i`, there exists a linear
combination `∑ j, a i j ^ 2 * t j` of coordinate squares nonvanishing on every row. -/
theorem avoiding_squares [Infinite K] (a : Matrix S I K) (ha : ∀ i, ∃ j, a i j ≠ 0) :
    ∃ t : I → K, ∀ i, (∑ j, a i j ^ 2 * t j) ≠ 0 := by
  let B : Matrix S I K := fun i j => a i j ^ 2
  refine Module.Dual.exists_forall_ne_zero_of_forall_exists
    (fun i => (LinearMap.proj i).comp B.mulVecLin) ?_
  classical
  intro i
  obtain ⟨j, hj⟩ := ha i
  refine ⟨Pi.single j 1, ?_⟩
  rw [LinearMap.comp_apply, Matrix.mulVecLin_apply, Matrix.mulVec_single_one]
  exact pow_ne_zero 2 hj

end AbstractRank

/-! ### Squarefree restriction and avoiding-squares recursion for `σ_{2k, n}` -/

/-- Number of squarefree degree-`t` exponent tuples in `n` variables equals `Nat.choose n t`
(for all `t : ℕ`, including `t = 0`). -/
lemma card_squarefreeExp (n t : ℕ) :
    Fintype.card { α : ExpDeg n t // isSquarefreeExp α } = Nat.choose n t := by
  rcases t with _ | t
  · rw [Nat.choose_zero_right, Fintype.card_eq_one_iff]
    refine ⟨⟨⟨fun _ => ⟨0, Nat.succ_pos 0⟩, by simp⟩, fun _ => by simp⟩, ?_⟩
    rintro ⟨⟨α, hα⟩, _⟩
    apply Subtype.ext
    apply Subtype.ext
    funext i
    apply Fin.ext
    have hi : (α i : ℕ) < 1 := (α i).2
    omega
  · rw [Fintype.card_congr (squarefreeExpEquivKSub (Nat.succ_pos t)), card_kSub]

/-- Restriction linear map sending `v : ExpDeg n t → K` to its values on squarefree tuples. -/
def squarefreeRestrict (K : Type*) [CommSemiring K] (n t : ℕ) :
    (ExpDeg n t → K) →ₗ[K] ({ α : ExpDeg n t // isSquarefreeExp α } → K) where
  toFun v α := v α.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

lemma finrank_range_squarefreeRestrict (K : Type*) [Field K] (n t : ℕ) :
    finrank K (LinearMap.range (squarefreeRestrict K n t)) = Nat.choose n t := by
  classical
  have hsurj : Function.Surjective (squarefreeRestrict K n t) := by
    intro g
    refine ⟨fun α => if h : isSquarefreeExp α then g ⟨α, h⟩ else 0, ?_⟩
    funext α
    simp [squarefreeRestrict, α.2]
  rw [LinearMap.range_eq_top.2 hsurj, finrank_top, Module.finrank_pi, card_squarefreeExp]

/-- Add the indicator of a subset `U` of size `k - t` to a degree-`t` exponent tuple. -/
private def liftExpDeg {n t k : ℕ} (htk : t ≤ k) (U : Finset (Fin n)) (hU : U.card = k - t)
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

private lemma liftExpDeg_injective {n t k : ℕ} (htk : t ≤ k) (U : Finset (Fin n))
    (hU : U.card = k - t) :
    Function.Injective (liftExpDeg htk U hU) := by
  intro α₁ α₂ h
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hi := congrArg (fun γ : ExpDeg n k => (γ.1 i : ℕ)) h
  simp only [liftExpDeg] at hi
  omega

/-- Add `2 * e_i` to a degree-`t` exponent tuple, yielding a non-squarefree degree-`(t + 2)` tuple. -/
private def addTwoExp {n t : ℕ} (i : Fin n) (α : ExpDeg n t) : ExpDeg n (t + 2) :=
  ⟨fun j => ⟨(α.1 j : ℕ) + if j = i then 2 else 0, by
      have hα : (α.1 j : ℕ) ≤ t := by
        have := Finset.single_le_sum (f := fun j' : Fin n => (α.1 j' : ℕ))
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
        omega
      split_ifs <;> omega⟩, by
    change (∑ j : Fin n, ((α.1 j : ℕ) + if j = i then 2 else 0)) = t + 2
    rw [Finset.sum_add_distrib, α.2]
    simp⟩

private lemma not_isSquarefreeExp_addTwoExp {n t : ℕ} (i : Fin n) (α : ExpDeg n t) :
    ¬ isSquarefreeExp (addTwoExp i α) := by
  intro h
  have hi := h i
  change (α.1 i : ℕ) + (if i = i then 2 else 0) ≤ 1 at hi
  simp at hi

/-- For any active decomposition of `σ_{2k, n}` and any `t ≤ k`, the degree-`t` evaluation
matrix has kernel contained in the kernel of `squarefreeRestrict`. -/
private lemma ker_evalMatrix_le_ker_squarefreeRestrict {K : Type*} [Field K] [CharZero K]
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
  -- Choose a disjoint (k - t)-subset U of Fin n \ supp(α₀).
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
  -- Push v forward along liftExpDeg htk U hUcard into degree k.
  let lift := liftExpDeg htk U hUcard
  let u : ExpDeg n k → K := fun β => ∑ α : ExpDeg n t, if lift α = β then v α else 0
  -- First show u ∈ ker (evalMatrix (k := k) a).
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
      unfold evalMatrix
      have hsplit :
          (∏ i : Fin n, a j i ^ ((lift α).1 i : ℕ)) =
            (∏ i : Fin n, a j i ^ (if i ∈ U then 1 else 0)) *
              (∏ i : Fin n, a j i ^ (α.1 i : ℕ)) := by
        rw [← Finset.prod_mul_distrib]
        refine Finset.prod_congr rfl fun i _ => ?_
        simp only [lift, liftExpDeg, pow_add, mul_comm]
      rw [hsplit]
      congr 1
      rw [← Finset.prod_subset (Finset.subset_univ U)]
      · refine Finset.prod_congr rfl fun i hi => by simp [hi]
      · intro i _ hi; simp [hi]
    simp_rw [hlift_eval, mul_assoc, ← Finset.mul_sum]
    have hj := congrFun hv j
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply] at hj
    rw [hj, mul_zero]
  -- Hence u ∈ ker (catalecticantMatrix K k σ_{2k, n}).
  have hu_kerC : u ∈ (catalecticantMatrix K k (esymm (Fin n) K (2 * k))).mulVecLin.ker := by
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, hF, catalecticantMatrix_waringSum,
      Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hu_kerE,
      Matrix.mulVec_zero, Matrix.mulVec_zero, smul_zero]
  -- Since lift α₀ is squarefree, u (lift α₀) = 0; injectivity extracts v α₀ = 0.
  have hsf_lift : isSquarefreeExp (lift α₀) := by
    intro i
    simp only [lift, liftExpDeg]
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
    simp only [u]
    rw [Finset.sum_eq_single α₀]
    · simp
    · intro α _ hne
      have hne' : lift α ≠ lift α₀ := fun heq => hne (liftExpDeg_injective htk U hUcard heq)
      simp [hne']
    · intro habs; exact (habs (Finset.mem_univ α₀)).elim
  rw [← hu_eq, hu_zero]

/-- Induction along the parity ladder: for an active decomposition of `σ_{2k, n}` over a
characteristic-zero field, `parityBinomSum n t ≤ (evalMatrix (k := t) a).rank` for all `t ≤ k`. -/
private lemma parityBinomSum_le_rank_evalMatrix {K : Type*} [Field K] [CharZero K]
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
      have hle := ker_evalMatrix_le_ker_squarefreeRestrict hk hn htk w a hF
      have hdef := finrank_range_add_map_ker_of_ker_le
        (evalMatrix (k := 0) a).mulVecLin (squarefreeRestrict K n 0) hle
      rw [finrank_range_squarefreeRestrict, Nat.choose_zero_right] at hdef
      change 1 ≤ finrank K (evalMatrix (k := 0) a).mulVecLin.range
      omega
    | 1 =>
      have hle := ker_evalMatrix_le_ker_squarefreeRestrict hk hn htk w a hF
      have hdef := finrank_range_add_map_ker_of_ker_le
        (evalMatrix (k := 1) a).mulVecLin (squarefreeRestrict K n 1) hle
      rw [finrank_range_squarefreeRestrict, Nat.choose_one_right] at hdef
      change n ≤ finrank K (evalMatrix (k := 1) a).mulVecLin.range
      omega
    | t + 2 =>
      let Q : Matrix (ExpDeg n (t + 2)) (ExpDeg n t) K :=
        fun β α => ∑ i : Fin n, if addTwoExp i α = β then b i else 0
      let qVal : S → K := fun j => ∑ i : Fin n, a j i ^ 2 * b i
      let D : Matrix S S K := Matrix.diagonal qVal
      have hD : IsUnit D.det := by
        rw [isUnit_iff_ne_zero, Matrix.det_diagonal, Finset.prod_ne_zero_iff]
        exact fun j _ => hb j
      have hle := ker_evalMatrix_le_ker_squarefreeRestrict hk hn htk w a hF
      have hQ : Q.mulVecLin.range ≤ (squarefreeRestrict K n (t + 2)).ker := by
        rintro _ ⟨u, rfl⟩
        rw [LinearMap.mem_ker]
        funext ⟨β, hβ⟩
        simp only [squarefreeRestrict, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVecLin_apply,
          Matrix.mulVec, dotProduct, Pi.zero_apply]
        refine Finset.sum_eq_zero fun α _ => ?_
        have hzero : Q β α = 0 := by
          refine Finset.sum_eq_zero fun i _ => ?_
          have hne : addTwoExp i α ≠ β := fun heq =>
            not_isSquarefreeExp_addTwoExp i α (heq ▸ hβ)
          simp [hne]
        rw [hzero, zero_mul]
      have hEQ : evalMatrix (k := t + 2) a * Q = D * evalMatrix (k := t) a := by
        ext j α
        rw [Matrix.mul_apply, Matrix.mul_apply]
        simp only [Q, D, Matrix.diagonal_apply, ite_mul, zero_mul,
          Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte, qVal]
        have hswap :
            (∑ β : ExpDeg n (t + 2),
              evalMatrix (k := t + 2) a j β * ∑ i : Fin n, if addTwoExp i α = β then b i else 0) =
              ∑ i : Fin n, evalMatrix (k := t + 2) a j (addTwoExp i α) * b i := by
          simp_rw [Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => ?_
          simp [mul_ite]
        rw [hswap, Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ => ?_
        have hadd2 :
            evalMatrix (k := t + 2) a j (addTwoExp i α) =
              a j i ^ 2 * evalMatrix (k := t) a j α := by
          unfold evalMatrix
          rw [← Finset.mul_prod_erase Finset.univ (fun i' => a j i' ^ ((addTwoExp i α).1 i' : ℕ))
              (Finset.mem_univ i),
            ← Finset.mul_prod_erase Finset.univ (fun i' => a j i' ^ (α.1 i' : ℕ))
              (Finset.mem_univ i)]
          have hrest :
              (∏ i' ∈ Finset.univ.erase i, a j i' ^ ((addTwoExp i α).1 i' : ℕ)) =
                ∏ i' ∈ Finset.univ.erase i, a j i' ^ (α.1 i' : ℕ) := by
            refine Finset.prod_congr rfl fun i' hi' => ?_
            have hne : i' ≠ i := (Finset.mem_erase.1 hi').1
            simp [addTwoExp, hne]
          rw [hrest]
          simp only [addTwoExp, ↓reduceIte, pow_add]
          ring
        rw [hadd2]
        ring
      have hstep := evaluation_step_of_ker_le (squarefreeRestrict K n (t + 2))
        (evalMatrix (k := t + 2) a) (evalMatrix (k := t) a) Q D hD hle hQ hEQ
      rw [finrank_range_squarefreeRestrict] at hstep
      have hprev := ih t (by omega) (by omega)
      simp only [parityBinomSum]
      omega

/-- Sharp all-even-degree lower bound: over any field `K` of characteristic zero, for all
`k ≥ 2` and `n ≥ 2 * k`, `σ_{2k, n}` admits no weighted Waring decomposition of length
strictly less than `evenEsymmRank n k`. -/
theorem not_hasWaringDecomp_esymm_even_sharp {K : Type*} [Field K] [CharZero K]
    {k n r : ℕ} (hk : 2 ≤ k) (hn : 2 * k ≤ n) (hr : r < evenEsymmRank n k) :
    ¬ HasWaringDecomp (2 * k) r (esymm (Fin n) K (2 * k)) := by
  classical
  rintro ⟨w, a, hF⟩
  -- Restrict to active summands (nonzero weight and nonzero linear form).
  let P : Fin r → Prop := fun j => w j ≠ 0 ∧ ∃ i : Fin n, a j i ≠ 0
  let S := { j : Fin r // P j }
  let w' : S → K := fun j => w j.1
  let a' : S → Fin n → K := fun j => a j.1
  have hF' : esymm (Fin n) K (2 * k) =
      ∑ j : S, C (w' j) * (linearForm (a' j)) ^ (2 * k) := by
    rw [hF]
    change (∑ j : Fin r, C (w j) * (linearForm (a j)) ^ (2 * k)) =
      ∑ j : S, C (w j.1) * (linearForm (a j.1)) ^ (2 * k)
    symm
    rw [show (∑ j : S, C (w j.1) * (linearForm (a j.1)) ^ (2 * k)) =
        ∑ j ∈ Finset.univ.filter P, C (w j) * (linearForm (a j)) ^ (2 * k) from
      (Finset.sum_subtype (Finset.univ.filter P) (fun _ => by simp)
        (fun j => C (w j) * (linearForm (a j)) ^ (2 * k))).symm]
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
      have h2k : 2 * k ≠ 0 := by omega
      rw [hlin0, zero_pow h2k, mul_zero]
  have hcardS : Fintype.card S ≤ r := by
    calc
      Fintype.card S ≤ Fintype.card (Fin r) := Fintype.card_subtype_le P
      _ = r := Fintype.card_fin r
  -- Apply waring_middle + rank_defect + parityBinomSum_le_rank_evalMatrix.
  set E := evalMatrix (k := k) a'
  set B := catalecticantMatrix K k (∑ j : S, C (w' j) * (linearForm (a' j)) ^ (2 * k))
  have hmid := waring_middle (K := K) (k := k) w' a' (fun j => j.2.1)
  dsimp only at hmid
  change B.rank + 2 * finrank K (B.mulVecLin.ker.map E.mulVecLin) ≤ Fintype.card S at hmid
  have hA : B = (Eᵀ * (((2 * k).factorial : K) • Matrix.diagonal w')) * E := by
    show catalecticantMatrix K k (∑ j : S, C (w' j) * (linearForm (a' j)) ^ (2 * k)) = _
    rw [catalecticantMatrix_waringSum, ← Matrix.smul_mul, ← Matrix.mul_smul]
  have hdef := rank_defect (Eᵀ * (((2 * k).factorial : K) • Matrix.diagonal w')) E
  rw [← hA] at hdef
  have hrankB : B.rank = Nat.choose n k := by
    change finrank K B.mulVecLin.range = Nat.choose n k
    have hBeq : B = catalecticantMatrix K k (esymm (Fin n) K (2 * k)) := by
      simp only [B, ← hF']
    rw [hBeq]
    exact finrank_range_catalecticant_esymm (by omega) hn
  have hrankE : parityBinomSum n k ≤ E.rank :=
    parityBinomSum_le_rank_evalMatrix (by omega) hn w' a' (fun j => j.2.2) hF' k le_rfl
  have hPk : parityBinomSum n k = Nat.choose n k + parityBinomSum n (k - 2) := by
    obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k - 2, by omega⟩
    simp [parityBinomSum]
  have hrank_eq : evenEsymmRank n k = Nat.choose n k + 2 * parityBinomSum n (k - 2) :=
    evenEsymmRank_eq_choose_add_two_mul_parity hk (by omega)
  omega

end WaringEsymm4
