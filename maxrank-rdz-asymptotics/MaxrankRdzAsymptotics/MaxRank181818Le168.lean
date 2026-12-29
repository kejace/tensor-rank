module

public import TensorRankCore.Tensor3.BMAmplification
public import MaxrankRdzAsymptotics.MaxRank181818Le168Data
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic

@[expose] public section

namespace MaxrankRdzAsymptotics

open TensorRankCore

namespace BMSeedCertificate

def digit (x i : ℕ) : ℕ := x / 4096 ^ i % 4096

private theorem digit_le_of_mask {x mask c : ℕ} (h : x &&& mask = x)
    (i : ℕ) (hm : digit mask i = c) : digit x i ≤ c := by
  have hd (y : ℕ) : digit y i = (y >>> (12 * i)) &&& 4095 := by
    change y / 4096 ^ i % 4096 = (y >>> (12 * i)) &&& (2 ^ 12 - 1)
    rw [Nat.and_two_pow_sub_one_eq_mod, Nat.shiftRight_eq_div_pow, pow_mul]
    norm_num
  rw [← hm, hd, hd, ← h, Nat.shiftRight_and_distrib, Nat.and_assoc]
  exact Nat.and_le_right

private theorem pack_digits {n x : ℕ} (h : x < 4096 ^ n) :
    (∑ i : Fin n, digit x i * 4096 ^ i.val) = x := by
  exact congrArg Fin.val (finFunctionFinEquiv.apply_symm_apply (⟨x, h⟩ : Fin (4096 ^ n)))

private theorem pack_injective {n : ℕ} (f g : Fin n → ℕ)
    (hf : ∀ i, f i < 4096) (hg : ∀ i, g i < 4096)
    (h : (∑ i, f i * 4096 ^ i.val) = ∑ i, g i * 4096 ^ i.val) : f = g := by
  let f' (i : Fin n) : Fin 4096 := ⟨f i, hf i⟩
  let g' (i : Fin n) : Fin 4096 := ⟨g i, hg i⟩
  have he : finFunctionFinEquiv f' = finFunctionFinEquiv g' := Fin.ext h
  exact funext fun i => congrArg (fun v => (v i).val) (finFunctionFinEquiv.injective he)

/-- Carry-free positional arithmetic checks every column in a single integer equation. -/
private theorem packed_product {α : Type*} [Fintype α] (hcard : Fintype.card α = 252)
    (a v : α → ℕ) (s : ℕ) (row : Fin 216)
    (ha : ∀ l, a l ≤ 2) (hv : ∀ l, v l < 4096 ^ 216)
    (hs : s < 4096 ^ 216) (hbv : ∀ l (i : Fin 216), digit (v l) i.val ≤ 3)
    (hbs : ∀ i : Fin 216, digit s i.val ≤ 1023)
    (h : (∑ l, a l * v l) = 4096 ^ row.val + 3 * s) :
    ∀ i : Fin 216, (∑ l, a l * digit (v l) i.val) =
      (if i = row then 1 else 0) + 3 * digit s i.val := by
  let f (i : Fin 216) := ∑ l, a l * digit (v l) i.val
  let g (i : Fin 216) := (if i = row then 1 else 0) + 3 * digit s i.val
  have hf (i : Fin 216) : f i < 4096 := by
    have he : f i ≤ ∑ _l : α, 2 * 3 :=
      Finset.sum_le_sum fun l _ => Nat.mul_le_mul (ha l) (hbv l i)
    simpa [hcard] using (lt_of_le_of_lt he (by simp [hcard]))
  have hg (i : Fin 216) : g i < 4096 := by
    have he := hbs i
    dsimp [g]
    split_ifs <;> omega
  have hp : (∑ i, f i * 4096 ^ i.val) = ∑ i, g i * 4096 ^ i.val := by
    dsimp [f, g]
    simp_rw [Finset.sum_mul, mul_assoc]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, pack_digits (hv _)]
    simp_rw [add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum]
    rw [pack_digits hs]
    simpa using h
  exact fun i => congrFun (pack_injective f g hf hg hp) i

abbrev Row := Fin 6 × Fin 6 × Fin 6
abbrev Col := Fin 3 × Fin 14 × Fin 6

def rowIndex (q : Row) : Fin 216 :=
  ⟨q.1.val * 36 + q.2.1.val * 6 + q.2.2.val, by omega⟩

def colIndex (a : Col) : Fin 252 :=
  ⟨a.1.val * 84 + a.2.1.val * 6 + a.2.2.val, by omega⟩

def jacobian : Matrix Row Col ℤ := fun q a =>
  if a.1 = 0 then
    if a.2.2 = q.2.1 then seedInts.2.1 a.2.1 q.2.2 * seedInts.2.2 a.2.1 q.1 else 0
  else if a.1 = 1 then
    if a.2.2 = q.2.2 then seedInts.1 a.2.1 q.2.1 * seedInts.2.2 a.2.1 q.1 else 0
  else
    if a.2.2 = q.1 then seedInts.1 a.2.1 q.2.1 * seedInts.2.1 a.2.1 q.2.2 else 0

