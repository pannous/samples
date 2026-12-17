#!/usr/bin/env bash
# render.sh [program.wap…]: each gallery program (all without arguments) run headless in a job slot, its painting
# saved beside it as <program>.png
set -euo pipefail
WAP_TREE=${WAP_TREE:-$HOME/dev/angles/wap}
cd "$(dirname "$0")"
render() {
	local program=$1 output
	output=$("$WAP_TREE/scripts/job-slot.sh" wap --no-window --mute "$program" 2>&1) || { echo "$program failed:" >&2; echo "$output" >&2; return 1; }
	cp "$(sed -n 's/^painted [^:]*: //p' <<<"$output" | tail -1)" "${program%.wap}.png"
	echo "${program%.wap}.png"
}
programs=("$@")
[ $# -gt 0 ] || programs=(*.wap)
for program in "${programs[@]}"; do render "$program" & done
wait
