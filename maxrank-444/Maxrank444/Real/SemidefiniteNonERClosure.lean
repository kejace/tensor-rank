module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefiniteFiniteZerosClosure
import Mathlib.Tactic

/-!
# Reductions for the non-ER semidefinite closure

The finite-zero branch closes by `semidefinite_finiteZeros_hasRankLe_eight`.
For the infinite-zero branch, nondegeneracy gives an injective leaf map, a finite
rank-at-most-two cover, and two independent rank-three zeros.

These are reductions only. The non-cone-vertex Leaf S construction and the
extraction of the two-cone-vertex coordinate families are not established here.
-/

noncomputable section
namespace Maxrank444.Real
namespace SemidefiniteNonERClosure

private abbrev Vec := Fin 4 → ℝ
private abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

private theorem leaf_smul (T : Tensor3 ℝ 4 4 4) (c : ℝ) (x : Vec) :
    leafMatrix T (c • x) = c • leafMatrix T x := by
  simp [leafMatrix, smul_smul, Finset.smul_sum]

public theorem leaf_injective (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : Function.Injective (leafMatrix T) := by
  intro x y hxy
  by_contra hne
  exact hnd (Or.inl ⟨x - y, sub_ne_zero.mpr hne, by
    simpa only [leafMatrix, Pi.sub_apply, sub_smul, Finset.sum_sub_distrib] using
      (show (leafMatrix T x - leafMatrix T y).rank ≤ 1 by simp [hxy])⟩)

/-- Nondegeneracy gives a finite projective cover of the rank-at-most-two slices. -/
public theorem finite_rankLeTwo_cover (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) :
    ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).rank ≤ 2 → ∃ s ∈ S, ∃ c : ℝ, x = c • s := by
  classical
  let hinj := leaf_injective T hnd
  have hnot : ¬ HasInfiniteProjectiveRankLeTwoLocus T :=
    fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
  let E := {A : Mat // A ∈ rankLeTwoSliceLocus T ∧ A ≠ 0}
  let rel : Setoid E :=
    { r := fun A B => ∃ t : ℝ, t ≠ 0 ∧ B.1 = t • A.1
      iseqv :=
        { refl := fun _ => ⟨1, one_ne_zero, by simp⟩
          symm := fun ⟨t, ht, h⟩ => ⟨t⁻¹, inv_ne_zero ht, by
            rw [h, smul_smul, inv_mul_cancel₀ ht, one_smul]⟩
          trans := fun ⟨t₁, ht₁, h₁⟩ ⟨t₂, ht₂, h₂⟩ =>
            ⟨t₂ * t₁, mul_ne_zero ht₂ ht₁, by rw [h₂, h₁, smul_smul]⟩ } }
  let rep : Quotient rel → Mat := fun q => (Quotient.out q).1
  have hfin : (Set.range rep).Finite := by
    by_contra hinf
    refine hnot ⟨Set.range rep, hinf, ?_, ?_⟩
    · rintro _ ⟨q, rfl⟩
      exact (Quotient.out q).2.1
    · rintro _ ⟨q₁, rfl⟩ _ ⟨q₂, rfl⟩ hne ⟨t, ht⟩
      have ht0 : t ≠ 0 := by
        rintro rfl
        simp at ht
        exact (Quotient.out q₂).2.2 ht
      exact hne (congrArg rep (by
        rw [← Quotient.out_eq q₁, ← Quotient.out_eq q₂]
        exact Quotient.sound ⟨t, ht0, ht⟩))
  have hpre (A : Mat) (hA : A ∈ Set.range rep) : ∃ p : Vec, leafMatrix T p = A := by
    obtain ⟨q, rfl⟩ := hA
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mp (Quotient.out q).2.1.1
  let S : Finset Vec := hfin.toFinset.attach.image fun A =>
    (hpre A.1 (hfin.mem_toFinset.mp A.2)).choose
  refine ⟨S, fun x hx hrk => ?_⟩
  have hAx_ne : leafMatrix T x ≠ 0 :=
    fun h0 => hx (hinj (by simpa [leafMatrix] using h0))
  let q : Quotient rel := Quotient.mk rel ⟨leafMatrix T x,
    ⟨(Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨x, rfl⟩, hrk⟩, hAx_ne⟩
  obtain ⟨t, _, ht⟩ := Quotient.exact (Quotient.out_eq q)
  let p : Vec := (hpre (rep q) ⟨q, rfl⟩).choose
  refine ⟨p, Finset.mem_image.mpr ⟨⟨rep q, hfin.mem_toFinset.mpr ⟨q, rfl⟩⟩,
    Finset.mem_attach _ _, rfl⟩, t, hinj ?_⟩
  rw [leaf_smul, (hpre (rep q) ⟨q, rfl⟩).choose_spec]
  exact ht

/-- If all singular rays have no finite cover, neither do the rank-three rays. -/
public theorem not_finite_rankThree_cover (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hinf : ¬ ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).det = 0 → ∃ s ∈ S, ∃ c : ℝ, x = c • s) :
    ¬ ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).rank = 3 → ∃ s ∈ S, ∃ c : ℝ, x = c • s := by
  classical
  rintro ⟨S₃, hS₃⟩
  obtain ⟨S₂, hS₂⟩ := finite_rankLeTwo_cover T hnd
  apply hinf
  refine ⟨S₂ ∪ S₃, fun x hx hz => ?_⟩
  by_cases hr : (leafMatrix T x).rank ≤ 2
  · obtain ⟨s, hs, c, hc⟩ := hS₂ x hx hr
    exact ⟨s, Finset.mem_union_left _ hs, c, hc⟩
  · have hle := matrix_rank_le_of_det_eq_zero (leafMatrix T x) hz
    obtain ⟨s, hs, c, hc⟩ := hS₃ x hx (by omega)
    exact ⟨s, Finset.mem_union_right _ hs, c, hc⟩

