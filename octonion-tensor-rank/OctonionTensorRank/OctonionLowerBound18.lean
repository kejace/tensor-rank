module

public import TensorRankCore.Tensor3.PencilBorderRankGap
public import OctonionTensorRank.OctonionRank25
public import OctonionTensorRank.QuaternionDirectSum15Cert
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.RingTheory.AlgebraTower
import Mathlib.LinearAlgebra.Matrix.Basis
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.Tactic

/-!
# Octonion multiplication slices

Rows of `L_oct a` are output coordinates and columns are right-input
coordinates. The contracted mode is the left-input mode of the sealed tensor.
All finite identities below use the exact Cayley–Dickson multiplication table.
The fourteen-term rational data come from
`/srv/data/spree/frontier-c/wave1/p2-tauO/rank14_exact.json`.
The second block is transported by the coordinate sign change `(1,1,1,-1)`.
-/

@[expose] public section
namespace OctonionTensorRank
open TensorRankCore Matrix
open scoped BigOperators

set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 0

/-- Left multiplication, with output rows and right-input columns. -/
noncomputable def L_oct (a : Fin 8 → ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  fun k j => ∑ i, a i * octonionMulTensor k i j

/-- Squared real Euclidean norm in Cayley–Dickson coordinates. -/
noncomputable def octNormSq (a : Fin 8 → ℝ) : ℝ := ∑ i, a i ^ 2

/-- Coordinate pairing, independent of the norm on the function space. -/
noncomputable def octPair (a b : Fin 8 → ℝ) : ℝ := ∑ i, a i * b i

private theorem L_oct_matrix (a : Fin 8 → ℝ) :
    L_oct a = !![a 0, -a 1, -a 2, -a 3, -a 4, -a 5, -a 6, -a 7;
       a 1, a 0, -a 3, a 2, -a 5, a 4, a 7, -a 6;
       a 2, a 3, a 0, -a 1, -a 6, -a 7, a 4, a 5;
       a 3, -a 2, a 1, a 0, -a 7, a 6, -a 5, a 4;
       a 4, a 5, a 6, a 7, a 0, -a 1, -a 2, -a 3;
       a 5, -a 4, a 7, -a 6, a 1, a 0, a 3, -a 2;
       a 6, -a 7, -a 4, a 5, a 2, -a 3, a 0, a 1;
       a 7, a 6, -a 5, -a 4, a 3, a 2, -a 1, a 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [L_oct, octonionMulTensor, Rank25Cert.tensorEntry,
      Rank25Cert.basisMul, Fin.sum_univ_succ]

/-- The exact Hurwitz identity for left multiplication. -/
theorem L_oct_transpose_mul (a : Fin 8 → ℝ) :
    (L_oct a)ᵀ * L_oct a = octNormSq a • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [L_oct_matrix, octNormSq, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

/-- Polarization of the Hurwitz identity. -/
theorem L_oct_polarized (a b : Fin 8 → ℝ) :
    (L_oct a)ᵀ * L_oct b + (L_oct b)ᵀ * L_oct a = (2 * octPair a b) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [L_oct_matrix, octPair, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

/-- Orthonormal parameters give orthogonal multiplication matrices. -/
theorem L_oct_inv_of_norm_one (a : Fin 8 → ℝ) (ha : octNormSq a = 1) :
    (L_oct a)⁻¹ = (L_oct a)ᵀ := by
  apply Matrix.inv_eq_left_inv
  simpa [ha] using L_oct_transpose_mul a

/-- Two orthonormal parameters give a real complex structure. -/
theorem L_oct_relative_sq (a b : Fin 8 → ℝ)
    (ha : octNormSq a = 1) (hb : octNormSq b = 1) (hab : octPair a b = 0) :
    ((L_oct a)⁻¹ * L_oct b) * ((L_oct a)⁻¹ * L_oct b) = -1 := by
  have hA : (L_oct a)ᵀ * L_oct a = 1 := by simpa [ha] using L_oct_transpose_mul a
  have hB : (L_oct b)ᵀ * L_oct b = 1 := by simpa [hb] using L_oct_transpose_mul b
  have hAA : L_oct a * (L_oct a)ᵀ = 1 := mul_eq_one_comm.mp hA
  have hp : (L_oct a)ᵀ * L_oct b = -((L_oct b)ᵀ * L_oct a) := by
    apply eq_neg_of_add_eq_zero_left
    simpa [hab] using L_oct_polarized a b
  rw [L_oct_inv_of_norm_one a ha]
  conv_lhs => lhs; rw [hp]
  rw [Matrix.neg_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (L_oct a), hAA,
    Matrix.one_mul, hB]

private def rotationIndex (m : ℕ) : Fin (2*m) ≃ Fin m × Fin 2 where
  toFun i := (⟨i.val / 2, by omega⟩, ⟨i.val % 2, by omega⟩)
  invFun j := ⟨2 * j.1.val + j.2.val, by have := j.1.isLt; have := j.2.isLt; omega⟩
  left_inv i := Fin.ext (by change 2 * (i.val / 2) + i.val % 2 = i.val; omega)
  right_inv j := by
    apply Prod.ext <;> apply Fin.ext
    · simp [Nat.mul_add_div (by decide : 0 < 2), Nat.div_eq_of_lt j.2.isLt]
    · simp [Nat.add_mod, Nat.mod_eq_of_lt j.2.isLt]

/-- A real square root of minus identity is similar to consecutive rotation blocks.
The complex scalar action is induced by the given matrix. -/
theorem exists_conj_rotMatrix (m : ℕ)
    (B : Matrix (Fin (2*m)) (Fin (2*m)) ℝ) (hB : B * B = -1) :
    ∃ S : Matrix (Fin (2*m)) (Fin (2*m)) ℝ,
      IsUnit S.det ∧ S⁻¹ * B * S = rotMatrix m := by
  classical
  let V := Fin (2*m) → ℝ
  let J : Module.End ℝ V := Matrix.toLinAlgEquiv' B
  have hJ : J * J = -1 := by
    change Matrix.toLinAlgEquiv' B * Matrix.toLinAlgEquiv' B = -1
    rw [← map_mul, hB, map_neg, map_one]
  let φ : ℂ →ₐ[ℝ] Module.End ℝ V := Complex.liftAux J hJ
  let : Module ℂ V := Module.compHom V φ.toRingHom
  let : IsScalarTower ℝ ℂ V := ⟨fun r z v => by
    change φ (r • z) v = r • φ z v
    rw [map_smul]
    rfl⟩
  let : Module.Finite ℂ V := Module.Finite.of_restrictScalars_finite ℝ ℂ V
  have hd : Module.finrank ℂ V = m := by
    have ht := Module.finrank_mul_finrank ℝ ℂ V
    have hv : Module.finrank ℝ V = 2 * m := Module.finrank_fin_fun ℝ
    rw [Complex.finrank_real_complex, hv] at ht
    omega
  let b : Module.Basis (Fin m) ℂ V := (Module.finBasis ℂ V).reindex (finCongr hd)
  let e := rotationIndex m
  let c : Module.Basis (Fin (2*m)) ℝ V :=
    (Complex.basisOneI.smulTower' b).reindex e.symm
  have hI (v : V) : (Complex.I : ℂ) • v = J v := by
    change (Complex.liftAux J hJ Complex.I) v = J v
    rw [Complex.liftAux_apply_I]
  have hc (z : ℂ) (q : Fin m) (i : Fin (2*m)) :
      c.repr (z • b q) i =
        if (e i).1 = q then Complex.basisOneI.repr z (e i).2 else 0 := by
    by_cases h : (e i).1 = q <;>
      simp [c, Module.Basis.smulTower'_repr,
        map_smul, Module.Basis.repr_self, Finsupp.smul_single, h]
  have hmat : LinearMap.toMatrix c c J = rotMatrix m := by
    ext i j
    rw [LinearMap.toMatrix_apply]
    have hj : J (c j) = (Complex.I * Complex.basisOneI (e j).2) • b (e j).1 := by
      rw [← hI]
      simp [c, Module.Basis.smulTower'_apply, smul_smul]
    rw [hj, hc]
    have he (a d : Fin 2) :
        Complex.basisOneI.repr (Complex.I * Complex.basisOneI d) a =
          if a.val = 0 ∧ d.val = 1 then (-1 : ℝ)
          else if a.val = 1 ∧ d.val = 0 then 1 else 0 := by
      fin_cases a <;> fin_cases d <;>
        simp [Complex.coe_basisOneI, Complex.coe_basisOneI_repr]
    rw [he]
    simp [rotMatrix, e, rotationIndex]
  let d := Pi.basisFun ℝ (Fin (2*m))
  let S := d.toMatrix c
  have hinv : S⁻¹ = c.toMatrix d :=
    Matrix.inv_eq_left_inv (c.toMatrix_mul_toMatrix_flip d)
  have hS : IsUnit S.det := by
    have hi := congrArg Matrix.det (d.toMatrix_mul_toMatrix_flip c)
    rw [Matrix.det_mul, Matrix.det_one] at hi
    apply isUnit_iff_ne_zero.mpr
    intro hz
    change S.det * _ = 1 at hi
    rw [hz, zero_mul] at hi
    exact zero_ne_one hi
  refine ⟨S, hS, ?_⟩
  rw [hinv]
  have hdJ : LinearMap.toMatrix d d J = B := by
    change LinearMap.toMatrix (Pi.basisFun ℝ _) (Pi.basisFun ℝ _) J = B
    rw [LinearMap.toMatrix_eq_toMatrix']
    exact LinearMap.toMatrixAlgEquiv'_toLinAlgEquiv' B
  rw [← hdJ]
  exact (basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix c d c d J).trans hmat

private theorem rotation_rank_factors {n r : ℕ}
    (J : Matrix (Fin n) (Fin n) ℝ) (hJ : J * J = -1)
    (P : Matrix (Fin n) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
    (d : Fin r → ℝ) (hPQ : P * Q = 1)
    (hPDQ : P * Matrix.diagonal d * Q = J) : 3 * n ≤ 2 * r := by
  classical
  let D := Matrix.diagonal d
  let M := D * D + 1
  let E : Matrix (Fin r) (Fin r) ℝ := 1 - Q * P
  have hP : P.rank = n := by
    have hlo := Matrix.rank_mul_le_left P Q
    rw [hPQ, Matrix.rank_one, Fintype.card_fin] at hlo
    exact le_antisymm (by simpa using Matrix.rank_le_card_height P) hlo
  have hQ : Q.rank = n := by
    have hlo := Matrix.rank_mul_le_right P Q
    rw [hPQ, Matrix.rank_one, Fintype.card_fin] at hlo
    exact le_antisymm (by simpa using Matrix.rank_le_card_width Q) hlo
  have hM : M.det ≠ 0 := by
    have heq : M = Matrix.diagonal (fun l => d l ^ 2 + 1) := by
      simp [M, D, ← Matrix.diagonal_add, pow_two]
    rw [heq, Matrix.det_diagonal]
    exact Finset.prod_ne_zero_iff.mpr fun l _ => ne_of_gt (by positivity)
  have hMQ : (M * Q).rank = n := by
    rw [Matrix.rank_mul_eq_right_of_det_ne_zero M Q hM, hQ]
  have hPE : P * E = 0 := by
    dsimp [E]
    rw [Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc, hPQ, Matrix.one_mul,
      sub_self]
  have hE := Matrix.rank_add_rank_le_card_of_mul_eq_zero hPE
  rw [hP, Fintype.card_fin] at hE
  have hfac : P * M * Q = P * D * E * D * Q := by
    have hJJ : P * D * Q * (P * D * Q) = -1 := by
      change P * Matrix.diagonal d * Q * (P * Matrix.diagonal d * Q) = -1
      rw [hPDQ, hJ]
    simp only [M, E, Matrix.mul_add, Matrix.add_mul, Matrix.mul_sub,
      Matrix.sub_mul, Matrix.mul_one, hPQ]
    simp only [Matrix.mul_assoc] at hJJ ⊢
    rw [hJJ]
    simp
  have hle : (P * M * Q).rank ≤ E.rank := by
    rw [hfac]
    calc
      _ ≤ (P * D * E * D).rank := Matrix.rank_mul_le_left _ _
      _ ≤ (P * D * E).rank := Matrix.rank_mul_le_left _ _
      _ ≤ E.rank := Matrix.rank_mul_le_right _ _
  have hlo := Matrix.rank_mul_ge P (M * Q)
  rw [hP, hMQ, Fintype.card_fin, ← Matrix.mul_assoc] at hlo
  omega

private theorem rotation_normalize {n r : ℕ} (J : Matrix (Fin n) (Fin n) ℝ)
    (hJ : J * J = -1)
    (h : HasRankLe (fun k : Fin 2 => if k = 0 then 1 else J) r) :
    ∃ (P : Matrix (Fin n) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
      (d : Fin r → ℝ), P * Q = 1 ∧ P * Matrix.diagonal d * Q = J := by
  classical
  obtain ⟨u, v, w, hw⟩ := h
  obtain ⟨t, ht⟩ := (Set.finite_range (fun l : Fin r => -w l 0 / w l 1)).exists_notMem
  let a : Fin r → ℝ := fun l => w l 0 + t * w l 1
  let b : Fin r → ℝ := fun l => w l 1 - t * w l 0
  let d : Fin r → ℝ := fun l => b l / a l
  have hba (l : Fin r) : a l * d l = b l := by
    by_cases ha : a l = 0
    · have hz : w l 1 = 0 := by
        by_contra hn
        apply ht
        refine ⟨l, ?_⟩
        apply (div_eq_iff hn).2
        dsimp [a] at ha
        linarith
      have hz' : w l 0 = 0 := by simpa [a, hz] using ha
      simp [a, b, hz, hz']
    · exact mul_div_cancel₀ (b l) ha
  let U : Matrix (Fin n) (Fin r) ℝ := fun i l => a l * u l i
  let Q : Matrix (Fin r) (Fin n) ℝ := fun l j => v l j
  let A : Matrix (Fin n) (Fin n) ℝ := 1 + t • J
  let B : Matrix (Fin n) (Fin n) ℝ := J - t • 1
  have hU : U * Q = A := by
    ext i j
    have h0 : (1 : Matrix (Fin n) (Fin n) ℝ) i j =
        ∑ l, u l i * v l j * w l 0 := by simpa using hw 0 i j
    have h1 : J i j = ∑ l, u l i * v l j * w l 1 := by simpa using hw 1 i j
    change (∑ l, (a l * u l i) * v l j) = (1 : Matrix (Fin n) (Fin n) ℝ) i j + t * J i j
    rw [h0, h1, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro l _
    dsimp [a]
    ring
  have hD : U * Matrix.diagonal d * Q = B := by
    ext i j
    have h0 : (1 : Matrix (Fin n) (Fin n) ℝ) i j =
        ∑ l, u l i * v l j * w l 0 := by simpa using hw 0 i j
    have h1 : J i j = ∑ l, u l i * v l j * w l 1 := by simpa using hw 1 i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal]
    change (∑ l, a l * u l i * d l * v l j) = J i j - t * (1 : Matrix (Fin n) (Fin n) ℝ) i j
    rw [h0, h1, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro l _
    calc
      a l * u l i * d l * v l j = (a l * d l) * u l i * v l j := by ring
      _ = _ := by rw [hba]; dsimp [b]; ring
  have hAJ : A * J = B := by
    simp [A, B, Matrix.add_mul, hJ, sub_eq_add_neg]
  let L : Matrix (Fin n) (Fin n) ℝ := (1 + t ^ 2)⁻¹ • (1 - t • J)
  have hLA : L * A = 1 := by
    have hc : (1 - t • J) * (1 + t • J) = (1 + t ^ 2) • (1 : Matrix (Fin n) (Fin n) ℝ) := by
      simp only [Matrix.sub_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one,
        Matrix.smul_mul, Matrix.mul_smul, hJ, smul_neg, pow_two,
        add_smul, one_smul]
      ext i j
      simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.neg_apply, Matrix.smul_apply, smul_eq_mul]
      ring
    dsimp [L, A]
    rw [Matrix.smul_mul, hc, smul_smul, inv_mul_cancel₀ (by positivity : (1 + t ^ 2 : ℝ) ≠ 0),
      one_smul]
  refine ⟨L * U, Q, d, ?_, ?_⟩
  · rw [Matrix.mul_assoc, hU, hLA]
  · rw [Matrix.mul_assoc L U, Matrix.mul_assoc L, hD, ← hAJ,
      ← Matrix.mul_assoc, hLA, Matrix.one_mul]

/-- Any real complex structure has the same pencil lower bound as rotation blocks. -/
theorem not_hasRankLe_skewSqNegOne_pencil (m : ℕ) (hm : 1 ≤ m)
    (A B : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ)
    (hA : IsUnit A.det) (hB : (A⁻¹ * B) * (A⁻¹ * B) = -1) :
    ¬ HasRankLe (fun k : Fin 2 => if k = 0 then A else B) (3 * m - 1) := by
  intro h
  have hn : HasRankLe (fun k : Fin 2 => if k = 0 then 1 else A⁻¹ * B)
      (3 * m - 1) := by
    convert hasRankLe_mul_left A⁻¹ h using 1
    funext k
    split_ifs <;> simp [Matrix.nonsing_inv_mul _ hA]
  obtain ⟨P, Q, d, hPQ, hPDQ⟩ := rotation_normalize (A⁻¹ * B) hB hn
  have hr := rotation_rank_factors (A⁻¹ * B) hB P Q d hPQ hPDQ
  omega

/-- A contraction killing the last coefficient removes one rank-one summand. -/
private theorem contract_omit_last {m n p q r : ℕ}
    (T : Tensor3 ℝ m n p)
    (u : Fin (r+1) → Fin m → ℝ) (v : Fin (r+1) → Fin n → ℝ)
    (w : Fin (r+1) → Fin p → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    (C : Matrix (Fin q) (Fin p) ℝ)
    (hz : ∀ k, ∑ h, C k h * w (Fin.last r) h = 0) :
    HasRankLe (fun k => ∑ h, C k h • T h) r := by
  refine ⟨fun l => u l.castSucc, fun l => v l.castSucc,
    fun l k => ∑ h, C k h * w l.castSucc h, ?_⟩
  intro k i j
  have he : (∑ h, C k h • T h) i j =
      ∑ l, u l i * v l j * (∑ h, C k h * w l h) := by
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, hT,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro l _
    apply Finset.sum_congr rfl
    intro h _
    ring
  dsimp only
  rw [he, Fin.sum_univ_castSucc, hz]
  simp

/-- A full-row-rank matrix annihilating any prescribed vector. -/
private theorem exists_annihilator {p : ℕ} (w : Fin (p+1) → ℝ) :
    ∃ C : Matrix (Fin p) (Fin (p+1)) ℝ,
      Function.Injective (fun x : Fin p → ℝ => x ᵥ* C) ∧
      ∀ k, ∑ h, C k h * w h = 0 := by
  classical
  obtain ⟨a, ha⟩ : ∃ a, w a = 0 → w = 0 := by
    by_cases hw : w = 0
    · exact ⟨Fin.last p, fun _ => hw⟩
    · obtain ⟨a, ha⟩ := Function.ne_iff.mp hw
      exact ⟨a, fun h => (ha h).elim⟩
  let C : Matrix (Fin p) (Fin (p+1)) ℝ := fun k h =>
    (if h = a.succAbove k then 1 else 0) -
      (w (a.succAbove k) / w a) * (if h = a then 1 else 0)
  have hc (x : Fin p → ℝ) (k : Fin p) : (x ᵥ* C) (a.succAbove k) = x k := by
    simp [Matrix.vecMul, dotProduct, C, Fin.succAbove_ne]
  refine ⟨C, ?_, ?_⟩
  · intro x y h
    funext k
    simpa only [hc] using congrFun h (a.succAbove k)
  · intro k
    simp only [C, sub_mul, mul_assoc, Finset.sum_sub_distrib,
      ite_mul, one_mul, zero_mul, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    by_cases hw : w a = 0
    · simp [ha hw]
    · rw [div_mul_cancel₀ _ hw, sub_self]

/-- One substitution step retains an injective space of slice parameters. -/
theorem hasRankLe_peel_one {m n p r : ℕ} (T : Tensor3 ℝ m n (p+1))
    (h : HasRankLe T (r+1)) :
    ∃ C : Matrix (Fin p) (Fin (p+1)) ℝ,
      Function.Injective (fun x : Fin p → ℝ => x ᵥ* C) ∧
      HasRankLe (fun k => ∑ h, C k h • T h) r := by
  obtain ⟨u, v, w, hw⟩ := h
  obtain ⟨C, hC, hz⟩ := exists_annihilator (w (Fin.last r))
  exact ⟨C, hC, contract_omit_last T u v w hw C hz⟩

/-- Rank-nullity selects an orthonormal pencil while eliminating `s` terms. -/
private theorem orthonormal_pencil {m n p r s : ℕ} (hp : s + 2 ≤ p)
    (T : Tensor3 ℝ m n p) (h : HasRankLe T (r+s)) :
    ∃ a b : Fin p → ℝ,
      (∑ i, a i ^ 2) = 1 ∧ (∑ i, b i ^ 2) = 1 ∧ (∑ i, a i * b i) = 0 ∧
      HasRankLe (fun k : Fin 2 => if k = 0 then ∑ i, a i • T i
        else ∑ i, b i • T i) r := by
  classical
  obtain ⟨u, v, w, hw⟩ := h
  let f : EuclideanSpace ℝ (Fin p) →ₗ[ℝ] (Fin s → ℝ) :=
    { toFun := fun x t => ∑ i, x i * w (t.natAdd r) i
      map_add' := by intros; ext; simp [add_mul, Finset.sum_add_distrib]
      map_smul' := by intros; ext; simp [Finset.mul_sum, mul_assoc] }
  have hd := f.finrank_range_add_finrank_ker
  have hr := Submodule.finrank_le f.range
  simp only [finrank_euclideanSpace_fin, Module.finrank_fin_fun] at hd hr
  have hk : 2 ≤ Module.finrank ℝ f.ker := by omega
  let e := stdOrthonormalBasis ℝ f.ker
  let i : Fin (Module.finrank ℝ f.ker) := ⟨0, by omega⟩
  let j : Fin (Module.finrank ℝ f.ker) := ⟨1, by omega⟩
  let a : Fin p → ℝ := fun t => (e i).val t
  let b : Fin p → ℝ := fun t => (e j).val t
  have hai : (∑ t, a t ^ 2) = 1 := by
    have h := e.inner_eq_one i
    rw [Submodule.coe_inner, EuclideanSpace.inner_eq_star_dotProduct] at h
    simpa [dotProduct, a, pow_two] using h
  have hbj : (∑ t, b t ^ 2) = 1 := by
    have h := e.inner_eq_one j
    rw [Submodule.coe_inner, EuclideanSpace.inner_eq_star_dotProduct] at h
    simpa [dotProduct, b, pow_two] using h
  have hab : (∑ t, a t * b t) = 0 := by
    have h := e.inner_eq_zero (show j ≠ i by simp [i, j, Fin.ext_iff])
    simpa [Submodule.coe_inner, EuclideanSpace.inner_eq_star_dotProduct,
      dotProduct, a, b] using h
  let C : Matrix (Fin 2) (Fin p) ℝ := fun k t => if k = 0 then a t else b t
  have hz (k : Fin 2) (l : Fin s) : ∑ t, C k t * w (l.natAdd r) t = 0 := by
    have ha := congrFun (e i).property l
    have hb := congrFun (e j).property l
    change (∑ t, (if k = 0 then a t else b t) * w (l.natAdd r) t) = 0
    split_ifs <;> assumption
  refine ⟨a, b, hai, hbj, hab, fun l t => u (l.castAdd s) t,
    fun l t => v (l.castAdd s) t, fun l k => ∑ t, C k t * w (l.castAdd s) t, ?_⟩
  intro k x y
  change (if k = 0 then ∑ t, a t • T t else ∑ t, b t • T t) x y = _
  have he : (if k = 0 then ∑ t, a t • T t else ∑ t, b t • T t) x y =
      ∑ t, C k t * T t x y := by split_ifs <;> simp [C, *]
  rw [he]
  simp only [hw, Finset.mul_sum]
  rw [Finset.sum_comm, Fin.sum_univ_add]
  have heq (l : Fin (r+s)) : (∑ t, C k t * (u l x * v l y * w l t)) =
      u l x * v l y * ∑ t, C k t * w l t := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro t _
    ring
  simp only [heq, hz, mul_zero, Finset.sum_const_zero, add_zero, Finset.mul_sum]

/-- The three standard left multiplication slices. -/
noncomputable def tauOctonion : Tensor3 ℝ 8 8 3 :=
  fun k => L_oct (Pi.single (k.castLE (by decide)) 1)

/-- The quaternionic four-dimensional slice restriction. -/
noncomputable def octonionW4 : Tensor3 ℝ 8 8 4 :=
  fun k => L_oct (Pi.single (k.castLE (by decide)) 1)

/-- The sealed shared-slice quaternion tensor uses the opposite row convention. -/
theorem octonionW4_eq_transpose :
    octonionW4 = fun k => (quatDirectSumTensor k)ᵀ := by
  funext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [octonionW4, L_oct_matrix, Fin.sum_univ_succ, quatDirectSumTensor,
      quatMulTensor, quatMulTensorOp, quatConj, quatSign,
      QuaternionDirectSum15.L, QuaternionDirectSum15.e, Matrix.mul_apply,
      Fin.addCases, Matrix.diagonal]

/-- Fifteen real rank-one terms suffice for the four-slice restriction. -/
theorem octonionW4_hasRankLe_15 : HasRankLe octonionW4 15 := by
  rw [octonionW4_eq_transpose]
  exact hasRankLe_transpose quatDirectSumTensor_hasRankLe_15

private noncomputable def tauU : Fin 14 → Fin 8 → ℝ :=
  ![![1/2, 0, 0, 1/2, 0, 0, 0, 0],
    ![0, -1/2, -1/2, 0, 0, 0, 0, 0],
    ![0, 1/2, -1/2, 0, 0, 0, 0, 0],
    ![0, 0, 1/2, -1/2, 0, 0, 0, 0],
    ![0, 0, -1/2, -1/2, 0, 0, 0, 0],
    ![1/2, 1/2, 0, 0, 0, 0, 0, 0],
    ![1/2, -1/2, 0, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 1/2, 0, 0, -(1/2)],
    ![0, 0, 0, 0, 0, -1/2, -1/2, 0],
    ![0, 0, 0, 0, 0, 1/2, -1/2, 0],
    ![0, 0, 0, 0, 0, 0, 1/2, -(-1/2)],
    ![0, 0, 0, 0, 0, 0, -1/2, -(-1/2)],
    ![0, 0, 0, 0, 1/2, 1/2, 0, 0],
    ![0, 0, 0, 0, 1/2, -1/2, 0, 0]]

private noncomputable def tauV : Fin 14 → Fin 8 → ℝ :=
  ![![0, 1, -1, 0, 0, 0, 0, 0],
    ![0, 1, 1, 0, 0, 0, 0, 0],
    ![-1, 0, 0, 1, 0, 0, 0, 0],
    ![0, 1, 0, 1, 0, 0, 0, 0],
    ![0, -1, 0, 1, 0, 0, 0, 0],
    ![1, 0, -1, 0, 0, 0, 0, 0],
    ![1, 0, 1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 1, -1, 0],
    ![0, 0, 0, 0, 0, 1, 1, 0],
    ![0, 0, 0, 0, -1, 0, 0, -(1)],
    ![0, 0, 0, 0, 0, 1, 0, -(1)],
    ![0, 0, 0, 0, 0, -1, 0, -(1)],
    ![0, 0, 0, 0, 1, 0, -1, 0],
    ![0, 0, 0, 0, 1, 0, 1, 0]]

private noncomputable def tauW : Fin 14 → Fin 3 → ℝ :=
  ![![0, -2, 0],
    ![-2, 0, 0],
    ![0, 0, 2],
    ![-1, -1, 1],
    ![-1, 1, -1],
    ![1, 1, 1],
    ![1, -1, -1],
    ![0, -2, 0],
    ![-2, 0, 0],
    ![0, 0, 2],
    ![-1, -1, 1],
    ![-1, 1, -1],
    ![1, 1, 1],
    ![1, -1, -1]]

/-- Exact rational fourteen-term certificate, transported by a diagonal sign change. -/
theorem tauOctonion_hasRankLe_14 : HasRankLe tauOctonion 14 := by
  refine ⟨tauU, tauV, tauW, ?_⟩
  intro k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [tauOctonion, L_oct_matrix, tauU, tauV, tauW, Fin.sum_univ_succ]

private theorem orthonormal_oct_pencil (a b : Fin 8 → ℝ)
    (ha : octNormSq a = 1) (hb : octNormSq b = 1) (hab : octPair a b = 0) :
    ¬ HasRankLe (fun k : Fin 2 => if k = 0 then L_oct a else L_oct b) 11 := by
  have hA : IsUnit (L_oct a).det := by
    have h := congrArg Matrix.det (L_oct_transpose_mul a)
    rw [ha, one_smul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at h
    exact isUnit_iff_ne_zero.mpr (by intro hz; simp [hz] at h)
  exact not_hasRankLe_skewSqNegOne_pencil 4 (by decide) (L_oct a) (L_oct b)
    hA (L_oct_relative_sq a b ha hb hab)

private theorem L_oct_basis_sum (a : Fin 8 → ℝ) :
    (∑ i : Fin 8, a i • L_oct (Pi.single i 1)) = L_oct a := by
  ext i j
  simp [L_oct, Pi.single_apply]

/-- Six eliminated coefficients leave an impossible rank-eleven complex pencil. -/
theorem not_hasRankLe_octonionMulTensor_17 : ¬ HasRankLe octonionMulTensor 17 := by
  intro h
  have hs : HasRankLe (fun i : Fin 8 => L_oct (Pi.single i 1)) (11+6) := by
    convert hasRankLe_transpose (hasRankLe_modeA h) using 1
    funext i j k
    simp [L_oct, modeA, Pi.single_apply]
  obtain ⟨a, b, ha, hb, hab, hp⟩ := orthonormal_pencil (by decide : 6+2 ≤ 8) _ hs
  apply orthonormal_oct_pencil a b ha hb hab
  simpa only [L_oct_basis_sum] using hp

/-- Real octonion multiplication has rank between eighteen and twenty-five. -/
theorem octonionMulTensor_exact_bounds :
    HasRankLe octonionMulTensor 25 ∧ ¬ HasRankLe octonionMulTensor 17 :=
  ⟨octonionMulTensor_hasRankLe_25, not_hasRankLe_octonionMulTensor_17⟩

private def padThree (a : Fin 3 → ℝ) : Fin 8 → ℝ :=
  ![a 0, a 1, a 2, 0, 0, 0, 0, 0]

private theorem tau_contraction (a : Fin 3 → ℝ) :
    (∑ i, a i • tauOctonion i) = L_oct (padThree a) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tauOctonion, L_oct_matrix, padThree, Fin.sum_univ_succ]

/-- One eliminated coefficient rules out twelve terms for the three-slice restriction. -/
theorem not_hasRankLe_tauOctonion_12 : ¬ HasRankLe tauOctonion 12 := by
  intro h
  obtain ⟨a, b, ha, hb, hab, hp⟩ :=
    orthonormal_pencil (by decide : 1+2 ≤ 3) tauOctonion h
  apply orthonormal_oct_pencil (padThree a) (padThree b)
    (by simpa [octNormSq, padThree, Fin.sum_univ_succ] using ha)
    (by simpa [octNormSq, padThree, Fin.sum_univ_succ] using hb)
    (by simpa [octPair, padThree, Fin.sum_univ_succ] using hab)
  simpa only [tau_contraction] using hp

/-- The three-slice octonion restriction has real rank thirteen or fourteen. -/
theorem tauOctonion_bounds : HasRankLe tauOctonion 14 ∧ ¬ HasRankLe tauOctonion 12 :=
  ⟨tauOctonion_hasRankLe_14, not_hasRankLe_tauOctonion_12⟩

end OctonionTensorRank
