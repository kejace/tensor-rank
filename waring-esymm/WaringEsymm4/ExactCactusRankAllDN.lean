module

public import WaringEsymm4.LowerBound
public import WaringEsymm4.BorderApolarityExtraction
public import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Algebra.CharZero.Infinite

/-!
# Saturation, regular diagonal quadrics, and rectangular catalecticants

The saturation condition below is with respect to all coordinate variables.
The regularity lemma does not require homogeneity or a dimension hypothesis.

This module proves L2 and L3 of the W38 argument over characteristic-zero fields.
It does not yet prove the graded difference inequality, the cactus lower bounds,
or the exact cactus rank theorem.
-/

@[expose] public section

namespace WaringEsymm4

open MvPolynomial Finset

variable {K : Type*} [Field K] [CharZero K] {n : ℕ}

/-- Saturation with respect to the irrelevant coordinate ideal. -/
def IsCoordinateSaturated (I : Ideal (MvPolynomial (Fin n) K)) : Prop :=
  ∀ f, (∀ i : Fin n, ∃ k : ℕ, X i ^ k * f ∈ I) → f ∈ I

/-- The polynomial attached to a vector of diagonal coefficients. -/
noncomputable def diagonalQuadric (c : Fin n → K) : MvPolynomial (Fin n) K :=
  ∑ i, C (c i) * X i ^ 2

/-- The coefficient parametrization of diagonal quadrics is linear. -/
noncomputable def diagonalQuadricMap : (Fin n → K) →ₗ[K] MvPolynomial (Fin n) K where
  toFun := diagonalQuadric
  map_add' c d := by
    simp [diagonalQuadric, Pi.add_apply, map_add, add_mul, Finset.sum_add_distrib]
  map_smul' a c := by
    simp [diagonalQuadric, Pi.smul_apply, smul_eq_mul, map_mul, Finset.mul_sum,
      MvPolynomial.smul_eq_C_mul, mul_assoc]

omit [CharZero K] in
private theorem quotient_smul_mk (I : Ideal (MvPolynomial (Fin n) K))
    (a f : MvPolynomial (Fin n) K) :
    a • Ideal.Quotient.mk I f = Ideal.Quotient.mk I (a * f) := by
  exact (I.mkQ.map_smul a f).symm

omit [CharZero K] in
/-- No associated prime of a saturated quotient contains every coordinate. -/
theorem associatedPrime_exists_coordinate_notMem
    (I : Ideal (MvPolynomial (Fin n) K)) (hI : IsCoordinateSaturated I)
    (P : Ideal (MvPolynomial (Fin n) K))
    (hP : P ∈ associatedPrimes (MvPolynomial (Fin n) K) (MvPolynomial (Fin n) K ⧸ I)) :
    ∃ i : Fin n, X i ∉ P := by
  obtain ⟨hprime, x, hx⟩ := isAssociatedPrime_iff.mp hP
  obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective x
  by_contra! h
  have hf : f ∈ I := hI f fun i => ⟨1, by
    have hi := h i
    rw [hx, Submodule.mem_colon_singleton, Submodule.mem_bot] at hi
    exact Ideal.Quotient.eq_zero_iff_mem.mp (by simpa only [quotient_smul_mk, pow_one] using hi)⟩
  have hz : Ideal.Quotient.mk I f = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr hf
  apply hprime.ne_top
  rw [hx, hz]
  simp

