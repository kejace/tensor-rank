module

public import WaringEsymm4.BorderApolarityExactHilbert
public import WaringEsymm4.BallotLeadingFamilyTheorem
public import WaringEsymm4.GeneralUpperBounds
import WaringEsymm4.EvenLowerBound

/-!
# Generalized Saturation Transfer Theorem (W21 §2, W24 §5)

For ANY degree `D` and ANY number of variables `n ≥ D`, we formalize:

1. **Regular-quadric catalecticant sum lower bound (`apolar_regular_quadric_lower_bound`,
   `even_apolar_saturated_lower_bound`, `odd_apolar_saturated_lower_bound`):**
   If `J` is a graded ideal through degree `D` with `J_D ⊆ (σ_{D, n})^⊥`, downward
   differentiation yields `J_d ⊆ (σ_{D, n})^⊥_d` for every `d ≤ D`. If `q = ∑ c_i y_i^2 ∈ Q_2`
   is regular on `S / J` through degree `M`, then for every `t ≤ min D M`,
   `H_{S/J}(t) ≥ catalecticantParitySum n D t`.
   - For even degree `D = 2k` (`k ≥ 1`, `n ≥ 2k`):
     `H_{S/J}(2k - 1) ≥ ∑_{j=0}^{k-1} h_{σ_{2k, n}}(2j + 1)`
     (giving `≥ 49` for `σ_{6, 7}` and `≥ 72` for `σ_{6, 8}`),
     `H_{S/J}(2k) ≥ ∑_{j=0}^{k} h_{σ_{2k, n}}(2j)`,
     and taking the parity matching `k` yields the full exact Waring rank `U_even n k`.
   - For odd degree `D = 2k + 1` (`n ≥ 2k + 1`):
     both parity sums equal `U_odd n (k + 1) = ∑_{j=0}^{k} Nat.choose n j`.

2. **Generalized Saturation Transfer (`generalized_saturation_transfer_all_deg`,
   `generalized_saturation_transfer_even`, `generalized_saturation_transfer_odd`,
   and the W21 §2 linear-form vanishing versions):**
   For any cutoff `N ≥ D`, let `satAt I` be the cutoff-`N` saturation of a graded ideal `I`,
   and `monomSatAt (leadingIndices (degPiece I N le_rfl))` be the cutoff-`N` saturation of its
   initial ideal. Then `leadingIndices (satAt I m) ⊆ monomSatAt (leadingIndices (I N)) m` in
   every degree `m ≤ N`. Consequently:
   - Whenever `H_{S/(in_≺(I))^{sat}}(D) ≥ H_{S/I}(D)` (in particular when a sub-ideal
     `T ≤ (in_≺(I))^{sat}` admits a linear form `ℓ` with `(S/(T, ℓ))_{D+1} = 0` and
     `H_{S/I}(D) ≤ H_{S/I}(N)`), we obtain `H_{S/J}(D) = H_{S/I}(D)` and `I_D = J_D`.
   - Downward differentiation transfers apolarity `J_d ⊆ (σ_{D, n})^⊥_d` for all `d ≤ D`.
   - Applying the regular-quadric catalecticant sum bound forces `r ≥ catalecticantParitySum n D t`,
     in particular `r ≥ 49` for `σ_{6, 7}`, `r ≥ 72` for `σ_{6, 8}`, `r ≥ U_even n k` for
     `σ_{2k, n}`, and `r ≥ U_odd n (k + 1)` for `σ_{2k+1, n}`.
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial BorderApolarity

/-- Degree-`d` homogeneous piece of a truncated graded ideal, with clean `HomogPoly n d` type. -/
abbrev degPiece {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) (hd : d ≤ N) : Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  I ⟨d, by omega⟩

/-! ### 1. Monomial, linear-form, and diagonal-quadric multiplication on `HomogPoly` -/

section HomogMul

/-- Add a degree-`k` exponent tuple to a degree-`m` exponent tuple, landing directly in
degree `d` given `m + k = d`. -/
def addExpTo {n m k d : ℕ} (h : m + k = d) (α : OrderedExp n k) (u : OrderedExp n m) :
    OrderedExp n d :=
  ⟨fun i => ⟨(u.1 i : ℕ) + (α.1 i : ℕ), by
      have hu := (u.1 i).isLt
      have hα := (α.1 i).isLt
      omega⟩, by
    change (∑ i : Fin n, ((u.1 i : ℕ) + (α.1 i : ℕ))) = d
    rw [Finset.sum_add_distrib, u.2, α.2, h]⟩

public theorem addExpTo_strictMono {n m k d : ℕ} (h : m + k = d) (α : OrderedExp n k) :
    StrictMono (addExpTo h α) := by
  intro u v huv
  change toLex (fun i => (u.1 i : ℕ)) < toLex (fun i => (v.1 i : ℕ)) at huv
  change toLex (fun i => (u.1 i : ℕ) + (α.1 i : ℕ)) <
    toLex (fun i => (v.1 i : ℕ) + (α.1 i : ℕ))
  exact add_lt_add_left huv (toLex (fun i => (α.1 i : ℕ)))

/-- Multiplication by a monomial `α` of degree `k` on homogeneous coefficient vectors. -/
noncomputable def mulMonomialTo {n m k d : ℕ} (h : m + k = d) (α : OrderedExp n k) :
    HomogPoly (K := ℂ) n m →ₗ[ℂ] HomogPoly (K := ℂ) n d := by
  classical
  exact {
    toFun := fun p v => ∑ u, if addExpTo h α u = v then p u else 0
    map_add' := by
      intro p q; funext v
      simp only [Pi.add_apply, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun u _ => ?_
      split_ifs <;> simp
    map_smul' := by
      intro c p; funext v
      simp [Finset.mul_sum, mul_ite] }

public theorem mulMonomialTo_image {n m k d : ℕ} (h : m + k = d) (α : OrderedExp n k)
    (p : HomogPoly (K := ℂ) n m) (u : OrderedExp n m) :
    mulMonomialTo h α p (addExpTo h α u) = p u := by
  classical
  simp [mulMonomialTo, (addExpTo_strictMono h α).injective.eq_iff]

/-- Leading indices are preserved by multiplication by any monomial. -/
public theorem leadingIndices_mulMonomialTo {n m k d : ℕ} (h : m + k = d) (α : OrderedExp n k)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n m))
    (V : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hUV : ∀ p ∈ U, mulMonomialTo h α p ∈ V)
    {u : OrderedExp n m} (hu : u ∈ leadingIndices U) :
    addExpTo h α u ∈ leadingIndices V := by
  classical
  obtain ⟨p, hp, hpu, hmax⟩ := (mem_leadingIndices U u).mp hu
  refine (mem_leadingIndices V _).mpr
    ⟨mulMonomialTo h α p, hUV p hp, by simpa only [mulMonomialTo_image] using hpu, ?_⟩
  intro v hv
  change (∑ w, if addExpTo h α w = v then p w else 0) = 0
  refine Finset.sum_eq_zero fun w _ => ?_
  split_ifs with hwv
  · exact hmax w ((addExpTo_strictMono h α).lt_iff_lt.mp (hwv.symm ▸ hv))
  · rfl

private theorem mulMonomialTo_zero {n m : ℕ} (α : OrderedExp n 0)
    (p : HomogPoly (K := ℂ) n m) :
    mulMonomialTo (Nat.add_zero m) α p = p := by
  have hz (u : OrderedExp n m) : addExpTo (Nat.add_zero m) α u = u := by
    apply Subtype.ext; funext j; apply Fin.ext
    simp [addExpTo]
  funext u
  simpa only [hz] using mulMonomialTo_image (Nat.add_zero m) α p u

private theorem addExpTo_mulExponent {n m k d : ℕ} (h₁ : m + k = d) (h₂ : m + (k + 1) = d + 1)
    (i : Fin n) (α : OrderedExp n k) (u : OrderedExp n m) :
    addExpTo h₂ (mulExponent i α) u = mulExponent i (addExpTo h₁ α u) := by
  apply Subtype.ext; funext j; apply Fin.ext
  change (u.1 j : ℕ) + ((α.1 j : ℕ) + if j = i then 1 else 0) =
    (u.1 j : ℕ) + (α.1 j : ℕ) + if j = i then 1 else 0
  omega

