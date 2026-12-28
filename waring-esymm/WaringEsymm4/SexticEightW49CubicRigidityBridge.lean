module

public import WaringEsymm4.SexticEightW54ChartSealed
public import Mathlib.RingTheory.Ideal.Quotient.Operations
import WaringEsymm4.SexticEightW54ChartCongruence

/-!
# W49: Cubic rigidity necessity theorem and degree-4 normal-form bridge

Formalizes the audited W49 cubic rigidity theorem (§3) on the unique surviving
`(8, 2)`, `M₄ = 32` marked chart, the exact degree-4 normal-form projection
`S₄ →ₗ[ℂ] StdPoly 4` modulo `familyIdeal lam u v`, and the end-to-end bridge
into `SexticEightW54ChartCongruence.w54_m4_32_chart_excluded_in_quotient`.
-/

namespace WaringEsymm4.SexticEightW49CubicRigidityBridge

open Finset MvPolynomial
open SexticEightCubicRigidity SexticEightW54Lefschetz
  SexticEightW54ChartClosure SexticEightW54ChartSealed
open scoped BigOperators

noncomputable section

/-! ### Part 1: Standard `N₃`/`N₄` subspaces and `MarkedM432Chart` -/

private theorem zIndex_inj {i j : Fin 6} : zIndex i = zIndex j ↔ i = j :=
  ⟨fun h => Fin.ext (by have := congrArg Fin.val h; change i.val + 2 = j.val + 2 at this; omega),
   fun h => h ▸ rfl⟩

private theorem fin8_cases {P : Fin 8 → Prop} (h0 : P 0) (h1 : P 1)
    (hz : ∀ i : Fin 6, P (zIndex i)) (x : Fin 8) : P x := by
  by_cases hx0 : x = 0
  · exact hx0 ▸ h0
  · by_cases hx1 : x = 1
    · exact hx1 ▸ h1
    · have h : zIndex ⟨x.val - 2, by omega⟩ = x :=
        Fin.ext (by change x.val - 2 + 2 = x.val; omega)
      exact h ▸ hz ⟨x.val - 2, by omega⟩

private theorem sum_fin8_eq (f : Fin 8 → ℕ) :
    ∑ j : Fin 8, f j = f 0 + f 1 + ∑ i : Fin 6, f (zIndex i) := by
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ, add_assoc]; rfl

/-- Convert an `Exponent : Fin 8 → ℕ` to a `Finsupp`. -/
@[expose] public def expToFinsupp (a : Exponent) : Fin 8 →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm a

@[simp] private theorem expToFinsupp_apply (a : Exponent) (j : Fin 8) :
    expToFinsupp a j = a j :=
  Finsupp.equivFunOnFinite_symm_apply_apply a j

private def finsuppToExp (e : Fin 8 →₀ ℕ) : Exponent := fun i => e i

/-- The `ℂ`-linear span of the standard nonsquarefree monomials `N d`. -/
@[expose] public def stdNSubspace (d : ℕ) : Submodule ℂ (S ℂ) :=
  Submodule.span ℂ ((fun a => monomial (expToFinsupp a) (1 : ℂ)) '' (N d : Set Exponent))

private theorem monomial_mem_stdNSubspace {d : ℕ} (e : Fin 8 →₀ ℕ) (c : ℂ)
    (he : finsuppToExp e ∈ N d) : monomial e c ∈ stdNSubspace d := by
  have h : monomial e c = c • monomial (expToFinsupp (finsuppToExp e)) (1 : ℂ) := by
    rw [smul_monomial, smul_eq_mul, mul_one]
    congr 2; exact (Finsupp.equivFunOnFinite.symm_apply_apply e).symm
  rw [h]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨finsuppToExp e, he, rfl⟩)

private def eBin (a b : ℕ) : Fin 8 →₀ ℕ := Finsupp.single 0 a + Finsupp.single 1 b
private def eBinZ (a b : ℕ) (k : Fin 6) : Fin 8 →₀ ℕ := eBin a b + Finsupp.single (zIndex k) 1
private def eBinZZ (a b : ℕ) (i k : Fin 6) : Fin 8 →₀ ℕ := eBinZ a b i + Finsupp.single (zIndex k) 1

private theorem bin_monomial_eq (c : ℂ) (a b : ℕ) :
    C c * (y0 : S ℂ) ^ a * y1 ^ b = monomial (eBin a b) c := by
  rw [y0, y1, X_pow_eq_monomial, X_pow_eq_monomial, C_mul_monomial, mul_one,
    monomial_mul_monomial, mul_one, eBin]

private theorem binZ_monomial_eq (c : ℂ) (a b : ℕ) (k : Fin 6) :
    C c * (y0 : S ℂ) ^ a * y1 ^ b * z k = monomial (eBinZ a b k) c := by
  rw [bin_monomial_eq, z, X, monomial_mul_monomial, mul_one, eBinZ]

private theorem binZZ_monomial_eq (c : ℂ) (a b : ℕ) (i k : Fin 6) :
    C c * (y0 : S ℂ) ^ a * y1 ^ b * z i * z k = monomial (eBinZZ a b i k) c := by
  rw [binZ_monomial_eq, z, X, monomial_mul_monomial, mul_one, eBinZZ]

private theorem eBin_mem_N {d a b : ℕ} (hab : a + b = d) (hd : 3 ≤ d) :
    finsuppToExp (eBin a b) ∈ N d := by
  rw [N, mem_filter]
  refine ⟨Finset.Nat.mem_antidiagonalTuple.mpr ?_, ⟨?_, ?_⟩, ?_⟩
  · change ∑ j : Fin 8, (eBin a b) j = d
    rw [sum_fin8_eq]; simp [eBin, Finsupp.single_eq_of_ne, hab]
  · intro i; simp [finsuppToExp, eBin, Finsupp.single_eq_of_ne]
  · intro _ i; simp [finsuppToExp, eBin, Finsupp.single_eq_of_ne]
  · by_cases ha : 2 ≤ a
    · exact ⟨0, by simpa [finsuppToExp, eBin] using ha⟩
    · exact ⟨1, by simp [finsuppToExp, eBin]; omega⟩

private theorem eBinZ_mem_N {d a b : ℕ} (k : Fin 6) (hab : a + b + 1 = d)
    (ha : 2 ≤ a) (hb : b ≤ 1) : finsuppToExp (eBinZ a b k) ∈ N d := by
  rw [N, mem_filter]
  refine ⟨Finset.Nat.mem_antidiagonalTuple.mpr ?_, ⟨?_, ?_⟩, ?_⟩
  · change ∑ j : Fin 8, (eBinZ a b k) j = d
    rw [sum_fin8_eq]; simp [eBinZ, eBin, Finsupp.single_apply, zIndex_inj, hab]
  · intro i
    simp only [finsuppToExp, eBinZ, eBin, Finsupp.add_apply, Finsupp.single_apply,
      Ne.symm (zIndex_ne_zero i), Ne.symm (zIndex_ne_one i), zIndex_inj, ↓reduceIte, zero_add]
    split_ifs <;> omega
  · intro h; simp [finsuppToExp, eBinZ, eBin, Finsupp.single_eq_of_ne] at h; omega
  · exact ⟨0, by simpa [finsuppToExp, eBinZ, eBin, Finsupp.single_eq_of_ne] using ha⟩

private theorem eBinZZ_mem_N4 (i k : Fin 6) (hik : i ≠ k) :
    finsuppToExp (eBinZZ 2 0 i k) ∈ N 4 := by
  rw [N, mem_filter]
  refine ⟨Finset.Nat.mem_antidiagonalTuple.mpr ?_, ⟨?_, ?_⟩, ?_⟩
  · change ∑ j : Fin 8, (eBinZZ 2 0 i k) j = 4
    rw [sum_fin8_eq]; simp [eBinZZ, eBinZ, eBin, Finsupp.single_apply, zIndex_inj, sum_add_distrib]
  · intro m
    simp only [finsuppToExp, eBinZZ, eBinZ, eBin, Finsupp.add_apply, Finsupp.single_apply,
      Ne.symm (zIndex_ne_zero m), Ne.symm (zIndex_ne_one m), zIndex_inj, ↓reduceIte, zero_add]
    by_cases him : i = m
    · subst him; simp [hik.symm]
    · simp [him]; split_ifs <;> omega
  · intro h; simp [finsuppToExp, eBinZZ, eBinZ, eBin] at h
  · exact ⟨0, by simp [finsuppToExp, eBinZZ, eBinZ, eBin]⟩

private theorem C_mul_bin_mem_N4 (c : ℂ) {a b : ℕ} (hab : a + b = 4) :
    C c * (y0 : S ℂ) ^ a * y1 ^ b ∈ stdNSubspace 4 := by
  rw [bin_monomial_eq]; exact monomial_mem_stdNSubspace _ _ (eBin_mem_N hab (by omega))

private theorem C_mul_binZ_mem_N4 (c : ℂ) {a b : ℕ} (k : Fin 6)
    (hab : a + b + 1 = 4) (ha : 2 ≤ a) (hb : b ≤ 1) :
    C c * (y0 : S ℂ) ^ a * y1 ^ b * z k ∈ stdNSubspace 4 := by
  rw [binZ_monomial_eq]; exact monomial_mem_stdNSubspace _ _ (eBinZ_mem_N k hab ha hb)

private theorem C_mul_y02_zz_mem_N4 (c : ℂ) (i k : Fin 6) (hik : i ≠ k) :
    C c * (y0 : S ℂ) ^ 2 * z i * z k ∈ stdNSubspace 4 := by
  rw [show C c * (y0 : S ℂ) ^ 2 * z i * z k = C c * y0 ^ 2 * y1 ^ 0 * z i * z k by ring,
    binZZ_monomial_eq]
  exact monomial_mem_stdNSubspace _ _ (eBinZZ_mem_N4 i k hik)

private theorem eq_zero_of_ge_two_not_one {a : Exponent}
    (hz : ∀ i, a (zIndex i) ≤ 1) (ha1 : ¬ 2 ≤ a 1) {j : Fin 8} (hj : 2 ≤ a j) : j = 0 := by
  refine fin8_cases (P := fun x => 2 ≤ a x → x = 0) (fun _ => rfl) (fun h => absurd h ha1)
    (fun i h => by have := hz i; omega) j hj

private theorem y0_mul_mem_stdN4 {p : S ℂ} (hp : p ∈ stdNSubspace 3) :
    y0 * p ∈ stdNSubspace 4 := by
  refine Submodule.span_induction ?_ (by simp)
    (fun _ _ _ _ hx hy => by rw [mul_add]; exact (stdNSubspace 4).add_mem hx hy)
    (fun c _ _ hx => by rw [mul_smul_comm]; exact (stdNSubspace 4).smul_mem c hx) hp
  rintro _ ⟨a, ha, rfl⟩
  rw [y0, X, monomial_mul_monomial, one_mul]
  apply monomial_mem_stdNSubspace
  have ha' : a ∈ N 3 := Finset.mem_coe.mp ha
  rw [N, mem_filter] at ha' ⊢
  rcases ha' with ⟨hdeg, ⟨hz, hy1⟩, ⟨j, hj⟩⟩
  have hsum : ∑ i : Fin 8, a i = 3 := Finset.Nat.mem_antidiagonalTuple.mp hdeg
  refine ⟨Finset.Nat.mem_antidiagonalTuple.mpr ?_, ⟨?_, ?_⟩, ⟨j, ?_⟩⟩
  · let f : Fin 8 → ℕ := a
    have hf : ∑ i : Fin 8, ((if (0 : Fin 8) = i then 1 else 0) + f i) = 4 := by
      rw [sum_add_distrib]; simp [f, hsum]
    simpa [finsuppToExp, Finsupp.add_apply, Finsupp.single_apply, expToFinsupp_apply] using hf
  · intro i; simpa [finsuppToExp] using hz i
  · intro h1 i
    have h1' : 2 ≤ a 1 := by simpa [finsuppToExp] using h1
    simpa [finsuppToExp] using hy1 h1' i
  · simp only [finsuppToExp, Finsupp.add_apply, expToFinsupp_apply]; omega

private theorem y1_mul_mem_stdN4 {p : S ℂ} (hp : p ∈ stdNSubspace 3) :
    y1 * p ∈ stdNSubspace 4 := by
  refine Submodule.span_induction ?_ (by simp)
    (fun _ _ _ _ hx hy => by rw [mul_add]; exact (stdNSubspace 4).add_mem hx hy)
    (fun c _ _ hx => by rw [mul_smul_comm]; exact (stdNSubspace 4).smul_mem c hx) hp
  rintro _ ⟨a, ha, rfl⟩
  rw [y1, X, monomial_mul_monomial, one_mul]
  apply monomial_mem_stdNSubspace
  have ha' : a ∈ N 3 := Finset.mem_coe.mp ha
  rw [N, mem_filter] at ha' ⊢
  rcases ha' with ⟨hdeg, ⟨hz, hy1⟩, ⟨j, hj⟩⟩
  have hsum : ∑ i : Fin 8, a i = 3 := Finset.Nat.mem_antidiagonalTuple.mp hdeg
  refine ⟨Finset.Nat.mem_antidiagonalTuple.mpr ?_, ⟨?_, ?_⟩, ⟨j, ?_⟩⟩
  · let f : Fin 8 → ℕ := a
    have hf : ∑ i : Fin 8, ((if (1 : Fin 8) = i then 1 else 0) + f i) = 4 := by
      rw [sum_add_distrib]; simp [f, hsum]
    simpa [finsuppToExp, Finsupp.add_apply, Finsupp.single_apply, expToFinsupp_apply] using hf
  · intro i; simpa [finsuppToExp] using hz i
  · intro h1 i
    have h1' : 1 ≤ a 1 := by
      simp only [finsuppToExp, Finsupp.add_apply, Finsupp.single_eq_same, expToFinsupp_apply] at h1
      omega
    change (Finsupp.single (1 : Fin 8) (1 : ℕ) + expToFinsupp a) (zIndex i) = 0
    simp only [Finsupp.add_apply, Finsupp.single_eq_of_ne (zIndex_ne_one i), zero_add,
      expToFinsupp_apply]
    by_cases ha1 : 2 ≤ a 1
    · exact hy1 ha1 i
    · have hj0 : j = 0 := eq_zero_of_ge_two_not_one hz ha1 hj
      subst hj0
      have hsum' : a 0 + a 1 + ∑ k : Fin 6, a (zIndex k) = 3 := (sum_fin8_eq a).symm.trans hsum
      have := single_le_sum (f := fun k : Fin 6 => a (zIndex k))
        (fun _ _ => Nat.zero_le _) (mem_univ i)
      omega
  · simp only [finsuppToExp, Finsupp.add_apply, expToFinsupp_apply]; omega

