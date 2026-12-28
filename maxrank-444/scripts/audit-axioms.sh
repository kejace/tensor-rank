#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
lake env lean --stdin <<'LEAN'
import Solution
import Lean
#eval show Lean.CoreM Unit from do
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  for name in #[``Maxrank444Challenge.exactMaxRank_444_eight,
      ``Maxrank444Challenge.exactMaxRank_real_444_eight,
      ``Maxrank444Challenge.exactMaxRank_real_443_seven,
      ``Maxrank444Challenge.m2c_universal_real_rank_le_eight] do
    let dependencies ← Lean.collectAxioms name
    unless dependencies.size == 3 && dependencies.all (allowed.contains ·) do
      throwError "Unexpected axioms for {name}: {dependencies}"
    Lean.logInfo m!"{name}: {dependencies}"
LEAN
