module

public import TensorRankCore.Tensor3.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.ModelTheory.Algebra.Field.IsAlgClosed

/-! Tensor rank bounds are first-order sentences in the language of rings.
Completeness of ACF₀ therefore transfers the complex bounds, including to
algebraically closed fields of arbitrary cardinality. -/

@[expose] public section
namespace MaxrankLinearErrorFull
namespace FieldTransfer
open TensorRankCore FirstOrder FirstOrder.Language FirstOrder.Ring

private abbrev Entries (m n p : ℕ) := Fin p × Fin m × Fin n
private abbrev Factors (m n p r : ℕ) :=
  (Fin r × Fin m) ⊕ (Fin r × Fin n) ⊕ (Fin r × Fin p)

private noncomputable def equations (m n p r : ℕ) :
    Language.ring.Formula ((Empty ⊕ Entries m n p) ⊕ Factors m n p r) :=
  Formula.iInf fun (a : Entries m n p) =>
    (termOfFreeCommRing (FreeCommRing.of (Sum.inl (Sum.inr a)))).equal (
      termOfFreeCommRing (∑ l : Fin r,
        FreeCommRing.of (Sum.inr (Sum.inl (l, a.2.1))) *
        FreeCommRing.of (Sum.inr (Sum.inr (Sum.inl (l, a.2.2)))) *
        FreeCommRing.of (Sum.inr (Sum.inr (Sum.inr (l, a.1))))))

private noncomputable def rankSentence (m n p r : ℕ) : Language.ring.Sentence :=
  ((equations m n p r).iExs (Factors m n p r)).iAlls (Entries m n p)

private theorem realize_rankSentence {K : Type*} [Field K] [CompatibleRing K]
    (m n p r : ℕ) : K ⊨ rankSentence m n p r ↔ MaxRankLe K m n p r := by
  simp only [rankSentence, Sentence.Realize, Formula.realize_iAlls,
    Formula.realize_iExs, equations, Formula.realize_iInf, Formula.realize_equal,
    realize_termOfFreeCommRing, map_sum, map_mul, FreeCommRing.lift_of,
    Sum.elim_inl, Sum.elim_inr]
  constructor
  · intro h T
    obtain ⟨f, hf⟩ := h (fun a => T a.1 a.2.1 a.2.2)
    exact ⟨fun l i => f (.inl (l, i)), fun l j => f (.inr (.inl (l, j))),
      fun l k => f (.inr (.inr (l, k))), fun k i j => hf (k, i, j)⟩
  · intro h t
    obtain ⟨u, v, w, hw⟩ := h (fun k i j => t (k, i, j))
    exact ⟨Sum.elim (fun a => u a.1 a.2)
      (Sum.elim (fun a => v a.1 a.2) (fun a => w a.1 a.2)),
      fun a => hw a.1 a.2.1 a.2.2⟩

end FieldTransfer
open TensorRankCore

/-- Transfer any fixed-format complex rank upper bound to an ACF₀ field. -/
theorem maxRankLe_of_complex {K : Type*} [Field K] [CharZero K] [IsAlgClosed K]
    {m n p r : ℕ} (h : MaxRankLe ℂ m n p r) : MaxRankLe K m n p r := by
  let := FirstOrder.Ring.compatibleRingOfRing ℂ
  let := FirstOrder.Ring.compatibleRingOfRing K
  have hc := (FieldTransfer.realize_rankSentence (K := ℂ) m n p r).mpr h
  have ht := (FirstOrder.Field.ACF_isComplete (Or.inr rfl)).realize_sentence_iff
    (FieldTransfer.rankSentence m n p r) ℂ |>.mp hc
  exact (FieldTransfer.realize_rankSentence (K := K) m n p r).mp
    (ht.realize_sentence K)

/-- Conversely, a rank upper bound over an ACF₀ field holds over `ℂ`. -/
theorem maxRankLe_complex_of {K : Type*} [Field K] [CharZero K] [IsAlgClosed K]
    {m n p r : ℕ} (h : MaxRankLe K m n p r) : MaxRankLe ℂ m n p r := by
  let := FirstOrder.Ring.compatibleRingOfRing ℂ
  let := FirstOrder.Ring.compatibleRingOfRing K
  have hc := (FieldTransfer.realize_rankSentence (K := K) m n p r).mpr h
  have ht := (FirstOrder.Field.ACF_isComplete (Or.inr rfl)).realize_sentence_iff
    (FieldTransfer.rankSentence m n p r) K |>.mp hc
  exact (FieldTransfer.realize_rankSentence (K := ℂ) m n p r).mp
    (ht.realize_sentence ℂ)

end MaxrankLinearErrorFull
