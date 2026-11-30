#!/usr/bin/env bash
set -euo pipefail

echo "--- Example 1: Stripping hyphens ---"
isbn="3-598-21508-8"
cleaned="${isbn//-/}"
echo "${cleaned}"

echo "--- Example 2: Exact length and anchored regex ---"
too_long="98245726788"
echo "length=${#too_long}"
[[ ${too_long} =~ ^[0-9]{9}[0-9X]$ ]] && echo "matched" || echo "rejected"

echo "--- Example 3: Slicing the 'X' check digit ---"
with_x="359821507X"
last="${with_x: -1}"
[[ "${last}" == "X" ]] && check=10 || check=${last}
echo "last=${last} check=${check}"

echo "--- Example 4: Extracting characters by index ---"
digits="3598"
for (( i = 0; i < ${#digits}; i++ )); do
    printf '%s ' "${digits:i:1}"
done
printf '\n'
