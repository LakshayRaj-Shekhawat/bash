# Associative array lookup

```bash
num=$1
declare -A sounds=([3]=Pling [5]=Plang [7]=Plong)
result=""
for factor in 3 5 7; do
    (( num % factor == 0 )) && result+="${sounds[${factor}]}"
done
echo "${result:-${num}}"
```

## How it works

An [associative array][arrays] (`declare -A sounds`) maps each divisor key (`3`, `5`, `7`) to its corresponding raindrop sound.
The `for` loop iterates over the keys in explicit ascending order (`3`, `5`, `7`).

Inside the loop, each `factor` is checked with `(( num % factor == 0 ))`.
If the division has no remainder, the matching sound `${sounds[${factor}]}` is appended to `result`.
At the end, `${result:-${num}}` prints `result` if any factor matched, or `${num}` otherwise.

## Why specify the key order explicitly?

In Bash, associative arrays store entries in a hash table, so `"${!sounds[@]}"` yields keys in hash order rather than insertion or numeric order.
Iterating over `"${!sounds[@]}"` directly could produce `"PlongPlangPling"` instead of `"PlingPlangPlong"` for inputs such as `105`.
Iterating over `3 5 7` (or a separate ordered array of keys) guarantees deterministic output while keeping the factor-to-sound mapping in one place.

~~~~exercism/note
Associative arrays (`declare -A`) require Bash 4.0 or later.
~~~~

[arrays]: https://www.gnu.org/software/bash/manual/bash.html#Arrays
