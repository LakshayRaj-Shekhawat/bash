#!/usr/bin/env bash

# Rebuild a binary tree JSON object recursively from preorder and inorder traversals.
buildTree() {
    local IFS=' '
    local -a preorder inorder

    # Read the space-separated items into arrays.
    read -ra preorder <<< "${1:-}"
    read -ra inorder  <<< "${2:-}"

    validate preorder inorder

    if (( ${#preorder[@]} == 0 )); then
        echo "{}"
        return
    fi

    local root=${preorder[0]}
    local idx
    idx=$( indexOf "${root}" "${inorder[@]}" )
    (( idx == -1 )) && die "should not happen"

    local -a left_inorder=(  "${inorder[@]:0:${idx}}" )
    local -a right_inorder=( "${inorder[@]:${idx}+1}" )

    local -a left_preorder=(  "${preorder[@]:1:${idx}}" )
    local -a right_preorder=( "${preorder[@]:${idx}+1}" )

    # Avoid hardcoding the recursive function name
    local func=${FUNCNAME[0]}
    local left_json right_json
    left_json=$( "${func}" "${left_preorder[*]}" "${left_inorder[*]}" ) || exit 1
    right_json=$( "${func}" "${right_preorder[*]}" "${right_inorder[*]}" ) || exit 1

    printf '{"v": "%s", "l": %s, "r": %s}' \
        "${root}" \
        "${left_json}" \
        "${right_json}"
}

# Validate that preorder and inorder arrays have identical length and unique matching items.
validate() {
    local -n _preorder=$1
    local -n _inorder=$2

    if (( ${#_preorder[@]} != ${#_inorder[@]} )); then
        die "Traversals must have the same length"
    fi

    local -A seen
    local elem idx

    for elem in "${_preorder[@]}"; do
        if [[ -n ${seen["${elem}"]:-} ]]; then
            die "Traversals must contain unique items"
        fi
        seen["${elem}"]=1
        idx=$( indexOf "${elem}" "${_inorder[@]}" )
        if (( idx == -1 )); then
            die "Traversals must have the same elements"
        fi
    done
}

# Print the 0-based index of needle in the remaining arguments, or -1 if absent.
indexOf() {
    local needle=$1
    local -a haystack=( "${@:2}" )
    local i

    for (( i=0; i < ${#haystack[@]}; i++ )); do
        if [[ "${needle}" == "${haystack[i]}" ]]; then
            echo "${i}"
            return
        fi
    done

    echo "-1"   # not found
}

# Print an error message to stderr and exit with failure.
die() {
    echo "$*" >&2
    exit 1
}

main() {
    buildTree "$@"
}

main "$@"
