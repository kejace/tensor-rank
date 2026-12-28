module

public import Maxrank444.Real.PersistentPfaffianNetCore

/-!
# Off-diagonal strata of the persistent Pfaffian net

All intersection statements below concern matrices with zero diagonal.
Triple intersections are taken within a single family.
The reality result here assumes reality of the completed outer product.
Full off-diagonal descent and the general central-element rank theorem
are not established in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix

/-- An off-diagonal outer product. -/
def InImage (p : Mat ℂ) : Prop :=
  ∃ u v : Fin 4 → ℂ, offdiag (vecMulVec u v) = p

/-- Support on a row together with the corresponding column. -/
def InCross (c : Fin 4) (p : Mat ℂ) : Prop :=
  ∀ i j, i ≠ c → j ≠ c → p i j = 0

/-- A missing row and column. -/
def InBlock (c : Fin 4) (p : Mat ℂ) : Prop :=
  ∀ i, p c i = 0 ∧ p i c = 0

/-- Matrices supported on two opposing entries have an outer product. -/
theorem opposing_entries_inImage (p : Mat ℂ) (a b : Fin 4) (hab : a ≠ b)
    (hd : ∀ i, p i i = 0)
    (hs : ∀ i j, i ≠ j → (i ≠ a ∨ j ≠ b) → (i ≠ b ∨ j ≠ a) → p i j = 0) :
    InImage p := by
  classical
  refine ⟨fun i => if i = a ∨ i = b then 1 else 0,
    fun j => if j = a then p b a else if j = b then p a b else 0, ?_⟩
  ext i j
  by_cases hij : i = j
  · subst j
    simp [offdiag, hd]
  · by_cases hia : i = a <;> by_cases hib : i = b <;>
      by_cases hja : j = a <;> by_cases hjb : j = b <;>
      simp_all [offdiag, vecMulVec_apply]

/-- Two distinct crosses meet only in their opposing entries. -/
theorem cross_pair_support (p : Mat ℂ) {a b : Fin 4} (hab : a ≠ b)
    (ha : InCross a p) (hb : InCross b p) (i j : Fin 4) (hij : i ≠ j)
    (h₁ : i ≠ a ∨ j ≠ b) (h₂ : i ≠ b ∨ j ≠ a) : p i j = 0 := by
  by_cases hia : i = a
  · subst i
    exact hb a j hab (by tauto)
  · by_cases hja : j = a
    · subst j
      exact hb i a (by tauto) hab
    · exact ha i j hia hja

/-- Same-family cross intersections lie in the outer-product image. -/
theorem cross_pair_inImage (p : Mat ℂ) (hd : ∀ i, p i i = 0)
    {a b : Fin 4} (ha : InCross a p) (hb : InCross b p) (hab : a ≠ b) :
    InImage p := by
  exact opposing_entries_inImage p a b hab hd (cross_pair_support p hab ha hb)

/-- A block intersection is supported on the complementary two indices. -/
theorem block_pair_inImage (p : Mat ℂ) (hd : ∀ i, p i i = 0)
    {a b : Fin 4} (ha : InBlock a p) (hb : InBlock b p) (hab : a ≠ b) :
    InImage p := by
  have aux (a b c d : Fin 4) (hcover : ∀ i, i = a ∨ i = b ∨ i = c ∨ i = d)
      (hcd : c ≠ d) (ha : InBlock a p) (hb : InBlock b p) : InImage p := by
    apply opposing_entries_inImage p c d hcd hd
    intro i j hij h₁ h₂
    rcases hcover i with hi | hi | hi | hi <;> subst i
    · exact (ha j).1
    · exact (hb j).1
    · rcases hcover j with hj | hj | hj | hj <;> subst j
      · exact (ha c).2
      · exact (hb c).2
      · exact (hij rfl).elim
      · tauto
    · rcases hcover j with hj | hj | hj | hj <;> subst j
      · exact (ha d).2
      · exact (hb d).2
      · tauto
      · exact (hij rfl).elim
  fin_cases a <;> fin_cases b
  all_goals first
    | exact (hab rfl).elim
    | exact aux 0 1 2 3 (by decide) (by decide) ha hb
    | exact aux 0 2 1 3 (by decide) (by decide) ha hb
    | exact aux 0 3 1 2 (by decide) (by decide) ha hb
    | exact aux 1 0 2 3 (by decide) (by decide) ha hb
    | exact aux 1 2 0 3 (by decide) (by decide) ha hb
    | exact aux 1 3 0 2 (by decide) (by decide) ha hb
    | exact aux 2 0 1 3 (by decide) (by decide) ha hb
    | exact aux 2 1 0 3 (by decide) (by decide) ha hb
    | exact aux 2 3 0 1 (by decide) (by decide) ha hb
    | exact aux 3 0 1 2 (by decide) (by decide) ha hb
    | exact aux 3 1 0 2 (by decide) (by decide) ha hb
    | exact aux 3 2 0 1 (by decide) (by decide) ha hb

