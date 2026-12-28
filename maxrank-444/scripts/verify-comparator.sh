#!/usr/bin/env bash
set -euo pipefail

# Judge Solution against Challenge the way Palomar does: with the `lake
# comparator` that ships in this project's own toolchain, replaying the proof
# through Lean's kernel and the toolchain's bundled independent kernels
# (NanoDa and con-ron). Nothing is built from a pin; everything that judges
# comes from `lean-toolchain`, which Palomar requires to be v4.35.0-rc2 or
# later.
repository_root=$(cd "$(dirname "$0")/.." && pwd)
cd "$repository_root"

for required_command in aimax bwrap lake lean python3; do
  if ! command -v "$required_command" >/dev/null 2>&1; then
    echo "error: $required_command is required to run lake comparator" >&2
    exit 1
  fi
done

toolchain=$(tr -d '[:space:]' < lean-toolchain)
prefix=$(lean --print-prefix)
for tool in lake leanexport leanchecker nanoda_bin con-ron; do
  if [ ! -x "$prefix/bin/$tool" ]; then
    echo "error: toolchain $toolchain does not bundle $tool" >&2
    echo "Palomar requires leanprover/lean4:v4.35.0-rc2 or later" >&2
    exit 1
  fi
done

# Palomar ignores `enable_nanoda` and rejects `external_kernels` in a submitted
# comparator.json: it registers the toolchain's bundled kernels itself. This
# generated copy does the same, so the local check judges as the registry does.
config=$(mktemp "${TMPDIR:-/tmp}/palomar-comparator.XXXXXX")
sandbox_wrapper=""
trap 'rm -f "$config"; if [ -n "$sandbox_wrapper" ]; then rm -f "$sandbox_wrapper"; fi' EXIT
python3 - comparator.json "$config" "$prefix" <<'PY'
import json
import pathlib
import sys

source, destination, prefix = sys.argv[1:]
try:
    config = json.loads(pathlib.Path(source).read_text(encoding="utf-8"))
except (OSError, UnicodeError, json.JSONDecodeError) as error:
    print(f"error: cannot read valid Comparator config {source}: {error}", file=sys.stderr)
    raise SystemExit(1)
if not isinstance(config, dict):
    print(f"error: {source} must contain one JSON object", file=sys.stderr)
    raise SystemExit(1)
if "external_kernels" in config:
    print(f"error: {source}: external_kernels is not a submitter field; Palomar rejects it", file=sys.stderr)
    raise SystemExit(1)
config.pop("enable_nanoda", None)
config["external_kernels"] = {
    "nanoda": [f"{prefix}/bin/nanoda_bin"],
    "con-ron": [f"{prefix}/bin/con-ron"],
}
pathlib.Path(destination).write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")
PY

# Shared dependencies may live under /home, which Comparator masks. Restore
# only that dependency directory read-only, keeping the rest of its sandbox.
if [ -z "${COMPARATOR_BWRAP:-}" ] && { [ -L .lake/packages ] || [ -L .lake/packages/mathlib ]; }; then
  sandbox_wrapper=$(mktemp "${TMPDIR:-/tmp}/palomar-bwrap.XXXXXX")
  dep_root=$( [ -L .lake/packages ] && realpath .lake/packages || dirname "$(realpath .lake/packages/mathlib)" )
  python3 - "$sandbox_wrapper" "$dep_root" <<'PYWRAP'
import pathlib
import sys

wrapper, dependencies = sys.argv[1:]
pathlib.Path(wrapper).write_text(
    "#!/usr/bin/python3\nimport os, sys\n"
    "args = sys.argv[1:]\n"
    "position = args.index('--')\n"
    f"args[position:position] = ['--ro-bind', {dependencies!r}, {dependencies!r}]\n"
    "os.execv('/usr/bin/bwrap', ['bwrap', *args])\n",
    encoding="utf-8",
)
PYWRAP
  chmod +x "$sandbox_wrapper"
  export COMPARATOR_BWRAP="$sandbox_wrapper"
fi

aimax math build --allow-cascade Maxrank444 Maxrank444.Real.MaxRankReal444Theorem Maxrank444.Real.MaxRankReal443Theorem Maxrank444.Real.RealInvariantPlaneFinal Challenge Solution
ulimit -s 8192
lake comparator --config "$config"
