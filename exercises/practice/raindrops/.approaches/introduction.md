# Introduction

There are several idiomatic ways to solve Raindrops in Bash.
You can check each divisor directly with string concatenation, or store the factor-to-sound mapping in an associative array.

## General guidance

The core task is to test whether the input number is evenly divisible by `3`, `5`, and `7`.
In Bash, divisibility is checked using the [modulo operator][modulo-operator] (`%`) inside an [arithmetic conditional][arithmetic-conditional] `(( ... ))`.
If none of the divisors match, the original number is printed instead.

## Approach: String concatenation

```bash
num=$1
result=""
(( num % 3 == 0 )) && result+="Pling"
(( num % 5 == 0 )) && result+="Plang"
(( num % 7 == 0 )) && result+="Plong"
echo "${result:-${num}}"
```

For more details, see the [string concatenation approach][approach-string-concatenation].

## Approach: Associative array lookup

```bash
num=$1
declare -A sounds=([3]=Pling [5]=Plang [7]=Plong)
result=""
for factor in 3 5 7; do
    (( num % factor == 0 )) && result+="${sounds[${factor}]}"
done
echo "${result:-${num}}"
```

For more details, see the [associative array lookup approach][approach-associative-array].

## Which approach to use?

- **String concatenation** is concise, works in older Bash versions too, and avoids extra array lookups when there are only three fixed rules.
- **Associative array lookup** separates the factor-to-sound rules from the divisibility loop, making it easy to extend if more factors are added.

[modulo-operator]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Arithmetic
[arithmetic-conditional]: https://www.gnu.org/software/bash/manual/bash.html#Conditional-Constructs
[approach-string-concatenation]: https://exercism.org/tracks/bash/exercises/raindrops/approaches/string-concatenation
[approach-associative-array]: https://exercism.org/tracks/bash/exercises/raindrops/approaches/associative-array