private theorem mulMonomialTo_mulExponent {n m k d : ℕ}
    (h₁ : m + k = d) (h₂ : m + (k + 1) = d + 1)
    (i : Fin n) (α : OrderedExp n k) (p : HomogPoly (K := ℂ) n m) :
    mulMonomialTo h₂ (mulExponent i α) p = mulCoordinate i (mulMonomialTo h₁ α p) := by
  classical
  funext v
  simp only [mulMonomialTo, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) :
      (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [← ite_and]
  rw [Finset.sum_eq_single (addExpTo h₁ α u)]
  · simp [addExpTo_mulExponent h₁ h₂]
  · intro w _ hw; simp [Ne.symm hw]
  · simp

private theorem addExpTo_mulCoordinate {n m k d : ℕ}
    (h₁ : (m + 1) + k = d) (h₂ : m + (k + 1) = d)
    (i : Fin n) (α : OrderedExp n k) (u : OrderedExp n m) :
    addExpTo h₁ α (mulExponent i u) = addExpTo h₂ (mulExponent i α) u := by
  apply Subtype.ext; funext j; apply Fin.ext
  change ((u.1 j : ℕ) + if j = i then 1 else 0) + (α.1 j : ℕ) =
    (u.1 j : ℕ) + ((α.1 j : ℕ) + if j = i then 1 else 0)
  omega

private theorem mulMonomialTo_mulCoordinate {n m k d : ℕ}
    (h₁ : (m + 1) + k = d) (h₂ : m + (k + 1) = d)
    (i : Fin n) (α : OrderedExp n k) (p : HomogPoly (K := ℂ) n m) :
    mulMonomialTo h₁ α (mulCoordinate i p) = mulMonomialTo h₂ (mulExponent i α) p := by
  classical
  funext v
  simp only [mulMonomialTo, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) :
      (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [← ite_and]
  rw [Finset.sum_eq_single (mulExponent i u)]
  · simp [addExpTo_mulCoordinate h₁ h₂]
  · intro w _ hw; simp [Ne.symm hw]
  · simp

private theorem exponent_pred {n q : ℕ} (β : OrderedExp n (q + 1)) :
    ∃ (i : Fin n) (γ : OrderedExp n q), mulExponent i γ = β := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, 1 ≤ (β.1 i : ℕ) := by
    by_contra h
    have hz : ∀ i, (β.1 i : ℕ) = 0 := by intro i; have := not_exists.mp h i; omega
    have hd := β.2; simp only [hz, Finset.sum_const_zero] at hd; omega
  have hd : (∑ j, ((β.1 j : ℕ) - if j = i then 1 else 0)) = q := by
    rw [Finset.sum_tsub_distrib _ (by intro j _; split_ifs with hj; subst j; exact hi; omega)]
    simp [β.2]
  let γ : OrderedExp n q := ⟨fun j => ⟨(β.1 j : ℕ) - if j = i then 1 else 0, by
    have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
      Nat.zero_le ((β.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ j)
    rw [hd] at this; omega⟩, hd⟩
  refine ⟨i, γ, ?_⟩
  apply Subtype.ext; funext j; apply Fin.ext
  change (β.1 j : ℕ) - (if j = i then 1 else 0) + (if j = i then 1 else 0) = _
  split_ifs with hj
  · subst j; omega
  · omega

private theorem mulCoordinate_commute {n m : ℕ} (i j : Fin n) (p : HomogPoly (K := ℂ) n m) :
    mulCoordinate i (mulCoordinate j p) = mulCoordinate j (mulCoordinate i p) := by
  classical
  have he (u : OrderedExp n m) : mulExponent i (mulExponent j u) = mulExponent j (mulExponent i u) := by
    apply Subtype.ext; funext t; apply Fin.ext; simp only [mulExponent]; omega
  funext v
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) :
      (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]
  rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [← ite_and]
  rw [Finset.sum_eq_single (mulExponent j u), Finset.sum_eq_single (mulExponent i u)]
  · simp [he]
  · intro b _ hb; simp [Ne.symm hb]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp

public theorem mulMonomialTo_mem_of_isGradedIdeal {n N m k d : ℕ}
    {I : (j : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n j.val)}
    (hI : IsGradedIdeal I) (h : m + k = d) (hd : d ≤ N)
    (α : OrderedExp n k) {p : HomogPoly (K := ℂ) n m} (hp : p ∈ degPiece I m (by omega)) :
    mulMonomialTo h α p ∈ degPiece I d hd := by
  induction k generalizing d with
  | zero =>
    have hmd : m = d := by omega
    subst hmd
    simpa only [mulMonomialTo_zero] using hp
  | succ k ih =>
    obtain ⟨i, γ, rfl⟩ := exponent_pred α
    have hd' : d = (m + k) + 1 := by omega
    subst hd'
    rw [mulMonomialTo_mulExponent rfl rfl]
    exact hI ⟨m + k, by omega⟩ (by dsimp; omega) i _ (ih rfl (by omega) γ hp)

/-- Multiplication by a linear form `∑ i, c i * y_i` on homogeneous polynomials. -/
noncomputable def mulLinear {n m : ℕ} (c : Fin n → ℂ) :
    HomogPoly (K := ℂ) n m →ₗ[ℂ] HomogPoly (K := ℂ) n (m + 1) :=
  ∑ i : Fin n, c i • mulCoordinate (K := ℂ) (n := n) (m := m) i

public theorem mulLinear_mem_of_isGradedIdeal {n N m : ℕ}
    {W : (j : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n j.val)}
    (hW : IsGradedIdeal W) (hm : m + 1 ≤ N) (c : Fin n → ℂ)
    {p : HomogPoly (K := ℂ) n m} (hp : p ∈ degPiece W m (by omega)) :
    mulLinear c p ∈ degPiece W (m + 1) hm := by
  simp only [mulLinear, LinearMap.sum_apply, LinearMap.smul_apply]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hW ⟨m, by omega⟩ hm i p hp)

private theorem mulCoordinate_mulLinear_comm {n m : ℕ} (i : Fin n) (c : Fin n → ℂ)
    (p : HomogPoly (K := ℂ) n m) :
    mulCoordinate i (mulLinear c p) = mulLinear c (mulCoordinate i p) := by
  simp only [mulLinear, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [mulCoordinate_commute]

/-- Multiplication by a diagonal quadric `q = ∑ i, c i * y_i^2` on homogeneous polynomials. -/
noncomputable def mulDiagQuadric {n m : ℕ} (c : Fin n → ℂ) :
    HomogPoly (K := ℂ) n m →ₗ[ℂ] HomogPoly (K := ℂ) n (m + 2) :=
  ∑ i : Fin n, c i • ((mulCoordinate (K := ℂ) (n := n) (m := m + 1) i).comp
    (mulCoordinate (K := ℂ) (n := n) (m := m) i))

private theorem mulCoordinate_sq_mem_Q {n m : ℕ} (i : Fin n) (p : HomogPoly (K := ℂ) n m) :
    mulCoordinate i (mulCoordinate i p) ∈ Q (K := ℂ) n (m + 2) := by
  classical
  intro v hv
  have hsf : isSquarefreeExp v := by
    simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not] using hv
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  refine Finset.sum_eq_zero fun u _ => ?_
  split_ifs with huv
  · refine Finset.sum_eq_zero fun w _ => ?_
    split_ifs with hwu
    · exfalso
      have hvi := hsf i
      have h1 := congrArg (fun x : OrderedExp n (m + 2) => (x.1 i : ℕ)) huv
      have h2 := congrArg (fun x : OrderedExp n (m + 1) => (x.1 i : ℕ)) hwu
      simp only [mulExponent, ite_true] at h1 h2
      omega
    · rfl
  · rfl

public theorem mulDiagQuadric_mem_Q {n m : ℕ} (c : Fin n → ℂ) (p : HomogPoly (K := ℂ) n m) :
    mulDiagQuadric c p ∈ Q (K := ℂ) n (m + 2) := by
  simp only [mulDiagQuadric, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (mulCoordinate_sq_mem_Q i p)

/-- Regularity (nonzerodivisor property) of a diagonal quadric `q = ∑ c_i y_i^2` on `S / J`
in all degrees `m` with `m + 2 ≤ M`. -/
def IsRegularQuadric {n N : ℕ}
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (M : ℕ) (c : Fin n → ℂ) : Prop :=
  ∀ (m : ℕ) (hm : m + 2 ≤ M) (hN : m + 2 ≤ N) (p : HomogPoly (K := ℂ) n m),
    mulDiagQuadric c p ∈ degPiece J (m + 2) hN → p ∈ degPiece J m (by omega)

/-- Finite-support diagonal-quadric avoidance: if `J` is a finite intersection of graded ideals
each supported at a nonzero point `a j`, there exists a single diagonal quadric regular on `S / J`. -/
public theorem exists_regular_diagQuadric_of_finite_support {n N M s : ℕ}
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (Qs : Fin s → (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : ∀ m, J m = ⨅ j : Fin s, Qs j m)
    (a : Fin s → Fin n → ℂ) (ha : ∀ j, ∃ i, a j i ≠ 0)
    (hreg : ∀ (j : Fin s) (c : Fin n → ℂ),
      (∑ i : Fin n, a j i ^ 2 * c i) ≠ 0 → IsRegularQuadric (Qs j) M c) :
    ∃ c : Fin n → ℂ, IsRegularQuadric J M c := by
  obtain ⟨c, hc⟩ := avoiding_squares a ha
  refine ⟨c, fun m hm hN p hp => ?_⟩
  change p ∈ J ⟨m, by omega⟩
  change mulDiagQuadric c p ∈ J ⟨m + 2, by omega⟩ at hp
  rw [hJ, Submodule.mem_iInf] at hp ⊢
  exact fun j => hreg j c (hc j) m hm hN p (hp j)

end HomogMul

/-! ### 2. Exact quotient-dimension identity and catalecticant ranks of `σ_{D, n}` -/

/-- Exact dimension identity for a linear map `f : V → W` and a submodule `T ≤ W`:
`dim(V / f⁻¹(T)) + dim(W / (T + range f)) = dim(W / T)`. -/
public theorem finrank_quotient_eq_comap_add_sup
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (f : V →ₗ[ℂ] W) (T : Submodule ℂ W) :
    Module.finrank ℂ (V ⧸ T.comap f) +
      Module.finrank ℂ (W ⧸ (T ⊔ LinearMap.range f)) =
    Module.finrank ℂ (W ⧸ T) := by
  let g : V →ₗ[ℂ] (W ⧸ T) := T.mkQ.comp f
  have hker : LinearMap.ker g = T.comap f := by
    ext v; simp [g, Submodule.Quotient.mk_eq_zero]
  have hq : Module.finrank ℂ (V ⧸ T.comap f) = Module.finrank ℂ (LinearMap.range g) := by
    rw [← hker]
    exact LinearEquiv.finrank_eq g.quotKerEquivRange
  let S := T ⊔ LinearMap.range f
  have hTS : T ≤ S := le_sup_left
  have hdom := (T.mkQ.domRestrict S).finrank_range_add_finrank_ker
  rw [LinearMap.range_domRestrict] at hdom
  have hker_dom : LinearMap.ker (T.mkQ.domRestrict S) = T.comap S.subtype := by
    ext ⟨w, hw⟩; simp [Submodule.Quotient.mk_eq_zero]
  rw [hker_dom, (Submodule.comapSubtypeEquivOfLe hTS).finrank_eq] at hdom
  have hT := T.finrank_quotient_add_finrank
  have hS := S.finrank_quotient_add_finrank
  have hmap : LinearMap.range g = S.map T.mkQ := by
    ext x
    simp only [g, S, LinearMap.mem_range, LinearMap.comp_apply, Submodule.mem_map,
      Submodule.mem_sup]
    constructor
    · rintro ⟨v, rfl⟩
      exact ⟨f v, ⟨0, T.zero_mem, f v, ⟨v, rfl⟩, zero_add _⟩, rfl⟩
    · rintro ⟨_, ⟨t, ht, _, ⟨v, rfl⟩, rfl⟩, rfl⟩
      exact ⟨v, by simp [ht]⟩
  dsimp only [S] at hS hdom hmap
  rw [hq, hmap]
  omega

/-- Regularity step: if `T ⊔ range f ≤ P` and `T.comap f ≤ S`, then
`dim(V / S) + dim(W / P) ≤ dim(W / T)`. -/
public theorem quotient_step_of_sup_le
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (f : V →ₗ[ℂ] W) (S : Submodule ℂ V) (T P : Submodule ℂ W)
    (hP : T ⊔ LinearMap.range f ≤ P) (hS : T.comap f ≤ S) :
    Module.finrank ℂ (V ⧸ S) + Module.finrank ℂ (W ⧸ P) ≤
      Module.finrank ℂ (W ⧸ T) := by
  have heq := finrank_quotient_eq_comap_add_sup f T
  have h1 : Module.finrank ℂ (V ⧸ S) ≤ Module.finrank ℂ (V ⧸ T.comap f) := by
    have hs := S.finrank_quotient_add_finrank
    have hc := (T.comap f).finrank_quotient_add_finrank
    have hm := Submodule.finrank_mono hS
    omega
  have h2 : Module.finrank ℂ (W ⧸ P) ≤ Module.finrank ℂ (W ⧸ (T ⊔ LinearMap.range f)) := by
    have hp := P.finrank_quotient_add_finrank
    have hu := (T ⊔ LinearMap.range f).finrank_quotient_add_finrank
    have hm := Submodule.finrank_mono hP
    omega
  omega

/-- Surjection step: if `T ⊔ range f = ⊤` and `S ≤ T.comap f`, then
`dim(W / T) ≤ dim(V / S)`. -/
public theorem quotient_le_of_sup_eq_top
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (f : V →ₗ[ℂ] W) (S : Submodule ℂ V) (T : Submodule ℂ W)
    (htop : T ⊔ LinearMap.range f = ⊤) (hS : S ≤ T.comap f) :
    Module.finrank ℂ (W ⧸ T) ≤ Module.finrank ℂ (V ⧸ S) := by
  have heq := finrank_quotient_eq_comap_add_sup f T
  rw [htop] at heq
  have hzero : Module.finrank ℂ (W ⧸ (⊤ : Submodule ℂ W)) = 0 := by
    have := (⊤ : Submodule ℂ W).finrank_quotient_add_finrank
    rw [finrank_top] at this
    omega
  rw [hzero, add_zero] at heq
  have h1 : Module.finrank ℂ (V ⧸ T.comap f) ≤ Module.finrank ℂ (V ⧸ S) := by
    have hs := S.finrank_quotient_add_finrank
    have hc := (T.comap f).finrank_quotient_add_finrank
    have hm := Submodule.finrank_mono hS
    omega
  omega

/-- Catalecticant rank `h_{σ_{D, n}}(d) = C(n, min(d, D - d))` of `σ_{D, n}` in degree `d ≤ D ≤ n`. -/
def catalecticantRankEsymm (n D d : ℕ) : ℕ :=
  Nat.choose n (min d (D - d))

/-- Parity-step sum of catalecticant ranks of `σ_{D, n}` up to degree `t`:
`∑_{j ≥ 0, t - 2j ≥ 0} h_{σ_{D, n}}(t - 2j)`. -/
def catalecticantParitySum (n D : ℕ) : ℕ → ℕ
  | 0 => catalecticantRankEsymm n D 0
  | 1 => catalecticantRankEsymm n D 1
  | t + 2 => catalecticantRankEsymm n D (t + 2) + catalecticantParitySum n D t

/-- Squarefree exponent tuple associated to a `d`-subset `S` of `Fin n`. -/
def sfExp {n d : ℕ} (S : KSub n d) : OrderedExp n d :=
  ⟨fun i => ⟨if i ∈ S.1 then 1 else 0, by
    split_ifs with hi
    · have := Finset.card_pos.mpr ⟨i, hi⟩; rw [S.2] at this; omega
    · omega⟩, by simp [S.2]⟩

section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private theorem esymm_entry {n D m q : ℕ} (hmq : m + q = D)
    (α : OrderedExp n m) (β : OrderedExp n q) :
    (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
      (esymm (Fin n) ℂ D).coeff (expDegToFinsupp α + expDegToFinsupp β) =
    if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = D := by
    rw [Finset.sum_add_distrib, α.2, β.2, hmq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]
  by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 := by
      refine Finset.prod_eq_one fun i _ => ?_
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
end

/-- Squarefree contraction test matrix for `σ_{D, n}` in degrees `(d, t)`. -/
noncomputable def esymmTestMatrix (n D d t : ℕ) :
    Matrix (KSub n t) (OrderedExp n d) ℂ :=
  fun U α => (∏ i, (((α.1 i : ℕ) + ((sfExp U).1 i : ℕ)).factorial : ℂ)) *
    (esymm (Fin n) ℂ D).coeff (expDegToFinsupp α + expDegToFinsupp (sfExp U))

/-- Degree-`d` homogeneous polynomials annihilating `σ_{D, n}` against all degree-`t` squarefree
monomials. -/
noncomputable def esymmApolarTests (n D d t : ℕ) : Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  (esymmTestMatrix n D d t).mulVecLin.ker

private theorem mem_esymmApolarTests {n D d t : ℕ} (p : HomogPoly (K := ℂ) n d) :
    p ∈ esymmApolarTests n D d t ↔
      ∀ U : KSub n t, apolarPair p (esymm (Fin n) ℂ D) (sfExp U) = 0 := by
  constructor
  · intro hp U
    have hh := congrFun (show (esymmTestMatrix n D d t).mulVecLin p = 0 from hp) U
    change (∑ α : OrderedExp n d, esymmTestMatrix n D d t U α * p α) = 0 at hh
    unfold apolarPair
    convert hh using 1
    refine Finset.sum_congr (by ext α; simp) fun α _ => mul_comm _ _
  · intro hp
    ext U
    have hh := hp U
    unfold apolarPair at hh
    change (∑ α : OrderedExp n d, esymmTestMatrix n D d t U α * p α) = 0
    convert hh using 1
    refine Finset.sum_congr (by ext α; simp) fun α _ => mul_comm _ _

private theorem Q_le_esymmApolarTests {n D d t : ℕ} (hdt : d + t = D) :
    Q (K := ℂ) n d ≤ esymmApolarTests n D d t := by
  classical
  intro p hp
  rw [mem_esymmApolarTests]
  intro U
  unfold apolarPair
  refine Finset.sum_eq_zero fun α _ => ?_
  rw [esymm_entry hdt]
  split_ifs with h
  · have hs : isSquarefreeExp α := fun i => by have := h i; omega
    have hn : α ∉ Q_monoms n d := by simp [Q_monoms, hs]
    simp [hp α hn]
  · simp

private theorem esymmTestMatrix_submatrix {n D d t : ℕ} (hdt : d + t = D) :
    (esymmTestMatrix n D d t).submatrix id sfExp = squarefreeDisjointMatrix n d t := by
  classical
  ext U S
  change esymmTestMatrix n D d t U (sfExp S) = if Disjoint S.1 U.1 then 1 else 0
  rw [show esymmTestMatrix n D d t U (sfExp S) =
      if ∀ i, ((sfExp S).1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1 then 1 else 0 from
        esymm_entry hdt _ _]
  congr 1
  apply propext
  rw [Finset.disjoint_left]
  simp only [sfExp]
  constructor
  · intro h i hi hui; have := h i; simp [hi, hui] at this
  · intro h i; by_cases hi : i ∈ S.1 <;> by_cases hui : i ∈ U.1 <;> simp_all

public theorem esymmApolarTests_codim {n D d t : ℕ} (hdt : d + t = D) (hn : D ≤ n) :
    catalecticantRankEsymm n D d ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ esymmApolarTests n D d t) := by
  classical
  have ht : D - d = t := by omega
  unfold catalecticantRankEsymm
  rw [ht]
  have hr : (squarefreeDisjointMatrix n d t).rank ≤ (esymmTestMatrix n D d t).rank := by
    rw [← esymmTestMatrix_submatrix hdt]
    exact Matrix.rank_submatrix_le _ _ _
  have hq : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ esymmApolarTests n D d t) =
      (esymmTestMatrix n D d t).rank :=
    LinearEquiv.finrank_eq (esymmTestMatrix n D d t).mulVecLin.quotKerEquivRange
  rw [hq]
  by_cases htd : t ≤ d
  · rw [Nat.min_eq_right htd, ← squarefreeDisjointMatrix_rank htd (by omega)]
    exact hr
  · have he : (squarefreeDisjointMatrix n d t).transpose = squarefreeDisjointMatrix n t d := by
      ext S U; simp [squarefreeDisjointMatrix, disjoint_comm]
    have hh := squarefreeDisjointMatrix_rank (n := n) (d := t) (t := d) (by omega) (by omega)
    rw [← he, Matrix.rank_transpose] at hh
    rw [Nat.min_eq_left (by omega), ← hh]
    exact hr

/-! ### 3. Closed-form binomial identities for `catalecticantParitySum` -/

public theorem catalecticantParitySum_two_mul_add_one (n D : ℕ) :
    ∀ m : ℕ, catalecticantParitySum n D (2 * m + 1) =
      ∑ j ∈ Finset.range (m + 1), catalecticantRankEsymm n D (2 * j + 1)
  | 0 => by simp [catalecticantParitySum]
  | m + 1 => by
      rw [show 2 * (m + 1) + 1 = (2 * m + 1) + 2 by omega, catalecticantParitySum,
        catalecticantParitySum_two_mul_add_one n D m]
      conv_rhs => rw [Finset.sum_range_succ]
      rw [add_comm]
      rfl

public theorem catalecticantParitySum_two_mul (n D : ℕ) :
    ∀ m : ℕ, catalecticantParitySum n D (2 * m) =
      ∑ j ∈ Finset.range (m + 1), catalecticantRankEsymm n D (2 * j)
  | 0 => by simp [catalecticantParitySum]
  | m + 1 => by
      rw [show 2 * (m + 1) = 2 * m + 2 by omega, catalecticantParitySum,
        catalecticantParitySum_two_mul n D m]
      conv_rhs => rw [Finset.sum_range_succ]
      rw [add_comm]
      rfl

public theorem catalecticantParitySum_even_odd (n k : ℕ) (hk : 1 ≤ k) :
    catalecticantParitySum n (2 * k) (2 * k - 1) =
      ∑ j ∈ Finset.range k, catalecticantRankEsymm n (2 * k) (2 * j + 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  simpa [show 2 * (m + 1) - 1 = 2 * m + 1 by omega] using
    catalecticantParitySum_two_mul_add_one n (2 * (m + 1)) m

/-- For odd degree `D = 2k + 1`, the even-parity catalecticant sum equals `U_odd n (k + 1)`. -/
public theorem catalecticantParitySum_odd_even_eq_U_odd (n k : ℕ) :
    catalecticantParitySum n (2 * k + 1) (2 * k) = U_odd n (k + 1) := by
  rw [catalecticantParitySum_two_mul]
  unfold U_odd catalecticantRankEsymm
  refine Finset.sum_nbij'
    (fun j => min (2 * j) (2 * k + 1 - 2 * j))
    (fun m => if m % 2 = 0 then m / 2 else (2 * k + 1 - m) / 2)
    ?_ ?_ ?_ ?_ ?_
  · intro j hj; rw [Finset.mem_range] at hj ⊢; omega
  · intro m hm; rw [Finset.mem_range] at hm ⊢; split_ifs <;> omega
  · intro j hj
    rw [Finset.mem_range] at hj
    by_cases h : 2 * j ≤ 2 * k + 1 - 2 * j
    · rw [Nat.min_eq_left h]; split_ifs <;> omega
    · rw [Nat.min_eq_right (by omega)]; split_ifs <;> omega
  · intro m hm; rw [Finset.mem_range] at hm; split_ifs <;> omega
  · intro j _; rfl

/-- For odd degree `D = 2k + 1`, the odd-parity catalecticant sum also equals `U_odd n (k + 1)`. -/
public theorem catalecticantParitySum_odd_odd_eq_U_odd (n k : ℕ) :
    catalecticantParitySum n (2 * k + 1) (2 * k + 1) = U_odd n (k + 1) := by
  rw [catalecticantParitySum_two_mul_add_one]
  unfold U_odd catalecticantRankEsymm
  refine Finset.sum_nbij'
    (fun j => min (2 * j + 1) (2 * k + 1 - (2 * j + 1)))
    (fun m => if m % 2 = 1 then m / 2 else (2 * k - m) / 2)
    ?_ ?_ ?_ ?_ ?_
  · intro j hj; rw [Finset.mem_range] at hj ⊢; omega
  · intro m hm; rw [Finset.mem_range] at hm ⊢; split_ifs <;> omega
  · intro j hj
    rw [Finset.mem_range] at hj
    by_cases h : 2 * j + 1 ≤ 2 * k + 1 - (2 * j + 1)
    · rw [Nat.min_eq_left h]; split_ifs <;> omega
    · rw [Nat.min_eq_right (by omega)]; split_ifs <;> omega
  · intro m hm; rw [Finset.mem_range] at hm; split_ifs <;> omega
  · intro j _; rfl

private theorem sum_range_choose_odd (n : ℕ) :
    ∀ m : ℕ, 1 ≤ m →
      (∑ j ∈ Finset.range m, Nat.choose n (2 * j + 1)) = parityBinomSum n (2 * m - 1)
  | 0, hm => by omega
  | 1, _ => by simp [parityBinomSum]
  | m + 2, _ => by
      rw [Finset.sum_range_succ, sum_range_choose_odd n (m + 1) (by omega)]
      rw [show 2 * (m + 2) - 1 = (2 * (m + 1) - 1) + 2 by omega, parityBinomSum]
      have he : 2 * (m + 1) - 1 + 2 = 2 * (m + 1) + 1 := by omega
      rw [he, add_comm]

private theorem sum_range_choose_even (n : ℕ) :
    ∀ m : ℕ, 1 ≤ m →
      (∑ j ∈ Finset.range m, Nat.choose n (2 * j)) = parityBinomSum n (2 * m - 2)
  | 0, hm => by omega
  | 1, _ => by simp [parityBinomSum]
  | m + 2, _ => by
      rw [Finset.sum_range_succ, sum_range_choose_even n (m + 1) (by omega)]
      rw [show 2 * (m + 2) - 2 = (2 * (m + 1) - 2) + 2 by omega, parityBinomSum]
      have he : 2 * (m + 1) - 2 + 2 = 2 * (m + 1) := by omega
      rw [he, add_comm]

private theorem sum_symm_range (f : ℕ → ℕ) (m : ℕ)
    (hsym : ∀ j < m, f (2 * m - j) = f j) :
    (∑ j ∈ Finset.range (2 * m + 1), f j) =
      f m + 2 * ∑ j ∈ Finset.range m, f j := by
  have h1 : (∑ j ∈ Finset.range (2 * m + 1), f j) =
      (∑ j ∈ Finset.range (m + 1), f j) + ∑ j ∈ Finset.range m, f (m + 1 + j) := by
    rw [show 2 * m + 1 = (m + 1) + m by omega, Finset.sum_range_add]
  have h2 : (∑ j ∈ Finset.range m, f (m + 1 + j)) = ∑ j ∈ Finset.range m, f j := by
    refine Finset.sum_nbij' (fun j => m - 1 - j) (fun j => m - 1 - j) ?_ ?_ ?_ ?_ ?_
    · intro j hj; rw [Finset.mem_range] at hj ⊢; omega
    · intro j hj; rw [Finset.mem_range] at hj ⊢; omega
    · intro j hj; rw [Finset.mem_range] at hj; omega
    · intro j hj; rw [Finset.mem_range] at hj; omega
    · intro j hj
      rw [Finset.mem_range] at hj
      have hidx : m + 1 + j = 2 * m - (m - 1 - j) := by omega
      rw [hidx, hsym _ (by omega)]
  rw [h1, h2, Finset.sum_range_succ]
  omega

/-- For even degree `D = 2k` with odd `k`, the odd-parity catalecticant sum equals `U_even n k`. -/
public theorem catalecticantParitySum_even_odd_eq_U_even {n k : ℕ}
    (hk : 1 ≤ k) (hodd : k % 2 = 1) (hn : 1 ≤ n) :
    catalecticantParitySum n (2 * k) (2 * k - 1) = U_even n k := by
  obtain ⟨m, rfl⟩ : ∃ m, k = 2 * m + 1 := ⟨k / 2, by omega⟩
  rw [catalecticantParitySum_even_odd n (2 * m + 1) (by omega)]
  have hsym := sum_symm_range (fun j => catalecticantRankEsymm n (2 * (2 * m + 1)) (2 * j + 1)) m
    (fun j hj => by unfold catalecticantRankEsymm; congr 1; omega)
  rw [hsym]
  have hmid : catalecticantRankEsymm n (2 * (2 * m + 1)) (2 * m + 1) = Nat.choose n (2 * m + 1) := by
    unfold catalecticantRankEsymm; congr 1; omega
  have hlow : (∑ j ∈ Finset.range m, catalecticantRankEsymm n (2 * (2 * m + 1)) (2 * j + 1)) =
      ∑ j ∈ Finset.range m, Nat.choose n (2 * j + 1) := by
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.mem_range] at hj
    unfold catalecticantRankEsymm; congr 1; omega
  rw [hmid, hlow]
  cases m with
  | zero => simp [U_even, U_odd]; omega
  | succ m =>
    rw [sum_range_choose_odd n (m + 1) (by omega),
      ← evenEsymmRank_eq_U_even hn (by omega),
      evenEsymmRank_eq_choose_add_two_mul_parity (by omega) hn]
    have he : 2 * (m + 1) - 1 = 2 * (m + 1) + 1 - 2 := by omega
    rw [he]

/-- For even degree `D = 2k` with even `k ≥ 2`, the even-parity catalecticant sum equals `U_even n k`. -/
public theorem catalecticantParitySum_even_even_eq_U_even {n k : ℕ}
    (hk : 1 ≤ k) (heven : k % 2 = 0) (hn : 1 ≤ n) :
    catalecticantParitySum n (2 * k) (2 * k) = U_even n k := by
  obtain ⟨m, rfl⟩ : ∃ m, k = 2 * m := ⟨k / 2, by omega⟩
  have hm : 1 ≤ m := by omega
  rw [catalecticantParitySum_two_mul]
  have hsym := sum_symm_range (fun j => catalecticantRankEsymm n (2 * (2 * m)) (2 * j)) m
    (fun j hj => by unfold catalecticantRankEsymm; congr 1; omega)
  rw [hsym]
  have hmid : catalecticantRankEsymm n (2 * (2 * m)) (2 * m) = Nat.choose n (2 * m) := by
    unfold catalecticantRankEsymm; congr 1; omega
  have hlow : (∑ j ∈ Finset.range m, catalecticantRankEsymm n (2 * (2 * m)) (2 * j)) =
      ∑ j ∈ Finset.range m, Nat.choose n (2 * j) := by
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.mem_range] at hj
    unfold catalecticantRankEsymm; congr 1; omega
  rw [hmid, hlow, sum_range_choose_even n m hm, ← evenEsymmRank_eq_U_even hn (by omega),
    evenEsymmRank_eq_choose_add_two_mul_parity (by omega) hn]

/-! ### 4. Downward apolarity and regular-quadric catalecticant sum bounds -/

private theorem apolarPair_mulCoordinate {n m q : ℕ} (i : Fin n)
    (p : HomogPoly (K := ℂ) n m) (F : MvPolynomial (Fin n) ℂ) (β : OrderedExp n q) :
    apolarPair (mulCoordinate i p) F β = apolarPair p F (mulExponent i β) := by
  classical
  simp only [apolarPair, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_mul,
    ite_mul, zero_mul]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  refine Finset.sum_congr rfl fun α _ => ?_
  have he : expDegToFinsupp (mulExponent i α) + expDegToFinsupp β =
      expDegToFinsupp α + expDegToFinsupp (mulExponent i β) := by
    ext j
    change ((α.1 j : ℕ) + if j = i then 1 else 0) + (β.1 j : ℕ) =
      (α.1 j : ℕ) + ((β.1 j : ℕ) + if j = i then 1 else 0)
    omega
  rw [he]
  congr 2
  refine Finset.prod_congr rfl fun j _ => ?_
  congr 2
  simp only [mulExponent]
  omega

/-- Downward differentiation: if a graded ideal `J` annihilates `F` in degree `D`, then it
annihilates `F` in every degree `m ≤ D`. -/
public theorem apolar_all_of_top_degree {n D N : ℕ} (hDN : D ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (F : MvPolynomial (Fin n) ℂ)
    (htop : ∀ p ∈ degPiece J D hDN, ∀ β : OrderedExp n 0, apolarPair p F β = 0)
    (m : Fin (N + 1)) (hm : m.val ≤ D) (p : HomogPoly (K := ℂ) n m.val) (hp : p ∈ J m)
    (β : OrderedExp n (D - m.val)) : apolarPair p F β = 0 := by
  have aux : ∀ q d (hd : d ≤ D) (_hdq : d + q = D)
      (p : HomogPoly (K := ℂ) n d), p ∈ degPiece J d (by omega) →
      ∀ β : OrderedExp n q, apolarPair p F β = 0 := by
    intro q
    induction q with
    | zero =>
      intro d hd hdq p hp β
      have he : d = D := by omega
      subst d
      exact htop p hp β
    | succ q ih =>
      intro d hd hdq p hp β
      obtain ⟨i, γ, rfl⟩ := exponent_pred β
      have hmul := hJ ⟨d, by omega⟩ (by dsimp; omega) i p hp
      have hz := ih (d + 1) (by omega) (by omega) (mulCoordinate i p) hmul γ
      simpa only [apolarPair_mulCoordinate] using hz
  exact aux (D - m.val) m.val hm (by omega) p hp β

/-- Universal regular-quadric catalecticant parity sum lower bound for `σ_{D, n}`:
if `J` is a graded ideal through `N ≥ D` with `J_D ⊆ (σ_{D, n})^⊥` and `q = ∑ c_i y_i^2` is
regular on `S / J` up to degree `M`, then `H_{S/J}(t) ≥ catalecticantParitySum n D t` for all
`t ≤ min D M`. -/
public theorem apolar_regular_quadric_lower_bound {n D N M : ℕ}
    (hDn : D ≤ n) (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J D hDN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ D) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J M c)
    (t : ℕ) (htD : t ≤ D) (htM : t ≤ M) :
    catalecticantParitySum n D t ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n t ⧸ degPiece J t (by omega)) := by
  have hle_test : ∀ d (hd : d ≤ D), degPiece J d (by omega) ≤ esymmApolarTests n D d (D - d) := by
    intro d hd p hp
    rw [mem_esymmApolarTests]
    intro U
    exact apolar_all_of_top_degree hDN hJ (esymm (Fin n) ℂ D) htop ⟨d, by omega⟩ hd p hp (sfExp U)
  induction t using Nat.strong_induction_on with
  | ind t ih =>
    match t with
    | 0 =>
      have hc := esymmApolarTests_codim (n := n) (D := D) (d := 0) (t := D) (by omega) hDn
      have hm := Submodule.finrank_mono (hle_test 0 (by omega))
      have hj := (degPiece J 0 (by omega)).finrank_quotient_add_finrank
      have hp := (esymmApolarTests n D 0 D).finrank_quotient_add_finrank
      simp only [catalecticantParitySum, Nat.sub_zero] at hc hm hj hp ⊢
      omega
    | 1 =>
      have hc := esymmApolarTests_codim (n := n) (D := D) (d := 1) (t := D - 1) (by omega) hDn
      have hm := Submodule.finrank_mono (hle_test 1 htD)
      have hj := (degPiece J 1 (by omega)).finrank_quotient_add_finrank
      have hp := (esymmApolarTests n D 1 (D - 1)).finrank_quotient_add_finrank
      simp only [catalecticantParitySum] at hc hm hj hp ⊢
      omega
    | t + 2 =>
      have hsup : degPiece J (t + 2) (by omega) ⊔ LinearMap.range (mulDiagQuadric (m := t) c) ≤
          esymmApolarTests n D (t + 2) (D - (t + 2)) := by
        refine sup_le (hle_test (t + 2) htD) ?_
        rintro _ ⟨p, rfl⟩
        exact Q_le_esymmApolarTests (by omega) (mulDiagQuadric_mem_Q c p)
      have hcomap : (degPiece J (t + 2) (by omega)).comap (mulDiagQuadric (m := t) c) ≤
          degPiece J t (by omega) :=
        fun p hp => hreg t htM (by omega) p hp
      have hstep := quotient_step_of_sup_le (mulDiagQuadric (m := t) c)
        (degPiece J t (by omega)) (degPiece J (t + 2) (by omega))
        (esymmApolarTests n D (t + 2) (D - (t + 2))) hsup hcomap
      have hcodim := esymmApolarTests_codim (n := n) (D := D) (d := t + 2) (t := D - (t + 2))
        (by omega) hDn
      have hprev := ih t (by omega) (by omega) (by omega) hle_test
      simp only [catalecticantParitySum]
      exact (Nat.add_le_add hcodim hprev).trans (by rw [add_comm]; exact hstep)

/-- **Even-Degree Regular-Quadric Catalecticant Sum Bound:**
for `k ≥ 1`, `n ≥ 2k`, and a graded ideal `J` with `J_{2k} ⊆ (σ_{2k, n})^⊥` admitting a regular
diagonal quadric `q = ∑ c_i y_i^2` through degree `2k - 1`,
`H_{S/J}(2k - 1) ≥ ∑_{j=0}^{k-1} h_{σ_{2k, n}}(2j + 1)`. -/
public theorem even_apolar_saturated_lower_bound {k n N : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) (hN : 2 * k ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J (2 * k) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J (2 * k - 1) c) :
    (∑ j ∈ Finset.range k, catalecticantRankEsymm n (2 * k) (2 * j + 1)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k - 1) ⧸ degPiece J (2 * k - 1) (by omega)) := by
  rw [← catalecticantParitySum_even_odd n k hk]
  exact apolar_regular_quadric_lower_bound hn hN J hJ htop c hreg (2 * k - 1) (by omega) le_rfl

