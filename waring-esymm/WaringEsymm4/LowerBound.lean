module

public import WaringEsymm4.Basic
public import WaringEsymm4.KneserDisjointness
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic.Ring

/-!
# Even-degree Waring rank lower bound for elementary symmetric polynomials

We prove the baseline `+2` lower bound (`not_hasWaringDecomp_esymm_even`, superseded by
the sharp all-even lower bound in `WaringEsymm4/EvenLowerBound.lean`): over any field `K` of characteristic
zero, for all `k ≥ 2` and `n ≥ 2 * k`, the elementary symmetric polynomial `σ_{2k, n}` admits
no weighted Waring decomposition of length `≤ Nat.choose n k + 1`.

## Proof outline
1. Define the middle catalecticant matrix `C_F` indexed by degree-`k` exponent tuples
   `ExpDeg n k`, with entries `(C_F)_{α, β} = (∏ i, (α i + β i)!) * F.coeff (α + β)`.
2. For `F = σ_{2k, n}`, `C_F` vanishes outside the squarefree `k`-subset block, where it
   coincides with the Kneser disjointness matrix `D_{n, k}`. By
   `kneserDisjointMatrix_mulVec_eq_zero`, `ker C_F` is the space of vectors supported on
   non-squarefree degree-`k` monomials (in particular containing every pure power `e_{k·δ_i}`
   for `k ≥ 2`), and `rank C_F = Nat.choose n k`.
3. Any `r`-term Waring decomposition (`r ≤ Nat.choose n k + 1`), after dropping zero-weight
   or zero-form summands to a subtype `S`, gives `C_F = (2k)! • (Eᵀ · diag(w) · E)`.
   If `rank E > Nat.choose n k`, then `rank E = |S| = Nat.choose n k + 1`, so `E` is surjective,
   `Eᵀ` is injective, and `rank C_F = |S| = Nat.choose n k + 1`, contradiction.
   Hence `rank E ≤ Nat.choose n k = rank C_F`, so `ker E = ker C_F`, forcing `a_{j, i}^k = 0`
   for every `j ∈ S` and every coordinate `i`, contradicting `a_j ≠ 0` (or `S = ∅`, contradicting
   `σ_{2k, n} ≠ 0`).
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial

/-- Degree-`k` exponent tuples in `n` variables, stored with bounded entries so `Fintype`
and `DecidableEq` are automatic. -/
abbrev ExpDeg (n k : ℕ) :=
  { α : Fin n → Fin (k + 1) // ∑ i : Fin n, (α i : ℕ) = k }

/-- Convert a degree-`k` exponent tuple to a `Finsupp`. -/
noncomputable def expDegToFinsupp {n k : ℕ} (α : ExpDeg n k) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => (α.1 i : ℕ))

lemma expDegToFinsupp_apply {n k : ℕ} (α : ExpDeg n k) (i : Fin n) :
    expDegToFinsupp α i = (α.1 i : ℕ) := rfl

/-- Predicate asserting that an exponent tuple is squarefree (every coordinate is `0` or `1`). -/
def isSquarefreeExp {n k : ℕ} (α : ExpDeg n k) : Prop :=
  ∀ i : Fin n, (α.1 i : ℕ) ≤ 1

instance instDecidablePredIsSquarefreeExp (n k : ℕ) :
    DecidablePred (@isSquarefreeExp n k) := fun _ =>
  Fintype.decidableForallFintype

