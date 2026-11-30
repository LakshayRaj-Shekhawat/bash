# R05-T035 Findings: Speed up `exercises/practice/sieve/.meta/example.sh`

## Baseline Timing (`bats --timing`)

Slowest test in `exercises/practice/sieve/sieve.bats` before the change:
- `test_find_primes_up_to_1000`: **16ms** (other 4 tests: 8–9ms).

After the change (`work/R05-T035/after_bats.txt`):
- `test_find_primes_up_to_1000`: **10ms** (other 4 tests: 8–9ms).

## Hyperfine Benchmarks

### Slowest test input (`limit = 1000`, 50 runs, 5 warmup runs)
- **Original (`example.sh`):** `9.5 ms ± 0.4 ms` (min `9.1 ms`, max `10.8 ms`, memory `6.8 MiB`)
- **New (`fast.sh`):** `4.7 ms ± 0.5 ms` (min `4.3 ms`, max `6.5 ms`, memory `6.7 MiB`) — **-51.1% (2.0x faster)**

### Larger input (`limit = 10000`, 20 runs, 3 warmup runs)
- **Original (`example.sh`):** `77.1 ms ± 2.1 ms` (min `74.7 ms`, max `82.0 ms`, memory `7.4 MiB`)
- **New (`fast.sh`):** `18.1 ms ± 0.4 ms` (min `17.6 ms`, max `19.2 ms`, memory `7.1 MiB`) — **-76.6% (4.3x faster)**

## Strategy Changes

1. **Inverted marking (`composite[m]=1`) instead of pre-filling `is_prime[i]=true`:** Eliminates the `2..limit` initialization loop completely.
2. **Pure Bash arithmetic test `(( ! composite[p] ))`:** Replaces executing `true`/`false` commands (`if ${is_prime[$p]}; then` and `if "${is_prime[p]}"; then`).
3. **Odd-only sieve & `p * p` bounds:** Handles `2` once (`(( limit >= 2 )) && primes+=( 2 )`), iterates only odd candidates (`p += 2`), marks odd multiples starting at `p * p` with step `2 * p`, and skips the marking loop when `p * p > limit`.
4. **Single loop & style fixes:** Collects primes during the single odd-candidate pass inside `main()`, uses `local -i`/`local -a` and `${p}`, and eliminates the two `SC2250` findings from `shellcheck -o all`.

## Verification

- `shellcheck -o all exercises/practice/sieve/.meta/example.sh`: exited 0 with 0 warnings.
- `bin/validate_one_exercise exercises/practice/sieve`: 5/5 tests pass.
