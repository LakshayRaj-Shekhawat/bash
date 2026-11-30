#!/usr/bin/env bash

buildTree() {
    local -a preorder inorder

    # read the space-separated items into an array
    IFS=' ' read -ra preorder <<< "${1:-}"
    IFS=' ' read -ra inorder  <<< "${2:-}"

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

die() { echo "$*" >&2; exit 1; }

buildTree "$@"