/-- Even-parity companion bound at degree `2k`. -/
public theorem even_apolar_saturated_lower_bound_even {k n N : ℕ}
    (hn : 2 * k ≤ n) (hN : 2 * k ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J (2 * k) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J (2 * k) c) :
    (∑ j ∈ Finset.range (k + 1), catalecticantRankEsymm n (2 * k) (2 * j)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece J (2 * k) hN) := by
  rw [← catalecticantParitySum_two_mul n (2 * k) k]
  exact apolar_regular_quadric_lower_bound hn hN J hJ htop c hreg (2 * k) le_rfl le_rfl

/-- Concrete sextic lower bound for `σ_{6, 7}`: `H_{S/J}(5) ≥ 7 + 35 + 7 = 49`. -/
public theorem even_apolar_saturated_lower_bound_sigma67 {N : ℕ} (hN : 6 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg : IsRegularQuadric J 5 c) :
    49 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) := by
  have h := even_apolar_saturated_lower_bound (k := 3) (n := 7) (by decide) (by decide) hN
    J hJ htop c hreg
  have hval : (∑ j ∈ Finset.range 3, catalecticantRankEsymm 7 6 (2 * j + 1)) = 49 := by decide
  simpa only [hval] using h

/-- Concrete sextic lower bound for `σ_{6, 8}`: `H_{S/J}(5) ≥ 8 + 56 + 8 = 72`. -/
public theorem even_apolar_saturated_lower_bound_sigma68 {N : ℕ} (hN : 6 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (c : Fin 8 → ℂ) (hreg : IsRegularQuadric J 5 c) :
    72 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece J 5 (by omega)) := by
  have h := even_apolar_saturated_lower_bound (k := 3) (n := 8) (by decide) (by decide) hN
    J hJ htop c hreg
  have hval : (∑ j ∈ Finset.range 3, catalecticantRankEsymm 8 6 (2 * j + 1)) = 72 := by decide
  simpa only [hval] using h

