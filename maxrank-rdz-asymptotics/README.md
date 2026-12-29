# RDZ maximum-rank bounds and obstructions

Lean **v4.37.1** / Mathlib **v4.37.1**. Palomar Gate 2 packaging exposes 32 theorems in `MaxrankRdzAsymptoticsChallenge`.

`Challenge.lean` gives self-contained Mathlib-only definitions and theorem statements. `Solution.lean` repeats those definitions and signatures verbatim, using private imports of the formalization to supply proofs. `comparator.json` lists all 32 theorems. Its `definition_names` list is empty because all challenge definitions are complete; Lean 4.37.1 reserves that list for definition holes.

An RDZ is a factor configuration whose tensor sum is zero and whose algebraic differential is surjective. The universal lower bounds permit zero factors; the existence theorem attains length `a * b` using such configurations. The block obstruction includes its pair-spanning and tangent-cover hypotheses; splitting reachability starts at the diagonal and permits basis changes, nonzero rescalings, and nonzero one-mode splits.

## Exported results

Here `R` is any field with Mathlib’s `IsRealClosed R` instance; `K` is any field. All names below have prefix `MaxrankRdzAsymptoticsChallenge.`.

| Theorem | Statement |
| --- | --- |
| `maxRankLe_8_8_8_35_real` | Maximum rank over ℝ in (8, 8, 8) is at most 35. |
| `maxRankLe_8_8_8_35_complex` | Maximum rank over ℂ in (8, 8, 8) is at most 35. |
| `maxRankLe_8_8_8_35_realClosed` | Maximum rank over R in (8, 8, 8) is at most 35. |
| `maxRankLe_8_8_9_37_real` | Maximum rank over ℝ in (8, 8, 9) is at most 37. |
| `maxRankLe_8_8_9_37_complex` | Maximum rank over ℂ in (8, 8, 9) is at most 37. |
| `maxRankLe_8_8_9_37_realClosed` | Maximum rank over R in (8, 8, 9) is at most 37. |
| `maxRankLe_8_9_9_39_real` | Maximum rank over ℝ in (8, 9, 9) is at most 39. |
| `maxRankLe_8_9_9_39_complex` | Maximum rank over ℂ in (8, 9, 9) is at most 39. |
| `maxRankLe_8_9_9_39_realClosed` | Maximum rank over R in (8, 9, 9) is at most 39. |
| `maxRankLe_9_9_9_42_real` | Maximum rank over ℝ in (9, 9, 9) is at most 42. |
| `maxRankLe_9_9_9_42_complex` | Maximum rank over ℂ in (9, 9, 9) is at most 42. |
| `maxRankLe_9_9_9_42_realClosed` | Maximum rank over R in (9, 9, 9) is at most 42. |
| `maxRankLe_10_10_10_49_real` | Maximum rank over ℝ in (10, 10, 10) is at most 49. |
| `maxRankLe_10_10_10_49_complex` | Maximum rank over ℂ in (10, 10, 10) is at most 49. |
| `maxRankLe_10_10_10_49_realClosed` | Maximum rank over R in (10, 10, 10) is at most 49. |
| `maxRankLe_6k_bmSeed_real` | For every k ≥ 1, maximum rank over ℝ in (6k, 6k, 6k) is at most 14(k² + k). |
| `maxRankLe_6k_bmSeed_complex` | For every k ≥ 1, maximum rank over ℂ in (6k, 6k, 6k) is at most 14(k² + k). |
| `maxRankLe_6k_bmSeed_realClosed` | For every k ≥ 1, maximum rank over R in (6k, 6k, 6k) is at most 14(k² + k). |
| `maxRankLe_18_18_18_168_real` | Maximum rank over ℝ in (18, 18, 18) is at most 168. |
| `maxRankLe_18_18_18_168_complex` | Maximum rank over ℂ in (18, 18, 18) is at most 168. |
| `maxRankLe_18_18_18_168_realClosed` | Maximum rank over R in (18, 18, 18) is at most 168. |
| `maxRankLe_real_dihedralENTF` | For every n ≥ 2, maximum rank over ℝ in (n, n, n) is at most n · dihedralParam n. |
| `maxRankLe_complex_dihedralENTF` | For every n ≥ 2, maximum rank over ℂ in (n, n, n) is at most n · dihedralParam n. |
| `maxRankLe_realClosed_dihedralENTF` | For every n ≥ 2, maximum rank over R in (n, n, n) is at most n · dihedralParam n. |
| `dihedralENTF_length_le` | For n ≥ 2, 2(n · dihedralParam n) ≤ n² + 5n. |
| `rdz_lower_bound_universal` | Theorem B1 / Lemma B1*: for 2 ≤ a ≤ b ≤ c, any RDZ has ab ≤ r or abc + a² + b² + c² ≤ (a + b + c − 2)r + 2a. |
| `rdz_lower_bound_cube` | Any cubic RDZ with n ≥ 2 satisfies n³ + 3n² ≤ (3n − 2)r + 2n. |
| `no_rdz_555_le_14` | No RDZ in (5, 5, 5) has length at most 14. |
| `exists_rdz_ab` | Every format (a, b, c) admits an RDZ of length ab over K. |
| `block_rdz_obstruction` | Theorem 3.1: a pair-spanning zero-block tangent cover, n ≥ 8, satisfies n³ ≤ (3n + 4 − 2√(6n + 4)) · Σ rᵢ. |
| `kronFactors_not_surjective_of_efficient` | Corollary 4.2: 2r < n² and q < m² imply the Kronecker differential is not surjective. |
| `diagonal_splitting_lower_bound` | Theorem 5.1: a full-tangent configuration reachable by diagonal splitting satisfies n² ≤ 2r. |

## Build and verification

```sh
aimax math build MaxrankRdzAsymptotics Challenge Solution
```

Only theorem placeholders in `Challenge.lean` use `sorry`. `Solution.lean` has no proof placeholders or additional axioms. Every exported theorem uses exactly `propext`, `Classical.choice`, and `Quot.sound`, as checked independently with `lake env lean --stdin` and `#print axioms`.

The challenge is 262 lines and 11,248 bytes. Shared definitions and all theorem signatures are checked for verbatim agreement. A representative independent kernel replay exports the following five declarations together:

```sh
lake env leanexport Solution -- \
  MaxrankRdzAsymptoticsChallenge.maxRankLe_8_8_8_35_real \
  MaxrankRdzAsymptoticsChallenge.rdz_lower_bound_universal \
  MaxrankRdzAsymptoticsChallenge.maxRankLe_6k_bmSeed_real \
  MaxrankRdzAsymptoticsChallenge.maxRankLe_real_dihedralENTF \
  MaxrankRdzAsymptoticsChallenge.block_rdz_obstruction > /tmp/rdz-gate2.ndjson
lake env con-ron --verified /tmp/rdz-gate2.ndjson
```

This five-theorem export passed `con-ron --verified`: **81,122 declarations accepted**, exit 0. The required build also exited 0 with zero errors and zero warnings.

The source proofs and certificates live in `MaxrankRdzAsymptotics/`; the manuscript lives in `paper/`. The shared `TensorRankCore` dependency is configured in `lakefile.toml`.