private def n3Poly (c0 c1 c2 c3 : ℂ) (t : Fin 6 → ℂ) : S ℂ :=
  C c0 * y0 ^ 3 + C c1 * y0 ^ 2 * y1 + C c2 * y0 * y1 ^ 2 + C c3 * y1 ^ 3 +
    ∑ k : Fin 6, C (t k) * (y0 ^ 2 * z k)

private theorem n3Poly_mem_stdN3 (c0 c1 c2 c3 : ℂ) (t : Fin 6 → ℂ) :
    n3Poly c0 c1 c2 c3 t ∈ stdNSubspace 3 := by
  unfold n3Poly
  refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_)
    (Submodule.sum_mem _ fun k _ => ?_)
  · rw [show C c0 * (y0 : S ℂ) ^ 3 = monomial (eBin 3 0) c0 by simpa using bin_monomial_eq c0 3 0]
    exact monomial_mem_stdNSubspace _ _ (eBin_mem_N rfl (by omega))
  · rw [show C c1 * (y0 : S ℂ) ^ 2 * y1 = monomial (eBin 2 1) c1 by simpa using bin_monomial_eq c1 2 1]
    exact monomial_mem_stdNSubspace _ _ (eBin_mem_N rfl (by omega))
  · rw [show C c2 * (y0 : S ℂ) * y1 ^ 2 = monomial (eBin 1 2) c2 by simpa using bin_monomial_eq c2 1 2]
    exact monomial_mem_stdNSubspace _ _ (eBin_mem_N rfl (by omega))
  · rw [show C c3 * (y1 : S ℂ) ^ 3 = monomial (eBin 0 3) c3 by simpa using bin_monomial_eq c3 0 3]
    exact monomial_mem_stdNSubspace _ _ (eBin_mem_N rfl (by omega))
  · rw [show C (t k) * ((y0 : S ℂ) ^ 2 * z k) = monomial (eBinZ 2 0 k) (t k) by
      simpa [mul_assoc] using binZ_monomial_eq (t k) 2 0 k]
    exact monomial_mem_stdNSubspace _ _ (eBinZ_mem_N k rfl (by omega) (by omega))

private theorem exists_n3Poly_of_mem_stdN3 {p : S ℂ} (hp : p ∈ stdNSubspace 3) :
    ∃ c0 c1 c2 c3 t, p = n3Poly c0 c1 c2 c3 t := by
  let R : Submodule ℂ (S ℂ) :=
    { carrier := { q | ∃ c0 c1 c2 c3 t, q = n3Poly c0 c1 c2 c3 t }
      zero_mem' := ⟨0, 0, 0, 0, 0, by simp [n3Poly]⟩
      add_mem' := by
        rintro _ _ ⟨a0, a1, a2, a3, ta, rfl⟩ ⟨b0, b1, b2, b3, tb, rfl⟩
        refine ⟨a0 + b0, a1 + b1, a2 + b2, a3 + b3, fun k => ta k + tb k, ?_⟩
        simp only [n3Poly, map_add, add_mul, sum_add_distrib]; ring
      smul_mem' := by
        rintro c _ ⟨a0, a1, a2, a3, ta, rfl⟩
        refine ⟨c * a0, c * a1, c * a2, c * a3, fun k => c * ta k, ?_⟩
        simp only [n3Poly, smul_eq_C_mul, map_mul, mul_add, mul_sum, mul_assoc] }
  have hle : stdNSubspace 3 ≤ R := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨a, ha, rfl⟩
    dsimp only
    have ha' : a ∈ N 3 := Finset.mem_coe.mp ha
    rw [N, mem_filter] at ha'
    rcases ha' with ⟨hdeg, ⟨hz, hy1⟩, ⟨j, hj⟩⟩
    have hsum : a 0 + a 1 + ∑ i : Fin 6, a (zIndex i) = 3 :=
      (sum_fin8_eq a).symm.trans (Finset.Nat.mem_antidiagonalTuple.mp hdeg)
    have hmk (e : Fin 8 →₀ ℕ) (he : ∀ x, a x = e x) :
        monomial (expToFinsupp a) (1 : ℂ) = monomial e 1 := by
      congr 2; ext x; simp [he x]
    have hbinCase (a0' a1' : ℕ) (h0 : a 0 = a0') (h1 : a 1 = a1')
        (hz0 : ∀ i, a (zIndex i) = 0) :
        monomial (expToFinsupp a) (1 : ℂ) = monomial (eBin a0' a1') 1 :=
      hmk (eBin a0' a1') (fin8_cases (by simp [eBin, h0]) (by simp [eBin, h1])
        (fun i => by simp [eBin, hz0]))
    by_cases ha1 : 2 ≤ a 1
    · have hz0 : ∀ i, a (zIndex i) = 0 := hy1 ha1
      have hsz : ∑ i : Fin 6, a (zIndex i) = 0 := sum_eq_zero fun i _ => hz0 i
      by_cases h13 : a 1 = 3
      · refine ⟨0, 0, 0, 1, 0, ?_⟩
        rw [hbinCase 0 3 (by omega) h13 hz0]; simp [n3Poly, ← bin_monomial_eq]
      · refine ⟨0, 0, 1, 0, 0, ?_⟩
        rw [hbinCase 1 2 (by omega) (by omega) hz0]; simp [n3Poly, ← bin_monomial_eq]
    · have hj0 : j = 0 := eq_zero_of_ge_two_not_one hz ha1 hj
      subst hj0
      by_cases ha0 : a 0 = 3
      · have hz0 : ∀ i, a (zIndex i) = 0 := fun i => by
          have := single_le_sum (f := fun k : Fin 6 => a (zIndex k))
            (fun _ _ => Nat.zero_le _) (mem_univ i); omega
        refine ⟨1, 0, 0, 0, 0, ?_⟩
        rw [hbinCase 3 0 ha0 (by omega) hz0]; simp [n3Poly, ← bin_monomial_eq]
      · by_cases h11 : a 1 = 1
        · have hz0 : ∀ i, a (zIndex i) = 0 := fun i => by
            have := single_le_sum (f := fun k : Fin 6 => a (zIndex k))
              (fun _ _ => Nat.zero_le _) (mem_univ i); omega
          refine ⟨0, 1, 0, 0, 0, ?_⟩
          rw [hbinCase 2 1 (by omega) h11 hz0]; simp [n3Poly, ← bin_monomial_eq]
        · have hsz1 : ∑ i : Fin 6, a (zIndex i) = 1 := by omega
          obtain ⟨k, _, hk⟩ : ∃ k ∈ (univ : Finset (Fin 6)), a (zIndex k) ≠ 0 := by
            by_contra hall; push Not at hall; rw [sum_eq_zero hall] at hsz1; omega
          have hkz : a (zIndex k) = 1 := by have := hz k; omega
          have hother : ∀ m : Fin 6, m ≠ k → a (zIndex m) = 0 := fun m hm => by
            rw [← add_sum_erase _ _ (mem_univ k)] at hsz1
            have := single_le_sum (f := fun i : Fin 6 => a (zIndex i))
              (fun _ _ => Nat.zero_le _) (mem_erase.mpr ⟨hm, mem_univ m⟩)
            omega
          refine ⟨0, 0, 0, 0, fun m => if m = k then 1 else 0, ?_⟩
          rw [hmk (eBinZ 2 0 k) (fin8_cases (by simp [eBinZ, eBin]; omega)
            (by simp [eBinZ, eBin]; omega) (fun i => by
              simp only [eBinZ, eBin, Finsupp.add_apply, Finsupp.single_apply,
                Ne.symm (zIndex_ne_zero i), Ne.symm (zIndex_ne_one i), zIndex_inj,
                ↓reduceIte, zero_add]
              by_cases hki : k = i
              · subst hki; simp [hkz]
              · simp [hki, hother i (Ne.symm hki)]))]
          simp only [n3Poly, map_zero, zero_mul, zero_add]
          rw [sum_eq_single k]
          · simpa [mul_assoc] using (binZ_monomial_eq 1 2 0 k).symm
          · intro m _ hm; simp [hm]
          · intro h; exact absurd (mem_univ k) h
  exact hle hp

/-- Degree-1 prolongation `S₁ K₃` of a cubic subspace `K₃`. -/
@[expose] public def deg1Mul (K3 : Submodule ℂ (S ℂ)) : Submodule ℂ (S ℂ) :=
  ⨆ j : Fin 8, K3.map (LinearMap.mulLeft ℂ (X j))

private theorem y0_mul_mem_deg1Mul {K3 : Submodule ℂ (S ℂ)} {f : S ℂ} (hf : f ∈ K3) :
    y0 * f ∈ deg1Mul K3 := Submodule.mem_iSup_of_mem 0 ⟨f, hf, rfl⟩

private theorem y1_mul_mem_deg1Mul {K3 : Submodule ℂ (S ℂ)} {f : S ℂ} (hf : f ∈ K3) :
    y1 * f ∈ deg1Mul K3 := Submodule.mem_iSup_of_mem 1 ⟨f, hf, rfl⟩

private theorem z_mul_mem_deg1Mul {K3 : Submodule ℂ (S ℂ)} (i : Fin 6) {f : S ℂ} (hf : f ∈ K3) :
    z i * f ∈ deg1Mul K3 := Submodule.mem_iSup_of_mem (zIndex i) ⟨f, hf, rfl⟩

private theorem s_mul_mem_deg1Mul {K3 : Submodule ℂ (S ℂ)} (u v : Fin 6 → ℂ) (i : Fin 6)
    {f : S ℂ} (hf : f ∈ K3) : s u v i * f ∈ deg1Mul K3 := by
  rw [s, add_mul, mul_assoc, mul_assoc, ← smul_eq_C_mul, ← smul_eq_C_mul]
  exact (deg1Mul K3).add_mem ((deg1Mul K3).smul_mem _ (y0_mul_mem_deg1Mul hf))
    ((deg1Mul K3).smul_mem _ (y1_mul_mem_deg1Mul hf))

/-- Marked cubic chart on the unique surviving `(8, 2)`, `M₄ = 32` locus (W49 §3). -/
public structure MarkedM432Chart where
  tail0 : Fin 6 → S ℂ
  tail1 : Fin 6 → S ℂ
  tailZ : Fin 6 → Fin 6 → S ℂ
  tailH : Fin 6 → S ℂ
  tail0_mem : ∀ i, tail0 i ∈ stdNSubspace 3
  tail1_mem : ∀ i, tail1 i ∈ stdNSubspace 3
  tailZ_mem : ∀ j i, tailZ j i ∈ stdNSubspace 3
  tailH_mem : ∀ i, tailH i ∈ stdNSubspace 3
  no_quartic_deletion :
    ∀ p : S ℂ,
      p ∈ deg1Mul (Submodule.span ℂ
        (Set.range (fun i => y0 * z i ^ 2 - tail0 i) ∪
         Set.range (fun i => y1 * z i ^ 2 - tail1 i) ∪
         Set.range (fun ji : Fin 6 × Fin 6 => z ji.1 * z ji.2 ^ 2 - tailZ ji.1 ji.2) ∪
         Set.range (fun i => y1 ^ 2 * z i - tailH i))) →
      p ∈ stdNSubspace 4 → p = 0

@[expose] public def MarkedM432Chart.f0 (M : MarkedM432Chart) (i : Fin 6) : S ℂ := y0 * z i ^ 2 - M.tail0 i
@[expose] public def MarkedM432Chart.f1 (M : MarkedM432Chart) (i : Fin 6) : S ℂ := y1 * z i ^ 2 - M.tail1 i
@[expose] public def MarkedM432Chart.fz (M : MarkedM432Chart) (j i : Fin 6) : S ℂ := z j * z i ^ 2 - M.tailZ j i
@[expose] public def MarkedM432Chart.h (M : MarkedM432Chart) (i : Fin 6) : S ℂ := y1 ^ 2 * z i - M.tailH i

@[expose] public def MarkedM432Chart.cubicSpace (M : MarkedM432Chart) : Submodule ℂ (S ℂ) :=
  Submodule.span ℂ
    (Set.range M.f0 ∪ Set.range M.f1 ∪
      Set.range (fun ji : Fin 6 × Fin 6 => M.fz ji.1 ji.2) ∪ Set.range M.h)

private theorem MarkedM432Chart.f0_mem (M : MarkedM432Chart) (i : Fin 6) : M.f0 i ∈ M.cubicSpace :=
  Submodule.subset_span (Or.inl (Or.inl (Or.inl ⟨i, rfl⟩)))

private theorem MarkedM432Chart.f1_mem (M : MarkedM432Chart) (i : Fin 6) : M.f1 i ∈ M.cubicSpace :=
  Submodule.subset_span (Or.inl (Or.inl (Or.inr ⟨i, rfl⟩)))

private theorem MarkedM432Chart.fz_mem (M : MarkedM432Chart) (j i : Fin 6) : M.fz j i ∈ M.cubicSpace :=
  Submodule.subset_span (Or.inl (Or.inr ⟨(j, i), rfl⟩))

private theorem MarkedM432Chart.h_mem (M : MarkedM432Chart) (i : Fin 6) : M.h i ∈ M.cubicSpace :=
  Submodule.subset_span (Or.inr ⟨i, rfl⟩)

/-! ### Part 2: W49 §§3.1–3.3 Cubic Rigidity Necessity Theorem -/

private def evalPt (a b : ℂ) (f : Fin 6 → ℂ) : Fin 8 → ℂ :=
  Fin.cases a (Fin.cases b f)

private theorem eval_y0 (a b : ℂ) (f : Fin 6 → ℂ) : eval (evalPt a b f) (y0 : S ℂ) = a := by
  rw [y0, eval_X]; rfl

private theorem eval_y1 (a b : ℂ) (f : Fin 6 → ℂ) : eval (evalPt a b f) (y1 : S ℂ) = b := by
  rw [y1, eval_X]; rfl