/-- **Odd-Degree Regular-Quadric Catalecticant Sum Bound:**
for `n ≥ 2k + 1`, `H_{S/J}(2k) ≥ U_odd n (k + 1) = ∑_{j=0}^k C(n, j)`. -/
public theorem odd_apolar_saturated_lower_bound {k n N : ℕ}
    (hn : 2 * k + 1 ≤ n) (hN : 2 * k + 1 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J (2 * k + 1) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k + 1)) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J (2 * k) c) :
    U_odd n (k + 1) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece J (2 * k) (by omega)) := by
  rw [← catalecticantParitySum_odd_even_eq_U_odd n k]
  exact apolar_regular_quadric_lower_bound hn hN J hJ htop c hreg (2 * k) (by omega) le_rfl

/-- Odd-parity companion for odd degree `2k + 1`: `H_{S/J}(2k + 1) ≥ U_odd n (k + 1)`. -/
public theorem odd_apolar_saturated_lower_bound_odd {k n N : ℕ}
    (hn : 2 * k + 1 ≤ n) (hN : 2 * k + 1 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hJ : IsGradedIdeal J)
    (htop : ∀ p ∈ degPiece J (2 * k + 1) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k + 1)) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J (2 * k + 1) c) :
    U_odd n (k + 1) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k + 1) ⧸ degPiece J (2 * k + 1) hN) := by
  rw [← catalecticantParitySum_odd_odd_eq_U_odd n k]
  exact apolar_regular_quadric_lower_bound hn hN J hJ htop c hreg (2 * k + 1) le_rfl le_rfl

