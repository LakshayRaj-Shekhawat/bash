#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
exercise_dir="${repo_root}/exercises/practice/raindrops"
approaches_dir="${exercise_dir}/.approaches"

for approach in string-concatenation associative-array; do
    snippet="${approaches_dir}/${approach}/snippet.txt"
    echo "=== Checking ${approach} (${snippet}) ==="
    shellcheck -o all -s bash "${snippet}"

    tmp_dir=$(mktemp -d)
    cp "${snippet}" "${tmp_dir}/raindrops.sh"
    cp "${exercise_dir}/raindrops.bats" "${exercise_dir}/bats-"*.bash "${tmp_dir}/"
    (
        cd "${tmp_dir}"
        BATS_RUN_SKIPPED=true bats raindrops.bats
    )
    rm -rf "${tmp_dir}"
done
