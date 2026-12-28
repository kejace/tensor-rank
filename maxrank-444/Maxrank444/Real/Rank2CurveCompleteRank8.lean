module

public import Maxrank444.Real.Rank2CurveClosureRank8

/-!
An infinite projective rank-two locus gives the rank-eight bound, conditional
on the universal singular-plane bound. Infinite points on a line saturate its
third minors. Otherwise finite secant fibers give infinitely many affine
ratios, forcing the determinant to vanish on the entire three-dimensional span.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial
open scoped BigOperators
set_option backward.isDefEq.respectTransparency false

private theorem projective_ratios_infinite
    {E : Type*} [AddCommGroup E] [Module ℝ E]
    (S : Set E) (hi : S.Infinite)
    (hn : ∀ q ∈ S, q ≠ 0)
    (hp : ∀ q ∈ S, ∀ r ∈ S, q ≠ r → ¬ ∃ t : ℝ, r = t • q)
    (A B : E) (u v : E → ℝ)
    (he : ∀ q ∈ S, q = u q • A + v q • B) :
    Set.Infinite ((fun q => u q / v q) '' {q ∈ S | v q ≠ 0}) := by
  classical
  have hf : (S ∩ {q | v q = 0}).Finite := by
    apply Set.Subsingleton.finite
    intro q hq r hr
    by_contra hne
    have hq0 : v q = 0 := hq.2
    have hr0 : v r = 0 := hr.2
    have hu : u q ≠ 0 := by
      intro hz
      exact hn q hq.1 (by simpa [hz, hq0] using he q hq.1)
    apply hp q hq.1 r hr.1 hne
    refine ⟨u r / u q, ?_⟩
    calc
      r = u r • A + v r • B := he r hr.1
      _ = (u r / u q) • (u q • A + v q • B) := by
        simp only [hq0, hr0, zero_smul, add_zero, smul_smul]
        congr 1
        field_simp
      _ = (u r / u q) • q := congrArg ((u r / u q) • ·) (he q hq.1).symm
  have hi' : Set.Infinite {q ∈ S | v q ≠ 0} := by
    convert hi.sdiff hf using 1
    ext q
    simp only [Set.mem_sdiff, Set.mem_inter_iff, Set.mem_ofPred_eq]
    tauto
  apply hi'.image
  intro q hq r hr hratio
  by_contra hne
  apply hp q hq.1 r hr.1 hne
  refine ⟨v r / v q, ?_⟩
  have h1 : u r = (v r / v q) * u q := by
    have hh := (div_eq_div_iff hq.2 hr.2).mp hratio
    field_simp [hq.2]
    nlinarith [hh]
  have h2 : v r = (v r / v q) * v q := by field_simp [hq.2]
  calc
    r = u r • A + v r • B := he r hr.1
    _ = (v r / v q) • (u q • A + v q • B) := by
      rw [smul_add, smul_smul, smul_smul, ← h1, ← h2]
    _ = (v r / v q) • q := congrArg ((v r / v q) • ·) (he q hq.1).symm

