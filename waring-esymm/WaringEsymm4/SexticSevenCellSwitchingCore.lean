module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.LinearCombination

/-!
# W44: the cell switching algebraic and finite core

The conventions are those of REPORT §§4–6 and Audit 72. Cubic arcs `(i,j)`
represent `yᵢ² yⱼ`. The six squarefree pairs are 01,02,03,12,13,23;
the four triples are 012,013,023,123. No border rank conclusion is asserted here.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenCellSwitchingCore
open Matrix

/-- Finite coordinate spans have the expected dimension. -/
private theorem coordinate_span_finrank {K V ι : Type*} [Field K]
    [AddCommGroup V] [Module K V] [DecidableEq ι]
    (e : Module.Basis ι K V) (T : Finset ι) :
    Module.finrank K (Submodule.span K (e '' (T : Set ι))) = T.card := by
  have heq : Set.range (e ∘ fun i : T => (i : ι)) = e '' (T : Set ι) := by
    ext x
    simp
  have h := finrank_span_eq_card (e.linearIndependent.comp (fun i : T => (i : ι))
    Subtype.val_injective)
  change Module.finrank K (Submodule.span K (Set.range (e ∘ fun i : T => (i : ι)))) =
    Fintype.card T at h
  rw [heq] at h
  simpa only [Fintype.card_coe] using h

/-- Cell switching in an arbitrary finite dimensional open cell. Only the one
pivot row is needed, so the statement also applies without choosing other rows. -/
private theorem cell_switching_of_isCompl {K V ι : Type*} [Field K] [AddCommGroup V]
    [Module K V] [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V)
    (S : Finset ι) (K3 : Submodule K V) (τ : ι → ι → K)
    (hcell : IsCompl K3 (Submodule.span K (e '' (S : Set ι))))
    (c₀ s₀ : ι) (hc : c₀ ∉ S) (hs : s₀ ∈ S)
    (hrow : e c₀ - ∑ s ∈ S, τ c₀ s • e s ∈ K3) (hp : τ c₀ s₀ ≠ 0) :
    IsCompl K3 (Submodule.span K (e '' (↑(S.erase s₀ ∪ {c₀}) : Set ι))) := by
  let : FiniteDimensional K V := e.finiteDimensional_of_finite
  let T := S.erase s₀ ∪ {c₀}
  let W := Submodule.span K (e '' (T : Set ι))
  let L := K3 ⊔ W
  have he (i : ι) (hi : i ∈ T) : e i ∈ L :=
    (show W ≤ L from le_sup_right) (Submodule.subset_span ⟨i, hi, rfl⟩)
  have hsum : ∑ i ∈ S.erase s₀, τ c₀ i • e i ∈ L := by
    apply Submodule.sum_mem
    intro i hi
    exact L.smul_mem _ (he i (Finset.mem_union_left _ hi))
  have hv : τ c₀ s₀ • e s₀ ∈ L := by
    have hr : e c₀ - ∑ s ∈ S, τ c₀ s • e s ∈ L := (show K3 ≤ L from le_sup_left) hrow
    have ht := L.sub_mem (L.sub_mem (he c₀ (by simp [T])) hr) hsum
    simpa [← Finset.sum_erase_add _ _ hs] using ht
  have hsL : e s₀ ∈ L := (Submodule.smul_mem_iff _ hp).mp hv
  have hSL : Submodule.span K (e '' (S : Set ι)) ≤ L := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, hi, rfl⟩
    by_cases h : i = s₀
    · simpa [h] using hsL
    · exact he i (Finset.mem_union_left _ (Finset.mem_erase.mpr ⟨h, hi⟩))
  have htop : K3 ⊔ W = ⊤ := by
    apply top_unique
    rw [← hcell.codisjoint.eq_top]
    exact sup_le le_sup_left hSL
  have hcard : T.card = S.card := by
    have hcT : c₀ ∉ S.erase s₀ := fun h => hc (Finset.mem_of_mem_erase h)
    rw [show T = insert c₀ (S.erase s₀) by ext i; simp [T],
      Finset.card_insert_of_notMem hcT, Finset.card_erase_of_mem hs]
    have := Finset.card_pos.mpr ⟨s₀, hs⟩
    omega
  have hdim := Submodule.finrank_add_eq_of_isCompl hcell
  rw [coordinate_span_finrank e S] at hdim
  have hW : Module.finrank K W = S.card :=
    (coordinate_span_finrank e T).trans hcard
  have hi := Submodule.finrank_sup_add_finrank_inf_eq K3 W
  rw [htop, finrank_top, hW, hdim] at hi
  change IsCompl K3 W
  exact ⟨disjoint_iff.mpr (Submodule.finrank_eq_zero.mp (by omega)),
    codisjoint_iff.mpr htop⟩

