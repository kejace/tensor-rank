module

public import Maxrank444.Real.LorentzAbsorptionAndSymmetricOvaloidsRank8
public import Maxrank444.Real.FourSliceRealAbsorptionFinal
import Mathlib.LinearAlgebra.Vandermonde

/-!
Supporting lemmas for the Lorentzian absorption criterion: simple real spectrum
from cyclicity, deleted-neighborhood cyclicity and normalized skew-kernel
geometry, and the exact coordinate triangular-limit identities.

The full criterion is not established in this module. The triangular limit
still needs to be transported from an arbitrary real eigenbasis and combined
with cubic-root persistence and the four-slice absorption theorem.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.Lorentz
open Matrix Filter Polynomial
open Div443 (realKrylov)
open scoped BigOperators Topology

private theorem realKrylov_spectral (F S V : Matrix (Fin 4) (Fin 4) ℝ)
    (d x : Fin 4 → ℝ) (hSV : S * V = 1)
    (hF : F = S * diagonal d * V) :
    realKrylov F x = S * (diagonal (V *ᵥ x) * vandermonde d) := by
  have hVS : V * S = 1 := mul_eq_one_comm.mp hSV
  have hFS : S * diagonal d = F * S := by
    rw [hF]
    simp only [Matrix.mul_assoc, hVS, Matrix.mul_one]
  have hrec : S *ᵥ (V *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, hSV, Matrix.one_mulVec]
  ext i j
  change ((F ^ j.val) *ᵥ x) i = _
  conv_lhs => rw [← hrec, Matrix.mulVec_mulVec,
    ← SemiconjBy.pow_right hFS j.val, ← Matrix.mulVec_mulVec]
  simp [Matrix.diagonal_pow, Matrix.mulVec, dotProduct, Matrix.mul_apply,
    Matrix.diagonal_apply, Matrix.vandermonde, mul_comm]


/-- Cyclicity upgrades a real eigenbasis to a simple real spectrum. -/
public theorem simple_spectrum_of_cyclic_eigenbasis (F : Mat) (u : Vec)
    (hu : (Div443.realKrylov F u).det ≠ 0)
    (b : Module.Basis (Fin 4) ℝ Vec) (ev : Fin 4 → ℝ)
    (hb : ∀ i, F *ᵥ b i = ev i • b i) :
    Function.Injective ev := by
  classical
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hcol (i j : Fin 4) : S i j = b j i := by
    simp [S, b₀, Module.Basis.toMatrix_apply]
  have hFS : F * S = S * diagonal ev := by
    ext i j
    rw [Matrix.mul_diagonal]
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, hcol, mul_comm]
      using congrFun (hb j) i
  have hF : F = S * diagonal ev * V := by
    rw [← hFS, Matrix.mul_assoc, hSV, Matrix.mul_one]
  have hdet := hu
  rw [realKrylov_spectral F S V ev u hSV hF,
    Matrix.det_mul, Matrix.det_mul] at hdet
  exact Matrix.det_vandermonde_ne_zero_iff.mp
    (fun hz => hdet (by simp [hz]))

/-- The actual eigenvalue and eigenvector witnesses required by four-slice absorption. -/
public theorem lorentz_feedback_simple_spectrum
    (Ω M : Mat) (μ : ℝ) (s : Vec)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (h : LorentzDirection (shiftForm Ω M μ) s) (hs : pairing Ω s s ≠ 0)
    (hu : (Div443.realKrylov
      (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s))
      (normalizedDirection Ω M μ s)).det ≠ 0) :
    ∃ (ev : Fin 4 → ℝ) (v : Fin 4 → Vec), Function.Injective ev ∧
      (∀ i, (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s)) *ᵥ v i = ev i • v i) ∧
      (∀ i, v i ≠ 0) := by
  obtain ⟨⟨b, ev, hb⟩, _⟩ :=
    lorentz_feedback_real_diagonalizable Ω M μ s hΩ hΩ0 hM h hs
  exact ⟨ev, b, simple_spectrum_of_cyclic_eigenbasis _ _ hu b ev hb,
    hb, b.ne_zero⟩