/-- Infinitely many singular rays supply two independent rank-three zeros. -/
public theorem exists_independent_rankThree_zeros (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hinf : ¬ ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).det = 0 → ∃ s ∈ S, ∃ c : ℝ, x = c • s) :
    ∃ p q : Fin 4 → ℝ, p ≠ 0 ∧ q ≠ 0 ∧
      (leafMatrix T p).det = 0 ∧ (leafMatrix T q).det = 0 ∧
      (leafMatrix T p).rank = 3 ∧ (leafMatrix T q).rank = 3 ∧
      LinearIndependent ℝ ![p, q] := by
  classical
  have h3 := not_finite_rankThree_cover T hnd hinf
  push Not at h3
  obtain ⟨p, hp, hp3, _⟩ := h3 ∅
  obtain ⟨q, hq, hq3, hqnp⟩ := h3 {p}
  refine ⟨p, q, hp, hq, ?_, ?_, hp3, hq3,
    (LinearIndependent.pair_iff' hp).mpr fun c hc => hqnp p (by simp) c hc.symm⟩
  · by_contra hd
    have hr := Matrix.rank_of_det_ne_zero hd
    simp only [Fintype.card_fin] at hr
    omega
  · by_contra hd
    have hr := Matrix.rank_of_det_ne_zero hd
    simp only [Fintype.card_fin] at hr
    omega

end SemidefiniteNonERClosure

/-- The finite-zero branch of the non-ER semidefinite closure. -/
public theorem semidefinite_nonER_finiteZeros_hasRankLe_eight_of_box
    (T : Tensor3 ℝ 4 4 4)
    (hnon : IsNonERNormalizedSemidefinite T)
    (hfin : ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).det = 0 → ∃ s ∈ S, ∃ c : ℝ, x = c • s)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 :=
  semidefinite_finiteZeros_hasRankLe_eight T hnon.2.1.1 hnon.1 hnon.2.2.1
    hnon.2.2.2.1 hfin hBox

end Maxrank444.Real
