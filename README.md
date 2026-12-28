# Tensor Rank Research Programme (`kejace/tensor-rank`)

Lean 4 (`v4.36.0`, module system) formalizations and companion manuscripts for the **Tensor & Symmetric-Tensor Rank** programme, built on the shared core library [`kejace/tensor-rank-core`](https://github.com/kejace/tensor-rank-core) under the Palomar Pattern B architecture (each paper lives in its own selected-project subdirectory with its own pinned `lean-toolchain`, `lake-manifest.json`, Mathlib-only `Challenge.lean`, and triple-kernel-verified `Solution.lean`).

## Projects

| Subdirectory | Scope | Status |
|---|---|---|
| [`waring-esymm/`](waring-esymm/) | Exact Waring rank, cactus rank, and complex border Waring rank of elementary symmetric polynomials $\sigma_{D,n}$ (Theorems 1.1–1.7, 17 Comparator declarations; supersedes and extends `PALOMAR-2026-12-20-000076` / `hexagonmath.org/2612.04922`) | **Complete** (17/17 triple-kernel PASS) |
| [`maxrank-444/`](maxrank-444/) | Unified $\mathbb{C}$ & $\mathbb{R}$ maximal rank of $4 \times 4 \times 4$ tensors ($= 8$), real $(4,4,3)$ ($= 7$), and universal realified $M_2(\mathbb{C})$ rank ($\le 8$) (4 Comparator declarations; supersedes and extends `PALOMAR-2026-12-18-000149` / `hexagonmath.org/2612.04416`) | **Complete** (4/4 triple-kernel PASS) |
| `maxrank-rdz-asymptotics/` *(roadmap P1)* | Effective Buczyński–Michałek Regular Decompositions of Zero, ENTF world records (`(8,8,8)≤35` … `(10,10,10)≤50`), and $O(n)$ asymptotics | Planned |
| `octonion-tensor-rank/` *(roadmap P2)* | Real quaternion direct-sum non-additivity ($\le 15 < 16$), pencil border-rank gaps, $\operatorname{R}_{\mathbb{R}}(\mathbb{O})$, and $(3,8,8)_{\mathbb{R}}$ | Planned |
| `maxrank-44c/` *(roadmap P3)* | Exact maximal rank ladder for $(4,4,5\text{–}8)$ over $\mathbb{C}$ and $\mathbb{R}$ | Planned |
| `maxrank-555/` *(roadmap P4)* | Exact maximal rank ladder $(3,5,5) \to (4,5,5) \to (5,5,5)$ over $\mathbb{C}$ and $\mathbb{R}$ | Planned |

## Architecture & Palomar Compliance

- **Shared core ([`kejace/tensor-rank-core`](https://github.com/kejace/tensor-rank-core)):** Pinned per sub-project to an exact 40-character commit SHA in `lake-manifest.json` and imported **only** by `Solution.lean` and proof modules.
- **Standalone statements:** Every sub-project's `Challenge.lean` imports **Mathlib alone**, keeping statement auditing independent of `TensorRankCore` and allowing each paper to remain permanently reproducible on its pinned Lean/Mathlib revision.
- **License:** Apache-2.0 (see [`LICENSE`](LICENSE)).
