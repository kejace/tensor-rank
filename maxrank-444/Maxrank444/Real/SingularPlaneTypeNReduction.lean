module

public import Maxrank444.Real.SingularPlaneTypeNCore
import Maxrank444.Real.NonDiv443Rank3
import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.Tactic

/-!
# Quadratic reductions for Type-(N) compression spaces

Binary quadratics are represented as functions, with an explicit homogeneity
identity. The discriminant uses values at three fixed points, so it includes
quadratics whose coefficient of the first square vanishes.

The quadratic dichotomy, indefinite-contraction alternative, and
definite/coprime reduction are proved here. The common-image-line shortcut
below supplies the direct rank-one branch of compression normalization.
The full basis-free compression normalization is not asserted in this file.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The coefficient identity for a homogeneous real binary quadratic. -/
def IsBinaryQuadratic (Q : ℝ × ℝ → ℝ) : Prop :=
  ∀ x y, Q (x,y) = Q (1,0)*x^2 +
    (Q (1,1)-Q (1,0)-Q (0,1))*x*y + Q (0,1)*y^2

/-- Projective binary discriminant, including a possible root at infinity. -/
def binaryDiscriminant (Q : ℝ × ℝ → ℝ) : ℝ :=
  (Q (1,1)-Q (1,0)-Q (0,1))^2 - 4*Q (1,0)*Q (0,1)

/-- Both signs are allowed, and signed squares are included. -/
def BinarySemidefinite (Q : ℝ × ℝ → ℝ) : Prop :=
  (∀ z, 0 ≤ Q z) ∨ (∀ z, Q z ≤ 0)

private theorem quadratic_nonneg (a b c : ℝ) (ha : 0 < a)
    (hd : b^2 - 4*a*c ≤ 0) (x y : ℝ) :
    0 ≤ a*x^2+b*x*y+c*y^2 := by
  have h := mul_nonneg (neg_nonneg.mpr hd) (sq_nonneg y)
  nlinarith [sq_nonneg (2*a*x+b*y)]

/-- Nonpositive discriminant is exactly the semidefinite side of the dichotomy. -/
theorem binarySemidefinite_of_discriminant_nonpos (Q : ℝ × ℝ → ℝ)
    (hQ : IsBinaryQuadratic Q) (hd : binaryDiscriminant Q ≤ 0) :
    BinarySemidefinite Q := by
  let a := Q (1,0)
  let b := Q (1,1)-Q (1,0)-Q (0,1)
  let c := Q (0,1)
  have hd' : b^2-4*a*c ≤ 0 := hd
  rcases lt_trichotomy a 0 with ha | ha | ha
  · right
    rintro ⟨x,y⟩
    rw [hQ x y]
    have h := quadratic_nonneg (-a) (-b) (-c) (by linarith)
      (by nlinarith) x y
    change a*x^2+b*x*y+c*y^2 ≤ 0
    linarith
  · have hb : b = 0 := by
      rw [ha] at hd'
      nlinarith [sq_nonneg b]
    by_cases hc : 0 ≤ c
    · left
      rintro ⟨x,y⟩
      rw [hQ x y]
      change 0 ≤ a*x^2+b*x*y+c*y^2
      simpa [ha, hb] using mul_nonneg hc (sq_nonneg y)
    · right
      rintro ⟨x,y⟩
      rw [hQ x y]
      change a*x^2+b*x*y+c*y^2 ≤ 0
      simpa [ha, hb] using mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hc) (sq_nonneg y)
  · left
    rintro ⟨x,y⟩
    rw [hQ x y]
    exact quadratic_nonneg a b c ha hd' x y

private theorem semidefinite_product {Q : ℝ × ℝ → ℝ}
    (h : BinarySemidefinite Q) (x y : ℝ × ℝ) : 0 ≤ Q x * Q y := by
  rcases h with h | h
  · exact mul_nonneg (h x) (h y)
  · exact mul_nonneg_of_nonpos_of_nonpos (h x) (h y)

/-- A pencil of functions all of whose members have constant sign is a line.
This argument does not require polynomial hypotheses. -/
private theorem proportional_of_semidefinite_pencil {α : Type*}
    (Q R : α → ℝ) (hQ : Q ≠ 0)
    (h : ∀ s t x y, 0 ≤ (s*Q x+t*R x)*(s*Q y+t*R y)) :
    ∃ c : ℝ, R = c • Q := by
  have hex : ∃ x, Q x ≠ 0 := by
    by_contra hn
    apply hQ
    funext x
    simpa using not_exists.mp hn x
  obtain ⟨x,hx⟩ := hex
  refine ⟨R x / Q x, ?_⟩
  funext y
  change R y = R x / Q x * Q y
  have hd := discrim_le_zero (a := Q x*Q y)
    (b := Q x*R y+R x*Q y) (c := R x*R y) (fun s ↦ by
      nlinarith [h s 1 x y])
  simp only [discrim] at hd
  have hz : Q x*R y-R x*Q y = 0 := by
    nlinarith [sq_nonneg (Q x*R y-R x*Q y)]
  rw [div_mul_eq_mul_div]
  apply (eq_div_iff hx).2
  nlinarith