def residue (q : Row) (a : Col) : ℕ := (jacobian q a % 3).toNat

def packedEval (q : Row) : ℕ := ∑ l : Fin 14,
  ((seedInts.2.1 l q.2.2 * seedInts.2.2 l q.1 % 3).toNat *
      rightCode (l.val * 6 + q.2.1.val) +
    (seedInts.1 l q.2.1 * seedInts.2.2 l q.1 % 3).toNat *
      rightCode (84 + l.val * 6 + q.2.2.val) +
    (seedInts.1 l q.2.1 * seedInts.2.1 l q.2.2 % 3).toNat *
      rightCode (168 + l.val * 6 + q.1.val))

private theorem residue_ite (b : Prop) [Decidable b] (z : ℤ) :
    ((if b then z else 0) % 3).toNat = if b then (z % 3).toNat else 0 := by
  split_ifs <;> rfl

private theorem packedEval_eq (q : Row) : packedEval q =
    ∑ a : Col, residue q a * rightCode (colIndex a).val := by
  unfold residue jacobian
  simp only [Fintype.sum_prod_type, Fin.sum_univ_three]
  simp [packedEval, colIndex, Finset.sum_add_distrib, residue_ite, ite_mul]

set_option maxRecDepth 10000 in
private theorem masks_correct : ∀ i : Fin 216,
    digit rightMask i.val = 3 ∧ digit quotientMask i.val = 1023 := by
  decide +kernel

set_option maxRecDepth 10000 in
private theorem right_valid : ∀ a : Fin 252,
    rightCode a.val < 4096 ^ 216 ∧ rightCode a.val &&& rightMask = rightCode a.val := by
  decide +kernel

set_option maxRecDepth 10000 in
private theorem quotient_valid : ∀ q : Fin 216,
    quotientCode q.val < 4096 ^ 216 ∧
      quotientCode q.val &&& quotientMask = quotientCode q.val := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem packed_certificate : ∀ q : Row,
    packedEval q =
      4096 ^ (rowIndex q).val + 3 * quotientCode (rowIndex q).val := by
  decide +kernel

private theorem product_digits (q : Row) : ∀ i : Fin 216,
    (∑ a : Col, residue q a * digit (rightCode (colIndex a).val) i.val) =
      (if i = rowIndex q then 1 else 0) +
        3 * digit (quotientCode (rowIndex q).val) i.val := by
  apply packed_product (by simp [Col])
    (residue q) (fun a => rightCode (colIndex a).val)
    (quotientCode (rowIndex q).val) (rowIndex q)
  · intro a
    have h₀ := Int.emod_nonneg (jacobian q a) (by decide : (3 : ℤ) ≠ 0)
    have h₁ := Int.emod_lt_of_pos (jacobian q a) (by decide : (0 : ℤ) < 3)
    dsimp [residue]
    omega
  · exact fun a => (right_valid (colIndex a)).1
  · exact (quotient_valid (rowIndex q)).1
  · exact fun a i => digit_le_of_mask (right_valid (colIndex a)).2 i.val
      (masks_correct i).1
  · exact fun i => digit_le_of_mask (quotient_valid (rowIndex q)).2 i.val
      (masks_correct i).2
  · rw [← packedEval_eq]
    exact packed_certificate q

def rightInverse : Matrix Col Row ℤ := fun a q =>
  digit (rightCode (colIndex a).val) (rowIndex q).val

private theorem rowIndex_injective : Function.Injective rowIndex := by
  rintro ⟨t, i, j⟩ ⟨t', i', j'⟩ h
  have he := congrArg Fin.val h
  dsimp [rowIndex] at he
  have ht : t = t' := Fin.ext (by omega)
  have hi : i = i' := Fin.ext (by omega)
  have hj : j = j' := Fin.ext (by omega)
  simp [ht, hi, hj]

private theorem cast_residue (q : Row) (a : Col) :
    (residue q a : ZMod 3) = (jacobian q a : ZMod 3) := by
  rw [residue, ← Int.cast_natCast,
    Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide : (3 : ℤ) ≠ 0))]
  exact ZMod.intCast_mod _ 3

theorem jacobian_mod_rightInverse :
    (jacobian * rightInverse).map (Int.castRingHom (ZMod 3)) = 1 := by
  ext q r
  have hc := congrArg (fun x : ℕ => (x : ZMod 3)) (product_digits q (rowIndex r))
  simp only [Nat.cast_sum, Nat.cast_mul, Nat.cast_add, Nat.cast_ite,
    Nat.cast_one, Nat.cast_zero, Nat.cast_ofNat, cast_residue] at hc
  rw [show (3 : ZMod 3) = 0 from rfl, zero_mul, add_zero] at hc
  simpa [Matrix.mul_apply, rightInverse, Matrix.one_apply,
    rowIndex_injective.eq_iff, eq_comm] using hc