/-- The graph subspace of a linear map from leading to standard coordinates. -/
noncomputable def cellGraph {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V) (S : Finset ι)
    (τ : ι → ι → K) : Submodule K V := by
  classical
  exact Submodule.span K (↑((Sᶜ).image (fun c => e c - ∑ s ∈ S, τ c s • e s)) : Set V)

private theorem cellGraph_isCompl {K V ι : Type*} [Field K] [AddCommGroup V]
    [Module K V] [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V)
    (S : Finset ι) (τ : ι → ι → K) :
    IsCompl (cellGraph e S τ) (Submodule.span K (e '' (S : Set ι))) := by
  classical
  let : FiniteDimensional K V := e.finiteDimensional_of_finite
  let G := cellGraph e S τ
  let W := Submodule.span K (e '' (S : Set ι))
  have hrow (c : ι) (hc : c ∉ S) : e c - ∑ s ∈ S, τ c s • e s ∈ G :=
    Submodule.subset_span (Finset.mem_image.mpr ⟨c, by simpa only [Finset.mem_compl] using hc, rfl⟩)
  have htail (c : ι) : ∑ s ∈ S, τ c s • e s ∈ W := by
    exact Submodule.sum_mem _ (fun s hs => W.smul_mem _
      (Submodule.subset_span ⟨s, hs, rfl⟩))
  have htop : G ⊔ W = ⊤ := by
    apply top_unique
    rw [← e.span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    change e i ∈ G ⊔ W
    by_cases hi : i ∈ S
    · exact (show W ≤ G ⊔ W from le_sup_right) (Submodule.subset_span ⟨i, hi, rfl⟩)
    · have h := (G ⊔ W).add_mem ((show G ≤ G ⊔ W from le_sup_left) (hrow i hi))
        ((show W ≤ G ⊔ W from le_sup_right) (htail i))
      rw [sub_add_cancel] at h
      exact h
  have hG : Module.finrank K G ≤ (Sᶜ).card :=
    (finrank_span_finset_le_card _).trans (Finset.card_image_le)
  have hW := coordinate_span_finrank e S
  change Module.finrank K W = S.card at hW
  have hd := Module.finrank_eq_card_basis e
  have hc := Finset.card_compl S
  have hs := Finset.card_le_univ S
  have hi := Submodule.finrank_sup_add_finrank_inf_eq G W
  rw [htop, finrank_top, hW] at hi
  change IsCompl G W
  exact ⟨disjoint_iff.mpr (Submodule.finrank_eq_zero.mp (by omega)),
    codisjoint_iff.mpr htop⟩

/-- Lemma 4.1 over any field. The open cell hypothesis follows from the graph
presentation, rather than being an additional assumption. -/
theorem cell_switching_isCompl {K V ι : Type*} [Field K] [AddCommGroup V]
    [Module K V] [Fintype ι] [DecidableEq ι] (e : Module.Basis ι K V)
    (S : Finset ι) (K3 : Submodule K V) (τ : ι → ι → K)
    (hK : K3 = cellGraph e S τ) (c₀ s₀ : ι)
    (hc : c₀ ∉ S) (hs : s₀ ∈ S) (hp : τ c₀ s₀ ≠ 0) :
    IsCompl K3 (Submodule.span K (e '' (↑(S.erase s₀ ∪ {c₀}) : Set ι))) := by
  classical
  subst K3
  apply cell_switching_of_isCompl e S _ τ (cellGraph_isCompl e S τ) c₀ s₀ hc hs
  · exact Submodule.subset_span (Finset.mem_image.mpr ⟨c₀, by simpa only [Finset.mem_compl] using hc, rfl⟩)
  · exact hp

/-- Multiplication by a squarefree quadric, with rows indexed by variables. -/
def w44Lemma611Matrix {K : Type*} [Field K] (φ : Fin 6 → K) :
    Matrix (Fin 4) (Fin 4) K :=
  !![φ 3, φ 4, φ 5, 0; φ 1, φ 2, 0, φ 5;
     φ 0, 0, φ 2, φ 4; 0, φ 0, φ 1, φ 3]

/-- A square minor larger than the rank vanishes. The index maps need not be injective. -/
private theorem minor_zero {K : Type*} [Field K] {m n k : ℕ}
    (M : Matrix (Fin m) (Fin n) K) (h : M.rank < k)
    (r : Fin k → Fin m) (c : Fin k → Fin n) :
    (M.submatrix r c).det = 0 := by
  by_contra hn
  have hr := Matrix.rank_of_det_ne_zero hn
  have hl := Matrix.rank_submatrix_le M r c
  simp only [Fintype.card_fin] at hr
  omega

/-- The two fixed kernel quadrics followed by the four products `zⱼ ν`. -/
def w44Lemma621Matrix {K : Type*} [Field K] (ν : Fin 4 → K) :
    Matrix (Fin 6) (Fin 6) K :=
  !![1, -1, 0, 0, -1, 1; 1, 0, -1, -1, 0, 1;
     ν 1, ν 2, ν 3, 0, 0, 0; ν 0, 0, 0, ν 2, ν 3, 0;
     0, ν 0, 0, ν 1, 0, ν 3; 0, 0, ν 0, 0, ν 1, ν 2]

/-- Lemma 6.1.1, valid over every field, including characteristic two. -/
theorem w44_lemma611_phi_eq_zero {K : Type*} [Field K] (φ : Fin 6 → K)
    (h : (w44Lemma611Matrix φ).rank ≤ 1) : φ = 0 := by
  have hm := minor_zero (w44Lemma611Matrix φ) (show _ < 2 by omega)
  have h0 : φ 0 * φ 0 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![2, 3] ![0, 1]
  have h1 : φ 1 * φ 1 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![1, 3] ![0, 2]
  have h2 : φ 2 * φ 2 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![1, 2] ![1, 2]
  have h3 : φ 3 * φ 3 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![0, 3] ![0, 3]
  have h4 : φ 4 * φ 4 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![0, 2] ![1, 3]
  have h5 : φ 5 * φ 5 = 0 := by
    simpa [w44Lemma611Matrix, Matrix.det_fin_two, Matrix.submatrix] using hm ![0, 1] ![2, 3]
  funext i
  fin_cases i <;> simp_all

/-- Lemma 6.2.1. Ten quadratic minors suffice; only division by two is needed. -/
theorem w44_lemma621_dim_ge_four {K : Type*} [Field K] (two_ne : (2 : K) ≠ 0)
    (ν : Fin 4 → K) (hν : ν ≠ 0) : 4 ≤ (w44Lemma621Matrix ν).rank := by
  by_contra h
  have hm := minor_zero (w44Lemma621Matrix ν) (show _ < 4 by omega)
  have h0 := hm ![0, 1, 2, 3] ![0, 1, 2, 3]
  have h1 := hm ![0, 1, 2, 3] ![0, 1, 2, 4]
  have h2 := hm ![0, 1, 2, 3] ![0, 1, 2, 5]
  have h3 := hm ![0, 1, 2, 3] ![0, 1, 3, 4]
  have h4 := hm ![0, 1, 2, 3] ![0, 1, 3, 5]
  have h5 := hm ![0, 1, 2, 4] ![0, 1, 2, 3]
  have h6 := hm ![0, 1, 2, 4] ![0, 1, 2, 4]
  have h7 := hm ![0, 1, 2, 4] ![0, 1, 3, 5]
  have h8 := hm ![0, 1, 2, 5] ![0, 1, 2, 3]
  have h9 := hm ![0, 1, 3, 4] ![0, 1, 2, 4]
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    w44Lemma621Matrix, Matrix.submatrix, Fin.succAbove] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9
  have z0 : (2 : K) * (ν 0 * ν 0) = 0 := by
    linear_combination (1) * h2 + (1) * h6 + (-1) * h8 + (-2) * h9
  have z1 : (2 : K) * (ν 1 * ν 1) = 0 := by
    linear_combination (2) * h0 + (3) * h2 + (-2) * h3 + (-4) * h4 + (2) * h5 + (1) * h6 + (-1) * h8
  have z2 : (2 : K) * (ν 2 * ν 2) = 0 := by
    linear_combination (2) * h0 + (5) * h2 + (-4) * h4 + (2) * h5 + (-1) * h6 + (-2) * h7 + (-1) * h8
  have z3 : (2 : K) * (ν 3 * ν 3) = 0 := by
    linear_combination (2) * h0 + (2) * h1 + (5) * h2 + (-2) * h3 + (-4) * h4 + (2) * h5 + (-1) * h6 + (-2) * h7 + (-1) * h8
  apply hν
  funext i
  fin_cases i <;> simp_all