private theorem infinite_line_saturation
    (S : Set (Matrix (Fin 4) (Fin 4) ℝ)) (hi : S.Infinite)
    (hn : ∀ q ∈ S, q ≠ 0)
    (hp : ∀ q ∈ S, ∀ r ∈ S, q ≠ r → ¬ ∃ t : ℝ, r = t • q)
    (hl : ∀ q ∈ S, q.rank ≤ 2)
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hs : S ⊆ Submodule.span ℝ ({A, B} : Set _)) :
    ∀ a b : ℝ, (a • A + b • B).rank ≤ 2 := by
  classical
  have hc (q : Matrix (Fin 4) (Fin 4) ℝ) :
      ∃ a b : ℝ, q ∈ S → q = a • A + b • B := by
    by_cases hq : q ∈ S
    · obtain ⟨a, b, he⟩ := Submodule.mem_span_pair.mp (hs hq)
      exact ⟨a, b, fun _ => he.symm⟩
    · exact ⟨0, 0, fun h => (hq h).elim⟩
  choose u v he using hc
  apply rankTwoCurve_infinite_pencil_is_rankLeTwo_line
  apply (projective_ratios_infinite S hi hn hp A B u v he).mono
  rintro t ⟨q, hq, rfl⟩
  have hscale : (u q / v q) • A + B = (v q)⁻¹ • q := by
    calc
      _ = (v q)⁻¹ • (u q • A + v q • B) := by
        rw [smul_add, smul_smul, smul_smul, inv_mul_cancel₀ hq.2, one_smul]
        congr 2
        ring
      _ = _ := congrArg ((v q)⁻¹ • ·) (he q hq.1).symm
  change ((u q / v q) • A + B).rank ≤ 2
  rw [hscale, Matrix.rank_smul_of_mem_nonZeroDivisors _
    (mem_nonZeroDivisors_of_ne_zero (inv_ne_zero hq.2))]
  exact hl q hq.1

private theorem rank_eight_of_line_in_span
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A ∈ Submodule.span ℝ (Set.range T))
    (hB : B ∈ Submodule.span ℝ (Set.range T))
    (hi : LinearIndependent ℝ (![A, B] : Fin 2 → _))
    (hl : ∀ a b : ℝ, (a • A + b • B).rank ≤ 2) : HasRankLe T 8 := by
  classical
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hA
  obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hB
  let F := Fintype.linearCombination ℝ T
  have hab : LinearIndependent ℝ (![a, b] : Fin 2 → Fin 4 → ℝ) := by
    apply LinearIndependent.of_comp F
    convert hi using 1
    funext i
    fin_cases i <;> simp [F, Fintype.linearCombination_apply, ha, hb]
  obtain ⟨c, hc⟩ := exists_linearIndependent_snoc_of_lt_finrank hab (by simp)
  obtain ⟨d, hd⟩ := exists_linearIndependent_snoc_of_lt_finrank hc (by simp)
  let β := basisOfPiSpaceOfLinearIndependent hd
  let U : Tensor3 ℝ 4 4 4 := fun i => F (β i)
  have h0 : U 0 = A := by
    simp [U, β, coe_basisOfPiSpaceOfLinearIndependent, F,
      Fintype.linearCombination_apply, ha]
  have h1 : U 1 = B := by
    simp [U, β, coe_basisOfPiSpaceOfLinearIndependent, F,
      Fintype.linearCombination_apply, hb]
  have hu : HasRankLe U 8 := by
    apply rankTwoLine_hasRankLe_eight_of_planeTheorem
      (rankTwoLinePlaneTheorem_of_singularPlaneBound hPlane)
    simpa only [h0, h1] using hl
  convert hasRankLe_slice_map (fun k j => β.repr (Pi.single k 1) j) hu using 1
  funext k
  have he := congrArg F (β.sum_repr (Pi.single k 1))
  have hs : F (Pi.single k 1) = T k := by simp [F]
  simpa only [map_sum, map_smul, hs] using he.symm

private theorem det_pencil_of_infinite
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hi : Set.Infinite {t : ℝ | (t • A + B).det = 0}) :
    ∀ a b : ℝ, (a • A + b • B).det = 0 := by
  let P : Matrix (Fin 4) (Fin 4) ℝ[X] :=
    fun i j => X * C (A i j) + C (B i j)
  have he (t : ℝ) : Polynomial.eval t P.det = (t • A + B).det := by
    change Polynomial.evalRingHom t P.det = _
    rw [RingHom.map_det]
    congr 1
    ext i j
    simp [P]
    ring
  have hz : P.det = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    exact hi.mono (fun t ht => by change Polynomial.eval t P.det = 0; rw [he, ht])
  have ht (t : ℝ) : (t • A + B).det = 0 := by
    rw [← he, hz, Polynomial.eval_zero]
  have hA : A.det = 0 := by
    have hh := congrArg (fun p : ℝ[X] => p.coeff 4) hz
    convert hh using 1
    · exact (Polynomial.coeff_det_X_add_C_card A B).symm
    · simp
  intro a b
  by_cases hb : b = 0
  · simp [hb, hA]
  · have hh : a • A + b • B = b • ((a / b) • A + B) := by
      rw [smul_add, smul_smul, show b * (a / b) = a by field_simp]
    rw [hh, Matrix.det_smul, ht, mul_zero]

