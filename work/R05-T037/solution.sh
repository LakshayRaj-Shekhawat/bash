#!/usr/bin/env bash

main() {
    local isbn="${1:-}"
    # Strip all hyphens using Bash parameter substitution.
    local cleaned="${isbn//-/}"

    # An ISBN-10 must be 9 digits followed by a digit or 'X' (exact 10 chars).
    if [[ ! ${cleaned} =~ ^[0-9]{9}[0-9X]$ ]]; then
        echo "false"
        return 0
    fi

    local -i sum=0 i val
    local ch
    for (( i = 0; i < 10; i++ )); do
        ch="${cleaned:i:1}"
        if [[ "${ch}" == "X" ]]; then
            val=10
        else
            val=${ch}
        fi
        (( sum += val * (10 - i) ))
    done

    if (( sum % 11 == 0 )); then
        echo "true"
    else
        echo "false"
    fi
}

main "$@"