/-! ### 5. Cutoff saturation, initial-ideal inclusion, and W21 §2 linear-form transfer -/

/-- Cutoff-`N` saturation `(I : m^{N - d})_d` of a truncated graded ideal `I`. -/
noncomputable def satAt {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (N + 1)) : Submodule ℂ (HomogPoly (K := ℂ) n m.val) :=
  ⨅ α : OrderedExp n (N - m.val),
    (degPiece I N le_rfl).comap (mulMonomialTo (by omega : m.val + (N - m.val) = N) α)

public theorem mem_satAt {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (N + 1)) (p : HomogPoly (K := ℂ) n m.val) :
    p ∈ satAt I m ↔
      ∀ α : OrderedExp n (N - m.val),
        mulMonomialTo (by omega : m.val + (N - m.val) = N) α p ∈ degPiece I N le_rfl := by
  simp [satAt]

public theorem le_satAt {n N : ℕ}
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I) (m : Fin (N + 1)) :
    I m ≤ satAt I m := by
  intro p hp
  rw [mem_satAt]
  intro α
  exact mulMonomialTo_mem_of_isGradedIdeal hI (by omega) le_rfl α hp

public theorem satAt_graded {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    IsGradedIdeal (satAt I) := by
  intro m hm i p hp
  rw [mem_satAt] at hp ⊢
  intro α
  dsimp only at α ⊢
  have h1 := mulMonomialTo_mulCoordinate (n := n) (m := m.val) (k := N - (m.val + 1)) (d := N)
    (by omega) (by omega) i α p
  rw [h1]
  have hsub : N - (m.val + 1) + 1 = N - m.val := by omega
  let α' : OrderedExp n (N - m.val) := ⟨fun j => ⟨((mulExponent i α).1 j : ℕ), by
    have := ((mulExponent i α).1 j).isLt; omega⟩, by simpa [hsub] using (mulExponent i α).2⟩
  have hEq : mulMonomialTo (by omega : m.val + (N - (m.val + 1) + 1) = N) (mulExponent i α) p =
      mulMonomialTo (by omega : m.val + (N - m.val) = N) α' p := by
    classical
    funext v
    simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
    refine Finset.sum_congr rfl fun u _ => ?_
    have he : addExpTo (by omega : m.val + (N - (m.val + 1) + 1) = N) (mulExponent i α) u =
        addExpTo (by omega : m.val + (N - m.val) = N) α' u := by
      apply Subtype.ext; funext j; apply Fin.ext; rfl
    rw [he]
  rw [hEq]
  exact hp α'

/-- `satAt I` is saturated below `N`: if `y_i · p ∈ satAt I (m + 1)` for all `i`, then
`p ∈ satAt I m`. -/
public theorem satAt_saturated {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (N + 1)) (hm : m.val + 1 ≤ N) (p : HomogPoly (K := ℂ) n m.val)
    (h : ∀ i : Fin n, mulCoordinate i p ∈ degPiece (satAt I) (m.val + 1) hm) :
    p ∈ satAt I m := by
  rw [mem_satAt]
  intro α
  have hpos : N - m.val = (N - (m.val + 1)) + 1 := by omega
  let α' : OrderedExp n ((N - (m.val + 1)) + 1) := ⟨fun j => ⟨(α.1 j : ℕ), by
    have := (α.1 j).isLt; omega⟩, by simpa [hpos] using α.2⟩
  obtain ⟨i, γ, hγ⟩ := exponent_pred α'
  have hi := (mem_satAt I ⟨m.val + 1, by omega⟩ (mulCoordinate i p)).mp (h i) γ
  dsimp only at hi
  rw [mulMonomialTo_mulCoordinate (by omega) (by omega)] at hi
  have hEq : mulMonomialTo (by omega : m.val + (N - (m.val + 1) + 1) = N) (mulExponent i γ) p =
      mulMonomialTo (by omega : m.val + (N - m.val) = N) α p := by
    classical
    funext v
    simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
    refine Finset.sum_congr rfl fun u _ => ?_
    have he : addExpTo (by omega : m.val + (N - (m.val + 1) + 1) = N) (mulExponent i γ) u =
        addExpTo (by omega : m.val + (N - m.val) = N) α u := by
      apply Subtype.ext; funext j; apply Fin.ext
      have hj := congrArg (fun x : OrderedExp n ((N - (m.val + 1)) + 1) => (x.1 j : ℕ)) hγ
      exact congrArg ((u.1 j : ℕ) + ·) hj
    rw [he]
  rw [← hEq]
  exact hi

/-- Cutoff-`N` monomial saturation of a top-degree monomial set `L_top ⊆ OrderedExp n N`. -/
noncomputable def monomSatAt {n N : ℕ}
    (L_top : Finset (OrderedExp n N)) (m : Fin (N + 1)) : Finset (OrderedExp n m.val) := by
  classical
  exact Finset.univ.filter fun u =>
    ∀ α : OrderedExp n (N - m.val),
      addExpTo (by omega : m.val + (N - m.val) = N) α u ∈ L_top

public theorem mem_monomSatAt {n N : ℕ}
    (L_top : Finset (OrderedExp n N)) (m : Fin (N + 1)) (u : OrderedExp n m.val) :
    u ∈ monomSatAt L_top m ↔
      ∀ α : OrderedExp n (N - m.val),
        addExpTo (by omega : m.val + (N - m.val) = N) α u ∈ L_top := by
  classical
  simp [monomSatAt]

public theorem monomSatAt_mono {n N : ℕ} {M_top L_top : Finset (OrderedExp n N)}
    (hML : M_top ⊆ L_top) (m : Fin (N + 1)) :
    monomSatAt M_top m ⊆ monomSatAt L_top m := by
  intro u hu
  rw [mem_monomSatAt] at hu ⊢
  exact fun α => hML (hu α)

public theorem monomSatAt_top {n N : ℕ} (L_top : Finset (OrderedExp n N)) :
    monomSatAt L_top ⟨N, by omega⟩ = L_top := by
  ext u
  rw [mem_monomSatAt]
  constructor
  · intro h
    have h0 := h ⟨fun _ => 0, by simp⟩
    have he : addExpTo (by omega : N + (N - N) = N) ⟨fun _ => 0, by simp⟩ u = u := by
      apply Subtype.ext; funext j; apply Fin.ext; simp [addExpTo]
    simpa only [he] using h0
  · intro hu α
    have he : addExpTo (by omega : N + (N - N) = N) α u = u := by
      apply Subtype.ext; funext j; apply Fin.ext
      dsimp only at α
      have hα : (α.1 j : ℕ) = 0 := by have := (α.1 j).isLt; omega
      simp [addExpTo, hα]
    simpa only [he] using hu

public theorem monomSatAt_graded {n N : ℕ} (L_top : Finset (OrderedExp n N)) :
    IsGradedIdeal (fun m : Fin (N + 1) => coordinateSpace (K := ℂ) (monomSatAt L_top m)) := by
  classical
  intro m hm i p hp v hv
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  refine Finset.sum_eq_zero fun u _ => ?_
  split_ifs with huv
  · refine hp u (fun hu => hv ?_)
    rw [← huv, mem_monomSatAt]
    rw [mem_monomSatAt] at hu
    intro α
    dsimp only at α ⊢
    have hsub : N - (m.val + 1) + 1 = N - m.val := by omega
    let α' : OrderedExp n (N - m.val) := ⟨fun j => ⟨((mulExponent i α).1 j : ℕ), by
      have := ((mulExponent i α).1 j).isLt; omega⟩, by simpa [hsub] using (mulExponent i α).2⟩
    have he : addExpTo (by omega : (m.val + 1) + (N - (m.val + 1)) = N) α (mulExponent i u) =
        addExpTo (by omega : m.val + (N - m.val) = N) α' u := by
      apply Subtype.ext; funext j; apply Fin.ext
      change ((u.1 j : ℕ) + if j = i then 1 else 0) + (α.1 j : ℕ) =
        (u.1 j : ℕ) + ((α.1 j : ℕ) + if j = i then 1 else 0)
      omega
    rw [he]
    exact hu α'
  · rfl

/-- **Key initial-ideal inclusion (`in_≺(I^{sat}) ⊆ (in_≺(I))^{sat}`):**
every leading monomial of `satAt I m` belongs to `monomSatAt (leadingIndices (I N)) m`. -/
public theorem leadingIndices_satAt_subset_monomSatAt {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (N + 1)) :
    leadingIndices (satAt I m) ⊆ monomSatAt (leadingIndices (degPiece I N le_rfl)) m := by
  intro u hu
  rw [mem_monomSatAt]
  intro α
  exact leadingIndices_mulMonomialTo (by omega : m.val + (N - m.val) = N) α
    (satAt I m) (degPiece I N le_rfl) (fun p hp => (mem_satAt I m p).mp hp α) hu

public theorem finrank_quotient_coordinateSpace {n m : ℕ} (S : Finset (OrderedExp n m)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ coordinateSpace (K := ℂ) S) =
      (Finset.univ \ S).card := by
  classical
  have h1 := (coordinateSpace (K := ℂ) S).finrank_quotient_add_finrank
  have h2 : Module.finrank ℂ (coordinateSpace (K := ℂ) S) = S.card := by
    rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have h3 : Module.finrank ℂ (HomogPoly (K := ℂ) n m) = Fintype.card (OrderedExp n m) := by
    simp [HomogPoly]
  change Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ coordinateSpace (K := ℂ) S) +
      Module.finrank ℂ (coordinateSpace (K := ℂ) S) = Module.finrank ℂ (HomogPoly (K := ℂ) n m) at h1
  rw [h2, h3] at h1
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ S), Finset.card_univ]
  omega