/-- Equivalence between squarefree degree-`k` exponent tuples and `k`-subsets of `Fin n`
(for `k ≥ 1`). -/
def squarefreeExpEquivKSub {n k : ℕ} (hk : 1 ≤ k) :
    { α : ExpDeg n k // isSquarefreeExp α } ≃ KSub n k where
  toFun α :=
    ⟨Finset.univ.filter (fun i : Fin n => (α.1.1 i : ℕ) = 1), by
      have hsum : (∑ i : Fin n, (α.1.1 i : ℕ)) =
          (Finset.univ.filter (fun i : Fin n => (α.1.1 i : ℕ) = 1)).card := by
        rw [Finset.card_eq_sum_ones, Finset.sum_filter]
        refine Finset.sum_congr rfl fun i _ => ?_
        have hle := α.2 i
        by_cases h1 : (α.1.1 i : ℕ) = 1
        · simp [h1]
        · have h0 : (α.1.1 i : ℕ) = 0 := by omega
          simp [h0]
      rw [← hsum, α.1.2]⟩
  invFun s :=
    ⟨⟨fun i => if i ∈ s.1 then ⟨1, by omega⟩ else ⟨0, Nat.succ_pos k⟩, by
        have h : ∀ i : Fin n,
            Fin.val (if i ∈ s.1 then (⟨1, by omega⟩ : Fin (k + 1)) else ⟨0, Nat.succ_pos k⟩) =
              if i ∈ s.1 then 1 else 0 := fun i => by split_ifs <;> rfl
        simp_rw [h]
        rw [Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter]
        simpa using s.2⟩,
      fun i => by
        dsimp only
        split_ifs <;> simp⟩
  left_inv α := by
    apply Subtype.ext
    apply Subtype.ext
    funext i
    apply Fin.ext
    dsimp only
    have hle := α.2 i
    by_cases h1 : (α.1.1 i : ℕ) = 1
    · simp [h1]
    · have h0 : (α.1.1 i : ℕ) = 0 := by omega
      simp [h0]
  right_inv s := by
    apply Subtype.ext
    ext i
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases hi : i ∈ s.1 <;> simp [hi]

/-- Pure-power degree-`k` exponent tuple `k · δ_i`. -/
def purePowExp {n k : ℕ} (i : Fin n) : ExpDeg n k :=
  ⟨fun j => if j = i then ⟨k, Nat.lt_succ_self k⟩ else ⟨0, Nat.succ_pos k⟩, by
    have h : ∀ j : Fin n,
        Fin.val (if j = i then (⟨k, Nat.lt_succ_self k⟩ : Fin (k + 1)) else ⟨0, Nat.succ_pos k⟩) =
          if j = i then k else 0 := fun j => by split_ifs <;> rfl
    simp_rw [h]
    simp⟩

lemma not_isSquarefreeExp_purePowExp {n k : ℕ} (hk : 2 ≤ k) (i : Fin n) :
    ¬ isSquarefreeExp (purePowExp (n := n) (k := k) i) := by
  intro h
  have hi := h i
  simp [purePowExp] at hi
  omega

/-- The middle catalecticant matrix `C_F` of a polynomial `F` in degree `k`. -/
noncomputable def catalecticantMatrix (K : Type*) [CommSemiring K] {n : ℕ} (k : ℕ)
    (F : MvPolynomial (Fin n) K) : Matrix (ExpDeg n k) (ExpDeg n k) K :=
  fun α β =>
    (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
      F.coeff (expDegToFinsupp α + expDegToFinsupp β)

/-- On `σ_{2k, n}`, the middle catalecticant entry `(α, β)` is `1` iff `α + β` is squarefree,
and `0` otherwise. -/
lemma catalecticantMatrix_esymm (K : Type*) [CommSemiring K] {n k : ℕ}
    (α β : ExpDeg n k) :
    catalecticantMatrix K k (esymm (Fin n) K (2 * k)) α β =
      if ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  unfold catalecticantMatrix
  rw [coeff_esymm_eq]
  have hsum : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 2 * k := by
    rw [Finset.sum_add_distrib, α.2, β.2]; omega
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hsum, true_and]
  by_cases h : ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hprod1 : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) = 1 := by
      refine Finset.prod_eq_one fun i _ => ?_
      have hi := h i
      have hfac : ((α.1 i : ℕ) + (β.1 i : ℕ)).factorial = 1 := by
        rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hi with h0 | h1
        · simp [h0]
        · simp [h1]
      simp [hfac]
    simp [h, hprod1]
  · simp [h]