private theorem eval_z (a b : ℂ) (f : Fin 6 → ℂ) (i : Fin 6) :
    eval (evalPt a b f) (z i : S ℂ) = f i := by
  rw [z, eval_X, show zIndex i = i.succ.succ from Fin.ext rfl]; rfl

private theorem eval_n3Poly (a b : ℂ) (f : Fin 6 → ℂ) (c0 c1 c2 c3 : ℂ) (t : Fin 6 → ℂ) :
    eval (evalPt a b f) (n3Poly c0 c1 c2 c3 t) =
      c0 * a ^ 3 + c1 * a ^ 2 * b + c2 * a * b ^ 2 + c3 * b ^ 3 +
        ∑ k : Fin 6, t k * (a ^ 2 * f k) := by
  simp [n3Poly, eval_y0, eval_y1, eval_z]

/-- W49 §3.1: Six diagonal quadrics `q_i = z_i² - a_i y₀² - d_i y₁²` are forced. -/
private theorem w49_step31_diagonal_quadrics (M : MarkedM432Chart) :
    ∃ a d : Fin 6 → ℂ, ∀ i : Fin 6,
      let qi : S ℂ := z i ^ 2 - C (a i) * y0 ^ 2 - C (d i) * y1 ^ 2
      M.f0 i = y0 * qi ∧ M.f1 i = y1 * qi ∧
      (∀ j : Fin 6, M.fz j i = z j * qi + C (d i) * M.h j) := by
  have hex : ∀ i : Fin 6, ∃ ai di : ℂ,
      let qi : S ℂ := z i ^ 2 - C ai * y0 ^ 2 - C di * y1 ^ 2
      M.f0 i = y0 * qi ∧ M.f1 i = y1 * qi ∧
      (∀ j : Fin 6, M.fz j i = z j * qi + C di * M.h j) := by
    intro i
    obtain ⟨a0, c0, d0, e0, t0, ht0⟩ := exists_n3Poly_of_mem_stdN3 (M.tail0_mem i)
    obtain ⟨a1, c1, d1, e1, t1, ht1⟩ := exists_n3Poly_of_mem_stdN3 (M.tail1_mem i)
    have hzero : y0 * n3Poly a1 c1 d1 e1 t1 - y1 * n3Poly a0 c0 d0 e0 t0 = 0 := by
      have hrew : y0 * n3Poly a1 c1 d1 e1 t1 - y1 * n3Poly a0 c0 d0 e0 t0 =
          y1 * M.f0 i - y0 * M.f1 i := by
        simp only [MarkedM432Chart.f0, MarkedM432Chart.f1, ht0, ht1]; ring
      rw [hrew]
      apply M.no_quartic_deletion
      · exact (deg1Mul M.cubicSpace).sub_mem
          (y1_mul_mem_deg1Mul (M.f0_mem i)) (y0_mul_mem_deg1Mul (M.f1_mem i))
      · rw [← hrew, ← ht0, ← ht1]
        exact (stdNSubspace 4).sub_mem (y0_mul_mem_stdN4 (M.tail1_mem i))
          (y1_mul_mem_stdN4 (M.tail0_mem i))
    have hev (a b : ℂ) (f : Fin 6 → ℂ) := congrArg (eval (evalPt a b f)) hzero
    simp only [map_sub, map_mul, map_zero, eval_y0, eval_y1, eval_n3Poly] at hev
    have ha1 : a1 = 0 := by simpa using hev 1 0 0
    have he0 : e0 = 0 := by simpa using hev 0 1 0
    have ht1_0 (k : Fin 6) : t1 k = 0 := by
      have h := hev 1 0 (fun m => if m = k then 1 else 0)
      simp [ha1] at h; exact h
    have ht0_0 (k : Fin 6) : t0 k = 0 := by
      have h1 := hev 1 1 (fun m => if m = k then 1 else 0)
      have h0 := hev 1 1 0
      simp only [ha1, he0, ht1_0, Pi.zero_apply, zero_mul, mul_zero, add_zero, zero_add,
        sum_const_zero] at h1 h0
      have hs : ∑ m : Fin 6, t0 m * (if m = k then (1 : ℂ) else 0) = t0 k := by simp
      simp only [one_pow, one_mul, hs] at h1 h0
      linear_combination h0 - h1
    have h11 : c1 - a0 + (d1 - c0) + (e1 - d0) = 0 := by
      have h := hev 1 1 0; simp [ha1, he0, ht1_0, ht0_0] at h; linear_combination h
    have hm1 : -(c1 - a0) + (d1 - c0) - (e1 - d0) = 0 := by
      have h := hev 1 (-1) 0; simp [ha1, he0, ht1_0, ht0_0] at h; linear_combination h
    have h12 : 2 * (c1 - a0) + 4 * (d1 - c0) + 8 * (e1 - d0) = 0 := by
      have h := hev 1 2 0; simp [ha1, he0, ht1_0, ht0_0] at h; linear_combination h
    have hd1 : d1 = c0 := by linear_combination (h11 + hm1) / 2
    have hc1 : c1 = a0 := by linear_combination (8 * h11 - h12 - 4 * (h11 + hm1) / 2) / 6
    have he1 : e1 = d0 := by linear_combination h11 - hc1 - hd1
    have hf0_pre : M.f0 i = y0 * (z i ^ 2 - C a0 * y0 ^ 2 - C c0 * y0 * y1 - C d0 * y1 ^ 2) := by
      simp only [MarkedM432Chart.f0, ht0, n3Poly, he0, ht0_0, map_zero, zero_mul, sum_const_zero]; ring
    have hf1_pre : M.f1 i = y1 * (z i ^ 2 - C a0 * y0 ^ 2 - C c0 * y0 * y1 - C d0 * y1 ^ 2) := by
      simp only [MarkedM432Chart.f1, ht1, n3Poly, ha1, hc1, hd1, he1, ht1_0,
        map_zero, zero_mul, sum_const_zero]; ring
    have hrel (j : Fin 6) :
        z j * (z i ^ 2 - C a0 * y0 ^ 2 - C c0 * y0 * y1 - C d0 * y1 ^ 2) +
          C d0 * M.h j - M.fz j i = 0 := by
      have h0 : z j * M.f0 i - y0 * M.fz j i + C d0 * (y0 * M.h j) = 0 := by
        apply M.no_quartic_deletion
        · refine (deg1Mul M.cubicSpace).add_mem
            ((deg1Mul M.cubicSpace).sub_mem
              (z_mul_mem_deg1Mul j (M.f0_mem i)) (y0_mul_mem_deg1Mul (M.fz_mem j i))) ?_
          rw [← smul_eq_C_mul]
          exact (deg1Mul M.cubicSpace).smul_mem _ (y0_mul_mem_deg1Mul (M.h_mem j))
        · have hrew : z j * M.f0 i - y0 * M.fz j i + C d0 * (y0 * M.h j) =
              C (-a0) * y0 ^ 3 * y1 ^ 0 * z j + C (-c0) * y0 ^ 2 * y1 ^ 1 * z j +
                y0 * M.tailZ j i - d0 • (y0 * M.tailH j) := by
            rw [hf0_pre, MarkedM432Chart.fz, MarkedM432Chart.h, smul_eq_C_mul]
            simp only [map_neg]; ring
          rw [hrew]
          exact (stdNSubspace 4).sub_mem ((stdNSubspace 4).add_mem ((stdNSubspace 4).add_mem
            (C_mul_binZ_mem_N4 (-a0) j rfl (by omega) (by omega))
            (C_mul_binZ_mem_N4 (-c0) j rfl (by omega) (by omega)))
            (y0_mul_mem_stdN4 (M.tailZ_mem j i)))
            ((stdNSubspace 4).smul_mem _ (y0_mul_mem_stdN4 (M.tailH_mem j)))
      have hfac : z j * M.f0 i - y0 * M.fz j i + C d0 * (y0 * M.h j) =
          y0 * (z j * (z i ^ 2 - C a0 * y0 ^ 2 - C c0 * y0 * y1 - C d0 * y1 ^ 2) +
            C d0 * M.h j - M.fz j i) := by rw [hf0_pre]; ring
      rw [hfac] at h0
      exact (mul_eq_zero.mp h0).resolve_left (MvPolynomial.X_ne_zero 0)
    have hc0 : c0 = 0 := by
      obtain ⟨z0, z1, z2, z3, tz, htz⟩ := exists_n3Poly_of_mem_stdN3 (M.tailZ_mem 0 i)
      obtain ⟨h0, h1, h2, h3, th, hth⟩ := exists_n3Poly_of_mem_stdN3 (M.tailH_mem 0)
      have hr : -C a0 * y0 ^ 2 * z 0 - C c0 * y0 * y1 * z 0 +
          n3Poly z0 z1 z2 z3 tz - C d0 * n3Poly h0 h1 h2 h3 th = 0 := by
        have h := hrel 0
        rw [MarkedM432Chart.h, MarkedM432Chart.fz, htz, hth] at h
        linear_combination h
      have ev (a b : ℂ) (f : Fin 6 → ℂ) := congrArg (eval (evalPt a b f)) hr
      simp only [map_sub, map_add, map_mul, map_neg, map_pow, map_zero, eval_C,
        eval_y0, eval_y1, eval_z, eval_n3Poly] at ev
      have e10_1 := ev 1 0 (fun m => if m = 0 then 1 else 0)
      have e10_0 := ev 1 0 0
      have e11_1 := ev 1 1 (fun m => if m = 0 then 1 else 0)
      have e11_0 := ev 1 1 0
      simp only [one_pow, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
        mul_one, mul_zero, add_zero, zero_add, sub_zero,
        ite_true, Pi.zero_apply, sum_const_zero, mul_ite, sum_ite_eq', mem_univ] at e10_1 e10_0 e11_1 e11_0
      linear_combination (e10_1 - e10_0) - (e11_1 - e11_0)
    refine ⟨a0, d0, ?_, ?_, fun j => ?_⟩
    · rw [hf0_pre, hc0, map_zero]; ring
    · rw [hf1_pre, hc0, map_zero]; ring
    · have h := hrel j; rw [hc0, map_zero] at h; linear_combination -h
  choose a d had using hex
  exact ⟨a, d, had⟩

/-- W49 §3.2: All six cubics `h_i` share one common binary quadratic factor `T lam`. -/
private theorem w49_step32_common_factor (M : MarkedM432Chart)
    (a d : Fin 6 → ℂ)
    (hf0 : ∀ i, M.f0 i = y0 * (z i ^ 2 - C (a i) * y0 ^ 2 - C (d i) * y1 ^ 2)) :
    ∃ (lam : ℂ) (u v : Fin 6 → ℂ), ∀ i : Fin 6, M.h i = g lam u v i := by
  have hex : ∀ i : Fin 6, ∃ r0 r1 u v t, M.tailH i = n3Poly r0 r1 u v t :=
    fun i => exists_n3Poly_of_mem_stdN3 (M.tailH_mem i)
  choose r0 r1 u v t ht using hex
  let L : Fin 6 → S ℂ := fun i => C (r0 i) * y0 + C (r1 i) * y1 + ∑ k : Fin 6, C (t i k) * z k
  let qi : Fin 6 → S ℂ := fun i => z i ^ 2 - C (a i) * y0 ^ 2 - C (d i) * y1 ^ 2
  have hh (i : Fin 6) : M.h i = y1 ^ 2 * (z i - s u v i) - y0 ^ 2 * L i := by
    simp only [MarkedM432Chart.h, ht i, n3Poly, s, L, mul_add, mul_sum]; ring_nf
  have hG (i j : Fin 6) (hij : i ≠ j) :
      (z j - s u v j) * L i - (z i - s u v i) * L j +
        C (t j i) * qi i - C (t i j) * qi j = 0 := by
    have hF : (z i - s u v i) * M.h j - (z j - s u v j) * M.h i +
        C (t j i) * (y0 * M.f0 i) - C (t i j) * (y0 * M.f0 j) = 0 := by
      apply M.no_quartic_deletion
      · refine (deg1Mul M.cubicSpace).sub_mem ((deg1Mul M.cubicSpace).add_mem
          ((deg1Mul M.cubicSpace).sub_mem ?_ ?_) ?_) ?_
        · rw [sub_mul]; exact (deg1Mul M.cubicSpace).sub_mem
            (z_mul_mem_deg1Mul i (M.h_mem j)) (s_mul_mem_deg1Mul u v i (M.h_mem j))
        · rw [sub_mul]; exact (deg1Mul M.cubicSpace).sub_mem
            (z_mul_mem_deg1Mul j (M.h_mem i)) (s_mul_mem_deg1Mul u v j (M.h_mem i))
        · rw [← smul_eq_C_mul]; exact (deg1Mul M.cubicSpace).smul_mem _ (y0_mul_mem_deg1Mul (M.f0_mem i))
        · rw [← smul_eq_C_mul]; exact (deg1Mul M.cubicSpace).smul_mem _ (y0_mul_mem_deg1Mul (M.f0_mem j))
      · have hsplit (p q : Fin 6) :
            y0 ^ 2 * (z p * L q) =
              C (r0 q) * y0 ^ 3 * y1 ^ 0 * z p + C (r1 q) * y0 ^ 2 * y1 ^ 1 * z p +
              C (t q p) * (y0 ^ 2 * z p ^ 2) +
              ∑ k ∈ univ.erase p, C (t q k) * y0 ^ 2 * z p * z k := by
          simp only [L, mul_add, mul_sum]; rw [← add_sum_erase _ _ (mem_univ p)]; ring_nf
        have hsL_mem (p q : Fin 6) : y0 ^ 2 * (s u v p * L q) ∈ stdNSubspace 4 := by
          have hrew : y0 ^ 2 * (s u v p * L q) =
              C (u p * r0 q) * y0 ^ 4 * y1 ^ 0 + C (u p * r1 q + v p * r0 q) * y0 ^ 3 * y1 ^ 1 +
              C (v p * r1 q) * y0 ^ 2 * y1 ^ 2 +
              ∑ k : Fin 6, (C (u p * t q k) * y0 ^ 3 * y1 ^ 0 * z k +
                C (v p * t q k) * y0 ^ 2 * y1 ^ 1 * z k) := by
            simp only [s, L, map_add, map_mul, mul_add, add_mul, mul_sum, sum_add_distrib]; ring_nf
          rw [hrew]
          exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
            (C_mul_bin_mem_N4 _ rfl) (C_mul_bin_mem_N4 _ rfl)) (C_mul_bin_mem_N4 _ rfl))
            (Submodule.sum_mem _ fun k _ => Submodule.add_mem _
              (C_mul_binZ_mem_N4 _ k rfl (by omega) (by omega))
              (C_mul_binZ_mem_N4 _ k rfl (by omega) (by omega)))
        have hrew : (z i - s u v i) * M.h j - (z j - s u v j) * M.h i +
              C (t j i) * (y0 * M.f0 i) - C (t i j) * (y0 * M.f0 j) =
            (C (r0 i) * y0 ^ 3 * y1 ^ 0 * z j + C (r1 i) * y0 ^ 2 * y1 ^ 1 * z j +
              ∑ k ∈ univ.erase j, C (t i k) * y0 ^ 2 * z j * z k) -
            (C (r0 j) * y0 ^ 3 * y1 ^ 0 * z i + C (r1 j) * y0 ^ 2 * y1 ^ 1 * z i +
              ∑ k ∈ univ.erase i, C (t j k) * y0 ^ 2 * z i * z k) -
            y0 ^ 2 * (s u v j * L i) + y0 ^ 2 * (s u v i * L j) -
            C (t j i * a i) * y0 ^ 4 * y1 ^ 0 - C (t j i * d i) * y0 ^ 2 * y1 ^ 2 +
            C (t i j * a j) * y0 ^ 4 * y1 ^ 0 + C (t i j * d j) * y0 ^ 2 * y1 ^ 2 := by
          have h1 := hsplit j i; have h2 := hsplit i j
          rw [hh i, hh j, hf0 i, hf0 j]; simp only [map_mul]
          linear_combination h1 - h2
        rw [hrew]
        refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.sub_mem _
          (Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.sub_mem _ ?_ ?_) (hsL_mem j i))
            (hsL_mem i j))
          (C_mul_bin_mem_N4 _ rfl)) (C_mul_bin_mem_N4 _ rfl))
          (C_mul_bin_mem_N4 _ rfl)) (C_mul_bin_mem_N4 _ rfl)
        · exact Submodule.add_mem _ (Submodule.add_mem _
            (C_mul_binZ_mem_N4 _ j rfl (by omega) (by omega))
            (C_mul_binZ_mem_N4 _ j rfl (by omega) (by omega)))
            (Submodule.sum_mem _ fun k hk => C_mul_y02_zz_mem_N4 _ j k (mem_erase.mp hk).1.symm)
        · exact Submodule.add_mem _ (Submodule.add_mem _
            (C_mul_binZ_mem_N4 _ i rfl (by omega) (by omega))
            (C_mul_binZ_mem_N4 _ i rfl (by omega) (by omega)))
            (Submodule.sum_mem _ fun k hk => C_mul_y02_zz_mem_N4 _ i k (mem_erase.mp hk).1.symm)
    have hfac : (z i - s u v i) * M.h j - (z j - s u v j) * M.h i +
        C (t j i) * (y0 * M.f0 i) - C (t i j) * (y0 * M.f0 j) =
        y0 ^ 2 * ((z j - s u v j) * L i - (z i - s u v i) * L j +
          C (t j i) * qi i - C (t i j) * qi j) := by
      rw [hh i, hh j, hf0 i, hf0 j]; simp only [qi]; ring
    rw [hfac] at hF
    exact (mul_eq_zero.mp hF).resolve_left (pow_ne_zero 2 (MvPolynomial.X_ne_zero 0))
  have ht_off : ∀ j k : Fin 6, j ≠ k → t j k = 0 := by
    intro j k hjk
    have hlt : ({j, k} : Finset (Fin 6)).card < (univ : Finset (Fin 6)).card := by
      have := card_le_two (a := j) (b := k); simp only [card_univ, Fintype.card_fin]; omega
    obtain ⟨i, _, hi⟩ := exists_mem_notMem_of_card_lt_card hlt
    simp only [mem_insert, mem_singleton, not_or] at hi
    have hij : i ≠ j := hi.1
    have hik : i ≠ k := hi.2
    have he := congrArg (eval (evalPt 0 0 (fun m => if m = i ∨ m = k then 1 else 0)))
      (hG i j hij)
    simp only [L, qi, s, map_sub, map_add, map_mul, map_pow, map_sum, map_zero, eval_C,
      eval_y0, eval_y1, eval_z, Ne.symm hij, hjk, or_self, ite_false, ite_true, true_or,
      zero_pow (by decide : 2 ≠ 0), mul_zero, zero_mul, add_zero, zero_add, sub_zero,
      one_pow, mul_one, one_mul] at he
    have hs : ∑ m : Fin 6, t j m * (if m = i ∨ m = k then (1 : ℂ) else 0) = t j i + t j k := by
      rw [← add_sum_erase _ _ (mem_univ i), ← add_sum_erase _ _ (mem_erase.mpr ⟨Ne.symm hik, mem_univ k⟩)]
      have hrest : ∑ m ∈ (univ.erase i).erase k,
          t j m * (if m = i ∨ m = k then (1 : ℂ) else 0) = 0 :=
        sum_eq_zero fun m hm => by
          have h1 := (mem_erase.mp hm).1
          have h2 := (mem_erase.mp (mem_erase.mp hm).2).1
          simp [h1, h2]
      simp only [hrest, add_zero, true_or, or_true, ite_true, mul_one]
    rw [hs] at he; linear_combination -he
  let lam : ℂ := t 0 0
  have ht_diag : ∀ i : Fin 6, t i i = lam := by
    intro i
    by_cases hi : i = 0
    · subst hi; rfl
    · have he := congrArg (eval (evalPt 0 0 (fun m => if m = i ∨ m = 0 then 1 else 0)))
        (hG i 0 hi)
      have hs (p : Fin 6) :
          ∑ m : Fin 6, t p m * (if m = i ∨ m = 0 then (1 : ℂ) else 0) =
            if p = i ∨ p = 0 then t p p else 0 := by
        rw [sum_eq_single p]
        · split_ifs <;> simp
        · intro m _ hm; rw [ht_off p m (Ne.symm hm), zero_mul]
        · intro h; exact absurd (mem_univ p) h
      simp only [L, qi, s, map_sub, map_add, map_mul, map_sum, map_zero, eval_C,
        eval_y0, eval_y1, eval_z, ht_off 0 i (Ne.symm hi), ht_off i 0 hi, hs, true_or, or_true,
        ite_true, mul_zero, zero_mul, add_zero, zero_add, sub_zero, one_mul] at he
      linear_combination he
  have hL_simp (i : Fin 6) : L i = C (r0 i) * y0 + C (r1 i) * y1 + C lam * z i := by
    simp only [L]; congr 1
    rw [sum_eq_single i]
    · rw [ht_diag i]
    · intro k _ hk; rw [ht_off i k (Ne.symm hk), map_zero, zero_mul]
    · intro h; exact absurd (mem_univ i) h
  have hr_eq (j : Fin 6) : r0 j = -lam * u j ∧ r1 j = -lam * v j := by
    obtain ⟨i, hij⟩ : ∃ i : Fin 6, i ≠ j :=
      if hj : j = 0 then ⟨1, by subst hj; decide⟩ else ⟨0, Ne.symm hj⟩
    have hg := hG i j hij
    rw [ht_off j i (Ne.symm hij), ht_off i j hij, hL_simp i, hL_simp j] at hg
    have ev (a' b' : ℂ) (f : Fin 6 → ℂ) := congrArg (eval (evalPt a' b' f)) hg
    simp only [s, map_sub, map_add, map_mul, map_zero, eval_C, eval_y0, eval_y1, eval_z] at ev
    have e00 := ev 1 0 0
    have e01 := ev 1 0 (fun m => if m = i then 1 else 0)
    have e10 := ev 0 1 0
    have e11 := ev 0 1 (fun m => if m = i then 1 else 0)
    simp only [Pi.zero_apply, ite_true, ite_eq_right (Ne.symm hij),
      mul_zero, zero_mul, mul_one, add_zero, zero_add, sub_zero] at e00 e01 e10 e11
    exact ⟨by linear_combination e00 - e01, by linear_combination e10 - e11⟩
  refine ⟨lam, u, v, fun i => ?_⟩
  rw [hh i, hL_simp i, (hr_eq i).1, (hr_eq i).2]
  simp only [g, T, s, map_mul, map_neg]; ring