private theorem finrank_quotient_anti {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] {A B : Submodule ℂ V} (h : A ≤ B) :
    Module.finrank ℂ (V ⧸ B) ≤ Module.finrank ℂ (V ⧸ A) := by
  have hA := A.finrank_quotient_add_finrank
  have hB := B.finrank_quotient_add_finrank
  have hm := Submodule.finrank_mono h
  omega

private theorem eq_of_le_of_finrank_quotient_le {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] {A B : Submodule ℂ V} (h : A ≤ B)
    (hq : Module.finrank ℂ (V ⧸ A) ≤ Module.finrank ℂ (V ⧸ B)) :
    B = A := by
  have hA := A.finrank_quotient_add_finrank
  have hB := B.finrank_quotient_add_finrank
  have hm := Submodule.finrank_mono h
  exact (Submodule.eq_of_le_of_finrank_eq h (by omega)).symm

private theorem finrank_quotient_eq_card_sdiff_leading {n m : ℕ}
    (U : Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    (Finset.univ \ leadingIndices U).card = Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ U) := by
  classical
  have hq := U.finrank_quotient_add_finrank
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n m) = Fintype.card (OrderedExp n m) := by
    simp [HomogPoly]
  have hlead : (leadingIndices U).card = Module.finrank ℂ U := leadingMonomials_card_eq_finrank U
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, hlead]
  omega

/-- Hilbert-function comparison `H_{S/(in_≺(I))^{sat}}(m) ≤ H_{S/I^{sat}}(m)`. -/
public theorem hilbert_monomSatAt_le_satAt {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (N + 1)) :
    (Finset.univ \ monomSatAt (leadingIndices (degPiece I N le_rfl)) m).card ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ satAt I m) := by
  classical
  rw [← finrank_quotient_eq_card_sdiff_leading (satAt I m)]
  exact Finset.card_le_card (Finset.sdiff_subset_sdiff Subset.rfl
    (leadingIndices_satAt_subset_monomSatAt I m))

/-- **Saturation equality at degree `D`:** if `H_{S/(in_≺(I))^{sat}}(D) ≥ H_{S/I}(D)`, then
`H_{S/I^{sat}}(D) = H_{S/I}(D)` and `satAt I D = I D`. -/
public theorem satAt_eq_of_hilbert_ge {n D N : ℕ} (hDN : D ≤ N)
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I)
    (hH : Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D hDN) ≤
      (Finset.univ \ monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨D, by omega⟩).card) :
    degPiece (satAt I) D hDN = degPiece I D hDN :=
  eq_of_le_of_finrank_quotient_le (le_satAt hI ⟨D, by omega⟩)
    (hH.trans (hilbert_monomSatAt_le_satAt I ⟨D, by omega⟩))

