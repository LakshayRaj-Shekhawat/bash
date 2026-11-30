# R05-T034 Findings: `exercises/practice/satellite/.meta/example.sh`

## Summary

Reviewed the 74-line reference solution against `shellcheck -o all`, `POLICIES.md`, and the Google Shell Style Guide (Functions, Variables, and Quoting), as well as recursive tree reconstruction and argument parsing. All 9 `satellite` tests pass before and after every commit, and `shellcheck -o all` now exits 0 with no warnings or disables.

## Issues Found (Original Line Numbers)

### ShellCheck (`shellcheck -o all`)

- **Lines 19, 22, 23, 25, 26, 32, 33, 34, 47, 50, 51, 63, 64 — `SC2250` (style):** Variable expansions `$root`, `$idx`, `$func`, `$elem`, `$needle`, `$i` lacked braces. Fixed by using `${var}` consistently.
- **Lines 33, 34 — `SC2312` (info):** Recursive subshell calls `"$( "$func" ... )"` inside `printf` masked the return value of the recursive `buildTree` invocation. Separated into `local left_json right_json` assignments with `|| exit 1` so failures propagate instead of producing malformed JSON.
- **Line 47 — `SC2244` (style):** `[[ ${seen["$elem"]} ]]` used an implicit non-empty check. Updated to explicit `-n` with default expansion: `[[ -n ${seen["${elem}"]:-} ]]`.
- **Line 51 — `SC2312` (info):** `$(indexOf "$elem" "${_inorder[@]}")` inside `(( ... ))` masked the return value of `indexOf`. Separated into `idx=$( indexOf "${elem}" "${_inorder[@]}" )` before `if (( idx == -1 ))`.

### Google Shell Style Guide & Scoping / Parsing Review

- **Line 5 — Trailing whitespace:** Blank line contained 4 spaces; removed.
- **Lines 7–8 — Argument parsing & `IFS`:** `read -ra preorder <<< "$1"` and `read -ra inorder <<< "$2"` relied on ambient `IFS` and unguarded `$1`/`$2`. Scoped `local IFS=' '` inside `buildTree` and used `"${1:-}"` / `"${2:-}"` so both splitting (`read -ra`) and recursive array joining (`"${left_preorder[*]}"`) are immune to caller `IFS` and empty/missing args while preserving identical behavior.
- **Lines 22, 23, 25, 26, 59 — Variable naming & array typing:** `leftInorder`, `rightInorder`, `leftPreorder`, `rightPreorder`, and `haystack` lacked `local -a` and used camelCase instead of `snake_case`. Updated to `local -a` and renamed local slice arrays to `left_inorder`, `right_inorder`, `left_preorder`, `right_preorder`.
- **Line 28 — Comment style:** Replaced `# I hate hardcoding the name of a recursive function` with `# Avoid hardcoding the recursive function name`.
- **Line 46 — Unscoped loop variable in `validate`:** `elem` in `for elem in "${_preorder[@]}"; do` was not declared `local`, leaking into global scope. Added `local elem idx` in `validate`.
- **Line 63 — Quoting in `[[ ... ]]`:** `$needle` on the LHS of `==` was unquoted; quoted as `"${needle}"`.
- **Lines 3, 40, 63, 72 — Function comments & `main` entrypoint:** Added concise function header comments above `buildTree`, `validate`, `indexOf`, and `die`, and added `main()` calling `buildTree "$@"` as the final line `main "$@"` (preserving `buildTree`, `validate`, `indexOf`, and `die` names and behavior).

## Verification

- `shellcheck -o all exercises/practice/satellite/.meta/example.sh` -> exited 0 with no output (`work/R05-T034/shellcheck_after.txt`).
- `bin/validate_one_exercise exercises/practice/satellite` -> all 9/9 tests passed (`work/R05-T034/validate_after.txt`).