private theorem skew_self_zero (Q : Mat) (hQ : Q.transpose = -Q)
    (x : Vec) : x ⬝ᵥ (Q *ᵥ x) = 0 := by
  have h := Matrix.dotProduct_transpose_mulVec Q x x
  rw [hQ, Matrix.neg_mulVec, dotProduct_neg] at h
  linarith

private theorem skew_swap (Q : Mat) (hQ : Q.transpose = -Q)
    (x y : Vec) : x ⬝ᵥ (Q *ᵥ y) = -(y ⬝ᵥ (Q *ᵥ x)) := by
  have h := Matrix.dotProduct_transpose_mulVec Q x y
  rw [hQ, Matrix.neg_mulVec, dotProduct_neg] at h
  linarith

private theorem exists_complement_of_skew_kernel (Q : Mat)
    (hQskew : Q.transpose = -Q) (hQne : Q ≠ 0) (x k : Vec)
    (hx : Q *ᵥ x = 0) (hk : Q *ᵥ k = 0)
    (hind : ∀ c₁ c₂ : ℝ, c₁ • x + c₂ • k = 0 → c₁ = 0 ∧ c₂ = 0) :
    ∃ a₀ b₀ : Vec,
      Matrix.det (![x, k, a₀, b₀] : Mat) ≠ 0 ∧
      a₀ ⬝ᵥ (Q *ᵥ b₀) ≠ 0 := by
  classical
  have hxk : x ≠ k := by
    intro h; have := hind 1 (-1) (by simp [h]); norm_num at this
  have hs : LinearIndepOn ℝ id ({x, k} : Set Vec) := by
    rw [linearIndepOn_iff']
    intro s g hg hsum i hi
    let S : Finset Vec := {x, k}
    have hsS : s ⊆ S := fun v hv => by simpa [S] using hg hv
    let g' : Vec → ℝ := fun v => if v ∈ s then g v else 0
    have hsum' : g' x • x + g' k • k = 0 := by
      have h1 : ∑ v ∈ S, g' v • v = ∑ v ∈ s, g v • v := by
        rw [← Finset.sum_subset hsS]
        · exact Finset.sum_congr rfl fun v hv => by simp [g', hv]
        · intro v _ hv; simp [g', hv]
      have h2 : ∑ v ∈ S, g' v • v = g' x • x + g' k • k := Finset.sum_pair hxk
      rw [← h2, h1]
      simpa using hsum
    have ⟨hx0, hk0⟩ := hind (g' x) (g' k) hsum'
    rcases Set.mem_insert_iff.mp (hg hi) with rfl | hmem
    · simpa [g', hi] using hx0
    · rw [Set.mem_singleton_iff.mp hmem] at hi ⊢
      simpa [g', hi] using hk0
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let i₀ : hs.extend (Set.subset_univ _) :=
    ⟨x, hs.subset_extend (Set.subset_univ _) (by simp)⟩
  let i₁ : hs.extend (Set.subset_univ _) :=
    ⟨k, hs.subset_extend (Set.subset_univ _) (by simp)⟩
  have hi₀₁ : i₀ ≠ i₁ := fun h => hxk (congrArg Subtype.val h)
  let d : Fin 4 ≃ hs.extend (Set.subset_univ _) := e.symm
  let d₁ := d.trans (Equiv.swap (d 0) i₀)
  have hd₁0 : d₁ 0 = i₀ := by simp [d₁]
  have hi₀_ne : i₀ ≠ d₁ 1 := by
    rw [← hd₁0]
    exact fun h => (by decide : (0 : Fin 4) ≠ 1) (d₁.injective h)
  let d₂ := d₁.trans (Equiv.swap (d₁ 1) i₁)
  have hd₂0 : d₂ 0 = i₀ := by
    simp only [d₂, Equiv.trans_apply, hd₁0]
    exact Equiv.swap_apply_of_ne_of_ne hi₀_ne hi₀₁
  have hd₂1 : d₂ 1 = i₁ := by simp [d₂]
  let c := b.reindex d₂.symm
  have hc0 : c 0 = x := by
    simp only [c, Module.Basis.reindex_apply, Equiv.symm_symm, hd₂0]
    exact Module.Basis.extend_apply_self hs i₀
  have hc1 : c 1 = k := by
    simp only [c, Module.Basis.reindex_apply, Equiv.symm_symm, hd₂1]
    exact Module.Basis.extend_apply_self hs i₁
  refine ⟨c 2, c 3, ?_, ?_⟩
  · let M : Mat := Matrix.of (fun i j => c i j)
    let N : Mat := Matrix.of (fun j i => c.repr (Pi.single j 1) i)
    have hmat : (![x, k, c 2, c 3] : Mat) = M := by
      ext i j; fin_cases i <;> simp [M, hc0, hc1]
    have hNM : N * M = 1 := by
      ext j l
      have hsr := congrFun (c.sum_repr (Pi.single j 1)) l
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hsr
      simpa [N, M, Matrix.mul_apply, Matrix.one_apply, Pi.single_apply, eq_comm] using hsr
    rw [hmat]
    intro hdet
    have h1 := congrArg Matrix.det hNM
    rw [Matrix.det_mul, hdet, mul_zero, Matrix.det_one] at h1
    exact zero_ne_one h1
  · intro hab
    have hpair_basis (i j : Fin 4) : c i ⬝ᵥ (Q *ᵥ c j) = 0 := by
      rcases eq_or_ne i j with rfl | hne
      · exact skew_self_zero Q hQskew _
      · rcases eq_or_ne j 0 with rfl | hj0
        · rw [hc0, hx, dotProduct_zero]
        · rcases eq_or_ne j 1 with rfl | hj1
          · rw [hc1, hk, dotProduct_zero]
          · rcases eq_or_ne i 0 with rfl | hi0
            · rw [skew_swap Q hQskew, hc0, hx, dotProduct_zero, neg_zero]
            · rcases eq_or_ne i 1 with rfl | hi1
              · rw [skew_swap Q hQskew, hc1, hk, dotProduct_zero, neg_zero]
              · have hi23 : i = 2 ∨ i = 3 := by omega
                have hj23 : j = 2 ∨ j = 3 := by omega
                rcases hi23 with rfl | rfl <;> rcases hj23 with rfl | rfl
                · exact (hne rfl).elim
                · exact hab
                · rw [skew_swap Q hQskew, hab, neg_zero]
                · exact (hne rfl).elim
    apply hQne
    ext r s
    have hr := (c.sum_repr (Pi.single r 1)).symm
    have hs := (c.sum_repr (Pi.single s 1)).symm
    have hzero : (Pi.single r 1 : Vec) ⬝ᵥ (Q *ᵥ Pi.single s 1) = 0 := by
      rw [hr, hs]
      simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, sum_dotProduct,
        smul_dotProduct, dotProduct_sum, dotProduct_smul, smul_eq_mul,
        hpair_basis, mul_zero, Finset.sum_const_zero]
    simpa [Matrix.mulVec_single, dotProduct_single] using hzero


/-- Projecting the last two frame vectors along the first kernel vector
puts them in any prescribed normalized hyperplane. -/
public theorem skew_kernel_orthogonal_complement (Q : Mat)
    (hQ : Q.transpose = -Q) (hQne : Q ≠ 0) (w k l : Vec)
    (hw : Q *ᵥ w = 0) (hk : Q *ᵥ k = 0) (hl : l ⬝ᵥ w = 1)
    (hind : ∀ c d : ℝ, c • w + d • k = 0 → c = 0 ∧ d = 0) :
    ∃ a b : Vec, l ⬝ᵥ a = 0 ∧ l ⬝ᵥ b = 0 ∧
      Matrix.det (![w, k, a, b] : Mat) ≠ 0 ∧ a ⬝ᵥ (Q *ᵥ b) ≠ 0 := by
  obtain ⟨a₀, b₀, hf, hp⟩ := exists_complement_of_skew_kernel Q hQ hQne w k hw hk hind
  let a := a₀ - (l ⬝ᵥ a₀) • w
  let b := b₀ - (l ⬝ᵥ b₀) • w
  have ha : l ⬝ᵥ a = 0 := by simp [a, dotProduct_sub, dotProduct_smul, hl]
  have hb : l ⬝ᵥ b = 0 := by simp [b, dotProduct_sub, dotProduct_smul, hl]
  have hframe : Matrix.det (![w, k, a, b] : Mat) =
      Matrix.det (![w, k, a₀, b₀] : Mat) := by
    have h₁ := Matrix.det_updateRow_add_smul_self
      (![w, k, a₀, b₀] : Mat) (i := 2) (j := 0) (by decide) (-(l ⬝ᵥ a₀))
    have h₂ := Matrix.det_updateRow_add_smul_self
      (![w, k, a, b₀] : Mat) (i := 3) (j := 0) (by decide) (-(l ⬝ᵥ b₀))
    have he₁ : Matrix.updateRow (![w, k, a₀, b₀] : Mat) 2
        (a₀ + -(l ⬝ᵥ a₀) • w) = (![w, k, a, b₀] : Mat) := by
      ext i j; fin_cases i <;> simp [Matrix.updateRow, a, sub_eq_add_neg]
    have he₂ : Matrix.updateRow (![w, k, a, b₀] : Mat) 3
        (b₀ + -(l ⬝ᵥ b₀) • w) = (![w, k, a, b] : Mat) := by
      ext i j; fin_cases i <;> simp [Matrix.updateRow, b, sub_eq_add_neg]
    change (Matrix.updateRow (![w, k, a₀, b₀] : Mat) 2
      (a₀ + -(l ⬝ᵥ a₀) • w)).det = _ at h₁
    change (Matrix.updateRow (![w, k, a, b₀] : Mat) 3
      (b₀ + -(l ⬝ᵥ b₀) • w)).det = _ at h₂
    rw [he₁] at h₁
    rw [he₂] at h₂
    exact h₂.trans h₁
  refine ⟨a, b, ha, hb, hframe ▸ hf, ?_⟩
  have hz : w ⬝ᵥ (Q *ᵥ b₀) = 0 := by rw [skew_swap Q hQ, hw, dotProduct_zero, neg_zero]
  simpa [a, b, Matrix.mulVec_sub, Matrix.mulVec_smul, hw,
    sub_dotProduct, smul_dotProduct, hz] using hp

/-- A cyclic direction makes every sufficiently small nonzero affine
perturbation cyclic. This statement includes perturbations of both signs. -/
public theorem eventually_affine_cyclic (F S V : Mat) (ev s k : Vec)
    (hSV : S * V = 1) (hF : F = S * diagonal ev * V)
    (hk : (Div443.realKrylov F k).det ≠ 0) :
    ∀ᶠ ε : ℝ in 𝓝[≠] 0, (Div443.realKrylov F (s + ε • k)).det ≠ 0 := by
  classical
  have hd := hk
  rw [realKrylov_spectral F S V ev k hSV hF, Matrix.det_mul,
    Matrix.det_mul, Matrix.det_diagonal] at hd
  have hvan : (vandermonde ev).det ≠ 0 := fun hz => hd (by simp [hz])
  have hcoords : ∀ i, (V *ᵥ k) i ≠ 0 := by
    intro i hi
    exact hd (by simp [Finset.prod_eq_zero (Finset.mem_univ i) hi])
  have he (i : Fin 4) : ∀ᶠ ε : ℝ in 𝓝[≠] 0,
      (V *ᵥ s) i + ε * (V *ᵥ k) i ≠ 0 := by
    by_cases hs : (V *ᵥ s) i = 0
    · filter_upwards [self_mem_nhdsWithin] with ε hε
      have hε0 : ε ≠ 0 := by simpa using hε
      simpa [hs] using mul_ne_zero hε0 (hcoords i)
    · have hc : Continuous (fun ε : ℝ => (V *ᵥ s) i + ε * (V *ᵥ k) i) := by
        fun_prop
      exact (hc.continuousAt.eventually_ne (by simpa using hs)).filter_mono
        nhdsWithin_le_nhds
  filter_upwards [eventually_all.mpr he] with ε hε
  rw [realKrylov_spectral F S V ev (s + ε • k) hSV hF,
    Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal]
  refine mul_ne_zero (Matrix.det_ne_zero_of_right_inverse hSV) (mul_ne_zero ?_ hvan)
  apply Finset.prod_ne_zero_iff.mpr
  intro i _
  simpa [Matrix.mulVec_add, Matrix.mulVec_smul] using hε i

/-- Normalization of the affine kernel line by a fixed nonzero functional. -/
def normalizedPerturbation (l s k : Vec) (ε : ℝ) : Vec :=
  (l ⬝ᵥ (s + ε • k))⁻¹ • (s + ε • k)

/-- The cyclicity, normalization, skew kernels, transversality and complement
conditions hold together on a deleted neighborhood. -/
public theorem eventually_normalized_absorption_geometry
    (F S V Q R : Mat) (ev l s k : Vec)
    (hSV : S * V = 1) (hF : F = S * diagonal ev * V)
    (hkcyc : (Div443.realKrylov F k).det ≠ 0)
    (hn : l ⬝ᵥ s ≠ 0) (hQ : Q.transpose = -Q) (hQne : Q ≠ 0)
    (hQs : Q *ᵥ s = 0) (hQk : Q *ᵥ k = 0)
    (hR : R.transpose = -R) (ht : k ⬝ᵥ (R *ᵥ s) ≠ 0) :
    ∀ᶠ ε : ℝ in 𝓝[≠] 0,
      let w := normalizedPerturbation l s k ε
      (Div443.realKrylov F w).det ≠ 0 ∧ l ⬝ᵥ w = 1 ∧ Q *ᵥ w = 0 ∧
      k ⬝ᵥ (R *ᵥ w) ≠ 0 ∧
      ∃ a b : Vec, l ⬝ᵥ a = 0 ∧ l ⬝ᵥ b = 0 ∧
        Matrix.det (![w, k, a, b] : Mat) ≠ 0 ∧ a ⬝ᵥ (Q *ᵥ b) ≠ 0 := by
  have hn_ev : ∀ᶠ ε : ℝ in 𝓝 (0 : ℝ), l ⬝ᵥ (s + ε • k) ≠ 0 :=
    (show Continuous (fun ε : ℝ => l ⬝ᵥ (s + ε • k)) by
      fun_prop).continuousAt.eventually_ne (by simpa using hn)
  have hk0 : k ≠ 0 := by rintro rfl; simp at ht
  filter_upwards [eventually_affine_cyclic F S V ev s k hSV hF hkcyc,
    hn_ev.filter_mono nhdsWithin_le_nhds] with ε hcyc hnε
  let n := l ⬝ᵥ (s + ε • k)
  let w := normalizedPerturbation l s k ε
  have hn0 : n ≠ 0 := hnε
  have hw : w = n⁻¹ • (s + ε • k) := rfl
  have hwcyc : (Div443.realKrylov F w).det ≠ 0 := by
    have he : Div443.realKrylov F w = n⁻¹ • Div443.realKrylov F (s + ε • k) := by
      ext i j
      simp only [Div443.realKrylov, hw, Matrix.mulVec_smul,
        Matrix.smul_apply, Pi.smul_apply, smul_eq_mul]
    rw [he, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero hn0)) hcyc
  have hnorm : l ⬝ᵥ w = 1 := by
    rw [hw, dotProduct_smul]
    exact inv_mul_cancel₀ hn0
  have hwQ : Q *ᵥ w = 0 := by
    simp [hw, Matrix.mulVec_smul, Matrix.mulVec_add, hQs, hQk]
  have htrans : k ⬝ᵥ (R *ᵥ w) ≠ 0 := by
    simpa [hw, Matrix.mulVec_smul, Matrix.mulVec_add, dotProduct_add,
      dotProduct_smul, skew_self_zero R hR k] using mul_ne_zero (inv_ne_zero hn0) ht
  have hind : ∀ c d : ℝ, c • w + d • k = 0 → c = 0 ∧ d = 0 := by
    intro c d he
    have hc : c = 0 := by
      have hp := congrArg (fun x => k ⬝ᵥ (R *ᵥ x)) he
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero,
        dotProduct_add, dotProduct_smul, dotProduct_zero, smul_eq_mul,
        skew_self_zero R hR k, mul_zero, add_zero] at hp
      exact (mul_eq_zero.mp hp).resolve_right htrans
    have hd : d = 0 := by
      rw [hc, zero_smul, zero_add] at he
      exact (smul_eq_zero.mp he).resolve_right hk0
    exact ⟨hc, hd⟩
  exact ⟨hwcyc, hnorm, hwQ, htrans,
    skew_kernel_orthogonal_complement Q hQ hQne w k l hwQ hQk hnorm hind⟩

/-- The exact triangular limit in coordinates with generator `(1,1,1,1)`
and distinguished eigenvector on the first coordinate line. -/
public theorem triangular_limit_charpoly (Y : Mat) (σ : ℝ) :
    let s : Vec := Pi.single 0 σ
    let T := diagonal s * Y - diagonal (Y *ᵥ s)
    T.charpoly / X =
      (X - C (-σ * Y 1 0)) * (X - C (-σ * Y 2 0)) * (X - C (-σ * Y 3 0)) := by
  dsimp only
  let s : Vec := Pi.single 0 σ
  let T := diagonal s * Y - diagonal (Y *ᵥ s)
  have htri : T.IsUpperTriangular := by
    intro i j hij
    fin_cases i <;> fin_cases j <;>
      simp_all [T, s, Matrix.diagonal_mul]
  have hchar : T.charpoly = X *
      ((X - C (-σ * Y 1 0)) * (X - C (-σ * Y 2 0)) * (X - C (-σ * Y 3 0))) := by
    rw [Matrix.charpoly_of_isUpperTriangular T htri]
    simp [T, s, Fin.prod_univ_four, Matrix.diagonal_mul,
      Matrix.mulVec_single, mul_comm, mul_left_comm, mul_assoc]
  change T.charpoly / X = _
  rw [hchar, mul_div_cancel_left₀ _ Polynomial.X_ne_zero]

set_option backward.isDefEq.respectTransparency false in
/-- The determinant in A6 is a Vandermonde factor, with no factor requiring
any one of the three limiting roots to be nonzero. -/
public theorem triangular_limit_vandermonde (Y : Mat) (σ : ℝ) :
    let s : Vec := Pi.single 0 σ
    let y := Y *ᵥ s
    Matrix.det (![(fun _ => 1), y, diagonal y *ᵥ y, s] : Mat) =
      σ ^ 4 * (Y 1 0 - Y 2 0) * (Y 1 0 - Y 3 0) * (Y 2 0 - Y 3 0) := by
  dsimp only
  rw [Matrix.det_succ_row_zero (n := 3)]
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
    Fin.succAbove, Matrix.mulVec, dotProduct, Pi.single_apply]
  ring

/-- The normalization functional at the distinguished vector is the positive
square root of the shift-form energy. -/
public theorem normalizedDirection_pairing (Ω M : Mat) (μ : ℝ) (s : Vec)
    (ht : 0 < pairing Ω s (feedbackDirection M μ s)) :
    (Ω *ᵥ normalizedDirection Ω M μ s) ⬝ᵥ s =
      Real.sqrt (pairing Ω s (feedbackDirection M μ s)) := by
  rw [dotProduct_comm]
  simp only [normalizedDirection, Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul]
  change (Real.sqrt (pairing Ω s (feedbackDirection M μ s)))⁻¹ *
    pairing Ω s (feedbackDirection M μ s) = _
  conv_lhs => rhs; rw [← Real.sq_sqrt ht.le, pow_two]
  exact inv_mul_cancel_left₀ (Real.sqrt_ne_zero'.mpr ht) _

end Maxrank444.Real.Lorentz