/-- Standard-graded persistence: if `(S / (W, ℓ))_{d+1} = 0` for a graded ideal `W` and linear form
`ℓ`, then `(S / (W, ℓ))_{t+1} = 0` for all `d ≤ t` with `t + 1 ≤ N`. -/
public theorem sup_mulLinear_eq_top_of_le {n N d : ℕ} (hdN : d + 1 ≤ N)
    {W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hW : IsGradedIdeal W) (ℓ : Fin n → ℂ)
    (h0 : degPiece W (d + 1) hdN ⊔ LinearMap.range (mulLinear (m := d) ℓ) = ⊤) :
    ∀ (t : ℕ) (_htd : d ≤ t) (htN : t + 1 ≤ N),
      degPiece W (t + 1) htN ⊔ LinearMap.range (mulLinear (m := t) ℓ) = ⊤ := by
  classical
  intro t htd htN
  induction t with
  | zero =>
    have hd0 : d = 0 := by omega
    subst hd0
    exact h0
  | succ t ih =>
    by_cases he : t + 1 = d
    · subst he; exact h0
    · have hprev := ih (by omega) (by omega)
      rw [eq_top_iff]
      intro p _
      have hp : p = ∑ β : OrderedExp n (t + 2), p β • Pi.single β (1 : ℂ) := by
        funext γ; simp [Pi.single_apply]
      rw [hp]
      refine Submodule.sum_mem _ fun β _ => Submodule.smul_mem _ _ ?_
      obtain ⟨i, γ, rfl⟩ := exponent_pred β
      have hsingle : (Pi.single (mulExponent i γ) (1 : ℂ) : HomogPoly (K := ℂ) n (t + 2)) =
          mulCoordinate i (Pi.single γ 1) := by
        funext v
        simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
        rw [Finset.sum_eq_single γ]
        · simp [eq_comm]
        · intro u _ hu; simp [hu]
        · simp
      rw [hsingle]
      have hmem : (Pi.single γ (1 : ℂ) : HomogPoly (K := ℂ) n (t + 1)) ∈
          degPiece W (t + 1) (by omega) ⊔ LinearMap.range (mulLinear (m := t) ℓ) := by
        rw [hprev]; trivial
      rcases Submodule.mem_sup.mp hmem with ⟨u, hu, _, ⟨v, rfl⟩, huv⟩
      rw [← huv, map_add, mulCoordinate_mulLinear_comm]
      exact Submodule.add_mem _
        (Submodule.mem_sup_left (hW ⟨t + 1, by omega⟩ (by dsimp; omega) i u hu))
        (Submodule.mem_sup_right ⟨mulCoordinate i v, rfl⟩)

/-- **W21 §2 Linear-Form Regularity Transfer:**
if `W` is a graded ideal with `W_{D+1} ⊔ range(·ℓ) = ⊤`, then `H_{S/W}(N) ≤ H_{S/W}(D)`. -/
public theorem hilbert_le_of_linear_vanishing {n D N : ℕ} (hDN : D + 1 ≤ N)
    {W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hW : IsGradedIdeal W) (ℓ : Fin n → ℂ)
    (h0 : degPiece W (D + 1) hDN ⊔ LinearMap.range (mulLinear (m := D) ℓ) = ⊤) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece W N le_rfl) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece W D (by omega)) := by
  have hall := sup_mulLinear_eq_top_of_le hDN hW ℓ h0
  have hstep : ∀ t (htD : D ≤ t) (htN : t ≤ N),
      Module.finrank ℂ (HomogPoly (K := ℂ) n t ⧸ degPiece W t htN) ≤
        Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece W D (by omega)) := by
    intro t htD htN
    induction t with
    | zero =>
      have : D = 0 := by omega
      subst this; exact le_rfl
    | succ t ih =>
      by_cases he : t + 1 = D
      · subst he; exact le_rfl
      · have h1 := quotient_le_of_sup_eq_top (mulLinear (m := t) ℓ)
          (degPiece W t (by omega)) (degPiece W (t + 1) htN) (hall t (by omega) htN)
          (fun p hp => mulLinear_mem_of_isGradedIdeal hW htN ℓ hp)
        exact h1.trans (ih (by omega) (by omega))
  exact hstep N (by omega) le_rfl

/-- W21 §2 transfer from any sub-ideal `T ≤ (in_≺(I))^{sat}` with `(S / (T, ℓ))_{D+1} = 0`:
if `H_{S/I}(D) ≤ H_{S/I}(N)`, then `satAt I D = I D`. -/
public theorem satAt_eq_of_linear_vanishing {n D N : ℕ} (hDN : D + 1 ≤ N)
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I)
    (hHN : Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D (by omega)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece I N le_rfl))
    (T_next : Submodule ℂ (HomogPoly (K := ℂ) n (D + 1)))
    (hT : T_next ≤ coordinateSpace (K := ℂ)
      (monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨D + 1, by omega⟩))
    (ℓ : Fin n → ℂ)
    (h0 : T_next ⊔ LinearMap.range (mulLinear (m := D) ℓ) = ⊤) :
    degPiece (satAt I) D (by omega) = degPiece I D (by omega) := by
  let L_top := leadingIndices (degPiece I N le_rfl)
  let W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val) :=
    fun m => coordinateSpace (K := ℂ) (monomSatAt L_top m)
  have hW0 : degPiece W (D + 1) hDN ⊔ LinearMap.range (mulLinear (m := D) ℓ) = ⊤ :=
    top_unique (h0 ▸ sup_le_sup_right hT _)
  have hlin := hilbert_le_of_linear_vanishing hDN (monomSatAt_graded L_top) ℓ hW0
  have htop : Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece W N le_rfl) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece I N le_rfl) := by
    classical
    change Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ coordinateSpace (K := ℂ) (monomSatAt L_top ⟨N, by omega⟩)) = _
    rw [finrank_quotient_coordinateSpace, monomSatAt_top, finrank_quotient_eq_card_sdiff_leading]
  rw [htop] at hlin
  change Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece I N le_rfl) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ coordinateSpace (K := ℂ) (monomSatAt L_top ⟨D, by omega⟩)) at hlin
  rw [finrank_quotient_coordinateSpace] at hlin
  exact satAt_eq_of_hilbert_ge (by omega) hI (hHN.trans hlin)

/-! ### 6. Master Generalized Saturation Transfer Theorems & Corollaries -/

/-- **Master Generalized Saturation Transfer Theorem (any degree `D ≤ n`, any cutoff `N ≥ D`):**
given a border-apolar ideal `I` of `σ_{D, n}` with `H_{S/I}(m) ≤ r` and `H_{S/I}(D) = r`,
if `H_{S/(in_≺(I))^{sat}}(D) ≥ r` and `satAt I` admits a regular diagonal quadric up to `M`,
then:
1. `satAt I D = I D`,
2. `satAt I m ⊆ (σ_{D, n})^⊥_m` for all `m ≤ D`, and
3. `catalecticantParitySum n D t ≤ r` for all `t ≤ min D M`. -/
public theorem generalized_saturation_transfer_all_deg {n D r N M : ℕ}
    (hDn : D ≤ n) (hDN : D ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D hDN) = r)
    (hApolar : ∀ p ∈ degPiece I D hDN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ D) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨D, by omega⟩).card)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) M c) :
    degPiece (satAt I) D hDN = degPiece I D hDN ∧
    (∀ (m : Fin (N + 1)) (_hm : m.val ≤ D) p, p ∈ satAt I m →
      ∀ β : OrderedExp n (D - m.val), apolarPair p (esymm (Fin n) ℂ D) β = 0) ∧
    (∀ t, t ≤ D → t ≤ M → catalecticantParitySum n D t ≤ r) := by
  have hEq : degPiece (satAt I) D hDN = degPiece I D hDN :=
    satAt_eq_of_hilbert_ge hDN hI (hH_D.le.trans hSatH)
  have hJtop : ∀ p ∈ degPiece (satAt I) D hDN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ D) β = 0 := fun p hp β => hApolar p (hEq ▸ hp) β
  have hJall : ∀ (m : Fin (N + 1)) (hm : m.val ≤ D) p, p ∈ satAt I m →
      ∀ β : OrderedExp n (D - m.val), apolarPair p (esymm (Fin n) ℂ D) β = 0 :=
    fun m hm p hp β =>
      apolar_all_of_top_degree hDN (satAt_graded I) (esymm (Fin n) ℂ D) hJtop m hm p hp β
  refine ⟨hEq, hJall, fun t htD htM => ?_⟩
  have hlow := apolar_regular_quadric_lower_bound hDn hDN (satAt I) (satAt_graded I) hJtop c hreg
    t htD htM
  have hup : Module.finrank ℂ (HomogPoly (K := ℂ) n t ⧸ degPiece (satAt I) t (by omega)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n t ⧸ degPiece I t (by omega)) :=
    finrank_quotient_anti (le_satAt hI ⟨t, by omega⟩)
  exact hlow.trans (hup.trans (hH_le ⟨t, by omega⟩))

/-- **Generalized Saturation Transfer Theorem (Even Degree `2k`):**
for `k ≥ 1`, `n ≥ 2k`, if `H_{S/(in_≺(I))^{sat}}(2k) ≥ r` and `satAt I` has a regular diagonal
quadric up to degree `2k - 1`, then `r ≥ ∑_{j=0}^{k-1} h_{σ_{2k, n}}(2j + 1)`. -/
public theorem generalized_saturation_transfer_even {k n r N : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) (hN : 2 * k ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece I (2 * k) hN) = r)
    (hApolar : ∀ p ∈ degPiece I (2 * k) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨2 * k, by omega⟩).card)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) (2 * k - 1) c) :
    (∑ j ∈ Finset.range k, catalecticantRankEsymm n (2 * k) (2 * j + 1)) ≤ r := by
  have h := (generalized_saturation_transfer_all_deg hn hN I hI hH_le hH_D hApolar hSatH c hreg).2.2
    (2 * k - 1) (by omega) le_rfl
  rwa [catalecticantParitySum_even_odd n k hk] at h

/-- **Even-Degree Exact Waring Rank Saturation Transfer:**
for ALL `k ≥ 1`, `n ≥ 2k` (both odd and even `k`), if `satAt I` has a regular diagonal quadric
through degree `2k` and `H_{S/(in_≺(I))^{sat}}(2k) ≥ r`, then `U_even n k ≤ r`. -/
public theorem generalized_saturation_transfer_even_U_even {k n r N : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) (hN : 2 * k ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece I (2 * k) hN) = r)
    (hApolar : ∀ p ∈ degPiece I (2 * k) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨2 * k, by omega⟩).card)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) (2 * k) c) :
    U_even n k ≤ r := by
  have h := (generalized_saturation_transfer_all_deg hn hN I hI hH_le hH_D hApolar hSatH c hreg).2.2
  by_cases hodd : k % 2 = 1
  · rw [← catalecticantParitySum_even_odd_eq_U_even hk hodd (by omega)]
    exact h (2 * k - 1) (by omega) (by omega)
  · have heven : k % 2 = 0 := by omega
    rw [← catalecticantParitySum_even_even_eq_U_even hk heven (by omega)]
    exact h (2 * k) le_rfl le_rfl

