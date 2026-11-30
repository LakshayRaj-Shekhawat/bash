# R05-T038 Comparison & Findings: `resistor-color` in `config.json`

## Summary

`config.json` placed `resistor-color` at `difficulty: 2` with no `topics` field (`null` in `jq`).
Because `exercises/practice/resistor-color/.meta/example.sh` uses an indexed array (`Colors=(...)`), `case` + `[[ ... == ... ]]` conditionals, and a `for idx in "${!Colors[@]}"` index loop, added:

```json
"topics": [
  "arrays",
  "control_flow_conditionals",
  "control_flow_loops"
]
```

Only the `resistor-color` entry in `config.json` was modified (`work/R05-T038/git_diff.txt`).

## Difficulty-2 Comparison (`jq`)

Among the 19 difficulty-2 exercises in `config.json` (`work/R05-T038/difficulty_2_list.json`), `resistor-color` compares as follows with `resistor-color-duo` and two other difficulty-2 exercises (`house`, `allergies`):

| Exercise | Difficulty | Tests (`.bats`) | `example.sh` lines | Bash features used | `topics` |
| --- | --- | --- | --- | --- | --- |
| `resistor-color` | 2 | 4 | 22 | `readonly` indexed array `Colors`, `"${!Colors[@]}"` index loop, `case`, `[[ ... == ... ]]` | `["arrays", "control_flow_conditionals", "control_flow_loops"]` (was missing) |
| `resistor-color-duo` | 2 | 10 | 35 | Indexed array `colors`, `"${!colors[@]}"` index loop, `[[ ... == ... ]]`, `${result#0}` | `["arrays", "control_flow_conditionals"]` |
| `house` | 2 | 18 | 42 | Indexed arrays `items`/`that`, C-style `for` loops, `if`/`elif`, arithmetic `(( ... ))` | `["arrays", "control_flow_conditionals"]` |
| `allergies` | 2 | 50 | 72 | Indexed array `allergens`, `"${!allergens[@]}"` index loop, `case`, bitwise `(( (code & (1 << idx)) != 0 ))` | `["arrays", "bitwise_operations"]` |

## Verification

- `bin/configlet lint` → passed (`work/R05-T038/configlet_lint.txt`).
- `jq -e '.exercises.practice[] | select(.slug=="resistor-color") | .topics | length > 0' config.json` → `true` (exit code 0).
- `bin/validate_one_exercise exercises/practice/resistor-color` → **4/4** tests passed (`work/R05-T038/validate.txt`).
