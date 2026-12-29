# Real octonion tensor ranks and rotation pencils

Lean **v4.37.1** / Mathlib **v4.37.1** formalization of five results over ℝ.
All exported names below belong to `OctonionTensorRankChallenge` and appear in
`comparator.json`.

| Theorem | Result |
| --- | --- |
| `octonionMulTensor_exact_bounds` | 18 ≤ R(T_𝕆) ≤ 25 |
| `tauOctonion_exact_rank_13` | R(τ_𝕆) = 13 for the first three left-multiplication slices |
| `real_quaternion_directSum_nonadditive` | R(T_ℍ) = R(T_ℍᵒᵖ) = 8; R(T_ℍ ⊕_A T_ℍᵒᵖ) ≤ 15 |
| `octonionW4_hasRankLe_15` | R(W₄) ≤ 15 for the quaternionic four-slice restriction |
| `rotPencil_exact_border_and_rank_gap` | For m ≥ 2, border rank(P_m) = 2m + 1 and R(P_m) = 3m |

`Challenge.lean` gives standalone Mathlib-only definitions and five theorem
placeholders. `Solution.lean` repeats those definitions and signatures verbatim,
using private imports of the proof library to discharge the statements.
The comparator also checks all shared definitions. Permitted logical axioms are
`propext`, `Quot.sound`, and `Classical.choice`.

Octonion multiplication uses three Cayley–Dickson doublings. The quaternion
direct sum shares its slice mode, and border rank uses the real finite product
topology. The pencil P_m has slices I₂ₘ and m consecutive complex-rotation blocks.
The shared `TensorRankCore` dependency is configured at `../../tensor-rank-core`.

Build from this directory:

```sh
aimax math build OctonionTensorRank Challenge Solution
```

Audit the five exported theorems with `#print axioms` after `import Solution`
using `lake env lean --stdin`. Independent checking uses the toolchain's bundled
`leanexport Solution -- <fully qualified theorem names>` followed by
`con-ron --verified --jobs=32` on the exported file.
