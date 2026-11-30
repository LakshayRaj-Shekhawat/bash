#!/usr/bin/env bash

# Sieve of Eratosthenes
# https://en.wikipedia.org/wiki/Sieve_of_Eratosthenes

main() {
    local -i limit=${1:-0}
    local -a composite=()
    local -a primes=()
    local -i p m

    if (( limit >= 2 )); then
        primes+=( 2 )
    fi

    for (( p = 3; p <= limit; p += 2 )); do
        if (( ! composite[p] )); then
            primes+=( "${p}" )
            if (( p * p <= limit )); then
                for (( m = p * p; m <= limit; m += 2 * p )); do
                    composite[m]=1
                done
            fi
        fi
    done

    echo "${primes[*]}"
}

main "$@"
