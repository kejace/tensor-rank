module

public import TensorRankCore.ForMathlib.KrawczykCert
public import TensorRankCore.Tensor3.RegularDecompositionOfZero

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore TensorRankCore.Krawczyk

/-- Recover the three factor families from the certificate's block coordinates. -/
noncomputable def rdzFactors {a b c r : ℕ}
    (x : Fin (r*a+(r*b+r*c)) → ℝ) : FactorSpace ℝ a b c r :=
  (fun t i => x (tensorInEquiv a b c r (.inl (t,i))),
   (fun t j => x (tensorInEquiv a b c r (.inr (.inl (t,j)))),
    fun t k => x (tensorInEquiv a b c r (.inr (.inr (t,k))))))

/-- Coordinate compatibility of the polynomial Jacobian and the RDZ differential. -/
theorem rdzFactors_deriv {a b c r : ℕ}
    (x d : Fin (r*a+(r*b+r*c)) → ℝ) (i : Fin a) (j : Fin b) (k : Fin c) :
    addMapDeriv (rdzFactors x) (rdzFactors d) k i j =
      (tensorPhiJac x).mulVec d (tensorOutEquiv a b c (i,j,k)) := by
  unfold Matrix.mulVec dotProduct
  rw [← Equiv.sum_comp (tensorInEquiv a b c r)]
  simp [tensorPhiJac, Fintype.sum_sum_type, Fintype.sum_prod_type,
    Finset.sum_add_distrib, rdzFactors, addMapDeriv_apply]
  simp only [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro t _
  ring

/-- A regular root in flattened coordinates is a regular decomposition of zero. -/
theorem regularZero_of_tensorPhi {a b c r : ℕ}
    (x : Fin (r*a+(r*b+r*c)) → ℝ) (hzero : tensorPhi x = 0)
    (hsurj : Function.Surjective (tensorPhiJac x).mulVecLin) :
    addMap (rdzFactors x) = 0 ∧
      Function.Surjective (addMapDeriv (rdzFactors x)) := by
  constructor
  · ext k i j
    have h := congrFun hzero (tensorOutEquiv a b c (i,j,k))
    simpa [tensorPhi, addMap, rdzFactors] using h
  · intro T
    obtain ⟨d, hd⟩ := hsurj (fun q =>
      let ijk := (tensorOutEquiv a b c).symm q
      T ijk.2.2 ijk.1 ijk.2.1)
    refine ⟨rdzFactors d, ?_⟩
    ext k i j
    rw [rdzFactors_deriv]
    have h := congrFun hd (tensorOutEquiv a b c (i,j,k))
    simpa using h

/-- The reusable RDZ conclusion over both analytic fields and every real closed field. -/
theorem maxRankLe_of_tensorPhi_regularZero {a b c r : ℕ}
    (x : Fin (r*a+(r*b+r*c)) → ℝ) (hzero : tensorPhi x = 0)
    (hsurj : Function.Surjective (tensorPhiJac x).mulVecLin) :
    MaxRankLe ℝ a b c r ∧ MaxRankLe ℂ a b c r ∧
      ∀ (R : Type) [Field R] [IsRealClosed R],
        MaxRankLe R a b c r := by
  obtain ⟨hz, hs⟩ := regularZero_of_tensorPhi x hzero hsurj
  exact ⟨maxRankLe_real_of_regularZeroDecomp _ hz hs,
    maxRankLe_complex_of_real_regularZeroDecomp _ hz hs,
    fun R _ _ => maxRankLe_realClosed_of_regularZeroDecomp R _ hz hs⟩

/-- Rational scalar data and real norm bounds needed by the sealed root engine. -/
structure RdzCertificate (a b c r : ℕ) where
  x : Fin (r*a+(r*b+r*c)) → ℝ
  rightInverse : Matrix (Fin (r*a+(r*b+r*c))) (Fin (a*(b*c))) ℝ
  ε : ℚ
  α : ℚ
  rNorm : ℚ
  C₁ : ℚ
  ρ : ℚ
  radius_pos : 0 < ρ
  inverse_nonneg : 0 ≤ rNorm
  linear_nonneg : 0 ≤ C₁
  residual_bound : ‖tensorPhi x‖ ≤ (ε : ℝ)
  defect_bound : matInfNorm (1 - tensorPhiJac x * rightInverse) ≤ (α : ℝ)
  inverse_bound : matInfNorm rightInverse ≤ (rNorm : ℝ)
  linear_bound : tensorC₁ x ≤ (C₁ : ℝ)
  contraction : α + C₁ * rNorm^2 * ρ + (3*r) * rNorm^3 * ρ^2 < 1
  inclusion : ε ≤ (1 - (α + C₁ * rNorm^2 * ρ + (3*r) * rNorm^3 * ρ^2)) * ρ

/-- A certificate supplies an exact regular real root. -/
theorem RdzCertificate.regularRoot {a b c r : ℕ} (cert : RdzCertificate a b c r) :
    ∃ x : Fin (r*a+(r*b+r*c)) → ℝ, tensorPhi x = 0 ∧
      Function.Surjective (tensorPhiJac x).mulVecLin := by
  obtain ⟨y, _, hz, hs, _⟩ := exists_root_and_surjective_rat
    tensorPhi tensorPhiJac cert.x cert.rightInverse
    cert.ε cert.α cert.rNorm cert.C₁ (3*r) cert.ρ
    cert.radius_pos cert.inverse_nonneg cert.linear_nonneg (by positivity)
    hasStrictFDerivAt_tensorPhi cert.residual_bound cert.defect_bound cert.inverse_bound
    (fun Δ _ => (tensorPhiJac_sub_le cert.x Δ).trans (by
      push_cast
      gcongr
      exact cert.linear_bound)) cert.contraction cert.inclusion
  exact ⟨_, hz, hs⟩

/-- One certificate proves the real, complex, and arbitrary real closed bounds. -/
theorem maxRankLe_of_rdzCertificate {a b c r : ℕ} (cert : RdzCertificate a b c r)
    (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe ℝ a b c r ∧ MaxRankLe ℂ a b c r ∧ MaxRankLe R a b c r := by
  obtain ⟨x, hz, hs⟩ := cert.regularRoot
  obtain ⟨hzero, hsurj⟩ := regularZero_of_tensorPhi x hz hs
  exact ⟨maxRankLe_real_of_regularZeroDecomp _ hzero hsurj,
    maxRankLe_complex_of_real_regularZeroDecomp _ hzero hsurj,
    maxRankLe_realClosed_of_regularZeroDecomp R _ hzero hsurj⟩

end MaxrankRdzAsymptotics