/-- Contract the two matrix indices with constant real vectors. -/
def binaryContraction (A : Fin 2 → Fin 2 → (ℝ × ℝ → ℝ))
    (a b : Fin 2 → ℝ) (z : ℝ × ℝ) : ℝ :=
  ∑ i, ∑ j, a i * A i j z * b j

private theorem contraction_four (A : Fin 2 → Fin 2 → (ℝ × ℝ → ℝ))
    (i k j l : Fin 2) (a b c d : ℝ) (z : ℝ × ℝ) :
    binaryContraction A (Pi.single i a + Pi.single k b)
      (Pi.single j c + Pi.single l d) z =
      a*c*A i j z + a*d*A i l z + b*c*A k j z + b*d*A k l z := by
  classical
  simp [binaryContraction, Pi.add_apply, mul_add,
    Finset.sum_add_distrib,
    Pi.single_apply, mul_comm, mul_left_comm]
  ring

private theorem four_proportional (Q B C D : ℝ × ℝ → ℝ) (hQ : Q ≠ 0)
    (h : ∀ a b c d x y,
      0 ≤ (a*c*Q x+a*d*B x+b*c*C x+b*d*D x) *
        (a*c*Q y+a*d*B y+b*c*C y+b*d*D y)) :
    ∃ r : ℝ, D = r • Q := by
  obtain ⟨b,hb⟩ := proportional_of_semidefinite_pencil Q B hQ
    (fun s t x y ↦ by simpa using h 1 0 s t x y)
  obtain ⟨c,hc⟩ := proportional_of_semidefinite_pencil Q C hQ
    (fun s t x y ↦ by simpa using h s t 1 0 x y)
  have ht : ∃ t : ℝ, t ≠ 0 ∧ 1+t*c ≠ 0 := by
    by_cases hh : 1+c = 0
    · exact ⟨2, by norm_num, by linarith⟩
    · exact ⟨1, by norm_num, by simpa using hh⟩
  obtain ⟨t,ht,hct⟩ := ht
  let Q' : ℝ × ℝ → ℝ := fun x ↦ Q x+t*C x
  let R' : ℝ × ℝ → ℝ := fun x ↦ B x+t*D x
  have he (x) : Q' x = (1+t*c)*Q x := by
    change Q x+t*C x = _
    rw [hc]
    simp only [Pi.smul_apply, smul_eq_mul]
    ring
  have hQ' : Q' ≠ 0 := by
    intro hz
    apply hQ
    funext x
    have hh := congrFun hz x
    rw [he] at hh
    exact (mul_eq_zero.mp hh).resolve_left hct
  obtain ⟨r,hr⟩ := proportional_of_semidefinite_pencil Q' R' hQ'
    (fun s u x y ↦ by
      have hh := h 1 t s u x y
      dsimp [Q', R']
      convert hh using 1; ring)
  refine ⟨(r*(1+t*c)-b)/t, ?_⟩
  funext x
  have hh := congrFun hr x
  change B x+t*D x = r*Q' x at hh
  rw [he, hb] at hh
  simp only [Pi.smul_apply, smul_eq_mul] at hh ⊢
  rw [div_mul_eq_mul_div]
  apply (eq_div_iff ht).2
  nlinarith

private theorem contraction_quadratic
    (A : Fin 2 → Fin 2 → (ℝ × ℝ → ℝ))
    (hA : ∀ i j, IsBinaryQuadratic (A i j)) (a b : Fin 2 → ℝ) :
    IsBinaryQuadratic (binaryContraction A a b) := by
  intro x y
  simp only [binaryContraction, Fin.sum_univ_two]
  rw [hA 0 0 x y, hA 0 1 x y, hA 1 0 x y, hA 1 1 x y]
  ring