/-- **W21 §2 Proposition (Even Degree via Linear-Form Vanishing on `M ⊆ in_≺(I ∩ Q)`):**
if `M_top ⊆ leadingIndices (I N ⊓ Q n N)` and `T = coordinateSpace (monomSatAt M_top)` satisfies
`(S / (T, ℓ))_{2k+1} = 0`, with `H_{S/I}(2k) = H_{S/I}(N) = r` and a regular diagonal quadric on
`satAt I` up to `2k - 1`, then `r ≥ ∑_{j=0}^{k-1} h_{σ_{2k, n}}(2j + 1)`. -/
public theorem generalized_saturation_transfer_even_of_linear_vanishing {k n r N : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) (hN : 2 * k + 1 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece I (2 * k) (by omega)) = r)
    (hH_N : Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece I N le_rfl) = r)
    (hApolar : ∀ p ∈ degPiece I (2 * k) (by omega), ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0)
    (M_top : Finset (OrderedExp n N))
    (hM : M_top ⊆ leadingIndices (degPiece I N le_rfl ⊓ Q (K := ℂ) n N))
    (ℓ : Fin n → ℂ)
    (hvan : coordinateSpace (K := ℂ) (monomSatAt M_top ⟨2 * k + 1, by omega⟩) ⊔
      LinearMap.range (mulLinear (m := 2 * k) ℓ) = ⊤)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) (2 * k - 1) c) :
    (∑ j ∈ Finset.range k, catalecticantRankEsymm n (2 * k) (2 * j + 1)) ≤ r := by
  have hM' : M_top ⊆ leadingIndices (degPiece I N le_rfl) :=
    hM.trans (leadingIndices_mono inf_le_left)
  have hT : coordinateSpace (K := ℂ) (monomSatAt M_top ⟨2 * k + 1, by omega⟩) ≤
      coordinateSpace (K := ℂ)
        (monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨2 * k + 1, by omega⟩) :=
    fun p hp a ha => hp a (fun hm => ha (monomSatAt_mono hM' _ hm))
  have hEq : degPiece (satAt I) (2 * k) (by omega) = degPiece I (2 * k) (by omega) :=
    satAt_eq_of_linear_vanishing hN hI (by omega) _ hT ℓ hvan
  have hJtop : ∀ p ∈ degPiece (satAt I) (2 * k) (by omega), ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k)) β = 0 := fun p hp β => hApolar p (hEq ▸ hp) β
  have hlow := even_apolar_saturated_lower_bound hk hn (by omega) (satAt I) (satAt_graded I)
    hJtop c hreg
  have hup : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k - 1) ⧸ degPiece (satAt I) (2 * k - 1) (by omega)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k - 1) ⧸ degPiece I (2 * k - 1) (by omega)) :=
    finrank_quotient_anti (le_satAt hI ⟨2 * k - 1, by omega⟩)
  exact hlow.trans (hup.trans (hH_le ⟨2 * k - 1, by omega⟩))

/-- **W21 §2 Corollary for `σ_{6, 7}` (`49 ≤ r`):**
any border-apolar ideal `I` of `σ_{6, 7}` with `H_{S/I}(6) = r` and `H_{S/(in_≺(I))^{sat}}(6) ≥ r`
whose saturation admits a regular diagonal quadric up to degree `5` satisfies `49 ≤ r`. -/
public theorem sextic_seven_saturation_transfer_ge_49 {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ r)
    (hH_6 : Module.finrank ℂ (HomogPoly (K := ℂ) 7 6 ⧸ degPiece I 6 hN) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (c : Fin 7 → ℂ) (hreg : IsRegularQuadric (satAt I) 5 c) :
    49 ≤ r := by
  have h := generalized_saturation_transfer_even (k := 3) (n := 7) (by decide) (by decide) hN
    I hI hH_le hH_6 hApolar hSatH c hreg
  have hval : (∑ j ∈ Finset.range 3, catalecticantRankEsymm 7 6 (2 * j + 1)) = 49 := by decide
  simpa only [hval] using h

/-- **W24 §5 Corollary for `σ_{6, 8}` (`72 ≤ r`):**
any border-apolar ideal `I` of `σ_{6, 8}` with `H_{S/I}(6) = r` and `H_{S/(in_≺(I))^{sat}}(6) ≥ r`
whose saturation admits a regular diagonal quadric up to degree `5` satisfies `72 ≤ r`. -/
public theorem sextic_eight_saturation_transfer_ge_72 {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r)
    (hH_6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (c : Fin 8 → ℂ) (hreg : IsRegularQuadric (satAt I) 5 c) :
    72 ≤ r := by
  have h := generalized_saturation_transfer_even (k := 3) (n := 8) (by decide) (by decide) hN
    I hI hH_le hH_6 hApolar hSatH c hreg
  have hval : (∑ j ∈ Finset.range 3, catalecticantRankEsymm 8 6 (2 * j + 1)) = 72 := by decide
  simpa only [hval] using h

/-- **Generalized Saturation Transfer Theorem (Odd Degree `2k + 1`, W20/W21):**
for `n ≥ 2k + 1`, if `H_{S/(in_≺(I))^{sat}}(2k + 1) ≥ r` and `satAt I` has a regular diagonal
quadric up to degree `2k`, then `r ≥ U_odd n (k + 1) = ∑_{j=0}^{k} C(n, j)` (which equals both
the even-parity and odd-parity catalecticant sums of `σ_{2k+1, n}`). -/
public theorem generalized_saturation_transfer_odd {k n r N : ℕ}
    (hn : 2 * k + 1 ≤ n) (hN : 2 * k + 1 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k + 1) ⧸ degPiece I (2 * k + 1) hN) = r)
    (hApolar : ∀ p ∈ degPiece I (2 * k + 1) hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k + 1)) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨2 * k + 1, by omega⟩).card)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) (2 * k) c) :
    U_odd n (k + 1) ≤ r := by
  have h := (generalized_saturation_transfer_all_deg hn hN I hI hH_le hH_D hApolar hSatH c hreg).2.2
    (2 * k) (by omega) le_rfl
  rwa [catalecticantParitySum_odd_even_eq_U_odd n k] at h

/-- **W20/W21 Odd-Degree Linear-Form Transfer:**
if `M_top ⊆ leadingIndices (I N ⊓ Q n N)` and `(S / (M^{sat}, ℓ))_{2k+2} = 0`, then
`U_odd n (k + 1) ≤ r`. -/
public theorem generalized_saturation_transfer_odd_of_linear_vanishing {k n r N : ℕ}
    (hn : 2 * k + 1 ≤ n) (hN : 2 * k + 2 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_D : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k + 1) ⧸ degPiece I (2 * k + 1) (by omega)) = r)
    (hH_N : Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece I N le_rfl) = r)
    (hApolar : ∀ p ∈ degPiece I (2 * k + 1) (by omega), ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k + 1)) β = 0)
    (M_top : Finset (OrderedExp n N))
    (hM : M_top ⊆ leadingIndices (degPiece I N le_rfl ⊓ Q (K := ℂ) n N))
    (ℓ : Fin n → ℂ)
    (hvan : coordinateSpace (K := ℂ) (monomSatAt M_top ⟨2 * k + 2, by omega⟩) ⊔
      LinearMap.range (mulLinear (m := 2 * k + 1) ℓ) = ⊤)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) (2 * k) c) :
    U_odd n (k + 1) ≤ r := by
  have hM' : M_top ⊆ leadingIndices (degPiece I N le_rfl) :=
    hM.trans (leadingIndices_mono inf_le_left)
  have hT : coordinateSpace (K := ℂ) (monomSatAt M_top ⟨2 * k + 2, by omega⟩) ≤
      coordinateSpace (K := ℂ)
        (monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨2 * k + 2, by omega⟩) :=
    fun p hp a ha => hp a (fun hm => ha (monomSatAt_mono hM' _ hm))
  have hEq : degPiece (satAt I) (2 * k + 1) (by omega) = degPiece I (2 * k + 1) (by omega) :=
    satAt_eq_of_linear_vanishing hN hI (by omega) _ hT ℓ hvan
  have hJtop : ∀ p ∈ degPiece (satAt I) (2 * k + 1) (by omega), ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ (2 * k + 1)) β = 0 := fun p hp β => hApolar p (hEq ▸ hp) β
  have hlow := odd_apolar_saturated_lower_bound hn (by omega) (satAt I) (satAt_graded I)
    hJtop c hreg
  have hup : Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece (satAt I) (2 * k) (by omega)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n (2 * k) ⧸ degPiece I (2 * k) (by omega)) :=
    finrank_quotient_anti (le_satAt hI ⟨2 * k, by omega⟩)
  exact hlow.trans (hup.trans (hH_le ⟨2 * k, by omega⟩))

/-- Concrete quintic saturation transfer: for `σ_{5, n}` (`n ≥ 5`), saturation transfer at
degree `5` forces `r ≥ C(n, 2) + n + 1`. -/
public theorem quintic_saturation_transfer_ge {n r N : ℕ} (hn : 5 ≤ n) (hN : 5 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH_5 : Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ degPiece I 5 hN) = r)
    (hApolar : ∀ p ∈ degPiece I 5 hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ 5) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨5, by omega⟩).card)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric (satAt I) 4 c) :
    Nat.choose n 2 + n + 1 ≤ r := by
  have h := generalized_saturation_transfer_odd (k := 2) (n := n) hn hN
    I hI hH_le hH_5 hApolar hSatH c hreg
  have hu : U_odd n 3 = Nat.choose n 2 + n + 1 := by
    simp [U_odd, Finset.sum_range_succ, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]
  rwa [hu] at h

/-- Bridge to `HasBorderWaringDecompℂ`: any border Waring decomposition of `σ_{D, n}` of length
`r ≤ Fintype.card (OrderedExp n D)` yields an exact-Hilbert border-apolar ideal at any cutoff
`N ≥ D` ready for `generalized_saturation_transfer_all_deg`. -/
public theorem exists_borderApolar_for_saturation_transfer {n D r N : ℕ}
    (hDN : D ≤ N) (hr : r ≤ Fintype.card (OrderedExp n D))
    (hb : HasBorderWaringDecompℂ D r (esymm (Fin n) ℂ D)) :
    ∃ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D hDN) = r ∧
      (∀ p ∈ degPiece I D hDN, ∀ β : OrderedExp n 0,
        apolarPair p (esymm (Fin n) ℂ D) β = 0) := by
  obtain ⟨I, hI, hH, hA⟩ := exists_exactHilbert_borderApolar_ideal (D := N) hb
  refine ⟨I, hI, fun m => (hH m).le.trans (Nat.min_le_left _ _), ?_, ?_⟩
  · exact (hH ⟨D, by omega⟩).trans (Nat.min_eq_left hr)
  · intro p hp β
    let β0 : OrderedExp n (D - D) :=
      ⟨fun i => ⟨(β.1 i : ℕ), by have := (β.1 i).isLt; omega⟩, by simp⟩
    have hz := hA ⟨D, by omega⟩ le_rfl p hp β0
    convert hz using 1
    unfold apolarPair
    refine Finset.sum_congr rfl fun α _ => ?_
    have he : expDegToFinsupp β = expDegToFinsupp β0 := by ext i; rfl
    rw [he]


end WaringEsymm4
