#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

usage="Usage: $0 <task_input_path> // the task dir and code will be inferred from the input path"

if [[ $# -ne 1 ]]; then
	echo "${usage}" >&2
	exit 1
fi

task_input_path="$1"

if [[ ! -f "${task_input_path}" ]]; then
	echo "Error: Input file '${task_input_path}' not found." >&2
	exit 1
fi

# Extract parent folder name (e.g. "./d01pA/puzzle2.in.txt" -> "d01pA")
task="$(basename "$(dirname "${task_input_path}")")"

if [[ -z "${task}" || "${task}" == "." || "${task}" == ".." || ! "${task}" =~ ^[a-zA-Z0-9_-]+$ ]]; then
	echo "Error: Invalid task name '${task}' inferred from '${task_input_path}'." >&2
	exit 1
fi

if [[ ! -d "./${task}" ]]; then
	echo "Error: Task directory './${task}' not found." >&2
	exit 1
fi

rm -rf "./build/${task}"
mkdir -p "./build/${task}"

odin run "./${task}" \
	-target:darwin_arm64 \
	-out:"build/${task}/main" \
	< "${task_input_path}"