/-- R49 Lemma 2.1. The first alternative uses a rank-one coefficient
contraction, rather than an arbitrary linear combination of four entries. -/
theorem quad_matrix_dichotomy (A : Fin 2 → Fin 2 → (ℝ × ℝ → ℝ))
    (hA : ∀ i j, IsBinaryQuadratic (A i j)) :
    (∃ a b : Fin 2 → ℝ, 0 < binaryDiscriminant (binaryContraction A a b)) ∨
    A = 0 ∨
    ∃ (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      IsBinaryQuadratic Q ∧ Q ≠ 0 ∧ BinarySemidefinite Q ∧
        ∀ i j, A i j = C i j • Q := by
  classical
  by_cases hi : ∃ a b : Fin 2 → ℝ,
      0 < binaryDiscriminant (binaryContraction A a b)
  · exact Or.inl hi
  right
  by_cases hz : A = 0
  · exact Or.inl hz
  right
  have hs (a b : Fin 2 → ℝ) : BinarySemidefinite (binaryContraction A a b) :=
    binarySemidefinite_of_discriminant_nonpos _ (contraction_quadratic A hA a b)
      (le_of_not_gt (fun h ↦ hi ⟨a,b,h⟩))
  have hex : ∃ i j, A i j ≠ 0 := by
    by_contra! hn
    apply hz
    funext i j
    exact hn i j
  obtain ⟨i,j,hij⟩ := hex
  have he (k l : Fin 2) : ∃ r : ℝ, A k l = r • A i j := by
    apply four_proportional (A i j) (A i l) (A k j) (A k l) hij
    intro a b c d x y
    have hh := semidefinite_product
      (hs (Pi.single i a + Pi.single k b) (Pi.single j c + Pi.single l d)) x y
    simpa only [contraction_four] using hh
  choose C hC using he
  refine ⟨A i j,C,hA i j,hij,?_,hC⟩
  have hh := hs (Pi.single i 1 + Pi.single i 0)
    (Pi.single j 1 + Pi.single j 0)
  have heq : binaryContraction A (Pi.single i 1 + Pi.single i 0)
      (Pi.single j 1 + Pi.single j 0) = A i j := by
    funext z
    rw [contraction_four]
    ring
  rwa [heq] at hh

private theorem linear_product_cancel (a b r s : ℝ)
    (hd : a ≠ 0 ∨ b ≠ 0)
    (h : ∀ x y : ℝ, (x*a+y*b)*(x*r+y*s) = 0) : r = 0 ∧ s = 0 := by
  have h0 : a*r = 0 := by simpa using h 1 0
  have h1 : b*s = 0 := by simpa using h 0 1
  have h2 := h 1 1
  rcases hd with ha | hb
  · have hr := (mul_eq_zero.mp h0).resolve_left ha
    subst r
    have hh : a*s = 0 := by nlinarith
    exact ⟨rfl,(mul_eq_zero.mp hh).resolve_left ha⟩
  · have hs := (mul_eq_zero.mp h1).resolve_left hb
    subst s
    have hh : b*r = 0 := by nlinarith
    exact ⟨(mul_eq_zero.mp hh).resolve_left hb,rfl⟩

private theorem schur_factor_kernel (p : TypeNParams)
    (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (hd : p.e 2 ≠ 0 ∨ p.f 2 ≠ 0)
    (hQ : Q (p.f 2,-p.e 2) ≠ 0)
    (hH : ∀ x y, typeNSchur (typeNCore p x y) = Q (x,y) • C) :
    ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ ∀ x y, typeNCore p x y *ᵥ w = 0 := by
  let w : Fin 3 → ℝ :=
    ![p.e 1*p.f 2-p.e 2*p.f 1,
      p.e 2*p.f 0-p.e 0*p.f 2,
      p.e 0*p.f 1-p.e 1*p.f 0]
  have hbot (x y : ℝ) :
      typeNCore p x y 2 0*w 0 + typeNCore p x y 2 1*w 1 +
        typeNCore p x y 2 2*w 2 = 0 := by
    simp [typeNCore, w]
    ring
  have hsig : typeNCore p (p.f 2) (-p.e 2) 2 2 = 0 := by
    simp [typeNCore]
    ring
  have hw : w ≠ 0 := by
    intro hz
    have hrow (j : Fin 3) : typeNCore p (p.f 2) (-p.e 2) 2 j = 0 := by
      have h0 := congrFun hz 0
      have h1 := congrFun hz 1
      fin_cases j <;> simp [typeNCore, w] at * <;> nlinarith
    apply hC
    ext i j
    have hh := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j)
      (hH (p.f 2) (-p.e 2))
    have hh' : 0 = Q (p.f 2,-p.e 2)*C i j := by
      fin_cases i <;> fin_cases j <;> simpa [typeNSchur, hrow] using hh
    exact (mul_eq_zero.mp hh'.symm).resolve_left hQ
  have hcw (i : Fin 2) : C i 0*w 0+C i 1*w 1 = 0 := by
    have h0 := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i 0)
      (hH (p.f 2) (-p.e 2))
    have h1 := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i 1)
      (hH (p.f 2) (-p.e 2))
    have hh : Q (p.f 2,-p.e 2)*(C i 0*w 0+C i 1*w 1) = 0 := by
      fin_cases i <;> simp [typeNSchur, hsig] at h0 h1
      all_goals
        dsimp [w]
        simp [typeNCore] at h0 h1
        linear_combination -(p.e 1*p.f 2-p.e 2*p.f 1)*h0 -
          (p.e 2*p.f 0-p.e 0*p.f 2)*h1
    exact (mul_eq_zero.mp hh).resolve_left hQ
  have htop (i : Fin 2) (x y : ℝ) :
      typeNCore p x y 2 2 *
        (typeNCore p x y i.castSucc 0*w 0+typeNCore p x y i.castSucc 1*w 1+
          typeNCore p x y i.castSucc 2*w 2) = 0 := by
    have h0 := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i 0) (hH x y)
    have h1 := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i 1) (hH x y)
    have hc := hcw i
    have hb := hbot x y
    fin_cases i <;> simp [typeNSchur] at h0 h1
    · change C 0 0*w 0+C 0 1*w 1 = 0 at hc
      change typeNCore p x y 2 2 *
        (typeNCore p x y 0 0*w 0+typeNCore p x y 0 1*w 1+
          typeNCore p x y 0 2*w 2) = 0
      linear_combination w 0*h0 + w 1*h1 + Q (x,y)*hc +
        typeNCore p x y 0 2*hb
    · change C 1 0*w 0+C 1 1*w 1 = 0 at hc
      change typeNCore p x y 2 2 *
        (typeNCore p x y 1 0*w 0+typeNCore p x y 1 1*w 1+
          typeNCore p x y 1 2*w 2) = 0
      linear_combination w 0*h0 + w 1*h1 + Q (x,y)*hc +
        typeNCore p x y 1 2*hb
  refine ⟨w,hw,?_⟩
  intro x y
  ext i
  change (∑ j, typeNCore p x y i j*w j) = 0
  rw [Fin.sum_univ_three]
  fin_cases i
  · have hh := linear_product_cancel (p.e 2) (p.f 2)
      (p.a 0*w 0+p.a 1*w 1+p.a 2*w 2)
      (p.b 0*w 0+p.b 1*w 1+p.b 2*w 2) hd (fun x y ↦ by
        have ht := htop 0 x y
        change (x*p.e 2+y*p.f 2)*((x*p.a 0+y*p.b 0)*w 0+
          (x*p.a 1+y*p.b 1)*w 1+(x*p.a 2+y*p.b 2)*w 2) = 0 at ht
        convert ht using 1; ring)
    simp [typeNCore]
    linear_combination x*hh.1+y*hh.2
  · have hh := linear_product_cancel (p.e 2) (p.f 2)
      (p.c 0*w 0+p.c 1*w 1+p.c 2*w 2)
      (p.d 0*w 0+p.d 1*w 1+p.d 2*w 2) hd (fun x y ↦ by
        have ht := htop 1 x y
        change (x*p.e 2+y*p.f 2)*((x*p.c 0+y*p.d 0)*w 0+
          (x*p.c 1+y*p.d 1)*w 1+(x*p.c 2+y*p.d 2)*w 2) = 0 at ht
        convert ht using 1; ring)
    simp [typeNCore]
    linear_combination x*hh.1+y*hh.2
  · exact hbot x y

