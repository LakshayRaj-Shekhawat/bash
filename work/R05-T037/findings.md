# R05-T037 Findings: `exercises/practice/isbn-verifier/.docs/instructions.append.md`

## Summary

1. Solved `isbn-verifier` first in `work/R05-T037/solution.sh` (`shellcheck -o all` clean, **21/21** `isbn_verifier.bats` tests passing in `work/R05-T037/solution_tests.txt`).
2. Reviewed existing `instructions.append.md` files (`darts`, `list-ops`, `error-handling`, `gigasecond`, `grep`) for tone, `# Dummy header` convention, and `# ==> ...` output comments.
3. Wrote `exercises/practice/isbn-verifier/.docs/instructions.append.md` with 4 non-spoiler Bash hints linking the GNU Bash Manual:
   - Stripping hyphens with `${isbn//-/}`
   - Exact length and regex anchoring (`^...$`) for inputs like `'98245726788'` (`test_input_is_too_long_but_contains_a_valid_isbn`)
   - Handling the `'X'` check digit via `${cleaned: -1}` (highlighting the required space before `-1`)
   - Character-by-character indexing `${digits:i:1}` and `(( ... ))` arithmetic
4. Ran every tiny example in `work/R05-T037/verify_examples.sh` (`work/R05-T037/verified_examples.txt`).

## Verification

- `bin/configlet lint` → passed (`work/R05-T037/configlet_lint.txt`).
- `markdownlint-cli2 exercises/practice/isbn-verifier/.docs/instructions.append.md` → **0 issues** (`work/R05-T037/markdownlint.txt`).
- `work/R05-T037/solution.sh` → **21/21** `isbn_verifier.bats` tests passed (`work/R05-T037/solution_tests.txt`).
