module

public import MaxrankLinearError

/-!
# Solution file: proved theorems and axiom check

This file collects all proved (sorry-free) results and runs `#print axioms`
to verify that only the standard axioms are used.

## Fully proved (no sorry)

- `a27_det_ne_zero`: det(A27) ≠ 0 over ℤ
- `d27_det_ne_zero`: det(D27) ≠ 0 over ℤ
- `b54_det_ne_zero`: det(B54) ≠ 0 over ℤ
- `maxRankLe_real_lower`: n^3 ≤ r * (3n-2) for MaxRankLe ℝ n n n r
- `maxRankLe_format_le`: format monotonicity for cube formats
- `three_mul_ceil_div_three_ge`: n ≤ 3 * ⌈n/3⌉

## Relies on sorry (open for future work)

- `maxRankLe_real_all_n`: upper bound via BilinearBM family
- `maxRankLe_lower_bound`: (re-export of maxRankLe_real_lower)
-/

namespace MaxrankLinearError

-- Axiom check for fully proved results
-- (Expect: propext, Classical.choice, Quot.sound)
#print axioms MaxrankLinearError.a27_det_ne_zero
#print axioms MaxrankLinearError.d27_det_ne_zero
#print axioms MaxrankLinearError.b54_det_ne_zero
#print axioms MaxrankLinearError.maxRankLe_real_lower
#print axioms MaxrankLinearError.maxRankLe_format_le
#print axioms MaxrankLinearError.three_mul_ceil_div_three_ge

end MaxrankLinearError