/-- A saturated quotient admits a diagonal quadric which is a nonzerodivisor.
The conclusion is the ideal-membership form of injectivity on the quotient. -/
theorem exists_regular_diagQuadric_of_saturated
    (I : Ideal (MvPolynomial (Fin n) K)) (hI : IsCoordinateSaturated I) :
    ∃ c : Fin n → K, ∀ f : MvPolynomial (Fin n) K,
      diagonalQuadric c * f ∈ I → f ∈ I := by
  classical
  let A := associatedPrimes (MvPolynomial (Fin n) K) (MvPolynomial (Fin n) K ⧸ I)
  have : Finite A := (associatedPrimes.finite _ _).to_subtype
  let V : A → Submodule K (Fin n → K) := fun P =>
    (P.val.restrictScalars K).comap diagonalQuadricMap
  have hV : ∀ P, V P ≠ ⊤ := by
    intro P htop
    obtain ⟨i, hi⟩ := associatedPrime_exists_coordinate_notMem I hI P.val P.property
    have hm : Pi.single i (1 : K) ∈ V P := by rw [htop]; trivial
    have hs : X i ^ 2 ∈ P.val := by
      simpa [V, diagonalQuadricMap, diagonalQuadric, Pi.single_apply] using hm
    exact hi (P.property.isPrime.mem_of_pow_mem 2 hs)
  obtain ⟨c, hc⟩ := Submodule.exists_forall_notMem_of_forall_ne_top V hV
  refine ⟨c, fun f hf => ?_⟩
  by_contra hnot
  have hz : ∃ x : MvPolynomial (Fin n) K ⧸ I,
      x ≠ 0 ∧ diagonalQuadric c • x = 0 :=
    ⟨Ideal.Quotient.mk I f, mt Ideal.Quotient.eq_zero_iff_mem.mp hnot,
      by simpa only [quotient_smul_mk] using Ideal.Quotient.eq_zero_iff_mem.mpr hf⟩
  change diagonalQuadric c ∈ {r : MvPolynomial (Fin n) K |
    ∃ x : MvPolynomial (Fin n) K ⧸ I, x ≠ 0 ∧ r • x = 0} at hz
  rw [← biUnion_associatedPrimes_eq_zero_divisors] at hz
  obtain ⟨P, hP, hmem⟩ := Set.mem_iUnion₂.mp hz
  exact hc ⟨P, hP⟩ hmem

/-- The same regularity assertion expressed in the quotient ring. -/
theorem exists_nonZeroDivisor_diagQuadric_of_saturated
    (I : Ideal (MvPolynomial (Fin n) K)) (hI : IsCoordinateSaturated I) :
    ∃ c : Fin n → K, Ideal.Quotient.mk I (diagonalQuadric c) ∈
      nonZeroDivisors (MvPolynomial (Fin n) K ⧸ I) := by
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated I hI
  refine ⟨c, mem_nonZeroDivisors_iff_left.mpr ?_⟩
  intro x hx
  obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective x
  apply Ideal.Quotient.eq_zero_iff_mem.mpr
  apply hc f
  exact Ideal.Quotient.eq_zero_iff_mem.mp (by simpa only [map_mul] using hx)

namespace Cactus

private theorem count_superset_disjoint {n d : ℕ} (R U : Finset (Fin n))
    (hR : R.card ≤ d) (hRU : Disjoint R U) :
    (Finset.univ.filter (fun S : KSub n d => R ⊆ S.1 ∧ Disjoint S.1 U)).card =
      Nat.choose (n - U.card - R.card) (d - R.card) := by
  classical
  let C := (Finset.univ : Finset (Fin n)) \ (R ∪ U)
  have hC : C.card = n - U.card - R.card := by
    dsimp [C]
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_fin, Finset.card_union_of_disjoint hRU]
    omega
  rw [← hC, ← Finset.card_powersetCard]
  apply Finset.card_bij (fun (S : KSub n d) _ => S.1 \ R)
  · intro S hS
    obtain ⟨hRS, hSU⟩ := (Finset.mem_filter.mp hS).2
    apply Finset.mem_powersetCard.mpr
    constructor
    · intro x hx
      obtain ⟨hxS, hxR⟩ := Finset.mem_sdiff.mp hx
      apply Finset.mem_sdiff.mpr
      refine ⟨Finset.mem_univ _, ?_⟩
      intro hx'
      rcases Finset.mem_union.mp hx' with hx' | hx'
      · exact hxR hx'
      · exact Finset.disjoint_left.mp hSU hxS hx'
    · rw [Finset.card_sdiff_of_subset hRS, S.2]
  · intro S hS T hT heq
    have hRS := (Finset.mem_filter.mp hS).2.1
    have hRT := (Finset.mem_filter.mp hT).2.1
    apply Subtype.ext
    rw [← Finset.sdiff_union_of_subset hRS, ← Finset.sdiff_union_of_subset hRT, heq]
  · intro V hV
    obtain ⟨hVC, hcard⟩ := Finset.mem_powersetCard.mp hV
    have hVR : Disjoint V R := by
      apply Finset.disjoint_left.mpr
      intro x hxV hxR
      exact (Finset.mem_sdiff.mp (hVC hxV)).2 (Finset.mem_union_left _ hxR)
    have hVU : Disjoint V U := by
      apply Finset.disjoint_left.mpr
      intro x hxV hxU
      exact (Finset.mem_sdiff.mp (hVC hxV)).2 (Finset.mem_union_right _ hxU)
    have hc : (R ∪ V).card = d := by
      rw [Finset.card_union_of_disjoint hVR.symm, hcard]
      omega
    refine ⟨⟨R ∪ V, hc⟩, ?_, ?_⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, Finset.subset_union_left,
        Finset.disjoint_union_left.mpr ⟨hRU, hVU⟩⟩
    · simp [Finset.union_sdiff_cancel_left hVR.symm]