end BMSeedCertificate

/-- A right inverse modulo a prime certifies surjectivity in characteristic zero. -/
theorem surjective_of_rightInverse_mod_prime {n m : Type*}
    [Fintype n] [DecidableEq n] [Fintype m] (J : Matrix n m ℤ)
    (R : Matrix m n ℤ) (p : ℕ) [Fact p.Prime]
    (h : (J * R).map (Int.castRingHom (ZMod p)) = 1) :
    Function.Surjective (J.map (Int.castRingHom ℝ)).mulVec := by
  change (Int.castRingHom (ZMod p)).mapMatrix (J * R) = 1 at h
  have hz : (J * R).det ≠ 0 := by
    intro he
    have hh := (Int.castRingHom (ZMod p)).map_det (J * R)
    rw [he, map_zero, h, Matrix.det_one] at hh
    exact zero_ne_one hh
  have hr : ((J * R).map (Int.castRingHom ℝ)).det ≠ 0 := by
    change ((Int.castRingHom ℝ).mapMatrix (J * R)).det ≠ 0
    rw [← RingHom.map_det]
    exact Int.cast_ne_zero.mpr hz
  have hs := Matrix.mulVec_surjective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hr))
  intro y
  obtain ⟨x, hx⟩ := hs y
  refine ⟨(R.map (Int.castRingHom ℝ)).mulVec x, ?_⟩
  rw [Matrix.mulVec_mulVec, ← Matrix.map_mul]
  exact hx

namespace BMSeedCertificate

/-- The original fourteen-summand integer seed, viewed over the reals. -/
noncomputable def bmSeedFactors : FactorSpace ℝ 6 6 6 14 :=
  mapFactors (Int.castRingHom ℝ) seedInts

def factorsOf (v : Col → ℝ) : FactorSpace ℝ 6 6 6 14 :=
  (fun l i => v (0, l, i), fun l j => v (1, l, j), fun l t => v (2, l, t))

private theorem mulVec_eq (v : Col → ℝ) (q : Row) :
    (jacobian.map (Int.castRingHom ℝ)).mulVec v q =
      addMapDeriv bmSeedFactors (factorsOf v) q.1 q.2.1 q.2.2 := by
  simp [Matrix.mulVec, dotProduct, jacobian, Fintype.sum_prod_type,
    Fin.sum_univ_three, bmSeedFactors, addMapDeriv_apply, factorsOf, mapFactors,
    Finset.sum_add_distrib, mul_comm, mul_assoc]

theorem bmSeedFactors_surjective : Function.Surjective (addMapDeriv bmSeedFactors) := by
  have hs := surjective_of_rightInverse_mod_prime jacobian rightInverse 3
    jacobian_mod_rightInverse
  intro T
  obtain ⟨v, hv⟩ := hs (fun q => T q.1 q.2.1 q.2.2)
  refine ⟨factorsOf v, ?_⟩
  ext t i j
  rw [← mulVec_eq v (t, i, j)]
  exact congrFun hv (t, i, j)

end BMSeedCertificate

/-- All-k BM amplification from the (6,6,6), r=14 integer seed:
`MaxR(6k,6k,6k) ≤ 14(k²+k) = (7/18)(6k)² + (7/3)(6k)`, improving
Atkinson–Lloyd's bound for every `k ≥ 3`. -/
theorem maxRankLe_6k_bmSeed_real (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe ℝ (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  simpa only [Nat.mul_comm k 6] using bm_amplification_real
    BMSeedCertificate.bmSeedFactors BMSeedCertificate.bmSeedFactors_surjective k hk

theorem maxRankLe_6k_bmSeed_complex (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe ℂ (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  simpa only [Nat.mul_comm k 6] using bm_amplification_complex
    BMSeedCertificate.bmSeedFactors BMSeedCertificate.bmSeedFactors_surjective k hk

theorem maxRankLe_6k_bmSeed_realClosed (R : Type*) [Field R] [IsRealClosed R]
    (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe R (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  simpa only [Nat.mul_comm k 6] using bm_amplification_realClosed R
    BMSeedCertificate.bmSeedFactors BMSeedCertificate.bmSeedFactors_surjective k hk

/-- The k=3 specialization, improving the Atkinson–Lloyd bound 171. -/
theorem maxRankLe_18_18_18_168_real : MaxRankLe ℝ 18 18 18 168 :=
  maxRankLe_6k_bmSeed_real 3 (by decide)

theorem maxRankLe_18_18_18_168_complex : MaxRankLe ℂ 18 18 18 168 :=
  maxRankLe_6k_bmSeed_complex 3 (by decide)

theorem maxRankLe_18_18_18_168_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 18 18 18 168 := maxRankLe_6k_bmSeed_realClosed R 3 (by decide)

end MaxrankRdzAsymptotics