/-- Divisibility by a binary linear form, expressed in homogeneous degrees. -/
def BinaryLinearDivides (d₀ d₁ : ℝ) (Q : ℝ × ℝ → ℝ) : Prop :=
  ∃ a b : ℝ, ∀ x y, Q (x,y) = (x*d₀+y*d₁)*(x*a+y*b)

private theorem binary_divides_of_zero (Q : ℝ × ℝ → ℝ)
    (hQ : IsBinaryQuadratic Q) (d₀ d₁ : ℝ) (hd : d₀ ≠ 0 ∨ d₁ ≠ 0)
    (hz : Q (d₁,-d₀) = 0) : BinaryLinearDivides d₀ d₁ Q := by
  let a := Q (1,0)
  let b := Q (1,1)-Q (1,0)-Q (0,1)
  let c := Q (0,1)
  have hh : a*d₁^2-b*d₁*d₀+c*d₀^2 = 0 := by
    rw [hQ] at hz
    dsimp [a,b,c]
    nlinarith [hz]
  by_cases h0 : d₀ = 0
  · have h1 : d₁ ≠ 0 := hd.resolve_left (not_not.mpr h0)
    have ha : a = 0 := by
      rw [h0] at hh
      have hmul : a*d₁^2 = 0 := by simpa using hh
      exact (mul_eq_zero.mp hmul).resolve_right (pow_ne_zero 2 h1)
    refine ⟨b/d₁,c/d₁,?_⟩
    intro x y
    rw [hQ]
    change a*x^2+b*x*y+c*y^2 = _
    rw [ha,h0]
    field_simp; ring
  · refine ⟨a*d₀/d₀^2,(b*d₀-a*d₁)/d₀^2,?_⟩
    intro x y
    rw [hQ]
    change a*x^2+b*x*y+c*y^2 = _
    field_simp
    linear_combination y^2*hh

