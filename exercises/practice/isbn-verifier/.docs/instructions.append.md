# Dummy header

## Bash-specific hints

### 1. Stripping hyphens with parameter expansion

You can remove all `-` characters in pure Bash using
[pattern substitution][param-expansion] instead of spawning `tr` or `sed`.

```bash
isbn="3-598-21508-8"
cleaned="${isbn//-/}"
echo "${cleaned}"
# ==> 3598215088
```

### 2. Checking exact length and anchoring patterns

An ISBN-10 must have **exactly** 10 characters after removing hyphens.
Check `${#cleaned}` (or anchor any regex with `^` and `$` inside
[`[[ ... ]]`][conditional-constructs]) so an input that is too long—such as
`'98245726788'`, whose first 10 digits look valid—is still rejected.

```bash
too_long="98245726788"
echo "length=${#too_long}"
# ==> length=11
[[ ${too_long} =~ ^[0-9]{9}[0-9X]$ ]] && echo "matched" || echo "rejected"
# ==> rejected
```

### 3. Handling the `'X'` check digit

Only the 10th character (the check digit) may be `'X'`, representing `10`.
You can inspect the final character using
[substring expansion][param-expansion] `${cleaned: -1}`—note the space before
`-1` so Bash does not parse `:-` as a default value.

```bash
with_x="359821507X"
last="${with_x: -1}"
[[ "${last}" == "X" ]] && check=10 || check=${last}
echo "last=${last} check=${check}"
# ==> last=X check=10
```

### 4. Extracting digits and computing the weighted sum

A C-style `for` loop ([Looping Constructs][looping-constructs]) paired with
`${var:index:1}` lets you step through each character and accumulate products
inside [arithmetic evaluation][shell-arithmetic] `(( ... ))`.

```bash
digits="3598"
for (( i = 0; i < ${#digits}; i++ )); do
    printf '%s ' "${digits:i:1}"
done
printf '\n'
# ==> 3 5 9 8
```

[param-expansion]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
[conditional-constructs]: https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
[looping-constructs]: https://www.gnu.org/software/bash/manual/bash.html#Looping-Constructs
[shell-arithmetic]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Arithmetic