private theorem singular_plane_of_finite_secant_fibers
    (S : Set (Matrix (Fin 4) (Fin 4) ℝ)) (hi : S.Infinite)
    (p B D : Matrix (Fin 4) (Fin 4) ℝ) (u v w : Matrix (Fin 4) (Fin 4) ℝ → ℝ)
    (he : ∀ q ∈ S, q = u q • p + v q • B + w q • D)
    (h0 : (S ∩ Submodule.span ℝ ({p, B} : Set _)).Finite)
    (hf : ∀ t : ℝ, (S ∩ Submodule.span ℝ ({p, t • B + D} : Set _)).Finite)
    (hs : ∀ q ∈ S, ∀ a b : ℝ, (a • p + b • q).det = 0) :
    ∀ x y z : ℝ, (x • p + y • B + z • D).det = 0 := by
  classical
  have hzero : (S ∩ {q | w q = 0}).Finite := by
    apply h0.subset
    intro q hq
    refine ⟨hq.1, Submodule.mem_span_pair.mpr ⟨u q, v q, ?_⟩⟩
    have hw : w q = 0 := hq.2
    simpa only [hw, zero_smul, add_zero] using (he q hq.1).symm
  let J := {q ∈ S | w q ≠ 0}
  have hJ : J.Infinite := by
    convert hi.sdiff hzero using 1
    ext q
    simp only [J, Set.mem_sdiff, Set.mem_inter_iff, Set.mem_ofPred_eq]
    tauto
  have hI : ((fun q => v q / w q) '' J).Infinite := by
    intro hfin
    apply hJ
    apply Set.Finite.of_finite_fibers (fun q => v q / w q) hfin
    intro t _
    apply (hf t).subset
    rintro q ⟨hq, ht⟩
    have hw : w q ≠ 0 := hq.2
    have ht' : v q = t * w q := (div_eq_iff hw).mp ht
    refine ⟨hq.1, Submodule.mem_span_pair.mpr ⟨u q, w q, ?_⟩⟩
    calc
      u q • p + w q • (t • B + D) = u q • p + v q • B + w q • D := by
        rw [smul_add, smul_smul, mul_comm (w q) t, ← ht', add_assoc]
      _ = q := (he q hq.1).symm
  have ha (x y : ℝ) : (x • p + y • B + D).det = 0 := by
    have hroots : Set.Infinite {t : ℝ | (t • B + (x • p + D)).det = 0} := by
      apply hI.mono
      rintro t ⟨q, hq, rfl⟩
      change ((v q / w q) • B + (x • p + D)).det = 0
      have hh : (v q / w q) • B + (x • p + D) =
          (x - (w q)⁻¹ * u q) • p + (w q)⁻¹ • q := by
        calc
          _ = (x - (w q)⁻¹ * u q) • p +
              (w q)⁻¹ • (u q • p + v q • B + w q • D) := by
            simp only [smul_add, smul_smul, inv_mul_cancel₀ hq.2, one_smul]
            module
          _ = _ := congrArg (fun r => (x - (w q)⁻¹ * u q) • p + (w q)⁻¹ • r)
            (he q hq.1).symm
      rw [hh]
      exact hs q hq.1 _ _
    have hh := det_pencil_of_infinite B (x • p + D) hroots y 1
    simpa only [one_smul, add_comm, add_left_comm, add_assoc] using hh
  intro x y z
  have hroots : Set.Infinite {t : ℝ | (t • (x • p + y • B) + D).det = 0} := by
    have hall : {t : ℝ | (t • (x • p + y • B) + D).det = 0} = Set.univ := by
      ext t
      simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true]
      simpa only [smul_add, smul_smul] using ha (t * x) (t * y)
    rw [hall]
    exact Set.infinite_univ
  simpa only [one_smul] using det_pencil_of_infinite (x • p + y • B) D hroots 1 z