/-- Cubic arcs encode the nonsquarefree monomials `yᵢ² yⱼ`. -/
abbrev W44Arc := Fin 7 × Fin 7

/-- The order is (7,3), (7,2,1)-0, -1, -2, -3. -/
def w44Stratum (t : Fin 5) : Finset W44Arc :=
  {(0,0), (0,1), (0,2), (0,3), (0,4), (0,5), (0,6)} ∪
    (![{(1,0), (1,1), (1,2)}, {(1,0), (1,1), (2,0)},
       {(1,0), (1,1), (2,1)}, {(1,0), (1,1), (2,2)},
       {(1,0), (1,1), (2,6)}] t)

/-- Table 4.2, independently expressed by the arc patterns in the report. -/
def w44Covered (t : Fin 5) (c s : W44Arc) : Prop :=
  (t = 2 ∧ s = (2,1) ∧
    ((2 ≤ c.1 ∧ c.2 = 0) ∨ (c.1 = 1 ∧ 2 ≤ c.2))) ∨
  (t = 3 ∧ ((s = (2,2) ∧
    ((2 ≤ c.1 ∧ c.2 ≤ 1) ∨ (c.1 = 1 ∧ 2 ≤ c.2))) ∨
    (s = (1,1) ∧ c = (2,0)))) ∨
  (t = 4 ∧ s = (2,6) ∧
    ((2 ≤ c.1 ∧ c.2 ≤ 1) ∨ (2 ≤ c.1 ∧ c.2 = c.1) ∨
      (c.1 = 1 ∧ 2 ≤ c.2)))