/-- Strict definiteness with either sign, away from the zero vector. -/
def BinaryDefinite (Q : ℝ × ℝ → ℝ) : Prop :=
  (∀ z, z ≠ 0 → 0 < Q z) ∨ (∀ z, z ≠ 0 → Q z < 0)

private theorem definite_nonzero {Q : ℝ × ℝ → ℝ} (hQ : BinaryDefinite Q)
    (z : ℝ × ℝ) (hz : z ≠ 0) : Q z ≠ 0 := by
  rcases hQ with hQ | hQ
  · exact ne_of_gt (hQ z hz)
  · exact ne_of_lt (hQ z hz)

private theorem binary_linear_zero (a b : ℝ) :
    ∃ x y : ℝ, (x,y) ≠ (0 : ℝ × ℝ) ∧ x*a+y*b = 0 := by
  by_cases h : a = 0 ∧ b = 0
  · exact ⟨1,0,by norm_num,by simp [h.1]⟩
  · refine ⟨b,-a,?_,by ring⟩
    intro hz
    apply h
    have h0 := congrArg Prod.fst hz
    have h1 := congrArg Prod.snd hz
    exact ⟨by simpa using h1,by simpa using h0⟩

private theorem definite_schur_d_nonzero (p : TypeNParams)
    (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (hQ : BinaryDefinite Q)
    (hH : ∀ x y, typeNSchur (typeNCore p x y) = Q (x,y) • C) :
    p.e 2 ≠ 0 ∨ p.f 2 ≠ 0 := by
  by_contra! hz
  have hex : ∃ i j, C i j ≠ 0 := by
    by_contra! hn
    apply hC
    ext i j
    exact hn i j
  obtain ⟨i,j,hij⟩ := hex
  obtain ⟨x,y,hxy,hzero⟩ := binary_linear_zero
    (typeNCore p 1 0 i.castSucc 2) (typeNCore p 0 1 i.castSucc 2)
  have ht : typeNCore p x y i.castSucc 2 = 0 := by
    rw [typeN_core_linear]
    exact hzero
  have hd : typeNCore p x y 2 2 = 0 := by simp [typeNCore,hz.1,hz.2]
  have hh := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j) (hH x y)
  have he : typeNCore p x y 2 2*typeNCore p x y i.castSucc j.castSucc -
      typeNCore p x y i.castSucc 2*typeNCore p x y 2 j.castSucc =
        Q (x,y)*C i j := by
    fin_cases i <;> fin_cases j <;> simpa [typeNSchur] using hh
  rw [hd,ht] at he
  have he' : Q (x,y)*C i j = 0 := by simpa using he.symm
  exact (mul_ne_zero (definite_nonzero hQ (x,y) hxy) hij) he'

/-- R49 §3.1. A definite common factor, or a factor coprime to the nonzero
bottom-right linear form, supplies a constant right kernel. -/
theorem typeN_definite_or_coprime_hasRankLe_eight (p : TypeNParams)
    (hli : LinearIndependent ℝ (typeNTensor p))
    (Q : ℝ × ℝ → ℝ) (hQ : IsBinaryQuadratic Q)
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (hH : ∀ x y, typeNSchur (typeNCore p x y) = Q (x,y) • C)
    (hcase : BinaryDefinite Q ∨
      ((p.e 2 ≠ 0 ∨ p.f 2 ≠ 0) ∧ ¬ BinaryLinearDivides (p.e 2) (p.f 2) Q)) :
    HasRankLe (typeNTensor p) 8 := by
  have hd : p.e 2 ≠ 0 ∨ p.f 2 ≠ 0 := by
    rcases hcase with hh | hh
    · exact definite_schur_d_nonzero p Q C hC hh hH
    · exact hh.1
  have hσ : Q (p.f 2,-p.e 2) ≠ 0 := by
    rcases hcase with hh | hh
    · apply definite_nonzero hh
      intro hz
      have h0 := congrArg Prod.fst hz
      have h1 := congrArg Prod.snd hz
      rcases hd with hd | hd
      · exact hd (by simpa using h1)
      · exact hd (by simpa using h0)
    · intro hz
      exact hh.2 (binary_divides_of_zero Q hQ _ _ hd hz)
  obtain ⟨w,hw,hker⟩ := schur_factor_kernel p Q C hC hd hσ hH
  exact typeN_rightKernel_hasRankLe_eight p hli w hw hker