/-- An infinite projective rank-two locus closes under the singular-plane bound. -/
public theorem rank_le_eight_of_infinite_rankLeTwo_locus
    (hPlane : SingularPlaneBound) (T : Tensor3 ℝ 4 4 4)
    (hinf : HasInfiniteProjectiveRankLeTwoLocus T) : HasRankLe T 8 := by
  classical
  by_contra hnot
  obtain ⟨S, hi, hl, hp⟩ := hinf
  let W := Submodule.span ℝ (rankLeTwoSliceLocus T)
  have hW (q) (hq : q ∈ S) : q ∈ W := Submodule.subset_span (hl hq)
  have hn (q) (hq : q ∈ S) : q ≠ 0 := by
    obtain ⟨r, hr, hrq⟩ := hi.nontrivial.exists_ne q
    intro hz
    exact hp r hr q hq hrq ⟨0, by simp [hz]⟩
  have hf (A B : Matrix (Fin 4) (Fin 4) ℝ) (hA : A ∈ W) (hB : B ∈ W)
      (hab : LinearIndependent ℝ (![A, B] : Fin 2 → _)) :
      (S ∩ Submodule.span ℝ ({A, B} : Set _)).Finite := by
    by_contra hfin
    have hline := infinite_line_saturation (S ∩ Submodule.span ℝ ({A, B} : Set _))
      hfin
      (fun q hq => hn q hq.1)
      (fun q hq r hr => hp q hq.1 r hr.1)
      (fun q hq => (hl hq.1).2) A B (fun _ hq => hq.2)
    exact hnot (rank_eight_of_line_in_span hPlane T A B
      (rankLeTwoSliceLocus_span_le T hA) (rankLeTwoSliceLocus_span_le T hB) hab hline)
  obtain ⟨p, hpm⟩ := hi.nonempty
  obtain ⟨r, hr, hrp⟩ := hi.nontrivial.exists_ne p
  have hpr : LinearIndependent ℝ
      (![⟨p, hW p hpm⟩, ⟨r, hW r hr⟩] : Fin 2 → W) := by
    apply linearIndependent_fin2.mpr
    constructor
    · intro hz
      exact hn r hr (congrArg Subtype.val hz)
    · intro a he
      exact hp r hr p hpm hrp ⟨a, (congrArg Subtype.val he).symm⟩
  have hdge : 2 ≤ Module.finrank ℝ W := by
    simpa using hpr.fintype_card_le_finrank
  have hdle : Module.finrank ℝ W ≤ 3 :=
    rankLeTwo_locus_finrank_le_three_of_not_hasRankLe_eight T hnot
  have hd : Module.finrank ℝ W = 2 ∨ Module.finrank ℝ W = 3 := by omega
  rcases hd with hd | hd
  · let β := Module.finBasisOfFinrankEq ℝ W hd
    have hab : LinearIndependent ℝ
        (![(β 0 : Matrix (Fin 4) (Fin 4) ℝ), β 1] : Fin 2 → _) := by
      convert β.linearIndependent.map' W.subtype (Submodule.ker_subtype W) using 1
      funext i
      fin_cases i <;> rfl
    apply hi
    apply (hf (β 0) (β 1) (β 0).property (β 1).property hab).subset
    intro q hq
    refine ⟨hq, Submodule.mem_span_pair.mpr
      ⟨β.repr ⟨q, hW q hq⟩ 0, β.repr ⟨q, hW q hq⟩ 1, ?_⟩⟩
    simpa only [Fin.sum_univ_two, Submodule.coe_add, Submodule.coe_smul] using
      congrArg Subtype.val (β.sum_repr ⟨q, hW q hq⟩)
  · obtain ⟨b, hb⟩ := exists_linearIndependent_pair_of_one_lt_finrank
      (show 1 < Module.finrank ℝ W by omega)
      (show (⟨p, hW p hpm⟩ : W) ≠ 0 from fun hz => hn p hpm (congrArg Subtype.val hz))
    obtain ⟨d, hd'⟩ := exists_linearIndependent_snoc_of_lt_finrank hb
      (show 2 < Module.finrank ℝ W by omega)
    let β : Module.Basis (Fin 3) ℝ W := basisOfLinearIndependentOfCardEqFinrank hd' (by simpa using hd.symm)
    have hp0 : (β 0 : Matrix (Fin 4) (Fin 4) ℝ) = p := by
      simp [β, coe_basisOfLinearIndependentOfCardEqFinrank]
    let c : Matrix (Fin 4) (Fin 4) ℝ → Fin 3 → ℝ :=
      fun q => if hq : q ∈ W then β.repr ⟨q, hq⟩ else 0
    have he (q) (hq : q ∈ W) :
        q = c q 0 • (β 0 : Matrix (Fin 4) (Fin 4) ℝ) +
          c q 1 • (β 1 : Matrix (Fin 4) (Fin 4) ℝ) +
          c q 2 • (β 2 : Matrix (Fin 4) (Fin 4) ℝ) := by
      dsimp only [c]
      rw [dite_eq_left hq]
      simpa only [Fin.sum_univ_three, Submodule.coe_add, Submodule.coe_smul] using
        (congrArg Subtype.val (β.sum_repr ⟨q, hq⟩)).symm
    have hab : LinearIndependent ℝ
        (![(β 0 : Matrix (Fin 4) (Fin 4) ℝ), β 1] : Fin 2 → _) := by
      have hh := β.linearIndependent.comp (![0, 1] : Fin 2 → Fin 3) (by decide)
      convert hh.map' W.subtype (Submodule.ker_subtype W) using 1
      funext i
      fin_cases i <;> rfl
    have hat (t : ℝ) : LinearIndependent ℝ
        (![(β 0 : Matrix (Fin 4) (Fin 4) ℝ), t • (β 1 : Matrix (Fin 4) (Fin 4) ℝ) + β 2] :
          Fin 2 → _) := by
      have hh : LinearIndependent ℝ (![β 0, t • β 1 + β 2] : Fin 2 → W) := by
        apply linearIndependent_fin2.mpr
        constructor
        · intro hz
          have hh := congrArg (fun q : W => β.repr q 2) hz
          simp at hh
        · intro a ha
          have hh := congrArg (fun q : W => β.repr q 0) ha
          simp at hh
      convert hh.map' W.subtype (Submodule.ker_subtype W) using 1
      funext i
      fin_cases i <;> rfl
    have hsing := singular_plane_of_finite_secant_fibers S hi
      (β 0) (β 1) (β 2) (fun q => c q 0) (fun q => c q 1) (fun q => c q 2)
      (fun q hq => he q (hW q hq))
      (hf (β 0) (β 1) (β 0).property (β 1).property hab)
      (fun t => hf (β 0) (t • (β 1 : Matrix (Fin 4) (Fin 4) ℝ) + β 2)
        (β 0).property (W.add_mem (W.smul_mem t (β 1).property) (β 2).property) (hat t))
      (fun q hq a b => by
        rw [hp0]
        exact rankLeTwo_locus_secants_singular_of_not_hasRankLe_eight T hnot
          p q (hl hpm) (hl hq) a b)
    apply hnot
    apply rank_le_eight_of_singular_rankLeTwo_span_finrank_three hPlane T hd
    intro q hq
    rw [he q hq]
    exact hsing _ _ _

end Maxrank444.Real
