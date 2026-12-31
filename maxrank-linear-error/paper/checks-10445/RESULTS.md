# Independent check of the b=45 (104/45) local certificates — 30 Dec 2026

Source claim: certificate run sharp-on-attack21-b45
(+ sharp-on-attack21-b45-m2-assembly-seal). Seed: certificates/interior_square.json,
sha256 6bfc25efbb49ef901118140eb1a638a0ea57104691021fe48998d3662bacaf74.

`indep_GD.py` is written from the REPORT text only and imports none of their code.
It builds K = [a_e (x) b_e] (2025 x 675), a left-kernel basis L (1350 x 2025) by its own
elimination, the reduced matrix (L (x) I_C)[columns], and computes its rank mod 65521
(their check used 1009) by recursive blocked LU in float64 (all partial sums < 2^53).
Solver tested against a plain Gaussian elimination on 70 random low-rank matrices.

| matrix | reduced shape | reduced rank | full rank | time |
|---|---|---|---|---|
| interior G | 60750 x 60750 | 60750 | 91125 / 91125 | 49 min |
| diagonal core D | 60750 x 65430 | 60750 | 91125 / 91125 | 52 min |

Full rank mod p implies full rank over Q, so both matrices are nonsingular at the seed.
Also checked by hand: length 675m^2+30Hm+104m+30Q+2H^2+45H; worst residue n = 7 mod 45 with
H = 52 (14 blocks of 3, 2 of 5) gives the constant 540292/45 exactly.
## Boundary certificates (`indep_B.py`, same solver, mod 65521)

| seed | short mode | h | order | rank |
|---|---|---|---|---|
| final_square_3_0 | A | 3 | 6075 | 6075 |
| clean_square_3_1 | B | 3 | 6075 | 6075 |
| clean_square_3_2 | C | 3 | 6075 | 6075 |
| clean_square_5_0 | A | 5 | 10125 | 10125 |
| clean_square_5_1 | B | 5 | 10125 | 10125 |
| clean_square_5_2 | C | 5 | 10125 | 10125 |

Built directly (no quotient) from the JSON: short factors unrestricted, large factors from the
U_q/V_p frames, large third factor shared z_q / y_p, short third factor per edge; edge lists
(S,E,S), (S,S,E), (E,S,S) for short A, B, C, asserted. All full rank.

## Assembly (read, not computed)

I read the corrected assembly (sharp-on-attack21-b45-m2-assembly-seal/REPORT.md, sections 2-8)
and checked by hand: the zero identity (ordinary y/z parts cancel against CY/CZ and SY/SZ; the
auxiliary sum cancels the residual sum); the length formula; that each selected column group
is supported in its own third slice plus the special slice (C_i, or C_BD + C_j for mixed
cells), giving block-triangular cell minors with diagonal blocks D, G, G(h,45,45) / G(45,h,45)
/ G(45,45,h), an identity permutation (auxiliary), or a signed identity (residual); that each
block's parameters are free on the support-restricted space (remote coefficients independent of
target ones, shared frames U_i / V_j), so the product of block determinants is a nonzero
polynomial; and the residue table and small-n fallback. I found no gap.