private theorem indefinite_binary_coordinates (Q : ℝ × ℝ → ℝ)
    (hQ : IsBinaryQuadratic Q) (hd : 0 < binaryDiscriminant Q) :
    ∃ a b c d κ : ℝ, a*d-b*c ≠ 0 ∧ κ ≠ 0 ∧
      ∀ x y, Q (a*x+b*y,c*x+d*y) = κ*x*(x-y) := by
  let A := Q (1,0)
  let B := Q (1,1)-Q (1,0)-Q (0,1)
  let C := Q (0,1)
  have hΔ : 0 < B^2-4*A*C := hd
  by_cases hA : A = 0
  · have hB : B ≠ 0 := by intro h; rw [hA,h] at hΔ; norm_num at hΔ
    refine ⟨B-C,-B,B,0,B^3,?_,pow_ne_zero 3 hB,?_⟩
    · have hh : (B-C)*0-(-B)*B = B^2 := by ring
      rw [hh]
      exact pow_ne_zero 2 hB
    · intro x y
      rw [hQ]
      change A*((B-C)*x+-B*y)^2+B*((B-C)*x+-B*y)*(B*x+0*y)+
        C*(B*x+0*y)^2 = B^3*x*(x-y)
      rw [hA]
      ring
  · let s := Real.sqrt (B^2-4*A*C)
    have hs : 0 < s := Real.sqrt_pos.mpr hΔ
    have hsq : s^2 = B^2-4*A*C := Real.sq_sqrt hΔ.le
    refine ⟨-2*B,B+s,4*A,-2*A,-4*A*(B^2-4*A*C),?_,?_,?_⟩
    · have he : (-2*B)*(-2*A)-(B+s)*(4*A) = -4*A*s := by ring
      rw [he]
      exact mul_ne_zero (mul_ne_zero (by norm_num) hA) hs.ne'
    · exact mul_ne_zero (mul_ne_zero (by norm_num) hA) hΔ.ne'
    · intro x y
      rw [hQ]
      change A*(-2*B*x+(B+s)*y)^2+B*(-2*B*x+(B+s)*y)*(4*A*x+-2*A*y)+
        C*(4*A*x+-2*A*y)^2 = -4*A*(B^2-4*A*C)*x*(x-y)
      linear_combination A*y^2*hsq