instance (t : Fin 5) (c s : W44Arc) : Decidable (w44Covered t c s) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- An exchange together with a permutation from the target to that exchange. -/
structure W44SwitchWitness where
  source : Fin 5
  leading : W44Arc
  standard : W44Arc
  target : Fin 5
  permutation : Equiv.Perm (Fin 7)

/-- The 46 witnesses from `audit72/switch_witnesses.json`, in its original order.
Both directions of each permutation are explicit and inverse laws use `decide`. -/
def w44SwitchWitnesses : Fin 46 → W44SwitchWitness :=
  ![
    ⟨2, (4,0), (2,1), 1,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (1,6), (2,1), 0,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨2, (1,3), (2,1), 0,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (3,0), (2,1), 1,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (5,0), (2,1), 1,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨2, (1,2), (2,1), 0,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (1,5), (2,1), 0,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨2, (2,0), (2,1), 1,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (1,4), (2,1), 0,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨2, (6,0), (2,1), 1,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨3, (4,0), (2,2), 1,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (3,1), (2,2), 2,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (5,1), (2,2), 2,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨3, (1,6), (2,2), 0,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨3, (1,3), (2,2), 0,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (3,0), (2,2), 1,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (5,0), (2,2), 1,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨3, (1,2), (2,2), 0,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (2,1), (2,2), 2,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (1,5), (2,2), 0,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨3, (6,1), (2,2), 2,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨3, (4,1), (2,2), 2,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (2,0), (1,1), 1,
      ⟨![0, 2, 1, 3, 4, 5, 6], ![0, 2, 1, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (2,0), (2,2), 1,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (1,4), (2,2), 0,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨3, (6,0), (2,2), 1,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨4, (4,0), (2,6), 1,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (3,1), (2,6), 2,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (5,1), (2,6), 2,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨4, (2,2), (2,6), 3,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (1,6), (2,6), 0,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨4, (1,3), (2,6), 0,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (3,0), (2,6), 1,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (3,3), (2,6), 3,
      ⟨![0, 1, 3, 2, 4, 5, 6], ![0, 1, 3, 2, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (5,0), (2,6), 1,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨4, (1,2), (2,6), 0,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (2,1), (2,6), 2,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (1,5), (2,6), 0,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨4, (6,1), (2,6), 2,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨4, (4,1), (2,6), 2,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (4,4), (2,6), 3,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (5,5), (2,6), 3,
      ⟨![0, 1, 5, 2, 3, 4, 6], ![0, 1, 3, 4, 5, 2, 6], by decide, by decide⟩⟩,
    ⟨4, (2,0), (2,6), 1,
      ⟨![0, 1, 2, 3, 4, 5, 6], ![0, 1, 2, 3, 4, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (1,4), (2,6), 0,
      ⟨![0, 1, 4, 2, 3, 5, 6], ![0, 1, 3, 4, 2, 5, 6], by decide, by decide⟩⟩,
    ⟨4, (6,0), (2,6), 1,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩,
    ⟨4, (6,6), (2,6), 3,
      ⟨![0, 1, 6, 2, 3, 4, 5], ![0, 1, 3, 4, 5, 6, 2], by decide, by decide⟩⟩]

/-- All structural requirements for a covered, strictly descending switch. -/
def W44SwitchWitness.Valid (w : W44SwitchWitness) : Prop :=
  w.leading ∉ w44Stratum w.source ∧ w.standard ∈ w44Stratum w.source ∧
  w44Covered w.source w.leading w.standard ∧ w.target < w.source ∧
  ((w44Stratum w.source).erase w.standard ∪ {w.leading}) =
    (w44Stratum w.target).image (fun a => (w.permutation a.1, w.permutation a.2))

instance (w : W44SwitchWitness) : Decidable w.Valid :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem w44_valid_witnesses : ∀ i, (w44SwitchWitnesses i).Valid := by
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
private theorem w44_covered_has_witness : ∀ t c s, w44Covered t c s →
    ∃ i : Fin 46, (w44SwitchWitnesses i).source = t ∧
      (w44SwitchWitnesses i).leading = c ∧ (w44SwitchWitnesses i).standard = s := by
  intro t
  fin_cases t <;> decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
/-- All five graphs have ten arcs, all 46 witnesses are valid, their source
counts are 0,0,10,16,20, and they exhaust the listed covered pairs. -/
theorem w44_all_46_covered_switches_verified :
    (∀ t, (w44Stratum t).card = 10) ∧
    (∀ i, (w44SwitchWitnesses i).Valid) ∧
    (∀ t, (Finset.univ.filter (fun i : Fin 46 =>
      (w44SwitchWitnesses i).source = t)).card = (![0,0,10,16,20] t)) ∧
    (∀ t c s, w44Covered t c s ↔ ∃ i : Fin 46,
      (w44SwitchWitnesses i).source = t ∧
      (w44SwitchWitnesses i).leading = c ∧ (w44SwitchWitnesses i).standard = s) := by
  constructor
  · decide
  constructor
  · exact w44_valid_witnesses
  constructor
  · decide
  · intro t c s
    constructor
    · exact w44_covered_has_witness t c s
    · rintro ⟨i, ht, hc, hs⟩
      have h := (w44_valid_witnesses i).2.2.1
      rw [ht, hc, hs] at h
      exact h

/-- W44's five weight vectors, with all four z weights written explicitly. -/
def w44Weights : Fin 5 → Fin 7 → ℕ :=
  ![![2,6,12,14,14,14,14], ![1,5,7,8,8,8,8], ![1,4,7,8,8,8,8],
    ![1,12,14,22,22,22,22], ![1,4,7,8,8,8,8]]

/-- Exponent vector of an arc, including loops `yᵢ³`. -/
def w44Exponent (a : W44Arc) (i : Fin 7) : ℕ :=
  (if i = a.1 then 2 else 0) + (if i = a.2 then 1 else 0)

/-- Cubic weight. -/
def w44Weight (t : Fin 5) (a : W44Arc) : ℕ :=
  2 * w44Weights t a.1 + w44Weights t a.2

/-- Weight followed by lexicographic order, with y₀ most significant. -/
def w44CubicLT (t : Fin 5) (s c : W44Arc) : Prop :=
  w44Weight t s < w44Weight t c ∨
    (w44Weight t s = w44Weight t c ∧ ∃ i : Fin 7,
      w44Exponent s i < w44Exponent c i ∧
      ∀ j : Fin 7, j < i → w44Exponent s j = w44Exponent c j)

instance (t : Fin 5) (s c : W44Arc) : Decidable (w44CubicLT t s c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- A degree-four monomial is in the leading cubic ideal when one of its
leading cubic divisors is present. The added variable is indexed by `i`. -/
def w44TieMultipleInLeadingIdeal (i : Fin 7) : Prop :=
  ∃ c : W44Arc, c ∉ w44Stratum 4 ∧ ∀ j : Fin 7,
    w44Exponent c j ≤ w44Exponent (2,6) j + (if j = i then 1 else 0)

instance (i : Fin 7) : Decidable (w44TieMultipleInLeadingIdeal i) :=
  inferInstanceAs (Decidable (∃ c : W44Arc, c ∉ w44Stratum 4 ∧ ∀ j : Fin 7,
    w44Exponent c j ≤ w44Exponent (2,6) j + (if j = i then 1 else 0)))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
/-- Exact (SEP*) in all five strata and the orbit-3 tie certificate permitted
in place of (DOM_U): all seven multiples of y₂²z₆ lie in (C₃).
The three equal-weight admissible pairs are also identified exactly. -/
theorem w44_five_strata_sep_star_verified :
    (∀ t c s, c ∉ w44Stratum t → s ∈ w44Stratum t →
      ¬ w44Covered t c s → w44CubicLT t s c) ∧
    (∀ i, w44TieMultipleInLeadingIdeal i) ∧
    (∀ t c s, c ∉ w44Stratum t → s ∈ w44Stratum t →
      ¬ w44Covered t c s → w44Weight t c = w44Weight t s →
      t = 4 ∧ s = (2,6) ∧ c.1 = 2 ∧ 3 ≤ c.2 ∧ c.2 < 6) := by
  constructor
  · intro t
    fin_cases t <;> decide
  constructor
  · decide
  · intro t
    fin_cases t <;> decide


end WaringEsymm4.SexticSevenCellSwitchingCore
