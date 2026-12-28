module

public import WaringEsymm4.BorderApolarityExactHilbert
public import WaringEsymm4.QuinticExact22Theorem
public import WaringEsymm4.QuinticExact22Unconditional
public import WaringEsymm4.UpperBounds22And49
import WaringEsymm4.EvenLowerBound

/-!
Exact-Hilbert extraction for the quintic endpoint.

This module does not yet prove the lower bound 22. The survivor-to-P6
comparison and the saturation/regular-quadric Hilbert inequalities are
not supplied by the imported modules. The W6 argument uses eventual
Hilbert constancy, and does not specify a finite saturation cutoff.
-/

@[expose] public section
namespace WaringEsymm4
open MvPolynomial Filter Topology

/-- Pad a positive-degree border decomposition with zero linear forms. -/
public theorem HasBorderWaringDecompℂ.pad {n d r s : ℕ}
    {F : MvPolynomial (Fin n) ℂ} (h : HasBorderWaringDecompℂ d r F)
    (hd : 0 < d) (hrs : r ≤ s) : HasBorderWaringDecompℂ d s F := by
  induction s, hrs using Nat.le_induction with
  | base => exact h
  | succ s _ ih =>
    obtain ⟨a, ha⟩ := ih
    refine ⟨fun t => Fin.snoc (a t) 0, ?_⟩
    intro γ
    simpa [Fin.sum_univ_castSucc, linearForm, zero_pow (Nat.ne_zero_of_lt hd)] using ha γ

namespace QuinticEndpoint
open BorderApolarity

/-- Strengthening of the old extraction interface by exact generic Hilbert values. -/
structure ExactExtractedData (r D : ℕ) extends ExtractedData r D where
  hilbert_eq : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ I m) =
    min r (Fintype.card (OrderedExp 6 m.val))

/-- The exact extraction theorem now discharges the missing Hilbert-equality premise. -/
public theorem exists_exactExtractedData {r D : ℕ}
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    Nonempty (ExactExtractedData r D) := by
  obtain ⟨I, L, hg, he, ha, hs, hm, hi, hq, hr⟩ :=
    exists_exactHilbert_initial_Q_monomial_ideal (D := D) hb
  exact ⟨⟨⟨I, L, hg, fun m => (he m).le.trans (Nat.min_le_left _ _),
    ha, hs, hm, hi, hq, hr⟩, he⟩⟩

/-- Every candidate below 22 yields exact 21-point data at any chosen truncation. -/
public theorem exists_twenty_one_exactExtractedData {r D : ℕ} (hr : r < 22)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    Nonempty (ExactExtractedData 21 D) := by
  exact exists_exactExtractedData (hb.pad (by decide) (by omega))

