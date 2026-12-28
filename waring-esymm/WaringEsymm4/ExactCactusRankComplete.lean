module

public import WaringEsymm4.ExactCactusRankAllDN
public import WaringEsymm4.ExactWaringAllKN
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-! Exact cactus lower bounds with matching Waring upper bounds.
Quadratic Hilbert recurrences treat degrees zero and one separately. -/

@[expose] public section
namespace WaringEsymm4
attribute [local instance] MvPolynomial.gradedAlgebra
set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp
namespace Cactus
open MvPolynomial BorderApolarity Module
variable {K : Type*} [Field K] {n : ℕ}
/-- Decode homogeneous coefficient coordinates over an arbitrary field. -/
noncomputable def decode (n d : ℕ) : HomogPoly (K := K) n d →ₗ[K]
    MvPolynomial (Fin n) K where
  toFun p := ∑ α, monomial (expDegToFinsupp α) (p α)
  map_add' p q := by simp [Pi.add_apply, map_add, Finset.sum_add_distrib]
  map_smul' c p := by simp [Pi.smul_apply, smul_monomial, Finset.smul_sum]
private theorem decode_mulCoordinate {d : ℕ} (i : Fin n) (p : HomogPoly (K := K) n d) :
    decode n (d+1) (mulCoordinate i p) = X i * decode n d p := by
  classical
  simp only [decode, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate,
    map_sum, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun α _ => ?_
  simp only [apply_ite (monomial _) _, map_zero]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  have he : expDegToFinsupp (mulExponent i α) =
      Finsupp.single i 1 + expDegToFinsupp α := by
    ext j; simp [expDegToFinsupp, mulExponent, Finsupp.single_apply, add_comm, eq_comm]
  rw [he, X, monomial_mul_monomial, one_mul]
/-- Multiplication by a diagonal quadric on homogeneous coefficients. -/
noncomputable def mulQuadric {d : ℕ} (c : Fin n → K) :
    HomogPoly (K := K) n d →ₗ[K] HomogPoly (K := K) n (d+2) :=
  ∑ i, c i • (mulCoordinate i).comp (mulCoordinate i)
private theorem decode_mulQuadric {d : ℕ} (c : Fin n → K) (p : HomogPoly (K := K) n d) :
    decode n (d+2) (mulQuadric c p) = diagonalQuadric c * decode n d p := by
  simp only [mulQuadric, LinearMap.sum_apply, LinearMap.smul_apply, map_sum,
    map_smul, LinearMap.comp_apply, decode_mulCoordinate]
  simp [diagonalQuadric, Finset.sum_mul, MvPolynomial.smul_eq_C_mul, pow_two, mul_assoc]
/-- Homogeneous coordinates belonging to an actual polynomial ideal. -/
noncomputable def idealPiece (I : Ideal (MvPolynomial (Fin n) K)) (d : ℕ) :
    Submodule K (HomogPoly (K := K) n d) :=
  (I.restrictScalars K).comap (decode n d)
/-- Hilbert function in homogeneous coefficient coordinates. -/
noncomputable def hilbert (I : Ideal (MvPolynomial (Fin n) K)) (d : ℕ) : ℕ :=
  finrank K (HomogPoly (K := K) n d ⧸ idealPiece I d)
/-- Full contraction of a degree-`d` operator against a degree-`D` form. -/
noncomputable def contraction (D d : ℕ) (F : MvPolynomial (Fin n) K) :
    HomogPoly (K := K) n d →ₗ[K] HomogPoly (K := K) n (D-d) :=
  Matrix.mulVecLin (fun β α => (∏ i, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
    F.coeff (expDegToFinsupp α + expDegToFinsupp β) :
      Matrix (OrderedExp n (D-d)) (OrderedExp n d) K)
/-- Apolarity expressed degree by degree, including all relevant degrees. -/
def IsApolar (I : Ideal (MvPolynomial (Fin n) K)) (D : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  ∀ d ≤ D, idealPiece I d ≤ (contraction D d F).ker
private theorem quotient_finrank_antitone {V : Type*} [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] {A B : Submodule K V} (h : A ≤ B) :
    finrank K (V ⧸ B) ≤ finrank K (V ⧸ A) := by
  have hA := A.finrank_quotient_add_finrank
  have hB := B.finrank_quotient_add_finrank
  have hle := Submodule.finrank_mono h
  omega
private theorem squareful_mem_apolarPiece {D d : ℕ} (p : HomogPoly (K := K) n d)
    (hp : ∀ α, isSquarefreeExp α → p α = 0) : p ∈ apolarPiece (K := K) n D d := by
  classical
  ext β
  change (∑ α, catalecticant n D d (D-d) β α * p α) = 0
  refine Finset.sum_eq_zero fun α _ => ?_
  by_cases ha : isSquarefreeExp α
  · rw [hp α ha, mul_zero]
  · have hz : ¬ ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
      intro h
      apply ha
      intro i
      exact (Nat.le_add_right _ _).trans (h i)
    simp [catalecticant, coeff_esymm_eq, hz, expDegToFinsupp_apply]
private theorem mulQuadric_range_le_apolarPiece {D d : ℕ} (c : Fin n → K) :
    (mulQuadric (d := d) c).range ≤ apolarPiece (K := K) n D (d+2) := by
  classical
  rintro _ ⟨p, rfl⟩
  simp only [mulQuadric, LinearMap.sum_apply, LinearMap.smul_apply]
  apply Submodule.sum_mem
  intro i _
  apply Submodule.smul_mem
  apply squareful_mem_apolarPiece
  intro α ha
  simp only [LinearMap.comp_apply, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  refine Finset.sum_eq_zero fun β _ => ?_
  split_ifs with hb
  · apply Finset.sum_eq_zero
    intro γ _
    split_ifs with hc
    · have hi := ha i
      rw [← hb, ← hc] at hi
      change (γ.1 i : ℕ) + (if i = i then 1 else 0) +
        (if i = i then 1 else 0) ≤ 1 at hi
      simp only [ite_true] at hi
      omega
    · rfl
  · rfl
private theorem quotient_step {V W U : Type*}
    [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup W] [Module K W] [FiniteDimensional K W]
    [AddCommGroup U] [Module K U]
    (A : Submodule K V) (B : Submodule K W) (Q : V →ₗ[K] W) (R : W →ₗ[K] U)
    (hreg : B.comap Q = A) (hBR : B ≤ R.ker) (hQR : Q.range ≤ R.ker) :
    finrank K (W ⧸ R.ker) + finrank K (V ⧸ A) ≤ finrank K (W ⧸ B) := by
  have he := finrank_range_add_map_ker_of_ker_le B.mkQ R (by simpa using hBR)
  have hQker : (B.mkQ.comp Q).ker = A := by
    simpa only [LinearMap.ker_comp, Submodule.ker_mkQ] using hreg
  have hQdim : finrank K (B.mkQ.comp Q).range = finrank K (V ⧸ A) := by
    rw [← LinearEquiv.finrank_eq (B.mkQ.comp Q).quotKerEquivRange, hQker]
  have hsub : (B.mkQ.comp Q).range ≤ R.ker.map B.mkQ := by
    rw [LinearMap.range_comp]
    exact Submodule.map_mono hQR
  have hle := Submodule.finrank_mono hsub
  rw [hQdim] at hle
  rw [LinearMap.range_eq_top.mpr B.mkQ_surjective, finrank_top,
    ← LinearEquiv.finrank_eq R.quotKerEquivRange] at he
  omega
end Cactus
open MvPolynomial BorderApolarity Module
variable {K : Type*} [Field K] [CharZero K] {n D r : ℕ}
/-- Nonempty finite apolar scheme, as a proper homogeneous saturated ideal with Hilbert bound `r`. -/
def HasApolarSchemeLe (D r : ℕ) (F : MvPolynomial (Fin n) K) : Prop :=
  F.IsHomogeneous D ∧ ∃ I : Ideal (MvPolynomial (Fin n) K),
    I ≠ ⊤ ∧ I.IsHomogeneous (homogeneousSubmodule (Fin n) K) ∧
    IsCoordinateSaturated I ∧ Cactus.IsApolar I D F ∧ ∀ d, Cactus.hilbert I d ≤ r
private theorem hilbert_esymm_ge_of_apolar
    (I : Ideal (MvPolynomial (Fin n) K)) (hn : D ≤ n)
    (hI : Cactus.IsApolar I D (esymm (Fin n) K D)) {t : ℕ} (ht : t ≤ D) :
    Nat.choose n (min t (D-t)) ≤ Cactus.hilbert I t := by
  exact (catalecticant_esymm_finrank_ge hn ht).trans
    (Cactus.quotient_finrank_antitone (hI t ht))
/-- The graded difference inequality, with degrees indexed without truncation. -/
theorem hilbert_step_of_regular_diagQuadric
    (I : Ideal (MvPolynomial (Fin n) K)) (hn : D ≤ n)
    (hap : Cactus.IsApolar I D (esymm (Fin n) K D))
    (c : Fin n → K) (hreg : ∀ f, diagonalQuadric c * f ∈ I → f ∈ I)
    {t : ℕ} (ht : t+2 ≤ D) :
    Cactus.hilbert I t + Nat.choose n (min (t+2) (D-(t+2))) ≤ Cactus.hilbert I (t+2) := by
  have he : (Cactus.idealPiece I (t+2)).comap (Cactus.mulQuadric c) =
      Cactus.idealPiece I t := by
    ext p
    change Cactus.decode n (t+2) (Cactus.mulQuadric c p) ∈ I ↔ Cactus.decode n t p ∈ I
    rw [Cactus.decode_mulQuadric]
    exact ⟨hreg _, fun h => I.mul_mem_left _ h⟩
  have hstep := Cactus.quotient_step (Cactus.idealPiece I t) (Cactus.idealPiece I (t+2))
    (Cactus.mulQuadric c) (Cactus.catalecticant (K := K) n D (t+2) (D-(t+2))).mulVecLin
    he (hap (t+2) ht) (Cactus.mulQuadric_range_le_apolarPiece c)
  have hcat := catalecticant_esymm_finrank_ge (K := K) hn ht
  change finrank K (HomogPoly (K := K) n (t+2) ⧸ Cactus.apolarPiece (K := K) n D (t+2)) +
    Cactus.hilbert I t ≤ Cactus.hilbert I (t+2) at hstep
  omega
/-- Sum a sequence along the parity of the final index. -/
def parityAccum (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | 1 => f 1
  | t+2 => f (t+2) + parityAccum f t
private theorem parityAccum_le_of_step (f h : ℕ → ℕ) (D : ℕ)
    (hbase : ∀ t ≤ 1, t ≤ D → f t ≤ h t)
    (hstep : ∀ t, t+2 ≤ D → h t + f (t+2) ≤ h (t+2)) :
    ∀ t ≤ D, parityAccum f t ≤ h t := by
  apply Nat.twoStepInduction
  · exact hbase 0 (by omega)
  · exact hbase 1 (by omega)
  · intro t ih _ ht
    change f (t+2) + parityAccum f t ≤ h (t+2)
    exact (Nat.add_le_add_left (ih (by omega)) _).trans
      (by simpa [Nat.add_comm] using hstep t ht)
/-- Parity-telescoped catalecticant lower bound for every saturated apolar ideal. -/
theorem hilbert_ge_parity_sum_of_regular_diagQuadric
    (I : Ideal (MvPolynomial (Fin n) K)) (hn : D ≤ n)
    (hsat : IsCoordinateSaturated I)
    (hap : Cactus.IsApolar I D (esymm (Fin n) K D)) {t : ℕ} (ht : t ≤ D) :
    parityAccum (fun j => Nat.choose n (min j (D-j))) t ≤ Cactus.hilbert I t := by
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated I hsat
  exact parityAccum_le_of_step _ _ D
    (fun j _ hj => hilbert_esymm_ge_of_apolar I hn hap hj)
    (fun j hj => hilbert_step_of_regular_diagQuadric I hn hap c hc hj) t ht
private theorem HasApolarSchemeLe.parityAccum_le
    (h : HasApolarSchemeLe D r (esymm (Fin n) K D)) (hn : D ≤ n)
    {t : ℕ} (ht : t ≤ D) :
    parityAccum (fun j => Nat.choose n (min j (D-j))) t ≤ r := by
  obtain ⟨_, I, _, _, hsat, hap, hlen⟩ := h
  exact (hilbert_ge_parity_sum_of_regular_diagQuadric I hn hsat hap ht).trans (hlen t)
private theorem parityAccum_eq_sum (f : ℕ → ℕ) (t : ℕ) :
    parityAccum f t = ∑ j ∈ Finset.range (t/2+1), f (t-2*j) := by
  induction t using Nat.twoStepInduction with
  | zero => simp [parityAccum]
  | one => simp [parityAccum]
  | more t ih _ =>
    rw [parityAccum, show (t+2)/2+1 = (t/2+1)+1 by omega,
      Finset.sum_range_succ']
    simp only [Nat.mul_zero, Nat.sub_zero]
    rw [ih, Nat.add_comm]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    omega
private theorem parityAccum_esymm_odd (n k : ℕ) :
    parityAccum (fun j => Nat.choose n (min j (2*k+1-j))) (2*k) = U_odd n (k+1) := by
  classical
  rw [parityAccum_eq_sum, show 2*k/2+1 = k+1 by omega]
  unfold U_odd
  apply Finset.sum_bij (fun j _ => min (2*k-2*j) (2*k+1-(2*k-2*j)))
  · intro j hj
    simp only [Finset.mem_range] at hj ⊢
    omega
  · intro a ha b hb hab
    simp only [Finset.mem_range] at ha hb
    omega
  · intro b hb
    simp only [Finset.mem_range] at hb
    by_cases he : b % 2 = 0
    · refine ⟨k-b/2, Finset.mem_range.mpr (by omega), ?_⟩
      omega
    · refine ⟨b/2, Finset.mem_range.mpr (by omega), ?_⟩
      omega
  · intro j _
    rfl
private theorem parityAccum_ascending (f : ℕ → ℕ) (m b : ℕ) (hb : b ≤ 1) :
    parityAccum f (2*m+b) = ∑ j ∈ Finset.range (m+1), f (b+2*j) := by
  rw [parityAccum_eq_sum, show (2*m+b)/2+1 = m+1 by omega]
  rw [← Finset.sum_range_reflect (fun j => f (b+2*j)) (m+1)]
  refine Finset.sum_congr rfl fun j hj => ?_
  simp only [Finset.mem_range] at hj
  congr 1
  omega
private theorem parityAccum_esymm_even_aux (n m b : ℕ) (hb : b ≤ 1) :
    parityAccum (fun j => Nat.choose n (min j (2*(2*m+b)-j))) (4*m+b) +
      Nat.choose n (2*m+b) = 2 * parityAccum (Nat.choose n) (2*m+b) := by
  rw [show 4*m+b = 2*(2*m)+b by omega, parityAccum_ascending _ _ _ hb]
  have hlo : (∑ j ∈ Finset.range m,
      Nat.choose n (min (b+2*j) (2*(2*m+b)-(b+2*j)))) =
      ∑ j ∈ Finset.range m, Nat.choose n (b+2*j) := by
    refine Finset.sum_congr rfl fun j hj => ?_
    congr 1
    simp only [Finset.mem_range] at hj
    omega
  have hhi : (∑ j ∈ Finset.range (m+1),
      Nat.choose n (min (b+2*(m+j)) (2*(2*m+b)-(b+2*(m+j))))) =
      ∑ j ∈ Finset.range (m+1), Nat.choose n (b+2*(m-j)) := by
    refine Finset.sum_congr rfl fun j hj => ?_
    congr 1
    simp only [Finset.mem_range] at hj
    omega
  rw [show 2*m+1 = m+(m+1) by omega, Finset.sum_range_add, hlo, hhi]
  have href := Finset.sum_range_reflect (fun j => Nat.choose n (b+2*j)) (m+1)
  simp only [Nat.add_sub_cancel] at href
  rw [href, parityAccum_ascending _ _ _ hb, Finset.sum_range_succ]
  rw [show b+2*m = 2*m+b by omega]
  omega
private theorem parityAccum_choose (n t : ℕ) : parityAccum (Nat.choose n) t = parityBinomSum n t := by
  induction t using Nat.twoStepInduction with
  | zero => simp [parityAccum, parityBinomSum]
  | one => simp [parityAccum, parityBinomSum]
  | more t ih _ => simp only [parityAccum, parityBinomSum, ih]
/-- The unconditional even cactus lower bound. -/
theorem cactusRank_esymm_even_ge {k : ℕ} (hk : 1 ≤ k) (hn : 2*k ≤ n)
    (h : HasApolarSchemeLe (2*k) r (esymm (Fin n) K (2*k))) : evenEsymmRank n k ≤ r := by
  have hkrep : 2*(k/2)+k%2 = k := by omega
  have hm := parityAccum_esymm_even_aux n (k/2) (k%2) (by omega)
  rw [hkrep, parityAccum_choose] at hm
  have hb := h.parityAccum_le hn (t := 4*(k/2)+k%2) (by omega)
  by_cases hk2 : 2 ≤ k
  · have he := evenEsymmRank_eq_choose_add_two_mul_parity hk2 (by omega : 1 ≤ n)
    have hp : parityBinomSum n ((k-2)+2) =
        Nat.choose n ((k-2)+2) + parityBinomSum n (k-2) := rfl
    rw [Nat.sub_add_cancel hk2] at hp
    omega
  · have hk1 : k = 1 := by omega
    subst k; simpa [parityAccum, evenEsymmRank] using hb
/-- The unconditional odd cactus lower bound, in the existing upper-bound notation. -/
theorem cactusRank_esymm_odd_ge {k : ℕ} (hn : 2*k+1 ≤ n)
    (h : HasApolarSchemeLe (2*k+1) r (esymm (Fin n) K (2*k+1))) :
    U_odd n (k+1) ≤ r := by
  rw [← parityAccum_esymm_odd]
  exact h.parityAccum_le hn (by omega)
/-- Exact Waring rank with the matching universal saturated apolar-scheme lower bound. -/
def WaringUpperCactusLower (D R : ℕ) (F : MvPolynomial (Fin n) K) : Prop :=
  ExactWaringRank D R F ∧ ∀ r, HasApolarSchemeLe D r F → R ≤ r
/-- Exact even endpoint in the Waring-upper/scheme-lower formulation. -/
theorem exact_cactusRank_esymm_even (K : Type*) [Field K] [CharZero K]
    {k n : ℕ} (hk : 1 ≤ k) (hn : 2*k ≤ n) :
    WaringUpperCactusLower (2*k) (evenEsymmRank n k) (esymm (Fin n) K (2*k)) := by
  refine ⟨?_, fun _ h => cactusRank_esymm_even_ge hk hn h⟩
  rw [evenEsymmRank_eq_U_even (by omega) hk]
  exact exact_waringRank_esymm_even K hk hn
/-- Exact odd endpoint in the Waring-upper/scheme-lower formulation. -/
theorem exact_cactusRank_esymm_odd (K : Type*) [Field K] [CharZero K]
    {k n : ℕ} (hk : 1 ≤ k) (hn : 2*k+1 ≤ n) :
    WaringUpperCactusLower (2*k+1) (U_odd n (k+1)) (esymm (Fin n) K (2*k+1)) :=
  ⟨exact_waringRank_esymm_odd K hk hn, fun _ h => cactusRank_esymm_odd_ge hn h⟩
/-- The common bound, indexed by degree rather than half degree. -/
def esymmRankUpper (n D : ℕ) : ℕ := if D % 2 = 0 then evenEsymmRank n (D/2) else U_odd n (D/2+1)
/-- Uniform comparison endpoint for all `D ≥ 2` and `n ≥ D`. -/
theorem exact_cactusRank_esymm_all (K : Type*) [Field K] [CharZero K]
    {D n : ℕ} (hD : 2 ≤ D) (hn : D ≤ n) :
    WaringUpperCactusLower D (esymmRankUpper n D) (esymm (Fin n) K D) := by
  by_cases hp : D % 2 = 0
  · obtain ⟨k, hk, rfl⟩ : ∃ k, 1 ≤ k ∧ D = 2*k := ⟨D/2, by omega, by omega⟩
    simpa [esymmRankUpper] using exact_cactusRank_esymm_even K hk hn
  · obtain ⟨k, hk, rfl⟩ : ∃ k, 1 ≤ k ∧ D = 2*k+1 := ⟨D/2, by omega, by omega⟩
    simpa [esymmRankUpper, show (2*k+1)/2 = k by omega] using exact_cactusRank_esymm_odd K hk hn
/-- Degree 6 in 7 variables: matching bound 49. -/
theorem exact_cactusRank_esymm_six_seven : WaringUpperCactusLower 6 49 (esymm (Fin 7) ℂ 6) := by
  convert exact_cactusRank_esymm_even ℂ (k := 3) (n := 7) (by decide) (by decide) using 1
  decide +kernel
/-- Degree 6 in 8 variables: matching bound 72. -/
theorem exact_cactusRank_esymm_six_eight : WaringUpperCactusLower 6 72 (esymm (Fin 8) ℂ 6) := by
  convert exact_cactusRank_esymm_even ℂ (k := 3) (n := 8) (by decide) (by decide) using 1
  decide +kernel
/-- Degree 6 in 9 variables: matching bound 102. -/
theorem exact_cactusRank_esymm_six_nine : WaringUpperCactusLower 6 102 (esymm (Fin 9) ℂ 6) := by
  convert exact_cactusRank_esymm_even ℂ (k := 3) (n := 9) (by decide) (by decide) using 1
  decide +kernel
/-- Degree 7 in 8 variables: matching bound 93. -/
theorem exact_cactusRank_esymm_seven_eight : WaringUpperCactusLower 7 93 (esymm (Fin 8) ℂ 7) := by
  convert exact_cactusRank_esymm_odd ℂ (k := 3) (n := 8) (by decide) (by decide) using 1
  decide +kernel
/-- Degree 8 in 9 variables: matching bound 200. -/
theorem exact_cactusRank_esymm_eight_nine : WaringUpperCactusLower 8 200 (esymm (Fin 9) ℂ 8) := by
  convert exact_cactusRank_esymm_even ℂ (k := 4) (n := 9) (by decide) (by decide) using 1
  decide +kernel
/-- Degree 8 in 10 variables: matching bound 302. -/
theorem exact_cactusRank_esymm_eight_ten : WaringUpperCactusLower 8 302 (esymm (Fin 10) ℂ 8) := by
  convert exact_cactusRank_esymm_even ℂ (k := 4) (n := 10) (by decide) (by decide) using 1
  decide +kernel
end WaringEsymm4