private lemma sum_subtype_eq_sum_filter {α M : Type*} [Fintype α] [AddCommMonoid M]
    (p : α → Prop) [DecidablePred p] (f : α → M) :
    (∑ x : { a : α // p a }, f x.1) = ∑ a ∈ Finset.univ.filter p, f a :=
  (Finset.sum_subtype (Finset.univ.filter p) (fun _ => by simp) f).symm

/-- For squarefree `α, β`, `∀ i, α i + β i ≤ 1` iff their corresponding `k`-subsets are disjoint. -/
private lemma add_le_one_iff_disjoint {n k : ℕ} (hk : 1 ≤ k)
    (α β : { γ : ExpDeg n k // isSquarefreeExp γ }) :
    (∀ i : Fin n, (α.1.1 i : ℕ) + (β.1.1 i : ℕ) ≤ 1) ↔
      Disjoint (squarefreeExpEquivKSub hk α).1 (squarefreeExpEquivKSub hk β).1 := by
  rw [Finset.disjoint_left]
  constructor
  · intro h i hiα hiβ
    have h1 : (α.1.1 i : ℕ) = 1 := (Finset.mem_filter.1 hiα).2
    have h2 : (β.1.1 i : ℕ) = 1 := (Finset.mem_filter.1 hiβ).2
    have hi := h i
    omega
  · intro h i
    have hα := α.2 i
    have hβ := β.2 i
    by_cases h1 : (α.1.1 i : ℕ) = 1
    · have hmem : i ∈ (squarefreeExpEquivKSub hk α).1 :=
        Finset.mem_filter.2 ⟨Finset.mem_univ _, h1⟩
      have hnot : i ∉ (squarefreeExpEquivKSub hk β).1 := h hmem
      have hne1 : (β.1.1 i : ℕ) ≠ 1 := fun h2 =>
        hnot (Finset.mem_filter.2 ⟨Finset.mem_univ _, h2⟩)
      omega
    · omega

/-- The kernel of the middle catalecticant of `σ_{2k, n}` consists precisely of vectors
supported on non-squarefree degree-`k` exponents. -/
theorem mem_ker_catalecticant_esymm {K : Type*} [Field K] [CharZero K]
    {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) (v : ExpDeg n k → K) :
    v ∈ LinearMap.ker (Matrix.mulVecLin (catalecticantMatrix K k (esymm (Fin n) K (2 * k)))) ↔
      ∀ α : ExpDeg n k, isSquarefreeExp α → v α = 0 := by
  classical
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply]
  constructor
  · intro hv
    let e := squarefreeExpEquivKSub (n := n) (k := k) hk
    let u : KSub n k → K := fun t => v (e.symm t).1
    have hu : (kneserDisjointMatrix K n k).mulVec u = 0 := by
      funext s
      have hs := congrFun hv (e.symm s).1
      simp only [Matrix.mulVec, dotProduct, Pi.zero_apply] at hs ⊢
      have hsplit :
          (∑ β : ExpDeg n k,
            catalecticantMatrix K k (esymm (Fin n) K (2 * k)) (e.symm s).1 β * v β) =
          ∑ β : { γ : ExpDeg n k // isSquarefreeExp γ },
            catalecticantMatrix K k (esymm (Fin n) K (2 * k)) (e.symm s).1 β.1 * v β.1 := by
        rw [sum_subtype_eq_sum_filter isSquarefreeExp
          (fun β => catalecticantMatrix K k (esymm (Fin n) K (2 * k)) (e.symm s).1 β * v β)]
        refine (Finset.sum_subset (Finset.subset_univ _) fun β _ hβ => ?_).symm
        have hns : ¬ isSquarefreeExp β := by simpa using hβ
        rw [catalecticantMatrix_esymm]
        have hnot : ¬ ∀ i : Fin n, ((e.symm s).1.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
          intro hall
          apply hns
          intro i
          have := hall i
          omega
        simp [hnot]
      rw [hsplit] at hs
      rw [← hs]
      refine Fintype.sum_equiv e.symm _ _ fun t => ?_
      rw [catalecticantMatrix_esymm, kneserDisjointMatrix]
      have hiff :
          (∀ i : Fin n, ((e.symm s).1.1 i : ℕ) + ((e.symm t).1.1 i : ℕ) ≤ 1) ↔
            Disjoint s.1 t.1 := by
        simpa [e] using add_le_one_iff_disjoint hk (e.symm s) (e.symm t)
      simp [hiff, u]
    have hu0 : u = 0 := kneserDisjointMatrix_mulVec_eq_zero hn u hu
    intro α hα
    have hval := congrFun hu0 (e ⟨α, hα⟩)
    change v (e.symm (e ⟨α, hα⟩)).1 = 0 at hval
    rw [Equiv.symm_apply_apply] at hval
    exact hval
  · intro hzero
    funext α
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply]
    refine Finset.sum_eq_zero fun β _ => ?_
    by_cases hβ : isSquarefreeExp β
    · rw [hzero β hβ, mul_zero]
    · rw [catalecticantMatrix_esymm]
      have hnot : ¬ ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
        intro hall
        apply hβ
        intro i
        have := hall i
        omega
      simp [hnot]

/-- The rank of the middle catalecticant of `σ_{2k, n}` is `Nat.choose n k`. -/
theorem finrank_range_catalecticant_esymm {K : Type*} [Field K] [CharZero K]
    {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    Module.finrank K
      (LinearMap.range (Matrix.mulVecLin (catalecticantMatrix K k (esymm (Fin n) K (2 * k))))) =
      Nat.choose n k := by
  classical
  set T := Matrix.mulVecLin (catalecticantMatrix K k (esymm (Fin n) K (2 * k)))
  let res : (ExpDeg n k → K) →ₗ[K] ({ α : ExpDeg n k // isSquarefreeExp α } → K) :=
    { toFun := fun v α => v α.1
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hker : LinearMap.ker T = LinearMap.ker res := by
    ext v
    rw [mem_ker_catalecticant_esymm hk hn, LinearMap.mem_ker]
    constructor
    · intro h; funext α; exact h α.1 α.2
    · intro h α hα; exact congrFun h ⟨α, hα⟩
  have hsurj : Function.Surjective res := by
    intro g
    refine ⟨fun α => if h : isSquarefreeExp α then g ⟨α, h⟩ else 0, ?_⟩
    funext α
    simp [res, α.2]
  have hrange_res : LinearMap.range res = ⊤ := LinearMap.range_eq_top.2 hsurj
  have h1 := LinearMap.finrank_range_add_finrank_ker T
  have h2 := LinearMap.finrank_range_add_finrank_ker res
  rw [hrange_res, finrank_top, Module.finrank_pi,
    Fintype.card_congr (squarefreeExpEquivKSub hk), card_kSub] at h2
  rw [hker] at h1
  omega

/-- Monomial evaluation matrix `E_{j, α} = ∏ i, a j i ^ α i`. -/
def evalMatrix {K : Type*} [CommSemiring K] {S : Type*} {n k : ℕ}
    (a : S → Fin n → K) : Matrix S (ExpDeg n k) K :=
  fun j α => ∏ i : Fin n, a j i ^ (α.1 i : ℕ)

/-- Factorization of the middle catalecticant of a Waring sum:
`C_F = (2k)! • (Eᵀ · diag(w) · E)`. -/
lemma catalecticantMatrix_waringSum {K : Type*} [CommSemiring K] {S : Type*} [Fintype S]
    [DecidableEq S] {n k : ℕ} (w : S → K) (a : S → Fin n → K) :
    catalecticantMatrix K k (∑ j : S, C (w j) * (linearForm (a j)) ^ (2 * k)) =
      ((2 * k).factorial : K) •
        ((evalMatrix (k := k) a).transpose * Matrix.diagonal w * evalMatrix (k := k) a) := by
  ext α β
  unfold catalecticantMatrix
  rw [coeff_sum, Finset.mul_sum]
  have hsum_deg :
      (∑ i : Fin n, (expDegToFinsupp α + expDegToFinsupp β) i) = 2 * k := by
    simp only [Finsupp.coe_add, Pi.add_apply, expDegToFinsupp_apply, Finset.sum_add_distrib,
      α.2, β.2]
    omega
  have hfac_eq :
      (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) =
        ∏ i : Fin n, (((expDegToFinsupp α + expDegToFinsupp β) i).factorial : K) := by
    refine Finset.prod_congr rfl fun i _ => ?_
    simp [expDegToFinsupp_apply]
  have hterm : ∀ j : S,
      (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
        (C (w j) * (linearForm (a j)) ^ (2 * k)).coeff (expDegToFinsupp α + expDegToFinsupp β) =
      ((2 * k).factorial : K) *
        (evalMatrix (k := k) a j α * w j * evalMatrix (k := k) a j β) := by
    intro j
    rw [coeff_C_mul, ← mul_assoc, mul_comm _ (w j), mul_assoc, hfac_eq,
      factorial_mul_coeff_linearForm_pow (a j) (2 * k) _ hsum_deg]
    have hprod :
        (∏ i : Fin n, a j i ^ (expDegToFinsupp α + expDegToFinsupp β) i) =
          evalMatrix (k := k) a j α * evalMatrix (k := k) a j β := by
      unfold evalMatrix
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun i _ => ?_
      simp only [Finsupp.coe_add, Pi.add_apply, expDegToFinsupp_apply, pow_add]
    rw [hprod]
    ring
  simp_rw [hterm, ← Finset.mul_sum]
  simp only [Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Matrix.transpose_apply,
    Matrix.diagonal_apply, mul_ite, mul_zero]
  simp

/-- If `E.mulVecLin` is surjective, then `Eᵀ.mulVecLin` is injective. -/
private lemma injective_mulVecLin_transpose_of_surjective {K : Type*} [CommRing K]
    {S I : Type*} [Fintype S] [Fintype I] [DecidableEq S]
    (E : Matrix S I K) (hsurj : Function.Surjective (Matrix.mulVecLin E)) :
    Function.Injective (Matrix.mulVecLin E.transpose) := by
  rw [injective_iff_map_eq_zero]
  intro u hu
  funext j
  obtain ⟨v, hv⟩ := hsurj (Pi.single j (1 : K))
  have hdot : dotProduct u (E.mulVec v) = dotProduct (E.transpose.mulVec u) v := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
  rw [Matrix.mulVecLin_apply] at hv hu
  rw [hv, hu, zero_dotProduct] at hdot
  have hsingle : dotProduct u (Pi.single j (1 : K)) = u j := by
    simp [dotProduct, Pi.single_apply]
  rw [hsingle] at hdot
  simpa using hdot

/-- Baseline `+2` lower bound: Over any field `K` of characteristic zero, for all `k ≥ 2` and `n ≥ 2 * k`,
`σ_{2k, n}` admits no weighted Waring decomposition of length `≤ Nat.choose n k + 1`. -/
theorem not_hasWaringDecomp_esymm_even {K : Type*} [Field K] [CharZero K]
    {k n r : ℕ} (hk : 2 ≤ k) (hn : 2 * k ≤ n) (hr : r ≤ Nat.choose n k + 1) :
    ¬ HasWaringDecomp (2 * k) r (esymm (Fin n) K (2 * k)) := by
  classical
  rintro ⟨w, a, hF⟩
  -- Strip summands with zero weight or zero linear form.
  let P : Fin r → Prop := fun j => w j ≠ 0 ∧ ∃ i : Fin n, a j i ≠ 0
  let S := { j : Fin r // P j }
  let w' : S → K := fun j => w j.1
  let a' : S → Fin n → K := fun j => a j.1
  have hF' : esymm (Fin n) K (2 * k) =
      ∑ j : S, C (w' j) * (linearForm (a' j)) ^ (2 * k) := by
    rw [hF]
    change (∑ j : Fin r, C (w j) * (linearForm (a j)) ^ (2 * k)) =
      ∑ j : S, C (w j.1) * (linearForm (a j.1)) ^ (2 * k)
    rw [sum_subtype_eq_sum_filter P (fun j => C (w j) * (linearForm (a j)) ^ (2 * k))]
    refine (Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_).symm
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
  have hcardS : Fintype.card S ≤ Nat.choose n k + 1 := by
    calc
      Fintype.card S ≤ Fintype.card (Fin r) := Fintype.card_subtype_le P
      _ = r := Fintype.card_fin r
      _ ≤ Nat.choose n k + 1 := hr
  -- Set up the catalecticant and evaluation linear maps.
  set Cmat := catalecticantMatrix K k (esymm (Fin n) K (2 * k))
  set E := evalMatrix (k := k) a'
  set T_C := Matrix.mulVecLin Cmat
  set T_E := Matrix.mulVecLin E
  set T_W := Matrix.mulVecLin (Matrix.diagonal w')
  set T_Et := Matrix.mulVecLin E.transpose
  have hC_fac : Cmat = ((2 * k).factorial : K) • (E.transpose * Matrix.diagonal w' * E) := by
    show catalecticantMatrix K k (esymm (Fin n) K (2 * k)) = _
    rw [hF']
    exact catalecticantMatrix_waringSum w' a'
  have hTC_eq : T_C = ((2 * k).factorial : K) • (T_Et.comp (T_W.comp T_E)) := by
    ext v α
    simp only [T_C, T_Et, T_W, T_E, hC_fac, LinearMap.smul_apply, LinearMap.comp_apply,
      Matrix.mulVecLin_apply, Matrix.smul_mulVec, Matrix.mulVec_mulVec, Matrix.mul_assoc,
      Pi.smul_apply]
  have hker_le : LinearMap.ker T_E ≤ LinearMap.ker T_C := by
    intro v hv
    rw [LinearMap.mem_ker] at hv ⊢
    rw [hTC_eq, LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.comp_apply, hv,
      map_zero, map_zero, smul_zero]
  have hrankC : Module.finrank K (LinearMap.range T_C) = Nat.choose n k :=
    finrank_range_catalecticant_esymm (by omega) hn
  -- Key step: finrank (range T_E) ≤ Nat.choose n k.
  have hrankE_le : Module.finrank K (LinearMap.range T_E) ≤ Nat.choose n k := by
    by_contra hgt
    have hgt' : Nat.choose n k < Module.finrank K (LinearMap.range T_E) := Nat.lt_of_not_ge hgt
    have hle_S : Module.finrank K (LinearMap.range T_E) ≤ Fintype.card S := by
      have := Submodule.finrank_le (LinearMap.range T_E)
      simpa [Module.finrank_pi] using this
    have hcard_eq : Fintype.card S = Nat.choose n k + 1 := by omega
    have hrankE_eq : Module.finrank K (LinearMap.range T_E) = Module.finrank K (S → K) := by
      rw [Module.finrank_pi]; omega
    have hrangeE_top : LinearMap.range T_E = ⊤ :=
      Submodule.eq_top_of_finrank_eq hrankE_eq
    have hsurjE : Function.Surjective T_E := LinearMap.range_eq_top.1 hrangeE_top
    have hinjEt : Function.Injective T_Et :=
      injective_mulVecLin_transpose_of_surjective E hsurjE
    have hinjW : Function.Injective T_W := by
      rw [injective_iff_map_eq_zero]
      intro u hu
      funext j
      have hj := congrFun hu j
      simp only [T_W, Matrix.mulVecLin_apply, Matrix.mulVec_diagonal, Pi.zero_apply] at hj
      exact (mul_eq_zero.1 hj).resolve_left j.2.1
    have hfac_ne : (((2 * k).factorial : ℕ) : K) ≠ 0 :=
      Nat.cast_ne_zero.2 (Nat.factorial_ne_zero (2 * k))
    have hinjL : Function.Injective (((2 * k).factorial : K) • (T_Et.comp T_W)) := by
      intro u₁ u₂ heq
      have h1 : T_Et (T_W u₁) = T_Et (T_W u₂) :=
        smul_right_injective _ hfac_ne heq
      exact hinjW (hinjEt h1)
    have hrangeC_eq :
        LinearMap.range T_C =
          LinearMap.range (((2 * k).factorial : K) • (T_Et.comp T_W)) := by
      ext y
      simp only [LinearMap.mem_range, hTC_eq, LinearMap.smul_apply, LinearMap.comp_apply]
      constructor
      · rintro ⟨v, rfl⟩
        exact ⟨T_E v, rfl⟩
      · rintro ⟨u, rfl⟩
        obtain ⟨v, rfl⟩ := hsurjE u
        exact ⟨v, rfl⟩
    have hrankC' : Module.finrank K (LinearMap.range T_C) = Fintype.card S := by
      rw [hrangeC_eq, LinearMap.finrank_range_of_inj hinjL, Module.finrank_pi]
    omega
  -- Hence ker T_E = ker T_C by rank-nullity.
  have hker_eq : LinearMap.ker T_E = LinearMap.ker T_C := by
    have h1 := LinearMap.finrank_range_add_finrank_ker T_E
    have h2 := LinearMap.finrank_range_add_finrank_ker T_C
    have hfin_le : Module.finrank K (LinearMap.ker T_C) ≤ Module.finrank K (LinearMap.ker T_E) := by
      omega
    exact Submodule.eq_of_le_of_finrank_le hker_le hfin_le
  -- Now S must be nonempty since σ_{2k, n} ≠ 0.
  by_cases hS : IsEmpty S
  · have h0 : esymm (Fin n) K (2 * k) = 0 := by
      rw [hF']
      exact Finset.sum_eq_zero fun j _ => (hS.false j).elim
    exact esymm_ne_zero hn h0
  · rw [not_isEmpty_iff] at hS
    obtain ⟨j⟩ := hS
    obtain ⟨i, hai⟩ := j.2.2
    let α₀ : ExpDeg n k := purePowExp i
    let v₀ : ExpDeg n k → K := Pi.single α₀ 1
    have hv₀_kerC : v₀ ∈ LinearMap.ker T_C := by
      rw [mem_ker_catalecticant_esymm (by omega) hn]
      intro α hα
      have hne : α ≠ α₀ := by
        rintro rfl
        exact not_isSquarefreeExp_purePowExp hk i hα
      simp [v₀, Pi.single_eq_of_ne hne]
    have hv₀_kerE : v₀ ∈ LinearMap.ker T_E := hker_eq.symm ▸ hv₀_kerC
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv₀_kerE
    have hval := congrFun hv₀_kerE j
    simp only [Matrix.mulVec, dotProduct, Pi.zero_apply, v₀, Pi.single_apply, mul_ite, mul_one,
      mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at hval
    have hE_eval : E j α₀ = a' j i ^ k := by
      show (∏ i' : Fin n, a' j i' ^ ((purePowExp (n := n) (k := k) i).1 i' : ℕ)) = a' j i ^ k
      rw [Finset.prod_eq_single i]
      · simp [purePowExp]
      · intro i' _ hi'
        simp [purePowExp, hi']
      · intro habs
        exact (habs (Finset.mem_univ i)).elim
    rw [hE_eval] at hval
    exact hai (eq_zero_of_pow_eq_zero hval)

end WaringEsymm4