private theorem homogeneousComponent_mul_of_isHomogeneous {d k : ℕ}
    (r h : S ℂ) (hh : h.IsHomogeneous k) (hk : k ≤ d) :
    homogeneousComponent d (r * h) = homogeneousComponent (d - k) r * h := by
  conv_lhs => rw [← r.sum_homogeneousComponent]
  rw [sum_mul, map_sum]
  have hterm (m : ℕ) : homogeneousComponent d (homogeneousComponent m r * h) =
      if d = m + k then homogeneousComponent m r * h else 0 :=
    homogeneousComponent_of_mem ((homogeneousComponent_isHomogeneous m r).mul hh)
  simp_rw [hterm]
  by_cases hle : d - k ∈ range (r.totalDegree + 1)
  · rw [sum_eq_single (d - k)]
    · rw [Nat.sub_add_cancel hk, ite_eq_left rfl]
    · intro m _ hm; rw [ite_eq_right (by omega)]
    · intro h'; exact absurd hle h'
  · rw [sum_eq_zero fun m hm => ite_eq_right (by
      intro heq; apply hle; rw [mem_range] at hm ⊢; omega)]
    rw [homogeneousComponent_eq_zero (d - k) r (by rw [mem_range] at hle; omega), zero_mul]

/-- Degree-`≥ 3` persistence: `familyIdeal lam u v` agrees with `Ideal.span (cubicSpace lam u v)`
on all homogeneous polynomials of degree `d ≥ 3`. -/
public theorem familyIdeal_eq_cubicIdeal_of_homogeneous (lam : ℂ) (u v : Fin 6 → ℂ)
    {d : ℕ} (hd : 3 ≤ d) {f : S ℂ} (hf : f.IsHomogeneous d) :
    f ∈ familyIdeal lam u v ↔ f ∈ Ideal.span (cubicSpace lam u v : Set (S ℂ)) := by
  constructor
  · intro hfam
    have hspan : familyIdeal lam u v =
        Ideal.span (Set.range (q u v)) ⊔ Ideal.span (Set.range (g lam u v)) := by
      rw [familyIdeal, Ideal.span_union]
    rw [hspan, Submodule.mem_sup] at hfam
    rcases hfam with ⟨p1, hp1, p2, hp2, rfl⟩
    rw [Ideal.mem_span_range_iff_exists_fun] at hp1 hp2
    rcases hp1 with ⟨A, rfl⟩; rcases hp2 with ⟨B, rfl⟩
    have hself : homogeneousComponent d
        ((∑ i : Fin 6, A i * q u v i) + ∑ i : Fin 6, B i * g lam u v i) =
        (∑ i : Fin 6, A i * q u v i) + ∑ i : Fin 6, B i * g lam u v i := by
      simpa using homogeneousComponent_of_mem (m := d) hf
    rw [← hself, map_add, map_sum, map_sum]
    refine Ideal.add_mem _ (Submodule.sum_mem _ fun i _ => ?_) (Submodule.sum_mem _ fun i _ => ?_)
    · rw [homogeneousComponent_mul_of_isHomogeneous (A i) (q u v i) (q_homogeneous u v i) (by omega)]
      set r := homogeneousComponent (d - 2) (A i)
      have hr : r.IsHomogeneous (d - 2) := homogeneousComponent_isHomogeneous (d - 2) (A i)
      rw [r.as_sum, sum_mul]
      refine Submodule.sum_mem _ fun e he => ?_
      have hdeg : ∑ j : Fin 8, e j = d - 2 := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype] using hr (mem_support_iff.mp he)
      obtain ⟨j, _, hj⟩ : ∃ j ∈ (univ : Finset (Fin 8)), e j ≠ 0 := by
        by_contra hall; push Not at hall; rw [sum_eq_zero hall] at hdeg; omega
      have he_split : e = (e - Finsupp.single j 1) + Finsupp.single j 1 := by
        ext x; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        split_ifs with hx <;> [subst hx; skip] <;> omega
      have hmon : monomial e (r.coeff e) = monomial (e - Finsupp.single j 1) (r.coeff e) * X j := by
        rw [X, monomial_mul_monomial, mul_one, ← he_split]
      rw [hmon, mul_assoc]
      exact Ideal.mul_mem_left _ _
        (Ideal.subset_span (Submodule.subset_span (Or.inl ⟨(j, i), rfl⟩)))
    · rw [homogeneousComponent_mul_of_isHomogeneous (B i) (g lam u v i) (g_homogeneous lam u v i) hd]
      exact Ideal.mul_mem_left _ _
        (Ideal.subset_span (Submodule.subset_span (Or.inr ⟨i, rfl⟩)))
  · intro hcub
    have hle : Ideal.span (cubicSpace lam u v : Set (S ℂ)) ≤ familyIdeal lam u v := by
      refine Ideal.span_le.mpr fun p hp => ?_
      change p ∈ (familyIdeal lam u v).restrictScalars ℂ
      refine (Submodule.span_le.mpr ?_) hp
      rintro _ (⟨⟨j, i⟩, rfl⟩ | ⟨i, rfl⟩)
      · exact (familyIdeal lam u v).mul_mem_left (X j) (q_mem_family lam u v i)
      · exact g_mem_family lam u v i
    exact hle hcub

