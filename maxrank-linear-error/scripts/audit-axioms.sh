#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
import json
import subprocess

names = json.load(open("comparator.json", encoding="utf-8"))["theorem_names"]
lean_names = ",\n      ".join("``" + name for name in names)
source = '''import Solution
import Lean
#eval show Lean.CoreM Unit from do
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  for name in #[NAMES] do
    unless (← Lean.getEnv).contains name do
      throwError "Missing theorem {name}"
    let dependencies ← Lean.collectAxioms name
    unless dependencies.size == 3 && dependencies.all (allowed.contains ·) do
      throwError "Unexpected axioms for {name}: {dependencies}"
    Lean.logInfo m!"{name}: {dependencies}"
'''.replace("NAMES", lean_names)
raise SystemExit(subprocess.run(["lake", "env", "lean", "--stdin"], input=source, text=True).returncode)
PY