/-- The rectangular disjoint-support catalecticant has independent rows.
Summing over degree-`d` supports containing a fixed degree-`t` support reduces
the relation to the already verified square Kneser matrix. -/
theorem rectangular_disjoint_rows_independent {n d t : ℕ}
    (htd : t ≤ d) (hnt : d + t ≤ n) (v : KSub n t → K)
    (hv : ∀ S : KSub n d,
      ∑ U : KSub n t, (if Disjoint S.1 U.1 then (1 : K) else 0) * v U = 0) :
    v = 0 := by
  classical
  apply kneserDisjointMatrix_mulVec_eq_zero (by omega) v
  ext R
  change (∑ U : KSub n t, (if Disjoint R.1 U.1 then (1 : K) else 0) * v U) = 0
  have hs : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
      ∑ U : KSub n t, (if Disjoint S.1 U.1 then (1 : K) else 0) * v U) = 0 :=
    Finset.sum_eq_zero (fun S _ => hv S)
  rw [Finset.sum_comm] at hs
  have hinner (U : KSub n t) :
      (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
        (if Disjoint S.1 U.1 then (1 : K) else 0) * v U) =
      (Nat.choose (n - t - t) (d - t) : K) *
        ((if Disjoint R.1 U.1 then (1 : K) else 0) * v U) := by
    rw [← Finset.sum_mul]
    by_cases hRU : Disjoint R.1 U.1
    · have hc : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
          if Disjoint S.1 U.1 then (1 : K) else 0) =
          ((Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1 ∧
            Disjoint S.1 U.1)).card : K) := by
        rw [← Finset.sum_filter, Finset.filter_filter, Finset.sum_const,
          nsmul_eq_mul, mul_one]
      rw [hc, count_superset_disjoint R.1 U.1 (by rw [R.2]; exact htd) hRU,
        R.2, U.2]
      simp [hRU]
    · have hc : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
          if Disjoint S.1 U.1 then (1 : K) else 0) = 0 := by
        apply Finset.sum_eq_zero
        intro S hS
        have hRS := (Finset.mem_filter.mp hS).2
        have hSU : ¬ Disjoint S.1 U.1 := fun h =>
          hRU (Finset.disjoint_of_subset_left hRS h)
        simp [hSU]
      simp [hc, hRU]
  simp_rw [hinner, ← Finset.mul_sum] at hs
  have hc : (Nat.choose (n - t - t) (d - t) : K) ≠ 0 := by
    apply Nat.cast_ne_zero.mpr
    exact (Nat.choose_pos (by omega)).ne'
  exact (mul_eq_zero.mp hs).resolve_left hc

/-- The disjoint-support contraction matrix in squarefree support coordinates. -/
noncomputable def squarefreeDisjointMatrix (n d t : ℕ) :
    Matrix (KSub n t) (KSub n d) K :=
  fun U S => if Disjoint S.1 U.1 then 1 else 0

/-- Exact full row rank of the squarefree disjoint-support contraction. -/
theorem squarefreeDisjointMatrix_rank {n d t : ℕ}
    (htd : t ≤ d) (hnt : d + t ≤ n) :
    (squarefreeDisjointMatrix (K := K) n d t).rank = Nat.choose n t := by
  classical
  let M := squarefreeDisjointMatrix (K := K) n d t
  have hinj : Function.Injective M.transpose.mulVecLin := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    apply rectangular_disjoint_rows_independent htd hnt v
    intro S
    have := congrFun hv S
    change (∑ U : KSub n t,
      (if Disjoint S.1 U.1 then (1 : K) else 0) * v U) = 0 at this
    exact this
  have hr := LinearMap.finrank_range_of_inj hinj
  change M.transpose.rank = _ at hr
  rw [Matrix.rank_transpose, Module.finrank_pi, card_kSub] at hr
  exact hr


open BorderApolarity