/-- Three distinct crosses have zero intersection. -/
theorem cross_triple_eq_zero (p : Mat ℂ) (hd : ∀ i, p i i = 0)
    {a b c : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : InCross a p) (hb : InCross b p) (hc : InCross c p) : p = 0 := by
  ext i j
  by_cases hij : i = j
  · subst j
    exact hd i
  · by_cases h₁ : i = a ∧ j = b
    · obtain ⟨hi, hj⟩ := h₁
      subst i
      subst j
      exact hc a b hac hbc
    · by_cases h₂ : i = b ∧ j = a
      · obtain ⟨hi, hj⟩ := h₂
        subst i
        subst j
        exact hc b a hbc hac
      · exact cross_pair_support p hab ha hb i j hij (by tauto) (by tauto)

/-- Three distinct blocks have zero intersection. -/
theorem block_triple_eq_zero (p : Mat ℂ) (hd : ∀ i, p i i = 0)
    {a b c : Fin 4} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : InBlock a p) (hb : InBlock b p) (hc : InBlock c p) : p = 0 := by
  ext i j
  by_cases hij : i = j
  · subst j
    exact hd i
  · have cover : i = a ∨ i = b ∨ i = c ∨ j = a ∨ j = b ∨ j = c := by
      omega
    rcases cover with rfl | rfl | rfl | rfl | rfl | rfl
    · exact (ha j).1
    · exact (hb j).1
    · exact (hc j).1
    · exact (ha i).2
    · exact (hb i).2
    · exact (hc i).2

/-- A cross and the block with the same center meet at zero. -/
theorem cross_block_same_eq_zero (p : Mat ℂ) {c : Fin 4}
    (ha : InCross c p) (hb : InBlock c p) : p = 0 := by
  ext i j
  by_cases hi : i = c
  · subst i
    exact (hb j).1
  · by_cases hj : j = c
    · subst j
      exact (hb i).2
    · exact ha i j hi hj