private def scaledTypeNPencil (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (t x y : ℝ) : BorderMatrix4 :=
  typeNBordered (typeNCore p x y) (t • typeNBottom p x y) (t*x) (t^2*y) 1
    (typeNBinary u x y) (typeNBinary v x y) (typeNBinary w x y) (typeNBinary q x y)

private theorem scaled_pencil_linear (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (t a b c d x y : ℝ) :
    scaledTypeNPencil p u v w q t (a*x+b*y) (c*x+d*y) =
      x • scaledTypeNPencil p u v w q t a c +
        y • scaledTypeNPencil p u v w q t b d := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [scaledTypeNPencil,typeNBordered,typeNCore,typeNBottom,typeNBinary] <;> ring

private theorem scaled_pencil_limit_det (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (x y : ℝ) :
    (scaledTypeNPencil p u v w q 0 x y).det = typeNP2 (typeNCore p x y)
      (typeNBinary u x y) (typeNBinary v x y) (typeNBinary w x y) (typeNBinary q x y) := by
  simp only [scaledTypeNPencil, zero_smul, zero_mul, ne_eq, OfNat.ofNat_ne_zero,
    not_false_eq_true, zero_pow]
  rw [typeN_det_expansion]
  simp [typeNP1,typeNP0,Matrix.mulVec,dotProduct,Fin.sum_univ_three]

private theorem scaled_pencil_unscale (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (t : ℝ) (ht : t ≠ 0) (x y : ℝ) :
    diagonal (![1,1,1,t⁻¹] : Fin 4 → ℝ) * scaledTypeNPencil p u v w q t x y *
      diagonal (![1,1,1,t⁻¹] : Fin 4 → ℝ) =
      typeNPencil p (t⁻¹ • u) (t⁻¹ • v) (t⁻¹ • w) (t⁻¹ • q) 1 x y := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [scaledTypeNPencil,typeNPencil,typeNBordered,typeNCore,typeNBottom,typeNBinary,
      Matrix.diagonal_mul,Matrix.mul_diagonal] <;> field_simp

private theorem leading_contraction (p : TypeNParams) (a b : Fin 2 → ℝ)
    (l m : Fin 2 → ℝ) (x y : ℝ) :
    typeNP2 (typeNCore p x y)
      (typeNBinary (a 0 • l) x y) (typeNBinary (a 1 • l) x y)
      (typeNBinary (b 0 • m) x y) (typeNBinary (b 1 • m) x y) =
      typeNBinary l x y * typeNBinary m x y *
        binaryContraction (fun i j z ↦ typeNQuadMatrix (typeNCore p z.1 z.2) i j) a b (x,y) := by
  rw [typeN_P2_contraction]
  simp [binaryContraction,typeNBinary,Matrix.mulVec,dotProduct,Fin.sum_univ_two]
  ring

private theorem typeN_quad_entries_quadratic (p : TypeNParams) (i j : Fin 2) :
    IsBinaryQuadratic (fun z ↦ typeNQuadMatrix (typeNCore p z.1 z.2) i j) := by
  intro x y
  fin_cases i <;> fin_cases j <;> simp [typeNQuadMatrix,typeNCore] <;> ring

private theorem frame_of_rank_four (A B : BorderMatrix4)
    (h : HasRankLe (![A,B] : Tensor3 ℝ 4 4 2) 4) : TypeNRealDiagonalFrame A B := by
  obtain ⟨u,v,w,hw⟩ := h
  refine ⟨Matrix.of (fun i j ↦ u j i),Matrix.of v,
    (fun i ↦ w i 0),(fun i ↦ w i 1),?_,?_⟩
  · ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal,Matrix.of_apply]
    have hh : A i j = ∑ k, u k i*v k j*w k 0 := by simpa using hw 0 i j
    rw [hh]
    apply Finset.sum_congr rfl
    intro k _
    ring
  · ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal,Matrix.of_apply]
    have hh : B i j = ∑ k, u k i*v k j*w k 1 := by simpa using hw 1 i j
    rw [hh]
    apply Finset.sum_congr rfl
    intro k _
    ring

/-- Alternative 1: four limiting simple roots persist at a finite nonzero
scale. The rescaling here is on matrices, without any closure of tensor rank. -/
theorem typeN_indefinite_contraction_hasRankLe_eight (p : TypeNParams)
    (h : ∃ a b : Fin 2 → ℝ, 0 < binaryDiscriminant
      (binaryContraction (fun i j z ↦ typeNQuadMatrix (typeNCore p z.1 z.2) i j) a b)) :
    HasRankLe (typeNTensor p) 8 := by
  obtain ⟨v₀,w₀,hd⟩ := h
  let Q := binaryContraction
    (fun i j z ↦ typeNQuadMatrix (typeNCore p z.1 z.2) i j) v₀ w₀
  have hQ : IsBinaryQuadratic Q :=
    contraction_quadratic _ (typeN_quad_entries_quadratic p) v₀ w₀
  obtain ⟨a,b,c,d,κ,hδ,hκ,hcoord⟩ := indefinite_binary_coordinates Q hQ hd
  let δ := a*d-b*c
  let l : Fin 2 → ℝ := ![(d+2*c)/δ,(-b-2*a)/δ]
  let m : Fin 2 → ℝ := ![(d+3*c)/δ,(-b-3*a)/δ]
  have hl (x y : ℝ) : typeNBinary l (a*x+b*y) (c*x+d*y) = x-2*y := by
    dsimp [typeNBinary,l,δ]
    field_simp
    ring
  have hm (x y : ℝ) : typeNBinary m (a*x+b*y) (c*x+d*y) = x-3*y := by
    dsimp [typeNBinary,m,δ]
    field_simp
    ring
  let u := v₀ 0 • l
  let v := v₀ 1 • l
  let w := w₀ 0 • m
  let q := w₀ 1 • m
  let N (t : ℝ) := scaledTypeNPencil p u v w q t a c
  let M (t : ℝ) := -scaledTypeNPencil p u v w q t b d
  have hN : Continuous N := by
    dsimp [N,scaledTypeNPencil,typeNBordered,typeNCore,typeNBottom,typeNBinary]
    fun_prop
  have hM : Continuous M := by
    dsimp [M,scaledTypeNPencil,typeNBordered,typeNCore,typeNBottom,typeNBinary]
    fun_prop
  have hlead (x y : ℝ) :
      (scaledTypeNPencil p u v w q 0 (a*x+b*y) (c*x+d*y)).det =
        κ*x*(x-y)*(x-2*y)*(x-3*y) := by
    rw [scaled_pencil_limit_det]
    change typeNP2 (typeNCore p (a*x+b*y) (c*x+d*y))
      (typeNBinary (v₀ 0 • l) _ _) (typeNBinary (v₀ 1 • l) _ _)
      (typeNBinary (w₀ 0 • m) _ _) (typeNBinary (w₀ 1 • m) _ _) = _
    rw [leading_contraction,hl,hm]
    change (x-2*y)*(x-3*y)*Q (a*x+b*y,c*x+d*y) = _
    rw [hcoord]
    ring
  have hbase (x : ℝ) : (x • N 0-M 0).det =
      κ * ∏ j : Fin 4, (x-(0+j.val)) := by
    have he : x • N 0-M 0 = scaledTypeNPencil p u v w q 0 (a*x+b*1) (c*x+d*1) := by
      dsimp [N,M]
      rw [sub_neg_eq_add]
      simpa using (scaled_pencil_linear p u v w q 0 a b c d x 1).symm
    rw [he,hlead]
    norm_num [Fin.prod_univ_four]
    ring
  have hunit : (N 0).det ≠ 0 := by
    have hh := hlead 1 0
    have he : (N 0).det = κ := by simpa [N] using hh
    exact he.trans_ne hκ
  obtain ⟨t,ht,hp⟩ := real_pencil_four_near_split N M hN hM hunit 0 κ hκ hbase
  have he₀ : (d/δ) • scaledTypeNPencil p u v w q t a c +
      (-c/δ) • scaledTypeNPencil p u v w q t b d = scaledTypeNPencil p u v w q t 1 0 := by
    rw [← scaled_pencil_linear]
    congr 1
    · rw [← mul_div_assoc,← mul_div_assoc,← add_div]
      have hr : a*d+b*(-c) = δ := by dsimp [δ]; ring
      rw [hr,div_self hδ]
    · rw [← mul_div_assoc,← mul_div_assoc,← add_div]
      have hr : c*d+d*(-c) = 0 := by ring
      rw [hr,zero_div]
  have he₁ : (-b/δ) • scaledTypeNPencil p u v w q t a c +
      (a/δ) • scaledTypeNPencil p u v w q t b d = scaledTypeNPencil p u v w q t 0 1 := by
    rw [← scaled_pencil_linear]
    congr 1
    · rw [← mul_div_assoc,← mul_div_assoc,← add_div]
      have hr : a*(-b)+b*a = 0 := by ring
      rw [hr,zero_div]
    · rw [← mul_div_assoc,← mul_div_assoc,← add_div]
      have hr : c*(-b)+d*a = δ := by dsimp [δ]; ring
      rw [hr,div_self hδ]
  have hs : HasRankLe (![scaledTypeNPencil p u v w q t 1 0,
      scaledTypeNPencil p u v w q t 0 1] : Tensor3 ℝ 4 4 2) 4 := by
    have hh := hasRankLe_slice_map (!![d/δ,c/δ; -b/δ,-a/δ]) hp
    convert hh using 1
    funext k
    fin_cases k
    · simpa [N,M,Fin.sum_univ_two,he₀,neg_div,neg_smul,smul_neg] using he₀.symm
    · simpa [N,M,Fin.sum_univ_two,he₁,neg_div,neg_smul,smul_neg] using he₁.symm
  let D : BorderMatrix4 := diagonal ![1,1,1,t⁻¹]
  have hu := hasRankLe_mul_right D (hasRankLe_mul_left D hs)
  have hp' : HasRankLe (![typeNPencil p (t⁻¹ • u) (t⁻¹ • v) (t⁻¹ • w) (t⁻¹ • q) 1 1 0,
      typeNPencil p (t⁻¹ • u) (t⁻¹ • v) (t⁻¹ • w) (t⁻¹ • q) 1 0 1] :
        Tensor3 ℝ 4 4 2) 4 := by
    convert hu using 1
    funext k
    fin_cases k <;> exact (scaled_pencil_unscale p u v w q t ht _ _).symm
  exact typeN_border_rank8 p ⟨t⁻¹ • u,t⁻¹ • v,t⁻¹ • w,t⁻¹ • q,frame_of_rank_four _ _ hp'⟩

/-- The direct compression shortcut: evaluation at a nonzero vector has image
in a fixed line, so the corresponding mode-2 contraction has rank at most one. -/
theorem compression_image_line_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4 → ℝ) (hk : k ≠ 0) (m : Fin 4 → ℝ)
    (himage : ∀ s, ∃ r : ℝ, T s *ᵥ k = r • m) : HasRankLe T 8 := by
  choose a ha using himage
  apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T k hk
  have he : (∑ j, k j • modeB T j) = Matrix.vecMulVec m a := by
    ext i s
    simp only [Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul,modeB,
      Matrix.of_apply,Matrix.vecMulVec_apply]
    calc
      (∑ j, k j*T s i j) = (T s *ᵥ k) i := by
        simp only [Matrix.mulVec,dotProduct]
        apply Finset.sum_congr rfl
        intro j _
        exact mul_comm _ _
      _ = m i*a s := by rw [ha s]; simp [mul_comm]
  rw [he]
  exact Matrix.rank_vecMulVec_le _ _

end Maxrank444.Real

