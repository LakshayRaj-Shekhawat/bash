# R05-T036 Findings: `exercises/practice/raindrops/.approaches/`

## Summary

Created approach documentation for `raindrops` covering two idiomatic Bash solutions:
1. `string-concatenation` (`uuid: 1f1ac262-183c-40fd-9d6a-18110fc78015`) — appends `"Pling"`, `"Plang"`, and `"Plong"` via `(( num % divisor == 0 )) && result+="..."`, falling back to `${result:-${num}}`.
2. `associative-array` (`uuid: a8c1e477-495d-4465-9cde-e6ba94c9e956`) — maps `3`, `5`, and `7` in `declare -A sounds` and iterates keys in explicit ascending order (`3 5 7`) rather than `"${!sounds[@]}"` (which uses hash order in Bash and could emit `"PlongPlangPling"`).

## Notes & Constraints Observed

- `bin/configlet lint` enforces a maximum of **8 lines** per `snippet.txt` file (first version with `#!/usr/bin/env bash` and `main()` exceeded 8 lines at 14 and 23 lines and failed `configlet lint`; trimmed both snippets to 6 and 7 lines while keeping them complete, runnable solutions).
- All markdown files follow `POLICIES.md` ventilated prose (one sentence per line) and blank-line spacing around headers and lists.

## Verification

- `bin/configlet lint` → passed (`Every approach and article is valid`, exit code 0, saved in `work/R05-T036/configlet_lint.txt`).
- `bash work/R05-T036/check_snippets.sh` → `shellcheck -o all -s bash` clean and **18/18** `raindrops.bats` tests passed for both `string-concatenation` and `associative-array` (`work/R05-T036/snippets_test_output.txt`).