private theorem card_quadrics : Fintype.card (OrderedExp 6 2) = 21 := by
  classical
  change Fintype.card (ExpDeg 6 2) = 21
  have hsf : Fintype.card { a : ExpDeg 6 2 // isSquarefreeExp a } = 15 := by
    rw [card_squarefreeExp]
    norm_num [Nat.choose]
  let f : Fin 6 → { a : ExpDeg 6 2 // ¬ isSquarefreeExp a } := fun i =>
    ⟨⟨fun k => ⟨if k = i then 2 else 0, by split_ifs <;> omega⟩, by simp⟩,
      fun h => by have := h i; simp at this⟩
  have hf_bij : Function.Bijective f := by
    refine ⟨?_, ?_⟩
    · intro i j hij
      have h := congrArg (fun x : { a : ExpDeg 6 2 // ¬ isSquarefreeExp a } => (x.1.1 i : ℕ)) hij
      simp only [f, ite_true] at h
      by_contra hne
      simp [hne] at h
    · rintro ⟨a, ha⟩
      have hex : ∃ i : Fin 6, 2 ≤ (a.1 i : ℕ) := by
        by_contra h
        push Not at h
        exact ha fun i => by have := h i; omega
      obtain ⟨i, hi⟩ := hex
      refine ⟨i, Subtype.ext (Subtype.ext (funext fun k => Fin.ext ?_))⟩
      have hsum := a.2
      have hsplit : (a.1 i : ℕ) + ∑ j ∈ Finset.univ.erase i, (a.1 j : ℕ) = 2 := by
        simpa using (Finset.add_sum_erase Finset.univ (fun j : Fin 6 => (a.1 j : ℕ))
          (Finset.mem_univ i)).trans hsum
      by_cases hki : k = i
      · subst hki
        have hzero : ∑ j ∈ Finset.univ.erase k, (a.1 j : ℕ) = 0 := by omega
        simp only [f, ite_true]
        omega
      · have hzero : ∑ j ∈ Finset.univ.erase i, (a.1 j : ℕ) = 0 := by omega
        have hk0 : (a.1 k : ℕ) = 0 :=
          (Finset.sum_eq_zero_iff.mp hzero) k (Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩)
        simp only [f, hki, ite_false]
        exact hk0.symm
  have hns : Fintype.card { a : ExpDeg 6 2 // ¬ isSquarefreeExp a } = 6 := by
    rw [← Fintype.card_of_bijective hf_bij, Fintype.card_fin]
  have htot := Fintype.card_subtype_compl (fun a : ExpDeg 6 2 => isSquarefreeExp a)
  omega

/-- Multiplying a quadratic monomial by a fixed variable power embeds it
in every higher degree. -/
private def raiseQuadratic (m : ℕ) (hm : 2 ≤ m) (a : OrderedExp 6 2) :
    OrderedExp 6 m :=
  ⟨fun i => ⟨(a.1 i : ℕ) + if i = 0 then m - 2 else 0, by
    have := (a.1 i).isLt
    split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib]
      simp [a.2, hm]⟩

private theorem card_ge_twenty_one (m : ℕ) (hm : 2 ≤ m) :
    21 ≤ Fintype.card (OrderedExp 6 m) := by
  rw [← card_quadrics]
  apply Fintype.card_le_of_injective (raiseQuadratic m hm)
  intro a b h
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hi := congrArg (fun c : OrderedExp 6 m => (c.1 i : ℕ)) h
  change (a.1 i : ℕ) + (if i = 0 then m - 2 else 0) =
    (b.1 i : ℕ) + (if i = 0 then m - 2 else 0) at hi
  omega

/-- In particular all extracted Hilbert values from degree two onward are 21. -/
public theorem exact_hilbert_twenty_one {D : ℕ} (E : ExactExtractedData 21 D)
    (m : Fin (D + 1)) (hm : 2 ≤ m.val) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ E.I m) = 21 := by
  rw [E.hilbert_eq, Nat.min_eq_left (card_ge_twenty_one m.val hm)]

private def allOnes : OrderedExp 6 6 :=
  ⟨fun _ => 1, by decide⟩

private theorem squarefree_sextic_unique (a : OrderedExp 6 6)
    (ha : isSquarefreeExp a) : a = allOnes := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hle : ∀ j : Fin 6, (a.1 j : ℕ) ≤ 1 := ha
  have hone : (a.1 i : ℕ) = 1 := by
    by_contra h
    have hsum : (∑ j : Fin 6, (a.1 j : ℕ)) < ∑ _ : Fin 6, 1 :=
      Finset.sum_lt_sum (fun j _ => hle j)
        ⟨i, Finset.mem_univ _, by have := hle i; omega⟩
    have := a.2
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
      mul_one] at hsum
    omega
  exact hone

/-- The squarefree sextic quotient is one-dimensional. -/
public theorem squarefree_sextic_quotient_finrank :
    Module.finrank ℂ (HomogPoly (K := ℂ) 6 6 ⧸ Q (K := ℂ) 6 6) = 1 := by
  classical
  have hsf : (Finset.univ \ Q_monoms 6 6 : Finset (OrderedExp 6 6)) = {allOnes} := by
    ext a
    simp only [Finset.mem_sdiff, Finset.mem_univ, Q_monoms, Finset.mem_filter,
      true_and, not_not, Finset.mem_singleton]
    constructor
    · exact squarefree_sextic_unique a
    · rintro rfl
      intro i
      exact Nat.le_refl 1
  have hdim : Module.finrank ℂ (Q (K := ℂ) 6 6) = (Q_monoms 6 6).card := by
    rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have htotal : Module.finrank ℂ (HomogPoly (K := ℂ) 6 6) =
      Fintype.card (OrderedExp 6 6) := by simp [HomogPoly]
  have hquot := (Q (K := ℂ) 6 6).finrank_quotient_add_finrank
  have hcard := Finset.card_sdiff_of_subset (Finset.subset_univ (Q_monoms 6 6))
  rw [hsf, Finset.card_singleton, Finset.card_univ] at hcard
  rw [hdim, htotal] at hquot
  omega

/-- Exact extraction proves the W6 degree-six growth bound without an extra
Hilbert-value or squarefree-dimension hypothesis. -/
public theorem exact_sextic_survivors_ge_twenty {D : ℕ} (E : ExactExtractedData 21 D)
    (m : Fin (D + 1)) (hm : m.val = 6) :
    20 ≤ (Q_monoms 6 m.val \ E.L m).card := by
  apply sextic_survivors_ge_twenty E.toExtractedData m hm
  · exact (exact_hilbert_twenty_one E m (by omega)).ge
  · exact (congrArg (fun k : ℕ =>
      Module.finrank ℂ (HomogPoly (K := ℂ) 6 k ⧸ Q (K := ℂ) 6 k)) hm).trans
        squarefree_sextic_quotient_finrank

private theorem card_nonsquarefree_cubic :
    Fintype.card { a : ExpDeg 6 3 // ¬ isSquarefreeExp a } = 36 := by
  classical
  let f : Fin 6 × Fin 6 → { a : ExpDeg 6 3 // ¬ isSquarefreeExp a } := fun p =>
    ⟨⟨fun k => ⟨(if k = p.1 then 2 else 0) + (if k = p.2 then 1 else 0), by
        split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]⟩,
      fun h => by have := h p.1; simp at this; split_ifs at this <;> omega⟩
  have hf_bij : Function.Bijective f := by
    refine ⟨?_, ?_⟩
    · rintro ⟨i₁, j₁⟩ ⟨i₂, j₂⟩ hij
      have h1 : i₁ = i₂ := by
        by_contra hne
        have ha := congrArg (fun x : { a : ExpDeg 6 3 // ¬ isSquarefreeExp a } => (x.1.1 i₁ : ℕ)) hij
        simp only [f, ite_true, hne, ite_false, zero_add] at ha
        split_ifs at ha <;> omega
      subst h1
      have h2 : j₁ = j₂ := by
        by_contra hne
        have ha := congrArg (fun x : { a : ExpDeg 6 3 // ¬ isSquarefreeExp a } => (x.1.1 j₁ : ℕ)) hij
        simp only [f, ite_true, hne, ite_false, add_zero] at ha
        split_ifs at ha; omega
      subst h2
      rfl
    · rintro ⟨a, ha⟩
      have hex : ∃ i : Fin 6, 2 ≤ (a.1 i : ℕ) := by
        by_contra h
        push Not at h
        exact ha fun i => by have := h i; omega
      obtain ⟨i, hi⟩ := hex
      have hsplit : (a.1 i : ℕ) + ∑ k ∈ Finset.univ.erase i, (a.1 k : ℕ) = 3 := by
        simpa using (Finset.add_sum_erase Finset.univ (fun k : Fin 6 => (a.1 k : ℕ))
          (Finset.mem_univ i)).trans a.2
      by_cases hi3 : (a.1 i : ℕ) = 3
      · refine ⟨(i, i), Subtype.ext (Subtype.ext (funext fun k => Fin.ext ?_))⟩
        have hzero : ∑ t ∈ Finset.univ.erase i, (a.1 t : ℕ) = 0 := by omega
        by_cases hki : k = i
        · subst hki; simp [f, hi3]
        · have hk0 : (a.1 k : ℕ) = 0 :=
            (Finset.sum_eq_zero_iff.mp hzero) k (Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩)
          simp [f, hki, hk0]
      · have hi2 : (a.1 i : ℕ) = 2 := by omega
        have hrem : ∑ t ∈ Finset.univ.erase i, (a.1 t : ℕ) = 1 := by omega
        have hexj : ∃ j ∈ Finset.univ.erase i, (a.1 j : ℕ) ≠ 0 := by
          by_contra h
          push Not at h
          have : ∑ t ∈ Finset.univ.erase i, (a.1 t : ℕ) = 0 := Finset.sum_eq_zero h
          omega
        obtain ⟨j, hjmem, hjne⟩ := hexj
        have hji : j ≠ i := (Finset.mem_erase.mp hjmem).1
        have hsplit2 : (a.1 j : ℕ) + ∑ t ∈ (Finset.univ.erase i).erase j, (a.1 t : ℕ) = 1 := by
          simpa using (Finset.add_sum_erase (Finset.univ.erase i) (fun t : Fin 6 => (a.1 t : ℕ))
            hjmem).trans hrem
        have hj1 : (a.1 j : ℕ) = 1 := by omega
        have hzero2 : ∑ t ∈ (Finset.univ.erase i).erase j, (a.1 t : ℕ) = 0 := by omega
        refine ⟨(i, j), Subtype.ext (Subtype.ext (funext fun k => Fin.ext ?_))⟩
        by_cases hki : k = i
        · subst hki; simp [f, hji.symm, hi2]
        · by_cases hkj : k = j
          · subst hkj; simp [f, hji, hj1]
          · have hk0 : (a.1 k : ℕ) = 0 :=
              (Finset.sum_eq_zero_iff.mp hzero2) k
                (Finset.mem_erase.mpr ⟨hkj, Finset.mem_erase.mpr ⟨hki, Finset.mem_univ k⟩⟩)
            simp [f, hki, hkj, hk0]
  rw [← Fintype.card_of_bijective hf_bij, Fintype.card_prod, Fintype.card_fin]

/-- The cubic ambient dimension is `C(8, 3) = 56`. -/
public theorem homogeneous_cubic_finrank :
    Module.finrank ℂ (HomogPoly (K := ℂ) 6 3) = 56 := by
  classical
  have hsf : Fintype.card { a : ExpDeg 6 3 // isSquarefreeExp a } = 20 := by
    rw [card_squarefreeExp]
    norm_num [Nat.choose]
  have hns := card_nonsquarefree_cubic
  have htot := Fintype.card_subtype_compl (fun a : ExpDeg 6 3 => isSquarefreeExp a)
  have hc : Fintype.card (OrderedExp 6 3) = 56 := by
    change Fintype.card (ExpDeg 6 3) = 56
    omega
  simpa [HomogPoly] using hc

/-- There are precisely 36 nonsquarefree cubic coordinates. -/
public theorem square_cubic_finrank :
    Module.finrank ℂ (Q (K := ℂ) 6 3) = 36 := by
  classical
  rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have he : (Q_monoms 6 3).card = Fintype.card { a : ExpDeg 6 3 // ¬ isSquarefreeExp a } := by
    rw [← Fintype.card_coe]
    exact Fintype.card_congr
      { toFun := fun ⟨a, ha⟩ => ⟨a, (Finset.mem_filter.mp ha).2⟩
        invFun := fun ⟨a, ha⟩ => ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
  rw [he]
  exact card_nonsquarefree_cubic

/-- Exact extraction fixes the dimension of the original cubic ideal piece. -/
public theorem exact_cubic_ideal_finrank {D : ℕ} (E : ExactExtractedData 21 D)
    (m : Fin (D + 1)) (hm : m.val = 3) : Module.finrank ℂ (E.I m) = 35 := by
  have hq := exact_hilbert_twenty_one E m (by omega)
  have hd := (E.I m).finrank_quotient_add_finrank
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val) = 56 :=
    (congrArg (fun k : ℕ => Module.finrank ℂ (HomogPoly (K := ℂ) 6 k)) hm).trans
      homogeneous_cubic_finrank
  omega

/-- All numerical consequences of exact extraction used here, packaged for
an arbitrary finite cutoff at least six. This does not assert saturation
or a bound on the cubic apolar space. -/
public theorem exists_exact_numerical_data {r D : ℕ} (hr : r < 22) (hD : 6 ≤ D)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    ∃ E : ExactExtractedData 21 D,
      (∀ m : Fin (D + 1), 2 ≤ m.val →
        Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ E.I m) = 21) ∧
      Module.finrank ℂ (E.I ⟨3, by omega⟩) = 35 ∧
      20 ≤ (Q_monoms 6 6 \ E.L ⟨6, by omega⟩).card := by
  obtain ⟨E⟩ := exists_twenty_one_exactExtractedData (D := D) hr hb
  exact ⟨E, exact_hilbert_twenty_one E,
    exact_cubic_ideal_finrank E ⟨3, by omega⟩ rfl,
    exact_sextic_survivors_ge_twenty E ⟨6, by omega⟩ rfl⟩

end QuinticEndpoint
end WaringEsymm4
