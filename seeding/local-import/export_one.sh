#!/usr/bin/env bash
# export_one.sh <module> <theorem> <out file> [constructive]: the challenge's export, as the verifier's build step makes it:
# lean4export of the module over the targets that comparator names, on the locally compiled packages.
set -euo pipefail
W=${WORK_DIR:-~/Projects/open-problems-work}
R=$W/lean-build-root; OP=~/Projects/open-problems
module=$1; theorem=$2; out=$3; constructive=${4:-}
axioms='"propext","Quot.sound","Classical.choice"'
[ "$constructive" = "true" ] && axioms='"propext","Quot.sound"'
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
printf '{"challenge_module":"%s","solution_module":"%s","theorem_names":["%s"],"permitted_axioms":[%s],"challenge_export":"/in/job.challenge_export","solution_export":"/in/build.export"}' \
  "$module" "$module" "$theorem" "$axioms" > "$tmp/config"
"$W/lean-check-root/opt/px/comparator" --print-export-targets "$tmp/config" | grep -v '^$' > "$tmp/targets"
LP="$R/opt/lean/lib/lean:$OP/.lake/build/lib/lean"
for p in "$OP"/.lake/packages/*; do [ -d "$p/.lake/build/lib/lean" ] && LP="$LP:$p/.lake/build/lib/lean"; done
mapfile -t TG < "$tmp/targets"
# A declaration the module lacks is left out, as export.py does: comparator says then what is missing.
while [ ${#TG[@]} -gt 0 ]; do
  if env -i PATH="$R/opt/lean/bin" HOME=/tmp LEAN_ABORT_ON_PANIC=1 LEAN_SYSROOT="$R/opt/lean" LEAN_PATH="$LP" \
      "$R/opt/lean/bin/lean4export" "$module" -- "${TG[@]}" > "$tmp/export" 2> "$tmp/err"; then
    mv "$tmp/export" "$out"; echo "ok $(stat -c %s "$out") $(sha256sum "$out" | cut -d' ' -f1)"; exit 0
  fi
  missing=$(grep -o 'Constant [^ ]* not found in environment' "$tmp/err" | awk '{print $2}' || true)
  [ -z "$missing" ] && { echo "fail $(tail -c 300 "$tmp/err" | tr '\n' ' ')"; exit 1; }
  NEW=(); for t in "${TG[@]}"; do skip=0; for m in $missing; do [ "$t" = "$m" ] && skip=1; done; [ $skip = 0 ] && NEW+=("$t"); done; TG=("${NEW[@]}")
done
echo "fail nothing to export"; exit 1