-- Coordinate verification of a support-normalized factorization.
local macro "finish_image" : tactic =>
  `(tactic| (ext i j; fin_cases i <;> fin_cases j <;>
    simp_all [offdiag, vecMulVec_apply] <;> field_simp <;> grind))

set_option maxHeartbeats 0 in
/-- The six complementary minors cut out the image, cross, and block strata. -/
theorem sixMinorVariety_classification (p : Mat ℂ) (hd : ∀ i, p i i = 0)
    (h : ∀ i j k l : Fin 4, i ≠ j → i ≠ k → i ≠ l →
      j ≠ k → j ≠ l → k ≠ l → complementaryMinor p i j k l = 0) :
    InImage p ∨ (∃ c, InCross c p) ∨ (∃ c, InBlock c p) := by
  classical
  have h0 := h 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h1 := h 0 2 1 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h2 := h 0 3 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h3 := h 1 2 0 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h4 := h 1 3 0 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have h5 := h 2 3 0 1 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  clear h
  simp only [complementaryMinor] at h0 h1 h2 h3 h4 h5
  change (∃ u v, offdiag (vecMulVec u v) = p) ∨
    (∃ c, ∀ i j, i ≠ c → j ≠ c → p i j = 0) ∨
    (∃ c, ∀ i, p c i = 0 ∧ p i c = 0)
  by_cases h01 : p 0 1 = 0
  · by_cases h02 : p 0 2 = 0
    · by_cases h03 : p 0 3 = 0
      · by_cases h10 : p 1 0 = 0
        · by_cases h20 : p 2 0 = 0
          · by_cases h30 : p 3 0 = 0
            · right; right; refine ⟨0, ?_⟩; intro i; fin_cases i <;> simp_all
            · by_cases h12 : p 1 2 = 0
              · by_cases h21 : p 2 1 = 0
                · right; left; refine ⟨3, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
          · by_cases h13 : p 1 3 = 0
            · by_cases h30 : p 3 0 = 0
              · by_cases h31 : p 3 1 = 0
                · right; left; refine ⟨2, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                · simp_all [mul_eq_zero]
              · by_cases h12 : p 1 2 = 0
                · by_cases h21 : p 2 1 = 0
                  · by_cases h31 : p 3 1 = 0
                    · right; right; refine ⟨1, ?_⟩; intro i; fin_cases i <;> simp_all
                    · simp_all [mul_eq_zero]
                  · by_cases h31 : p 3 1 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h23 : p 2 3 = 0
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![0, 0, 1, (p 3 0 / (p 2 0))], ![p 2 0, p 2 1, 0, 0], ?_⟩; finish_image
                        · left; refine ⟨![0, 0, 1, (p 3 0 / (p 2 0))], ![p 2 0, p 2 1, (p 3 2 / (p 3 0 / (p 2 0))), 0], ?_⟩; finish_image
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![0, 0, 1, (p 3 0 / (p 2 0))], ![p 2 0, p 2 1, 0, p 2 3], ?_⟩; finish_image
                        · left; refine ⟨![0, 0, 1, (p 3 0 / (p 2 0))], ![p 2 0, p 2 1, (p 3 2 / (p 3 0 / (p 2 0))), p 2 3], ?_⟩; finish_image
                · simp_all [mul_eq_zero]
            · simp_all [mul_eq_zero]
        · by_cases h20 : p 2 0 = 0
          · by_cases h23 : p 2 3 = 0
            · by_cases h30 : p 3 0 = 0
              · by_cases h32 : p 3 2 = 0
                · right; left; refine ⟨1, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                · simp_all [mul_eq_zero]
              · by_cases h21 : p 2 1 = 0
                · by_cases h12 : p 1 2 = 0
                  · by_cases h32 : p 3 2 = 0
                    · right; right; refine ⟨2, ?_⟩; intro i; fin_cases i <;> simp_all
                    · simp_all [mul_eq_zero]
                  · by_cases h32 : p 3 2 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h13 : p 1 3 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![0, 1, 0, (p 3 0 / (p 1 0))], ![p 1 0, 0, p 1 2, 0], ?_⟩; finish_image
                        · left; refine ⟨![0, 1, 0, (p 3 0 / (p 1 0))], ![p 1 0, (p 3 1 / (p 3 0 / (p 1 0))), p 1 2, 0], ?_⟩; finish_image
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![0, 1, 0, (p 3 0 / (p 1 0))], ![p 1 0, 0, p 1 2, p 1 3], ?_⟩; finish_image
                        · left; refine ⟨![0, 1, 0, (p 3 0 / (p 1 0))], ![p 1 0, (p 3 1 / (p 3 0 / (p 1 0))), p 1 2, p 1 3], ?_⟩; finish_image
                · simp_all [mul_eq_zero]
            · simp_all [mul_eq_zero]
          · by_cases h13 : p 1 3 = 0
            · by_cases h23 : p 2 3 = 0
              · by_cases h30 : p 3 0 = 0
                · by_cases h31 : p 3 1 = 0
                  · by_cases h32 : p 3 2 = 0
                    · right; right; refine ⟨3, ?_⟩; intro i; fin_cases i <;> simp_all
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
                · by_cases h12 : p 1 2 = 0
                  · by_cases h32 : p 3 2 = 0
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h31 : p 3 1 = 0
                        · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), 0, 0], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · by_cases h32 : p 3 2 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, 0, p 1 2, 0], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), p 1 2, 0], ?_⟩; finish_image
              · simp_all [mul_eq_zero]
            · by_cases h23 : p 2 3 = 0
              · simp_all [mul_eq_zero]
              · by_cases h30 : p 3 0 = 0
                · by_cases h31 : p 3 1 = 0
                  · by_cases h32 : p 3 2 = 0
                    · by_cases h12 : p 1 2 = 0
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), 0], ![p 1 0, 0, 0, p 1 3], ?_⟩; finish_image
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), 0], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), 0, p 1 3], ?_⟩; finish_image
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), 0], ![p 1 0, 0, p 1 2, p 1 3], ?_⟩; finish_image
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), 0], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), p 1 2, p 1 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
                · by_cases h12 : p 1 2 = 0
                  · by_cases h32 : p 3 2 = 0
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, 0, 0, p 1 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), 0, p 1 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · by_cases h32 : p 3 2 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, 0, p 1 2, p 1 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![0, 1, (p 2 0 / (p 1 0)), (p 3 0 / (p 1 0))], ![p 1 0, (p 2 1 / (p 2 0 / (p 1 0))), p 1 2, p 1 3], ?_⟩; finish_image
      · by_cases h12 : p 1 2 = 0
        · by_cases h21 : p 2 1 = 0
          · by_cases h10 : p 1 0 = 0
            · by_cases h20 : p 2 0 = 0
              · right; left; refine ⟨3, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
              · by_cases h13 : p 1 3 = 0
                · by_cases h31 : p 3 1 = 0
                  · right; right; refine ⟨1, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · simp_all [mul_eq_zero]
            · by_cases h32 : p 3 2 = 0
              · by_cases h20 : p 2 0 = 0
                · by_cases h23 : p 2 3 = 0
                  · right; right; refine ⟨2, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · by_cases h31 : p 3 1 = 0
                  · by_cases h13 : p 1 3 = 0
                    · by_cases h23 : p 2 3 = 0
                      · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                      · simp_all [mul_eq_zero]
                    · by_cases h23 : p 2 3 = 0
                      · simp_all [mul_eq_zero]
                      · by_cases h30 : p 3 0 = 0
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 3 / (p 0 3)), 0], ![(p 1 0 / (p 1 3 / (p 0 3))), 0, 0, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 3 / (p 0 3)), (p 3 0 / ((p 1 0 / (p 1 3 / (p 0 3)))))], ![(p 1 0 / (p 1 3 / (p 0 3))), 0, 0, p 0 3], ?_⟩; finish_image
                  · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
          · simp_all [mul_eq_zero]
        · simp_all [mul_eq_zero]
    · by_cases h31 : p 3 1 = 0
      · by_cases h03 : p 0 3 = 0
        · by_cases h13 : p 1 3 = 0
          · by_cases h10 : p 1 0 = 0
            · by_cases h30 : p 3 0 = 0
              · right; left; refine ⟨2, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
              · by_cases h12 : p 1 2 = 0
                · by_cases h21 : p 2 1 = 0
                  · right; right; refine ⟨1, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · simp_all [mul_eq_zero]
            · by_cases h23 : p 2 3 = 0
              · by_cases h30 : p 3 0 = 0
                · by_cases h32 : p 3 2 = 0
                  · right; right; refine ⟨3, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · by_cases h21 : p 2 1 = 0
                  · by_cases h12 : p 1 2 = 0
                    · by_cases h32 : p 3 2 = 0
                      · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                      · simp_all [mul_eq_zero]
                    · by_cases h32 : p 3 2 = 0
                      · simp_all [mul_eq_zero]
                      · by_cases h20 : p 2 0 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 2 / (p 0 2))], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, 0], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 0 / ((p 1 0 / (p 1 2 / (p 0 2))))), (p 3 2 / (p 0 2))], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, 0], ?_⟩; finish_image
                  · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
          · simp_all [mul_eq_zero]
        · by_cases h21 : p 2 1 = 0
          · by_cases h12 : p 1 2 = 0
            · by_cases h13 : p 1 3 = 0
              · by_cases h10 : p 1 0 = 0
                · right; right; refine ⟨1, ?_⟩; intro i; fin_cases i <;> simp_all
                · by_cases h23 : p 2 3 = 0
                  · by_cases h32 : p 3 2 = 0
                    · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
            · by_cases h13 : p 1 3 = 0
              · simp_all [mul_eq_zero]
              · by_cases h10 : p 1 0 = 0
                · by_cases h20 : p 2 0 = 0
                  · by_cases h30 : p 3 0 = 0
                    · by_cases h23 : p 2 3 = 0
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, 0], ![0, 0, p 0 2, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 2 / (p 0 2))], ![0, 0, p 0 2, p 0 3], ?_⟩; finish_image
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 3 / (p 0 3)), 0], ![0, 0, p 0 2, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 3 / (p 0 3)), (p 3 2 / (p 0 2))], ![0, 0, p 0 2, p 0 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
                · by_cases h20 : p 2 0 = 0
                  · by_cases h23 : p 2 3 = 0
                    · by_cases h30 : p 3 0 = 0
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, 0], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h32 : p 3 2 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 2 / (p 0 2))], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, p 0 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · by_cases h23 : p 2 3 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h30 : p 3 0 = 0
                      · by_cases h32 : p 3 2 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 3 / (p 0 3)), 0], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h32 : p 3 2 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 3 / (p 0 3)), (p 3 2 / (p 0 2))], ![(p 1 0 / (p 1 2 / (p 0 2))), 0, p 0 2, p 0 3], ?_⟩; finish_image
          · simp_all [mul_eq_zero]
      · simp_all [mul_eq_zero]
  · by_cases h02 : p 0 2 = 0
    · by_cases h32 : p 3 2 = 0
      · by_cases h03 : p 0 3 = 0
        · by_cases h23 : p 2 3 = 0
          · by_cases h20 : p 2 0 = 0
            · by_cases h30 : p 3 0 = 0
              · right; left; refine ⟨1, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
              · by_cases h12 : p 1 2 = 0
                · by_cases h21 : p 2 1 = 0
                  · right; right; refine ⟨2, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · simp_all [mul_eq_zero]
            · by_cases h13 : p 1 3 = 0
              · by_cases h30 : p 3 0 = 0
                · by_cases h31 : p 3 1 = 0
                  · right; right; refine ⟨3, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · by_cases h12 : p 1 2 = 0
                  · by_cases h21 : p 2 1 = 0
                    · by_cases h31 : p 3 1 = 0
                      · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                      · simp_all [mul_eq_zero]
                    · by_cases h31 : p 3 1 = 0
                      · simp_all [mul_eq_zero]
                      · by_cases h10 : p 1 0 = 0
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, 0, 0], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 0 / ((p 2 0 / (p 2 1 / (p 0 1))))), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, 0, 0], ?_⟩; finish_image
                  · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
          · simp_all [mul_eq_zero]
        · by_cases h12 : p 1 2 = 0
          · by_cases h21 : p 2 1 = 0
            · by_cases h23 : p 2 3 = 0
              · by_cases h20 : p 2 0 = 0
                · right; right; refine ⟨2, ?_⟩; intro i; fin_cases i <;> simp_all
                · by_cases h13 : p 1 3 = 0
                  · by_cases h31 : p 3 1 = 0
                    · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
            · by_cases h23 : p 2 3 = 0
              · simp_all [mul_eq_zero]
              · by_cases h10 : p 1 0 = 0
                · by_cases h20 : p 2 0 = 0
                  · by_cases h30 : p 3 0 = 0
                    · by_cases h13 : p 1 3 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), 0], ![0, p 0 1, 0, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, 0, p 0 3], ?_⟩; finish_image
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 1 / (p 0 1)), 0], ![0, p 0 1, 0, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, 0, p 0 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · by_cases h13 : p 1 3 = 0
                    · by_cases h30 : p 3 0 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), 0], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, 0, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, 0, p 0 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                · by_cases h13 : p 1 3 = 0
                  · simp_all [mul_eq_zero]
                  · by_cases h20 : p 2 0 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h30 : p 3 0 = 0
                      · by_cases h31 : p 3 1 = 0
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 1 / (p 0 1)), 0], ![(p 1 0 / (p 1 3 / (p 0 3))), p 0 1, 0, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h31 : p 3 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 3 / (p 0 3)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 1 0 / (p 1 3 / (p 0 3))), p 0 1, 0, p 0 3], ?_⟩; finish_image
          · simp_all [mul_eq_zero]
      · simp_all [mul_eq_zero]
    · by_cases h31 : p 3 1 = 0
      · by_cases h32 : p 3 2 = 0
        · by_cases h12 : p 1 2 = 0
          · by_cases h13 : p 1 3 = 0
            · by_cases h21 : p 2 1 = 0
              · by_cases h23 : p 2 3 = 0
                · right; left; refine ⟨0, ?_⟩; intro i j hi hj; fin_cases i <;> fin_cases j <;> simp_all
                · simp_all [mul_eq_zero]
              · by_cases h30 : p 3 0 = 0
                · by_cases h03 : p 0 3 = 0
                  · by_cases h23 : p 2 3 = 0
                    · right; right; refine ⟨3, ?_⟩; intro i; fin_cases i <;> simp_all
                    · simp_all [mul_eq_zero]
                  · by_cases h23 : p 2 3 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h10 : p 1 0 = 0
                      · by_cases h20 : p 2 0 = 0
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), 0], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), 0], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                      · simp_all [mul_eq_zero]
                · simp_all [mul_eq_zero]
            · simp_all [mul_eq_zero]
          · by_cases h30 : p 3 0 = 0
            · by_cases h03 : p 0 3 = 0
              · by_cases h13 : p 1 3 = 0
                · by_cases h23 : p 2 3 = 0
                  · right; right; refine ⟨3, ?_⟩; intro i; fin_cases i <;> simp_all
                  · simp_all [mul_eq_zero]
                · simp_all [mul_eq_zero]
              · by_cases h13 : p 1 3 = 0
                · simp_all [mul_eq_zero]
                · by_cases h21 : p 2 1 = 0
                  · by_cases h23 : p 2 3 = 0
                    · by_cases h20 : p 2 0 = 0
                      · by_cases h10 : p 1 0 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, 0], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, 0], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                      · simp_all [mul_eq_zero]
                    · simp_all [mul_eq_zero]
                  · by_cases h23 : p 2 3 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h10 : p 1 0 = 0
                      · by_cases h20 : p 2 0 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), 0], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h20 : p 2 0 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), 0], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
            · simp_all [mul_eq_zero]
        · simp_all [mul_eq_zero]
      · by_cases h32 : p 3 2 = 0
        · simp_all [mul_eq_zero]
        · by_cases h03 : p 0 3 = 0
          · by_cases h13 : p 1 3 = 0
            · by_cases h23 : p 2 3 = 0
              · by_cases h10 : p 1 0 = 0
                · by_cases h30 : p 3 0 = 0
                  · by_cases h20 : p 2 0 = 0
                    · by_cases h12 : p 1 2 = 0
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![1, 0, 0, (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, 0], ?_⟩; finish_image
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, 0], ?_⟩; finish_image
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, 0], ?_⟩; finish_image
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, 0], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · by_cases h12 : p 1 2 = 0
                    · by_cases h20 : p 2 0 = 0
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![1, 0, 0, (p 3 1 / (p 0 1))], ![(p 3 0 / (p 3 1 / (p 0 1))), p 0 1, p 0 2, 0], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h21 : p 2 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, p 0 2, 0], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                · by_cases h12 : p 1 2 = 0
                  · simp_all [mul_eq_zero]
                  · by_cases h30 : p 3 0 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h20 : p 2 0 = 0
                      · by_cases h21 : p 2 1 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 1 / (p 0 1))], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, 0], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h21 : p 2 1 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, 0], ?_⟩; finish_image
              · simp_all [mul_eq_zero]
            · simp_all [mul_eq_zero]
          · by_cases h12 : p 1 2 = 0
            · by_cases h10 : p 1 0 = 0
              · by_cases h13 : p 1 3 = 0
                · by_cases h21 : p 2 1 = 0
                  · by_cases h20 : p 2 0 = 0
                    · by_cases h23 : p 2 3 = 0
                      · by_cases h30 : p 3 0 = 0
                        · left; refine ⟨![1, 0, 0, (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · left; refine ⟨![1, 0, 0, (p 3 1 / (p 0 1))], ![(p 3 0 / (p 3 1 / (p 0 1))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                      · simp_all [mul_eq_zero]
                    · simp_all [mul_eq_zero]
                  · by_cases h23 : p 2 3 = 0
                    · simp_all [mul_eq_zero]
                    · by_cases h20 : p 2 0 = 0
                      · by_cases h30 : p 3 0 = 0
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h30 : p 3 0 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, 0, (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 2 0 / (p 2 1 / (p 0 1))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                · simp_all [mul_eq_zero]
              · simp_all [mul_eq_zero]
            · by_cases h13 : p 1 3 = 0
              · simp_all [mul_eq_zero]
              · by_cases h10 : p 1 0 = 0
                · by_cases h20 : p 2 0 = 0
                  · by_cases h30 : p 3 0 = 0
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h23 : p 2 3 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · by_cases h23 : p 2 3 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![0, p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                    · simp_all [mul_eq_zero]
                  · simp_all [mul_eq_zero]
                · by_cases h30 : p 3 0 = 0
                  · simp_all [mul_eq_zero]
                  · by_cases h20 : p 2 0 = 0
                    · by_cases h21 : p 2 1 = 0
                      · by_cases h23 : p 2 3 = 0
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), 0, (p 3 1 / (p 0 1))], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image
                        · simp_all [mul_eq_zero]
                      · simp_all [mul_eq_zero]
                    · by_cases h21 : p 2 1 = 0
                      · simp_all [mul_eq_zero]
                      · by_cases h23 : p 2 3 = 0
                        · simp_all [mul_eq_zero]
                        · left; refine ⟨![1, (p 1 2 / (p 0 2)), (p 2 1 / (p 0 1)), (p 3 1 / (p 0 1))], ![(p 1 0 / (p 1 2 / (p 0 2))), p 0 1, p 0 2, p 0 3], ?_⟩; finish_image

/-- Descent of a completed outer product, without nonvanishing assumptions. -/
theorem reality_descent_product (u v : Fin 4 → ℂ)
    (hr : ∀ i j, u (sigma i) * v (sigma j) = star (u i * v j)) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  classical
  by_cases hu : u = 0
  · subst u
    exact ⟨0, 0, by intro i; simp, by intro i; simp, by ext i j; simp [offdiag]⟩
  by_cases hv : v = 0
  · subst v
    exact ⟨0, 0, by intro i; simp, by intro i; simp, by ext i j; simp [offdiag]⟩
  obtain ⟨k, hk⟩ : ∃ k, u k ≠ 0 := Function.ne_iff.mp hu
  obtain ⟨j, hj⟩ : ∃ j, v j ≠ 0 := Function.ne_iff.mp hv
  have hinv : sigma (sigma j) = j := Equiv.swap_apply_self 2 3 j
  let s : ℂ := if v j + v (sigma j) ≠ 0 then v j + v (sigma j)
    else Complex.I * (v j - v (sigma j))
  have hs : s ≠ 0 := by
    by_cases hh : v j + v (sigma j) ≠ 0
    · simpa only [s, ite_eq_left hh] using hh
    · have hh' : v j + v (sigma j) = 0 := not_not.mp hh
      have he : v j - v (sigma j) ≠ 0 := by
        intro he
        apply hj
        grind
      simpa only [s, ite_eq_right hh] using mul_ne_zero Complex.I_ne_zero he
  have ha : SigmaReal (fun i => u i * s) := by
    intro i
    have h₁ := hr i j
    have h₂ := hr i (sigma j)
    rw [hinv] at h₂
    change u (sigma i) * s = star (u i * s)
    by_cases hh : v j + v (sigma j) ≠ 0
    · simp only [s, ite_eq_left hh, mul_add, star_add]
      rw [h₁, h₂]
      ring
    · simp only [s, ite_eq_right hh]
      calc
        u (sigma i) * (Complex.I * (v j - v (sigma j))) =
            Complex.I * (u (sigma i) * v j - u (sigma i) * v (sigma j)) := by ring
        _ = Complex.I * (star (u i * v (sigma j)) - star (u i * v j)) := by
          rw [h₁, h₂]
        _ = star (u i * (Complex.I * (v j - v (sigma j)))) := by
          simp only [star_mul, star_sub]
          simp
          ring
  refine ⟨fun i => u i * s, fun j => v j / s, ha, ?_, ?_⟩
  · intro i
    have hak : u (sigma k) * s = star (u k * s) := ha k
    have hnon : u (sigma k) * s ≠ 0 := by
      rw [hak]
      exact star_ne_zero.mpr (mul_ne_zero hk hs)
    apply mul_left_cancel₀ hnon
    calc
      (u (sigma k) * s) * (v (sigma i) / s) = u (sigma k) * v (sigma i) := by
        field_simp
      _ = star (u k * v i) := hr k i
      _ = star (u k * s) * star (v i / s) := by
        rw [← star_mul]
        congr 1
        field_simp
      _ = (u (sigma k) * s) * star (v i / s) := by rw [hak]
  · ext i j
    by_cases hij : i = j
    · simp [offdiag, hij]
    · simp only [offdiag, hij, ↓reduceIte, vecMulVec_apply]
      field_simp

end Maxrank444.Real.PersistentPfaffianNet