/-- Squarefree exponent tuple associated to a `d`-subset `S` of `Fin n`. -/
def sfExp {n d : ℕ} (S : KSub n d) : OrderedExp n d :=
  ⟨fun i => ⟨if i ∈ S.1 then 1 else 0, by
    split_ifs with hi
    · have := Finset.card_pos.mpr ⟨i, hi⟩; rw [S.2] at this; omega
    · omega⟩, by simp [S.2]⟩

section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
omit [CharZero K] in
private theorem esymm_entry {n D m q : ℕ} (hmq : m + q = D)
    (α : OrderedExp n m) (β : OrderedExp n q) :
    (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
      (esymm (Fin n) K D).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = D := by
    rw [Finset.sum_add_distrib, α.2, β.2, hmq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) = 1 := by
      refine Finset.prod_eq_one fun i _ => ?_
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
end


/-- Full factorial-weighted catalecticant in homogeneous coefficient coordinates. -/
noncomputable def catalecticant (n D d t : ℕ) :
    Matrix (OrderedExp n t) (OrderedExp n d) K :=
  fun β α => (∏ i, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
    (esymm (Fin n) K D).coeff (expDegToFinsupp α + expDegToFinsupp β)

/-- The homogeneous apolar piece is the kernel of the full contraction. -/
noncomputable def apolarPiece (n D d : ℕ) : Submodule K (HomogPoly (K := K) n d) :=
  (catalecticant (K := K) n D d (D - d)).mulVecLin.ker

omit [CharZero K] in
private theorem catalecticant_submatrix {n D d t : ℕ} (hdt : d + t = D) :
    (catalecticant (K := K) n D d t).submatrix sfExp sfExp =
      squarefreeDisjointMatrix (K := K) n d t := by
  classical
  ext U S
  change catalecticant n D d t (sfExp U) (sfExp S) =
    if Disjoint S.1 U.1 then 1 else 0
  rw [show catalecticant (K := K) n D d t (sfExp U) (sfExp S) =
      if ∀ i, ((sfExp S).1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1 then 1 else 0 from
        esymm_entry hdt _ _]
  congr 1
  apply propext
  rw [Finset.disjoint_left]
  simp only [sfExp]
  constructor
  · intro h i hi hui; have := h i; simp [hi, hui] at this
  · intro h i; by_cases hi : i ∈ S.1 <;> by_cases hui : i ∈ U.1 <;> simp_all

end Cactus

/-- The rectangular catalecticant has at least the predicted binomial rank. -/
theorem catalecticant_esymm_finrank_ge {D t : ℕ} (hn : D ≤ n) (ht : t ≤ D) :
    Nat.choose n (min t (D - t)) ≤
      Module.finrank K (BorderApolarity.HomogPoly (K := K) n t ⧸
        Cactus.apolarPiece (K := K) n D t) := by
  classical
  have hr : (Cactus.squarefreeDisjointMatrix (K := K) n t (D - t)).rank ≤
      (Cactus.catalecticant (K := K) n D t (D - t)).rank := by
    rw [← Cactus.catalecticant_submatrix (K := K) (n := n) (D := D) (d := t) (t := D - t) (by omega)]
    exact Matrix.rank_submatrix_le _ _ _
  have hq : Module.finrank K (BorderApolarity.HomogPoly (K := K) n t ⧸
      Cactus.apolarPiece (K := K) n D t) =
      (Cactus.catalecticant (K := K) n D t (D - t)).rank :=
    LinearEquiv.finrank_eq
      (Cactus.catalecticant (K := K) n D t (D - t)).mulVecLin.quotKerEquivRange
  rw [hq]
  by_cases hsmall : D - t ≤ t
  · rw [Nat.min_eq_right hsmall,
      ← Cactus.squarefreeDisjointMatrix_rank (K := K) (n := n) (d := t) (t := D - t) hsmall (by omega)]
    exact hr
  · have he : (Cactus.squarefreeDisjointMatrix (K := K) n t (D - t)).transpose =
        Cactus.squarefreeDisjointMatrix (K := K) n (D - t) t := by
      ext S U; simp [Cactus.squarefreeDisjointMatrix, disjoint_comm]
    have hh := Cactus.squarefreeDisjointMatrix_rank (K := K)
      (n := n) (d := D - t) (t := t) (by omega) (by omega)
    rw [← he, Matrix.rank_transpose] at hh
    rw [Nat.min_eq_left (by omega), ← hh]
    exact hr



end WaringEsymm4
