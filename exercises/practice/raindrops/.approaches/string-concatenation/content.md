# String concatenation

```bash
num=$1
result=""
(( num % 3 == 0 )) && result+="Pling"
(( num % 5 == 0 )) && result+="Plang"
(( num % 7 == 0 )) && result+="Plong"
echo "${result:-${num}}"
```

## How it works

The `result` variable starts as an empty string.
Each line tests one divisor in order (`3`, `5`, then `7`) using an [arithmetic evaluation][arithmetic-evaluation] `(( num % divisor == 0 ))`.

When a remainder is `0`, `num % divisor == 0` evaluates to `1` (exit status `0`, meaning true), and `&&` runs `result+="..."` using Bash's `+=` string append syntax.
Because all three checks run independently rather than in an `if`/`elif` chain, numbers with multiple factors (such as `15` or `105`) accumulate every matching sound in order.

Finally, `${result:-${num}}` uses [parameter expansion][parameter-expansion] to fall back to `${num}` when `result` is empty.

## Why use parameter expansion for the fallback?

Writing `echo "${result:-${num}}"` replaces a separate `if [[ -z ${result} ]]; then ... else ... fi` branch with a single built-in expansion.
If `result` is non-empty, `${result}` is printed; otherwise `${num}` is printed.

[arithmetic-evaluation]: https://www.gnu.org/software/bash/manual/bash.html#Arithmetic-Evaluation
[parameter-expansion]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