/-- **W49 Cubic Rigidity Theorem (Necessity, W49 §3).**
Every marked `M₄ = 32` cubic chart `M` has unique complex parameters `(lam, u, v)`
satisfying `∀ i, u i * v i = 0` such that `M.cubicSpace = cubicSpace lam u v`,
the marked cubics coincide with `y₀ qᵢ, y₁ qᵢ, gᵢ`, and in every degree `d ≥ 3`
the ideal generated by `M.cubicSpace` equals `familyIdeal lam u v`. -/
public theorem marked_m4_32_chart_eq_familyIdeal (M : MarkedM432Chart) :
    ∃! p : ℂ × (Fin 6 → ℂ) × (Fin 6 → ℂ),
      (∀ i, p.2.1 i * p.2.2 i = 0) ∧
      M.cubicSpace = cubicSpace p.1 p.2.1 p.2.2 ∧
      (∀ i, M.f0 i = y0 * q p.2.1 p.2.2 i ∧
            M.f1 i = y1 * q p.2.1 p.2.2 i ∧
            M.h i = g p.1 p.2.1 p.2.2 i) ∧
      (∀ d, 3 ≤ d → ∀ f : S ℂ, f.IsHomogeneous d →
        (f ∈ Ideal.span (M.cubicSpace : Set (S ℂ)) ↔ f ∈ familyIdeal p.1 p.2.1 p.2.2)) := by
  obtain ⟨a, d, had⟩ := w49_step31_diagonal_quadrics M
  obtain ⟨lam, u, v, hh⟩ := w49_step32_common_factor M a d (fun i => (had i).1)
  have hstep33 (i : Fin 6) : a i = u i ^ 2 ∧ d i = v i ^ 2 ∧ u i * v i = 0 := by
    apply quartic_overlap_forces_parameters lam u v i (a i) (d i)
    apply M.no_quartic_deletion
    · have hrew : (z i + s u v i) * g lam u v i -
            T lam * (z i ^ 2 - C (a i) * y0 ^ 2 - C (d i) * y1 ^ 2) =
          (z i * M.h i + s u v i * M.h i) - (y1 * M.f1 i - lam • (y0 * M.f0 i)) := by
        rw [hh i, (had i).1, (had i).2.1, T, smul_eq_C_mul]; ring
      rw [hrew]
      exact (deg1Mul M.cubicSpace).sub_mem
        ((deg1Mul M.cubicSpace).add_mem
          (z_mul_mem_deg1Mul i (M.h_mem i)) (s_mul_mem_deg1Mul u v i (M.h_mem i)))
        ((deg1Mul M.cubicSpace).sub_mem
          (y1_mul_mem_deg1Mul (M.f1_mem i))
          ((deg1Mul M.cubicSpace).smul_mem lam (y0_mul_mem_deg1Mul (M.f0_mem i))))
    · rw [quartic_overlap]
      have hrew : T lam * (C (a i) * y0 ^ 2 + C (d i) * y1 ^ 2 - s u v i ^ 2) =
          C (-lam * (a i - u i ^ 2)) * y0 ^ 4 * y1 ^ 0 +
          C (lam * (2 * u i * v i)) * y0 ^ 3 * y1 ^ 1 +
          C (a i - u i ^ 2 - lam * (d i - v i ^ 2)) * y0 ^ 2 * y1 ^ 2 +
          C (-(2 * u i * v i)) * y0 ^ 1 * y1 ^ 3 +
          C (d i - v i ^ 2) * y0 ^ 0 * y1 ^ 4 := by
        simp only [T, s, map_sub, map_mul, map_neg, map_pow, map_ofNat]; ring
      rw [hrew]
      exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
        (C_mul_bin_mem_N4 _ rfl) (C_mul_bin_mem_N4 _ rfl)) (C_mul_bin_mem_N4 _ rfl))
        (C_mul_bin_mem_N4 _ rfl)) (C_mul_bin_mem_N4 _ rfl)
  have huv : ∀ i, u i * v i = 0 := fun i => (hstep33 i).2.2
  have hqi (i : Fin 6) : z i ^ 2 - C (a i) * y0 ^ 2 - C (d i) * y1 ^ 2 = q u v i := by
    rw [(hstep33 i).1, (hstep33 i).2.1, ← q_diagonal u v i (huv i)]
  have hgens (i : Fin 6) :
      M.f0 i = y0 * q u v i ∧ M.f1 i = y1 * q u v i ∧ M.h i = g lam u v i :=
    ⟨by rw [(had i).1, hqi i], by rw [(had i).2.1, hqi i], hh i⟩
  have hcub : M.cubicSpace = cubicSpace lam u v := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_
      rintro _ (((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨⟨j, i⟩, rfl⟩) | ⟨i, rfl⟩)
      · rw [(hgens i).1]; exact Submodule.subset_span (Or.inl ⟨(0, i), rfl⟩)
      · rw [(hgens i).2.1]; exact Submodule.subset_span (Or.inl ⟨(1, i), rfl⟩)
      · change M.fz j i ∈ _; rw [(had i).2.2 j, hqi i, hh j, ← smul_eq_C_mul]
        exact (cubicSpace lam u v).add_mem
          (Submodule.subset_span (Or.inl ⟨(zIndex j, i), rfl⟩))
          ((cubicSpace lam u v).smul_mem _ (Submodule.subset_span (Or.inr ⟨j, rfl⟩)))
      · rw [hh i]; exact Submodule.subset_span (Or.inr ⟨i, rfl⟩)
    · refine Submodule.span_le.mpr ?_
      rintro _ (⟨⟨j, i⟩, rfl⟩ | ⟨i, rfl⟩)
      · induction j using Fin.cases with
        | zero => change y0 * q u v i ∈ _; rw [← (hgens i).1]; exact M.f0_mem i
        | succ j =>
          induction j using Fin.cases with
          | zero => change y1 * q u v i ∈ _; rw [← (hgens i).2.1]; exact M.f1_mem i
          | succ k =>
            change z k * q u v i ∈ _
            have hrew : z k * q u v i = M.fz k i - d i • M.h k := by
              rw [(had i).2.2 k, hqi i, smul_eq_C_mul]; ring
            rw [hrew]
            exact M.cubicSpace.sub_mem (M.fz_mem k i) (M.cubicSpace.smul_mem _ (M.h_mem k))
      · rw [← hh i]; exact M.h_mem i
  refine ⟨(lam, u, v), ⟨huv, hcub, hgens, fun d hd f hf => ?_⟩, ?_⟩
  · rw [hcub]; exact (familyIdeal_eq_cubicIdeal_of_homogeneous lam u v hd hf).symm
  · rintro ⟨lam', u', v'⟩ ⟨_, _, hgens', _⟩
    obtain ⟨rfl, rfl, rfl⟩ := parameters_unique lam' lam u' v' u v
      (fun i => (hgens' i).2.2.symm.trans (hgens i).2.2)
    rfl

private theorem coeff_eq_zero_of_mem_squareIdeal {p : S ℂ} (hp : p ∈ squareIdeal ℂ)
    {e : Fin 8 →₀ ℕ} (he : ∀ j : Fin 8, e j ≤ 1) : p.coeff e = 0 := by
  let J : Ideal (S ℂ) :=
    { carrier := { q | ∀ e' : Fin 8 →₀ ℕ, (∀ j, e' j ≤ 1) → q.coeff e' = 0 }
      zero_mem' := fun _ _ => map_zero (lcoeff ℂ _)
      add_mem' := fun {a b} ha hb e' he' => by
        rw [show (a + b).coeff e' = a.coeff e' + b.coeff e' from map_add (lcoeff ℂ e') a b,
          ha e' he', hb e' he', add_zero]
      smul_mem' := fun r q hq e' he' => by
        rw [smul_eq_mul, coeff_mul]
        exact sum_eq_zero fun ab hab => by
          have hb : ∀ j, ab.2 j ≤ 1 := fun j => by
            have hsum := congrArg (fun f : Fin 8 →₀ ℕ => f j) (Finset.mem_antidiagonal.mp hab)
            simp only [Finsupp.add_apply] at hsum
            have := he' j; omega
          rw [hq ab.2 hb, mul_zero] }
  have hle : squareIdeal ℂ ≤ J := by
    refine Ideal.span_le.mpr ?_
    rintro _ ⟨j, rfl⟩ e' he'
    dsimp only
    rw [X_pow_eq_monomial, coeff_monomial, ite_eq_right]
    intro h; have h1 := congrArg (fun f : Fin 8 →₀ ℕ => f j) h; simp at h1; have h2 := he' j; omega
  exact hle hp e he

/-- Marked quadric-plus-cubic chart directly inside an ideal `I ⊆ S ℂ`. -/
public structure MarkedQuadricCubicChart (I : Ideal (S ℂ)) where
  a : Fin 6 → ℂ
  b : Fin 6 → ℂ
  d : Fin 6 → ℂ
  tailH : Fin 6 → S ℂ
  tailH_mem : ∀ i, tailH i ∈ stdNSubspace 3
  quad_mem_I : ∀ i, z i ^ 2 - C (a i) * y0 ^ 2 - C (b i) * y0 * y1 - C (d i) * y1 ^ 2 ∈ I
  quad_mem_Q : ∀ i, z i ^ 2 - C (a i) * y0 ^ 2 - C (b i) * y0 * y1 - C (d i) * y1 ^ 2 ∈ squareIdeal ℂ
  cub_mem_I : ∀ i, y1 ^ 2 * z i - tailH i ∈ I
  no_quartic_deletion : ∀ p : S ℂ, p ∈ I → p ∈ stdNSubspace 4 → p = 0

public def MarkedQuadricCubicChart.quad {I : Ideal (S ℂ)} (M : MarkedQuadricCubicChart I)
    (i : Fin 6) : S ℂ :=
  z i ^ 2 - C (M.a i) * y0 ^ 2 - C (M.b i) * y0 * y1 - C (M.d i) * y1 ^ 2

public def MarkedQuadricCubicChart.cub {I : Ideal (S ℂ)} (M : MarkedQuadricCubicChart I)
    (i : Fin 6) : S ℂ :=
  y1 ^ 2 * z i - M.tailH i

/-- If `I` contains the 6 marked pure-square quadrics in `Q` and 6 marked cubics with no
quartic deletion, then `familyIdeal lam u v ≤ I` for unique `(lam, u, v)`. -/
public theorem marked_quadric_cubic_chart_le_ideal (I : Ideal (S ℂ))
    (M : MarkedQuadricCubicChart I) :
    ∃! p : ℂ × (Fin 6 → ℂ) × (Fin 6 → ℂ),
      (∀ i, p.2.1 i * p.2.2 i = 0) ∧
      (∀ i, M.quad i = q p.2.1 p.2.2 i ∧ M.cub i = g p.1 p.2.1 p.2.2 i) ∧
      familyIdeal p.1 p.2.1 p.2.2 ≤ I := by
  have hb0 (i : Fin 6) : M.b i = 0 := by
    have hsub : C (M.b i) * y0 * y1 ∈ squareIdeal ℂ := by
      have h1 : z i ^ 2 - C (M.a i) * y0 ^ 2 - C (M.d i) * y1 ^ 2 ∈ squareIdeal ℂ :=
        (squareIdeal ℂ).sub_mem ((squareIdeal ℂ).sub_mem (square_mem_Q (zIndex i))
          ((squareIdeal ℂ).mul_mem_left _ (square_mem_Q 0)))
          ((squareIdeal ℂ).mul_mem_left _ (square_mem_Q 1))
      convert (squareIdeal ℂ).sub_mem h1 (M.quad_mem_Q i) using 1; ring
    have hc := coeff_eq_zero_of_mem_squareIdeal hsub (e := eBin 1 1)
      (fin8_cases (by simp [eBin]) (by simp [eBin]) (fun k => by simp [eBin]))
    have hmon : C (M.b i) * (y0 : S ℂ) * y1 = monomial (eBin 1 1) (M.b i) := by
      simpa using bin_monomial_eq (M.b i) 1 1
    rw [hmon, coeff_monomial, ite_eq_left rfl] at hc; exact hc
  let chart : MarkedM432Chart :=
    { tail0 := fun i => C (M.a i) * y0 ^ 3 + C (M.d i) * y0 * y1 ^ 2
      tail1 := fun i => C (M.a i) * y0 ^ 2 * y1 + C (M.d i) * y1 ^ 3
      tailZ := fun j i => C (M.a i) * (y0 ^ 2 * z j) + C (M.d i) * M.tailH j
      tailH := M.tailH
      tail0_mem := fun i => by simpa [n3Poly] using n3Poly_mem_stdN3 (M.a i) 0 (M.d i) 0 0
      tail1_mem := fun i => by simpa [n3Poly] using n3Poly_mem_stdN3 0 (M.a i) 0 (M.d i) 0
      tailZ_mem := fun j i => by
        refine (stdNSubspace 3).add_mem ?_
          (by rw [← smul_eq_C_mul]; exact (stdNSubspace 3).smul_mem (M.d i) (M.tailH_mem j))
        rw [show C (M.a i) * ((y0 : S ℂ) ^ 2 * z j) = monomial (eBinZ 2 0 j) (M.a i) by
          simpa [mul_assoc] using binZ_monomial_eq (M.a i) 2 0 j]
        exact monomial_mem_stdNSubspace _ _ (eBinZ_mem_N j rfl (by omega) (by omega))
      tailH_mem := M.tailH_mem
      no_quartic_deletion := fun p hp hN4 => by
        have hKle : Submodule.span ℂ
            (Set.range (fun i => y0 * z i ^ 2 - (C (M.a i) * y0 ^ 3 + C (M.d i) * y0 * y1 ^ 2)) ∪
             Set.range (fun i => y1 * z i ^ 2 - (C (M.a i) * y0 ^ 2 * y1 + C (M.d i) * y1 ^ 3)) ∪
             Set.range (fun ji : Fin 6 × Fin 6 =>
               z ji.1 * z ji.2 ^ 2 - (C (M.a ji.2) * (y0 ^ 2 * z ji.1) + C (M.d ji.2) * M.tailH ji.1)) ∪
             Set.range (fun i => y1 ^ 2 * z i - M.tailH i)) ≤ I.restrictScalars ℂ := by
          refine Submodule.span_le.mpr ?_
          rintro _ (((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨⟨j, i⟩, rfl⟩) | ⟨i, rfl⟩)
          · change _ ∈ I; have hq := M.quad_mem_I i; rw [hb0 i, map_zero] at hq
            convert I.mul_mem_left y0 hq using 1; ring
          · change _ ∈ I; have hq := M.quad_mem_I i; rw [hb0 i, map_zero] at hq
            convert I.mul_mem_left y1 hq using 1; ring
          · change _ ∈ I; have hq := M.quad_mem_I i; rw [hb0 i, map_zero] at hq
            convert I.add_mem (I.mul_mem_left (z j) hq)
              (I.mul_mem_left (C (M.d i)) (M.cub_mem_I j)) using 1; ring
          · exact M.cub_mem_I i
        have hdle : deg1Mul _ ≤ I.restrictScalars ℂ :=
          iSup_le fun j => Submodule.map_le_iff_le_comap.mpr fun x hx =>
            I.mul_mem_left (X j) (hKle hx)
        exact M.no_quartic_deletion p (hdle hp) hN4 }
  obtain ⟨⟨lam, u, v⟩, ⟨huv, _, hgens, _⟩, _⟩ := marked_m4_32_chart_eq_familyIdeal chart
  have hq_eq (i : Fin 6) : M.quad i = q u v i := by
    have hfac : y0 * (M.quad i - q u v i) = 0 := by
      have h1 : chart.f0 i = y0 * M.quad i := by
        simp only [chart, MarkedM432Chart.f0, MarkedQuadricCubicChart.quad, hb0 i, map_zero]; ring
      rw [mul_sub, ← h1, (hgens i).1]; ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_left (MvPolynomial.X_ne_zero 0))
  have hfam : familyIdeal lam u v ≤ I := by
    refine Ideal.span_le.mpr ?_
    rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · rw [← hq_eq i]; exact M.quad_mem_I i
    · rw [← (hgens i).2.2]; exact M.cub_mem_I i
  refine ⟨(lam, u, v), ⟨huv, fun i => ⟨hq_eq i, (hgens i).2.2⟩, hfam⟩, ?_⟩
  rintro ⟨lam', u', v'⟩ ⟨_, hgc, _⟩
  obtain ⟨rfl, rfl, rfl⟩ := parameters_unique lam' lam u' v' u v
    (fun i => (hgc i).2.symm.trans (hgens i).2.2)
  rfl

/-! ### Part 3: Monic Gröbner normal-form projection `S₄ →ₗ[ℂ] StdPoly 4` -/

private def join7 (r : ℕ) (F : Finset (Fin 6)) : Finset (Fin 7) :=
  (if r = 1 then {0} else ∅) ∪ F.map ⟨Fin.succ, Fin.succ_injective _⟩

private theorem card_join7 {r : ℕ} (hr : r < 2) (F : Finset (Fin 6)) :
    (join7 r F).card = r + F.card := by
  have hdisj : Disjoint (if r = 1 then ({0} : Finset (Fin 7)) else ∅)
      (F.map ⟨Fin.succ, Fin.succ_injective _⟩) := by
    rw [disjoint_left]; intro x hx hmap
    rcases mem_map.mp hmap with ⟨i, _, rfl⟩
    by_cases hr1 : r = 1 <;> simp [hr1] at hx
  rw [join7, card_union_of_disjoint hdisj, card_map]
  interval_cases r <;> simp

private theorem subsetPoly_join7 {r : ℕ} (hr : r < 2) (F : Finset (Fin 6)) :
    subsetPoly (join7 r F) = y1 ^ r * zSupport F := by
  rw [subsetPoly_split]
  have hy : yPart (join7 r F) = r := by unfold yPart join7; interval_cases r <;> simp
  have hz : zPart (join7 r F) = F := by
    ext i; by_cases hr1 : r = 1 <;> simp [zPart, join7, hr1]
  rw [hy, hz]

private theorem adic_mem_range_toPoly {d k r : ℕ} {F : Finset (Fin 6)}
    (hr : r < 2) (hdeg : k + r + F.card = d) :
    y0 ^ k * y1 ^ r * zSupport F ∈ LinearMap.range (toPoly d) := by
  have hk : k < d + 1 := by omega
  let k0 : Fin (d + 1) := ⟨k, hk⟩
  let M : Mon7 (d - k0.val) := ⟨join7 r F, by change (join7 r F).card = d - k; rw [card_join7 hr]; omega⟩
  refine ⟨(fun k' M' => if hk' : k' = k0 then if M' = hk' ▸ M then 1 else 0 else 0, 0), ?_⟩
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly, Pi.zero_apply,
    zero_smul, sum_const_zero, add_zero]
  rw [sum_eq_single k0]
  · rw [sum_eq_single M]
    · simp only [↓reduceDIte, ite_true, one_smul, M, k0, subsetPoly_join7 hr]; ring
    · intro M' _ hM'; simp [hM']
    · intro h; exact absurd (mem_univ M) h
  · intro k' _ hk'; simp [hk']
  · intro h; exact absurd (mem_univ k0) h

private theorem binary_mem_range_toPoly {d k b : ℕ} (hdeg : k + b = d) :
    (y0 : S ℂ) ^ k * y1 ^ b ∈ LinearMap.range (toPoly d) := by
  by_cases hb : b < 2
  · simpa [zSupport] using adic_mem_range_toPoly (d := d) (F := ∅) hb (by simpa using hdeg)
  · have hbi : b - 2 < d - 1 := by omega
    refine ⟨(0, fun b' => if b' = ⟨b - 2, hbi⟩ then 1 else 0), ?_⟩
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly, Pi.zero_apply,
      zero_smul, sum_const_zero, mul_zero, zero_add]
    rw [sum_eq_single ⟨b - 2, hbi⟩]
    · simp only [ite_true, one_smul]; congr 1 <;> congr 1 <;> omega
    · intro b' _ hb'; simp [hb']
    · intro h; exact absurd (mem_univ _) h

private theorem prod_s_mem_range_toPoly (u v : Fin 6 → ℂ) {d : ℕ} (F : Finset (Fin 6)) :
    ∀ k b : ℕ, k + b + F.card = d →
      y0 ^ k * y1 ^ b * ∏ i ∈ F, s u v i ∈ LinearMap.range (toPoly d) := by
  classical
  induction F using Finset.induction_on with
  | empty => intro k b hdeg; simpa using binary_mem_range_toPoly (d := d) (by simpa using hdeg)
  | @insert i F hi ih =>
    intro k b hdeg
    rw [card_insert_of_notMem hi] at hdeg
    rw [prod_insert hi]
    have hrew : y0 ^ k * y1 ^ b * (s u v i * ∏ j ∈ F, s u v j) =
        u i • (y0 ^ (k + 1) * y1 ^ b * ∏ j ∈ F, s u v j) +
        v i • (y0 ^ k * y1 ^ (b + 1) * ∏ j ∈ F, s u v j) := by
      simp only [s, smul_eq_C_mul, pow_succ]; ring
    rw [hrew]
    exact Submodule.add_mem _
      (Submodule.smul_mem _ _ (ih (k + 1) b (by omega)))
      (Submodule.smul_mem _ _ (ih k (b + 1) (by omega)))

private theorem reduceSupport_mem_range_toPoly (lam : ℂ) (u v : Fin 6 → ℂ)
    {d k b : ℕ} {F : Finset (Fin 6)} (hdeg : k + b + F.card = d) :
    reduceSupport lam u v k b F ∈ LinearMap.range (toPoly d) := by
  rw [reduceSupport]
  split
  · rename_i h
    rcases h with rfl | hb
    · simpa [zSupport] using binary_mem_range_toPoly (d := d) (by simpa using hdeg)
    · exact adic_mem_range_toPoly hb hdeg
  · rename_i h
    have hb : 2 ≤ b := by omega
    have ih := reduceSupport_mem_range_toPoly lam u v (d := d) (k := k + 2) (b := b - 2) (F := F)
      (by omega)
    have hbin : y0 ^ k * y1 ^ (b - 2) * T lam * ∏ i ∈ F, s u v i =
        y0 ^ k * y1 ^ b * ∏ i ∈ F, s u v i -
        lam • (y0 ^ (k + 2) * y1 ^ (b - 2) * ∏ i ∈ F, s u v i) := by
      have hp : (y1 : S ℂ) ^ b = y1 ^ (b - 2) * y1 ^ 2 := by
        rw [← pow_add, Nat.sub_add_cancel hb]
      simp only [T, smul_eq_C_mul, hp, pow_add]; ring
    refine Submodule.add_mem _ (by rw [← smul_eq_C_mul]; exact Submodule.smul_mem _ _ ih) ?_
    rw [hbin]
    exact Submodule.sub_mem _ (prod_s_mem_range_toPoly u v F k b hdeg)
      (Submodule.smul_mem _ _ (prod_s_mem_range_toPoly u v F (k + 2) (b - 2) (by omega)))
termination_by b

private def reduceZ (lam : ℂ) (u v : Fin 6 → ℂ) :
    List (Fin 6) → ℕ → ℕ → Finset (Fin 6) → (Fin 6 → ℕ) → S ℂ
  | [], k, b, F, _ => reduceSupport lam u v k b F
  | i :: rest, k, b, F, exp =>
    let q := exp i / 2
    let F' := if exp i % 2 = 1 then insert i F else F
    if q = 0 then reduceZ lam u v rest k b F' exp
    else
      C (u i ^ (2 * q)) * reduceZ lam u v rest (k + 2 * q) b F' exp +
      C (v i ^ (2 * q)) * reduceZ lam u v rest k (b + 2 * q) F' exp

private theorem z_sq_pow_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (i : Fin 6) {m : ℕ} (hm : 1 ≤ m) :
    (z i ^ 2) ^ m - (C (u i ^ (2 * m)) * y0 ^ (2 * m) + C (v i ^ (2 * m)) * y1 ^ (2 * m)) ∈
      familyIdeal lam u v := by
  let I := familyIdeal lam u v
  change (z i ^ 2) ^ m - _ ∈ I
  apply (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mp
  induction m with
  | zero => omega
  | succ m ih =>
    cases m with
    | zero =>
      simpa using (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr (square_replacement lam u v huv i)
    | succ m =>
      have h1 : Ideal.Quotient.mk I (z i ^ 2) =
          Ideal.Quotient.mk I (C (u i ^ 2) * y0 ^ 2 + C (v i ^ 2) * y1 ^ 2) :=
        (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr (square_replacement lam u v huv i)
      rw [pow_succ, map_mul, ih (by omega), h1, ← map_mul]; congr 1
      have hcross1 : u i ^ (2 * (m + 1)) * v i ^ 2 = 0 := by
        have h : u i ^ (2 * (m + 1)) * v i ^ 2 = u i ^ (2 * m + 1) * (u i * v i) * v i := by ring
        rw [h, huv i]; ring
      have hcross2 : v i ^ (2 * (m + 1)) * u i ^ 2 = 0 := by
        have h : v i ^ (2 * (m + 1)) * u i ^ 2 = v i ^ (2 * m + 1) * (u i * v i) * u i := by ring
        rw [h, huv i]; ring
      have hexp : 2 * (m + 1) + 2 = 2 * (m + 1 + 1) := by omega
      calc
        (C (u i ^ (2 * (m + 1))) * y0 ^ (2 * (m + 1)) +
            C (v i ^ (2 * (m + 1))) * y1 ^ (2 * (m + 1))) *
          (C (u i ^ 2) * y0 ^ 2 + C (v i ^ 2) * y1 ^ 2)
          = C (u i ^ (2 * (m + 1)) * u i ^ 2) * (y0 ^ (2 * (m + 1)) * y0 ^ 2) +
            C (v i ^ (2 * (m + 1)) * v i ^ 2) * (y1 ^ (2 * (m + 1)) * y1 ^ 2) +
            C (u i ^ (2 * (m + 1)) * v i ^ 2) * (y0 ^ (2 * (m + 1)) * y1 ^ 2) +
            C (v i ^ (2 * (m + 1)) * u i ^ 2) * (y1 ^ (2 * (m + 1)) * y0 ^ 2) := by
              simp only [map_mul]; ring
        _ = C (u i ^ (2 * (m + 1 + 1))) * y0 ^ (2 * (m + 1 + 1)) +
            C (v i ^ (2 * (m + 1 + 1))) * y1 ^ (2 * (m + 1 + 1)) := by
              rw [hcross1, hcross2, map_zero, zero_mul, zero_mul, add_zero, add_zero,
                ← pow_add, ← pow_add, ← pow_add, ← pow_add, hexp]

private theorem reduceZ_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (L : List (Fin 6)) (hnd : L.Nodup)
    (k b : ℕ) (F : Finset (Fin 6)) (hdisj : ∀ i ∈ L, i ∉ F) (exp : Fin 6 → ℕ) :
    reduceZ lam u v L k b F exp -
        y0 ^ k * y1 ^ b * zSupport F * ∏ i ∈ L.toFinset, z i ^ exp i ∈
      familyIdeal lam u v := by
  induction L generalizing k b F with
  | nil => simpa [reduceZ] using reduceSupport_congr lam u v k b F
  | cons i rest ih =>
    rcases List.nodup_cons.mp hnd with ⟨hi_rest, hnd_rest⟩
    have hiF : i ∉ F := hdisj i (List.mem_cons_self ..)
    let q := exp i / 2
    let F' := if exp i % 2 = 1 then insert i F else F
    have hdisj' : ∀ j ∈ rest, j ∉ F' := fun j hj => by
      have hjF := hdisj j (List.mem_cons_of_mem i hj)
      have hji : j ≠ i := fun h => hi_rest (h ▸ hj)
      by_cases hrem : exp i % 2 = 1 <;> simp [F', hrem, hjF, hji]
    have hprod : ∏ j ∈ (i :: rest).toFinset, (z j : S ℂ) ^ exp j =
        z i ^ exp i * ∏ j ∈ rest.toFinset, z j ^ exp j := by
      rw [List.toFinset_cons, prod_insert (by simpa using hi_rest)]
    have hzF' : zSupport F' = zSupport F * z i ^ (exp i % 2) := by
      rcases Nat.mod_two_eq_zero_or_one (exp i) with h0 | h1
      · simp [F', h0]
      · simp [F', h1, zSupport, prod_insert hiF, mul_comm]
    have hpow : (z i : S ℂ) ^ exp i = (z i ^ 2) ^ (exp i / 2) * z i ^ (exp i % 2) := by
      rw [← pow_mul, ← pow_add, Nat.div_add_mod]
    apply (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mp
    simp only [reduceZ]
    by_cases hq : exp i / 2 = 0
    · rw [ite_eq_left hq]
      have hih := (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr (ih hnd_rest k b F' hdisj')
      rw [hih, hprod, hpow, hq, pow_zero, one_mul, hzF']; simp only [map_mul]; ring
    · rw [ite_eq_right hq]
      have hih1 := (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
        (ih hnd_rest (k + 2 * (exp i / 2)) b F' hdisj')
      have hih2 := (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
        (ih hnd_rest k (b + 2 * (exp i / 2)) F' hdisj')
      have hzq := (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
        (z_sq_pow_congr lam u v huv i (m := exp i / 2) (by omega))
      change Ideal.Quotient.mk (familyIdeal lam u v)
          (C (u i ^ (2 * (exp i / 2))) * reduceZ lam u v rest (k + 2 * (exp i / 2)) b F' exp +
           C (v i ^ (2 * (exp i / 2))) * reduceZ lam u v rest k (b + 2 * (exp i / 2)) F' exp) = _
      rw [map_add, map_mul, map_mul, hih1, hih2, hprod, hpow, hzF']
      simp only [map_mul, hzq, pow_add, map_add]; ring

private theorem reduceZ_mem_range_toPoly (lam : ℂ) (u v : Fin 6 → ℂ)
    {d : ℕ} (L : List (Fin 6)) (hnd : L.Nodup)
    (k b : ℕ) (F : Finset (Fin 6)) (hdisj : ∀ i ∈ L, i ∉ F) (exp : Fin 6 → ℕ)
    (hdeg : k + b + F.card + ∑ i ∈ L.toFinset, exp i = d) :
    reduceZ lam u v L k b F exp ∈ LinearMap.range (toPoly d) := by
  induction L generalizing k b F with
  | nil => exact reduceSupport_mem_range_toPoly lam u v (by simpa using hdeg)
  | cons i rest ih =>
    rcases List.nodup_cons.mp hnd with ⟨hi_rest, hnd_rest⟩
    have hiF : i ∉ F := hdisj i (List.mem_cons_self ..)
    let q := exp i / 2
    let F' := if exp i % 2 = 1 then insert i F else F
    have hdisj' : ∀ j ∈ rest, j ∉ F' := fun j hj => by
      have hjF := hdisj j (List.mem_cons_of_mem i hj)
      have hji : j ≠ i := fun h => hi_rest (h ▸ hj)
      by_cases hrem : exp i % 2 = 1 <;> simp [F', hrem, hjF, hji]
    have hcardF' : F'.card = F.card + exp i % 2 := by
      rcases Nat.mod_two_eq_zero_or_one (exp i) with h0 | h1
      · simp [F', h0]
      · simp [F', h1, card_insert_of_notMem hiF]
    have hsum : ∑ j ∈ (i :: rest).toFinset, exp j = exp i + ∑ j ∈ rest.toFinset, exp j := by
      rw [List.toFinset_cons, sum_insert (by simpa using hi_rest)]
    have hdiv : 2 * q + exp i % 2 = exp i := Nat.div_add_mod (exp i) 2
    simp only [reduceZ]
    by_cases hq : q = 0
    · simp only [q] at hq; rw [ite_eq_left hq]; exact ih hnd_rest k b F' hdisj' (by omega)
    · simp only [q] at hq; rw [ite_eq_right hq]
      refine Submodule.add_mem _ ?_ ?_
      · rw [← smul_eq_C_mul]; exact Submodule.smul_mem _ _ (ih hnd_rest (k + 2 * q) b F' hdisj' (by omega))
      · rw [← smul_eq_C_mul]; exact Submodule.smul_mem _ _ (ih hnd_rest k (b + 2 * q) F' hdisj' (by omega))

private def reduceMonomial (lam : ℂ) (u v : Fin 6 → ℂ) (e : Fin 8 →₀ ℕ) : S ℂ :=
  reduceZ lam u v (List.finRange 6) (e 0) (e 1) ∅ (fun i => e (zIndex i))

private theorem monomial_eq_y0_y1_prod_z (e : Fin 8 →₀ ℕ) :
    monomial e (1 : ℂ) = y0 ^ (e 0) * y1 ^ (e 1) * ∏ i : Fin 6, z i ^ (e (zIndex i)) := by
  rw [MvPolynomial.monomial_eq, map_one, one_mul]
  have hp : e.prod (fun n k => (X n : S ℂ) ^ k) = ∏ n : Fin 8, (X n : S ℂ) ^ (e n) :=
    Finsupp.prod_of_support_subset e (subset_univ _) (fun n k => (X n : S ℂ) ^ k)
      (fun _ _ => pow_zero _)
  rw [hp, Fin.prod_univ_succ, Fin.prod_univ_succ, ← mul_assoc]; rfl

/-- Full polynomial normal-form reduction `S ℂ →ₗ[ℂ] S ℂ` modulo `familyIdeal lam u v`. -/
public def reducePoly (lam : ℂ) (u v : Fin 6 → ℂ) : S ℂ →ₗ[ℂ] S ℂ where
  toFun p := ∑ e ∈ p.support, p.coeff e • reduceMonomial lam u v e
  map_add' p q := by
    have h1 : ∑ e ∈ p.support ∪ q.support, (p + q).coeff e • reduceMonomial lam u v e =
        ∑ e ∈ (p + q).support, (p + q).coeff e • reduceMonomial lam u v e :=
      (sum_subset MvPolynomial.support_add fun e _ he => by
        rw [MvPolynomial.notMem_support_iff.mp he, zero_smul]).symm
    have h2 : ∑ e ∈ p.support ∪ q.support, p.coeff e • reduceMonomial lam u v e =
        ∑ e ∈ p.support, p.coeff e • reduceMonomial lam u v e :=
      (sum_subset subset_union_left fun e _ he => by
        rw [MvPolynomial.notMem_support_iff.mp he, zero_smul]).symm
    have h3 : ∑ e ∈ p.support ∪ q.support, q.coeff e • reduceMonomial lam u v e =
        ∑ e ∈ q.support, q.coeff e • reduceMonomial lam u v e :=
      (sum_subset subset_union_right fun e _ he => by
        rw [MvPolynomial.notMem_support_iff.mp he, zero_smul]).symm
    rw [← h1, ← h2, ← h3, ← sum_add_distrib]
    refine sum_congr rfl fun e _ => ?_
    rw [show (p + q).coeff e = p.coeff e + q.coeff e from map_add (lcoeff ℂ e) p q, add_smul]
  map_smul' c p := by
    have h1 : ∑ e ∈ p.support, (c • p).coeff e • reduceMonomial lam u v e =
        ∑ e ∈ (c • p).support, (c • p).coeff e • reduceMonomial lam u v e :=
      (sum_subset MvPolynomial.support_smul fun e _ he => by
        rw [MvPolynomial.notMem_support_iff.mp he, zero_smul]).symm
    change ∑ e ∈ (c • p).support, _ = c • ∑ e ∈ p.support, _
    rw [← h1, smul_sum]
    refine sum_congr rfl fun e _ => ?_
    rw [coeff_smul, smul_assoc]

/-- Every polynomial is congruent to its reduced form modulo `familyIdeal lam u v`. -/
public theorem reducePoly_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (p : S ℂ) :
    reducePoly lam u v p - p ∈ familyIdeal lam u v := by
  have hmon (e : Fin 8 →₀ ℕ) : reduceMonomial lam u v e - monomial e (1 : ℂ) ∈ familyIdeal lam u v := by
    simpa [reduceMonomial, zSupport, List.toFinset_finRange, monomial_eq_y0_y1_prod_z] using
      reduceZ_congr lam u v huv (List.finRange 6) (List.nodup_finRange 6)
        (e 0) (e 1) ∅ (fun _ _ => notMem_empty _) (fun i => e (zIndex i))
  have hp : p = ∑ e ∈ p.support, p.coeff e • monomial e (1 : ℂ) := by
    conv_lhs => rw [p.as_sum]
    exact sum_congr rfl fun _ _ => by rw [smul_monomial, smul_eq_mul, mul_one]
  have hdiff : reducePoly lam u v p - p =
      (∑ e ∈ p.support, p.coeff e • reduceMonomial lam u v e) -
        ∑ e ∈ p.support, p.coeff e • monomial e (1 : ℂ) := by
    rw [← hp]; rfl
  rw [hdiff, ← sum_sub_distrib]
  exact Submodule.sum_mem _ fun e _ => by
    rw [← smul_sub, smul_eq_C_mul]; exact (familyIdeal lam u v).mul_mem_left _ (hmon e)

public theorem reducePoly_mem_range_toPoly (lam : ℂ) (u v : Fin 6 → ℂ)
    {d : ℕ} {p : S ℂ} (hp : p.IsHomogeneous d) :
    reducePoly lam u v p ∈ LinearMap.range (toPoly d) := by
  change ∑ e ∈ p.support, p.coeff e • reduceMonomial lam u v e ∈ LinearMap.range (toPoly d)
  refine Submodule.sum_mem _ fun e he => Submodule.smul_mem _ _ ?_
  apply reduceZ_mem_range_toPoly lam u v (List.finRange 6) (List.nodup_finRange 6)
    (e 0) (e 1) ∅ (fun _ _ => notMem_empty _) (fun i => e (zIndex i))
  rw [card_empty, add_zero, List.toFinset_finRange, ← sum_fin8_eq]
  simpa [Finsupp.weight_apply, Finsupp.sum_fintype] using hp (mem_support_iff.mp he)

/-- Extract standard coordinates of degree `d` from a polynomial in `S ℂ`. -/
public def extractStd (d : ℕ) : S ℂ →ₗ[ℂ] StdPoly d where
  toFun p :=
    (fun k M => lcoeff ℂ (adicExponent k.val M.val) p,
     fun b => lcoeff ℂ (eBin (d - (b.val + 2)) (b.val + 2)) p)
  map_add' p q := Prod.ext
    (funext fun _ => funext fun _ => map_add _ p q) (funext fun _ => map_add _ p q)
  map_smul' c p := Prod.ext
    (funext fun _ => funext fun _ => map_smul _ c p) (funext fun _ => map_smul _ c p)

private theorem extractStd_toPoly (d : ℕ) (x : StdPoly d) :
    extractStd d (toPoly d x) = x := by
  have hsub (F : Finset (Fin 7)) :
      subsetPoly F = monomial (∑ j ∈ F, Finsupp.single j.succ 1) (1 : ℂ) := by
    classical
    induction F using Finset.induction_on with
    | empty => simp [subsetPoly, monomial_zero']
    | @insert j F hj ih =>
      rw [subsetPoly, prod_insert hj, ← subsetPoly, ih, sum_insert hj,
        X, monomial_mul_monomial, one_mul]
  have htp : toPoly d x =
      (∑ k : Fin (d + 1), ∑ M : Mon7 (d - k.val),
        x.1 k M • monomial (adicExponent k.val M.val) (1 : ℂ)) +
      ∑ b : Fin (d - 1), x.2 b • monomial (eBin (d - (b.val + 2)) (b.val + 2)) (1 : ℂ) := by
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly, mul_sum, mul_smul_comm,
      hsub, y0, y1, X_pow_eq_monomial, monomial_mul_monomial, one_mul, adicExponent, eBin]
  have ha0 (k : ℕ) (F : Finset (Fin 7)) : adicExponent k F 0 = k := by
    classical
    simp only [adicExponent, Finsupp.add_apply, Finsupp.single_eq_same]
    have h : (∑ j ∈ F, Finsupp.single j.succ (1 : ℕ)) 0 = 0 := by
      induction F using Finset.induction_on with
      | empty => simp
      | @insert j F hj ih =>
        rw [sum_insert hj, Finsupp.add_apply, Finsupp.single_eq_of_ne (Fin.succ_ne_zero j).symm,
          zero_add, ih]
    rw [h, add_zero]
  have haS (k : ℕ) (F : Finset (Fin 7)) (r : Fin 7) :
      adicExponent k F r.succ = if r ∈ F then 1 else 0 := by
    classical
    simp only [adicExponent, Finsupp.add_apply,
      Finsupp.single_eq_of_ne (Fin.succ_ne_zero r), zero_add]
    induction F using Finset.induction_on with
    | empty => simp
    | @insert j F hj ih =>
      rw [sum_insert hj, Finsupp.add_apply, ih]
      by_cases hjr : j = r
      · subst hjr; simp [hj]
      · simp [Finsupp.single_eq_of_ne (fun h => hjr (Fin.succ_injective _ h.symm)), Ne.symm hjr]
  have hne_ab (k : ℕ) (F : Finset (Fin 7)) (b : ℕ) :
      adicExponent k F ≠ eBin (d - (b + 2)) (b + 2) := fun h => by
    have h1 := congrArg (fun e : Fin 8 →₀ ℕ => e 1) h
    have ha : adicExponent k F 1 = if (0 : Fin 7) ∈ F then 1 else 0 := haS k F 0
    rw [ha] at h1; simp [eBin] at h1; split_ifs at h1; omega
  have hinj_a {k₁ k₂ : ℕ} {F₁ F₂ : Finset (Fin 7)} :
      adicExponent k₁ F₁ = adicExponent k₂ F₂ → k₁ = k₂ ∧ F₁ = F₂ := fun h => by
    refine ⟨by simpa [ha0] using congrArg (fun e : Fin 8 →₀ ℕ => e 0) h, ?_⟩
    ext r; have hr := congrArg (fun e : Fin 8 →₀ ℕ => e r.succ) h
    simp only [haS] at hr; by_cases h1 : r ∈ F₁ <;> by_cases h2 : r ∈ F₂ <;> simp_all
  apply Prod.ext
  · funext k M
    change (toPoly d x).coeff (adicExponent k.val M.val) = x.1 k M
    rw [htp, show ∀ a b : S ℂ, (a + b).coeff (adicExponent k.val M.val) =
      a.coeff (adicExponent k.val M.val) + b.coeff (adicExponent k.val M.val) from
        fun a b => map_add (lcoeff ℂ _) a b, coeff_sum, coeff_sum]
    have hbin : ∑ b : Fin (d - 1),
        (x.2 b • monomial (eBin (d - (b.val + 2)) (b.val + 2)) (1 : ℂ)).coeff
          (adicExponent k.val M.val) = 0 :=
      sum_eq_zero fun b _ => by
        rw [coeff_smul, coeff_monomial, ite_eq_right (hne_ab k.val M.val b.val).symm, smul_zero]
    rw [hbin, add_zero, sum_eq_single k]
    · rw [coeff_sum, sum_eq_single M]
      · simp [coeff_monomial]
      · intro M' _ hM'
        rw [coeff_smul, coeff_monomial,
          ite_eq_right (fun h => hM' (Subtype.ext (hinj_a h).2)), smul_zero]
      · intro h; exact absurd (mem_univ M) h
    · intro k' _ hk'
      rw [coeff_sum]; exact sum_eq_zero fun M' _ => by
        rw [coeff_smul, coeff_monomial,
          ite_eq_right (fun h => hk' (Fin.ext (hinj_a h).1)), smul_zero]
    · intro h; exact absurd (mem_univ k) h
  · funext b
    change (toPoly d x).coeff (eBin (d - (b.val + 2)) (b.val + 2)) = x.2 b
    rw [htp, show ∀ a c : S ℂ, (a + c).coeff (eBin (d - (b.val + 2)) (b.val + 2)) =
      a.coeff (eBin (d - (b.val + 2)) (b.val + 2)) + c.coeff (eBin (d - (b.val + 2)) (b.val + 2)) from
        fun a c => map_add (lcoeff ℂ _) a c, coeff_sum, coeff_sum]
    have hadic : ∑ k : Fin (d + 1),
        (∑ M : Mon7 (d - k.val), x.1 k M • monomial (adicExponent k.val M.val) (1 : ℂ)).coeff
          (eBin (d - (b.val + 2)) (b.val + 2)) = 0 :=
      sum_eq_zero fun k _ => by
        rw [coeff_sum]; exact sum_eq_zero fun M _ => by
          rw [coeff_smul, coeff_monomial, ite_eq_right (hne_ab k.val M.val b.val), smul_zero]
    rw [hadic, zero_add, sum_eq_single b]
    · simp [coeff_monomial]
    · intro b' _ hb'
      rw [coeff_smul, coeff_monomial, ite_eq_right, smul_zero]
      intro h; have h1 := congrArg (fun e : Fin 8 →₀ ℕ => e 1) h
      simp [eBin] at h1; exact hb' (Fin.ext h1)
    · intro h; exact absurd (mem_univ b) h

/-- The degree-4 normal-form projection `S ℂ →ₗ[ℂ] StdPoly 4` modulo `familyIdeal lam u v`. -/
public def normalForm4 (lam : ℂ) (u v : Fin 6 → ℂ) : S ℂ →ₗ[ℂ] StdPoly 4 :=
  (extractStd 4).comp (reducePoly lam u v)

/-- The degree-4 normal-form projection restricted to homogeneous quartics `S₄ →ₗ[ℂ] StdPoly 4`. -/
public def normalForm4Hom (lam : ℂ) (u v : Fin 6 → ℂ) :
    homogeneousSubmodule (Fin 8) ℂ 4 →ₗ[ℂ] StdPoly 4 :=
  (normalForm4 lam u v).comp (homogeneousSubmodule (Fin 8) ℂ 4).subtype

/-- For every homogeneous quartic `p`, `toPoly 4 (normalForm4 lam u v p) = reducePoly lam u v p`. -/
public theorem toPoly4_normalForm4 (lam : ℂ) (u v : Fin 6 → ℂ)
    {p : S ℂ} (hp : p.IsHomogeneous 4) :
    toPoly 4 (normalForm4 lam u v p) = reducePoly lam u v p := by
  rcases reducePoly_mem_range_toPoly lam u v hp with ⟨x, hx⟩
  change toPoly 4 (extractStd 4 (reducePoly lam u v p)) = reducePoly lam u v p
  rw [← hx, extractStd_toPoly]

/-- Every homogeneous quartic is congruent to its `StdPoly 4` normal form modulo `familyIdeal`. -/
public theorem toPoly4_normalForm4_sub_mem (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) {p : S ℂ} (hp : p.IsHomogeneous 4) :
    toPoly 4 (normalForm4 lam u v p) - p ∈ familyIdeal lam u v := by
  rw [toPoly4_normalForm4 lam u v hp]; exact reducePoly_congr lam u v huv p

private def shiftY0 (p : StdPoly 4) : StdPoly 5 :=
  (Fin.cases (motive := fun k : Fin 6 => SqFree7 (5 - k.val)) 0
    (fun k : Fin 5 => cast (by congr 1; simp [Fin.val_succ]) (p.1 k)),
   Fin.lastCases 0 (fun b : Fin 3 => p.2 b))

private theorem toPoly5_shiftY0 (p : StdPoly 4) : toPoly 5 (shiftY0 p) = y0 * toPoly 4 p := by
  have hsq : ∀ {m n : ℕ} (h : m = n) (f : SqFree7 m),
      squarefreePoly n (cast (by rw [h]) f) = squarefreePoly m f := by
    rintro m _ rfl f; rfl
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, shiftY0, mul_add, mul_sum]
  congr 1
  · rw [Fin.sum_univ_succ]
    simp only [Fin.cases_zero, map_zero, mul_zero, zero_add, Fin.cases_succ, Fin.val_succ, pow_succ']
    refine sum_congr rfl fun k _ => ?_
    rw [hsq (show 4 - k.val = 5 - (k.val + 1) by omega) (p.1 k)]; ring
  · rw [Fin.sum_univ_castSucc]
    simp only [Fin.lastCases_last, Fin.lastCases_castSucc, Fin.val_castSucc, zero_smul, add_zero]
    refine sum_congr rfl fun b _ => ?_
    rw [mul_smul_comm]; congr 1
    have hpow : 5 - (b.val + 2) = (4 - (b.val + 2)) + 1 := by omega
    rw [hpow, pow_succ']; ring

/-- Under `∀ i, u i * v i = 0`, `toPoly 4` is injective modulo `familyIdeal lam u v`. -/
public theorem toPoly4_mem_familyIdeal_iff (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (p : StdPoly 4) :
    toPoly 4 p ∈ familyIdeal lam u v ↔ p = 0 := by
  refine ⟨fun hp => ?_, fun hp => by subst hp; simp⟩
  have h5 : toPoly 5 (shiftY0 p) ∈ familyIdeal lam u v := by
    rw [toPoly5_shiftY0]; exact (familyIdeal lam u v).mul_mem_left y0 hp
  have hs0 : shiftY0 p = 0 :=
    (SexticEightW54ChartCongruence.toPoly5_mem_familyIdeal_iff lam u v huv (shiftY0 p)).mp h5
  have hcast_eq : ∀ {m n : ℕ} (h : m = n) (f : SqFree7 m),
      cast (by rw [h] : SqFree7 m = SqFree7 n) f = 0 → f = 0 := by
    rintro m _ rfl f hf; exact hf
  exact Prod.ext
    (funext fun k => hcast_eq (show 4 - k.val = 5 - k.succ.val by simp [Fin.val_succ])
      (p.1 k) (by simpa [shiftY0] using congrArg (fun x : StdPoly 5 => x.1 k.succ) hs0))
    (funext fun b => by simpa [shiftY0] using congrArg (fun x : StdPoly 5 => x.2 b.castSucc) hs0)

/-- `normalForm4` is a left inverse to `toPoly 4` when `∀ i, u i * v i = 0`. -/
public theorem normalForm4_toPoly4 (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (x : StdPoly 4) :
    normalForm4 lam u v (toPoly 4 x) = x := by
  have hmem : toPoly 4 (normalForm4 lam u v (toPoly 4 x) - x) ∈ familyIdeal lam u v := by
    rw [map_sub]
    exact toPoly4_normalForm4_sub_mem lam u v huv
      (SexticEightW54ChartCongruence.toPoly_isHomogeneous 4 x)
  exact sub_eq_zero.mp ((toPoly4_mem_familyIdeal_iff lam u v huv _).mp hmem)

/-- A homogeneous quartic lies in `familyIdeal lam u v` iff its normal form vanishes. -/
public theorem normalForm4_eq_zero_iff (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) {p : S ℂ} (hp : p.IsHomogeneous 4) :
    normalForm4 lam u v p = 0 ↔ p ∈ familyIdeal lam u v := by
  have hcongr := toPoly4_normalForm4_sub_mem lam u v huv hp
  constructor
  · intro h0; rw [h0, map_zero, zero_sub] at hcongr
    exact (familyIdeal lam u v).neg_mem_iff.mp hcongr
  · intro hpI
    exact (toPoly4_mem_familyIdeal_iff lam u v huv _).mp
      (by simpa using (familyIdeal lam u v).add_mem hcongr hpI)

/-- Exact kernel characterization: `ker (normalForm4Hom lam u v) = (familyIdeal lam u v)₄`. -/
public theorem ker_normalForm4Hom (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) :
    LinearMap.ker (normalForm4Hom lam u v) =
      ((familyIdeal lam u v).restrictScalars ℂ).comap (homogeneousSubmodule (Fin 8) ℂ 4).subtype := by
  ext ⟨p, hp⟩; exact normalForm4_eq_zero_iff lam u v huv hp

/-- `normalForm4Hom lam u v` is surjective onto `StdPoly 4`. -/
public theorem normalForm4Hom_surjective (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) :
    Function.Surjective (normalForm4Hom lam u v) := fun x =>
  ⟨⟨toPoly 4 x, SexticEightW54ChartCongruence.toPoly_isHomogeneous 4 x⟩,
    normalForm4_toPoly4 lam u v huv x⟩

/-! ### Part 4: End-to-end bridge from `MarkedM432Chart` to W54 chart exclusion -/

/-- Adjoining `familyIdeal lam u v` to a homogeneous ideal `I₀` containing `cubicSpace lam u v`
does not change any homogeneous component of degree `d ≥ 3`. -/
public theorem ideal_sup_familyIdeal_mem_iff (lam : ℂ) (u v : Fin 6 → ℂ)
    (I0 : Ideal (S ℂ))
    (hI0_hom : ∀ p ∈ I0, ∀ d, homogeneousComponent d p ∈ I0)
    (hK3 : cubicSpace lam u v ≤ I0.restrictScalars ℂ)
    {d : ℕ} (hd : 3 ≤ d) {f : S ℂ} (hf : f.IsHomogeneous d) :
    f ∈ I0 ⊔ familyIdeal lam u v ↔ f ∈ I0 := by
  constructor
  · intro hmem
    rw [Submodule.mem_sup] at hmem; rcases hmem with ⟨a, ha, b, hb, rfl⟩
    have hself : homogeneousComponent d (a + b) = a + b := by
      simpa using homogeneousComponent_of_mem (m := d) hf
    rw [← hself, map_add]
    refine I0.add_mem (hI0_hom a ha d) ?_
    have hb_hom : homogeneousComponent d b ∈ familyIdeal lam u v := by
      have hspan : familyIdeal lam u v =
          Ideal.span (Set.range (q u v)) ⊔ Ideal.span (Set.range (g lam u v)) := by
        rw [familyIdeal, Ideal.span_union]
      rw [hspan, Submodule.mem_sup] at hb; rcases hb with ⟨p1, hp1, p2, hp2, rfl⟩
      rw [Ideal.mem_span_range_iff_exists_fun] at hp1 hp2
      rcases hp1 with ⟨A, rfl⟩; rcases hp2 with ⟨B, rfl⟩
      rw [map_add, map_sum, map_sum]
      refine Ideal.add_mem _ (Submodule.sum_mem _ fun i _ => ?_) (Submodule.sum_mem _ fun i _ => ?_)
      · rw [homogeneousComponent_mul_of_isHomogeneous (A i) (q u v i) (q_homogeneous u v i) (by omega)]
        exact (familyIdeal lam u v).mul_mem_left _ (q_mem_family lam u v i)
      · rw [homogeneousComponent_mul_of_isHomogeneous (B i) (g lam u v i) (g_homogeneous lam u v i) hd]
        exact (familyIdeal lam u v).mul_mem_left _ (g_mem_family lam u v i)
    exact (Ideal.span_le.mpr fun x hx => hK3 hx)
      ((familyIdeal_eq_cubicIdeal_of_homogeneous lam u v hd
        (homogeneousComponent_isHomogeneous d b)).mp hb_hom)
  · exact Ideal.mem_sup_left

/-- End-to-end W49 + W54 bridge: any homogeneous ideal `I₀` containing a `MarkedM432Chart`
whose degree-4 normal-form image satisfies the W54 chart hypotheses is excluded whenever
the nonsquarefree degree-5 image modulo `familyIdeal lam u v` has dimension at most 17. -/
public theorem w49_chart_excluded_in_quotient
    (M : MarkedM432Chart) (I0 : Ideal (S ℂ))
    (hI0_hom : ∀ p ∈ I0, ∀ d, homogeneousComponent d p ∈ I0)
    (hK3 : M.cubicSpace ≤ I0.restrictScalars ℂ)
    (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0)
    (hM : M.cubicSpace = cubicSpace lam u v)
    (V : Submodule ℂ (S ℂ))
    (hV_I : V ≤ I0.restrictScalars ℂ)
    (hV_hom : V ≤ homogeneousSubmodule (Fin 8) ℂ 4)
    (hH1 : Module.finrank ℂ (V.map (normalForm4 lam u v)) = 36)
    (hH2 : Function.Injective ((sf 3).comp (V.map (normalForm4 lam u v)).subtype))
    (hH3 : ∀ f : V.map (normalForm4 lam u v), raiseSquare8 3 (sf 3 f) = 0)
    (hH4 : Module.finrank ℂ
      (((I0.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ).map
        (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap) ≤ 17) :
    False := by
  let I : Ideal (S ℂ) := I0 ⊔ familyIdeal lam u v
  have hJ : familyIdeal lam u v ≤ I := le_sup_right
  have hF : ∀ f ∈ V.map (normalForm4 lam u v), toPoly 4 f ∈ I := by
    rintro _ ⟨p, hpV, rfl⟩
    simpa using I.add_mem (hJ (toPoly4_normalForm4_sub_mem lam u v huv (hV_hom hpV)))
      (Ideal.mem_sup_left (hV_I hpV))
  have hdeg5 :
      (I.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ =
      (I0.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ := by
    ext p; simp only [Submodule.mem_inf, Submodule.restrictScalars_mem]
    exact ⟨fun ⟨⟨hpI, hphom⟩, hpQ⟩ =>
      ⟨⟨(ideal_sup_familyIdeal_mem_iff lam u v I0 hI0_hom (hM ▸ hK3) (by omega) hphom).mp hpI,
        hphom⟩, hpQ⟩,
      fun ⟨⟨hpI0, hphom⟩, hpQ⟩ => ⟨⟨Ideal.mem_sup_left hpI0, hphom⟩, hpQ⟩⟩
  rw [← hdeg5] at hH4
  exact SexticEightW54ChartCongruence.w54_m4_32_chart_excluded_in_quotient
    lam u v huv I hJ (V.map (normalForm4 lam u v)) hF hH1 hH2 hH3 hH4

end

end WaringEsymm4.SexticEightW49CubicRigidityBridge
