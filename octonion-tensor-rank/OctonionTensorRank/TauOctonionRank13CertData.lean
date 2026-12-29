module

public import OctonionTensorRank.TauOctonionRank13NodesData

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def aaPoly : Poly :=
  [⟨(204067274809 / 360000000000 : ℚ), 0, 0⟩,
    ⟨(-24138049157 / 225000000000 : ℚ), 0, 1⟩,
    ⟨(669998180457 / 500000000000 : ℚ), 0, 2⟩,
    ⟨(27219396301 / 225000000000 : ℚ), 0, 3⟩,
    ⟨(8905718254117 / 9000000000000 : ℚ), 0, 4⟩,
    ⟨(44435475301 / 90000000000 : ℚ), 1, 0⟩,
    ⟨(33564617387 / 18750000000 : ℚ), 1, 1⟩,
    ⟨(-25760575291 / 750000000000 : ℚ), 1, 2⟩,
    ⟨(28744699177 / 22500000000 : ℚ), 1, 3⟩,
    ⟨(2359987533 / 125000000000 : ℚ), 2, 0⟩,
    ⟨(5853633817 / 9375000000 : ℚ), 2, 1⟩,
    ⟨(183892928089 / 125000000000 : ℚ), 2, 2⟩,
    ⟨(9769903001 / 1125000000000 : ℚ), 3, 0⟩,
    ⟨(16557255847 / 22500000000 : ℚ), 3, 1⟩,
    ⟨(707664924829 / 2250000000000 : ℚ), 4, 0⟩]

def nnPoly : Poly :=
  [⟨(2776080054793 / 1265625000000 : ℚ), 0, 0⟩,
    ⟨(7906153923961 / 5062500000000 : ℚ), 0, 1⟩,
    ⟨(40708397670619 / 13500000000000 : ℚ), 0, 2⟩,
    ⟨(16707759570389 / 10125000000000 : ℚ), 0, 3⟩,
    ⟨(17545711431197 / 16200000000000 : ℚ), 0, 4⟩,
    ⟨(-10461164710943 / 5062500000000 : ℚ), 1, 0⟩,
    ⟨(22305164609 / 210937500000 : ℚ), 1, 1⟩,
    ⟨(-9438733063207 / 3375000000000 : ℚ), 1, 2⟩,
    ⟨(52430528091503 / 40500000000000 : ℚ), 1, 3⟩,
    ⟨(7832090049119 / 2700000000000 : ℚ), 2, 0⟩,
    ⟨(-38245341703 / 135000000000 : ℚ), 2, 1⟩,
    ⟨(3189976639439 / 2700000000000 : ℚ), 2, 2⟩,
    ⟨(-10864927035043 / 10125000000000 : ℚ), 3, 0⟩,
    ⟨(-36113522655121 / 40500000000000 : ℚ), 3, 1⟩,
    ⟨(4465536621437 / 16200000000000 : ℚ), 4, 0⟩]

def ratIv (q : ℚ) : Iv := rational q.num q.den

def box (t : Fin 13) (i : Fin 2) : Iv :=
  ⟨(ratIv (center t i - 1/10^24)).lo, (ratIv (center t i + 1/10^24)).hi⟩

def ivEval (p : Poly) (x : Fin 2 → Iv) : Iv :=
  p.foldr (fun a b => iadd
    (imul (ratIv a.coeff) (imul (ipow (x 0) a.xpow) (ipow (x 1) a.ypow))) b) (point 0)

def ivAA (t : Fin 13) : Iv := ivEval aaPoly (box t)
def ivNN (t : Fin 13) : Iv := ivEval nnPoly (box t)

def ivV (t : Fin 13) : Fin 3 → Iv :=
  let x := box t 0
  let y := box t 1
  ![imul (rational 1 3) (isub (iadd (point 2) (imul (point 2) x)) y),
    imul (rational 1 3) (iadd (iadd (point (-1)) (imul (point 2) x)) (imul (point 2) y)),
    imul (rational 1 3) (iadd (isub (point 2) x) (imul (point 2) y))]

def ivV01 (t : Fin 13) : Iv := iadd (ipow (ivV t 0) 2) (ipow (ivV t 1) 2)

/-- Positivity checks use the same 120-bit grid as all later matrix enclosures. -/
theorem positive_checks : ∀ t : Fin 13,
    0 < (ivAA t).lo ∧ 0 < (ivNN t).lo ∧ 0 < (ivV01 t).lo := by
  decide +kernel

end OctonionTensorRank.Rank13Cert
