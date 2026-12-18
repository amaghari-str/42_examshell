#!/bin/bash
source ../../../main/colors.sh
file1=fprime.c
file2=../../../../rendu/fprime/fprime.c


set -e
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
gcc -Wall -Wextra -Werror -o "$tmpdir/ref" "$file1"
gcc -Wall -Wextra -Werror -o "$tmpdir/user" "$file2"
check() {
    label=${*:-<без аргументов>}
    "$tmpdir/ref" "$@" > "$tmpdir/ref.out" 2> "$tmpdir/ref.err"
    "$tmpdir/user" "$@" > "$tmpdir/user.out" 2> "$tmpdir/user.err" &
    pid=$!
    if wait "$pid" 2> "$tmpdir/wait.err"; then
        status=0
    else
        status=$?
    fi
    if [ "$status" -ne 0 ]; then
        echo "${RED}${BOLD}FAIL: fprime $label (exit $status)${RESET}"
        cat "$tmpdir/wait.err" "$tmpdir/user.err"
        exit 1
    fi
    if ! diff -u "$tmpdir/ref.out" "$tmpdir/user.out"; then
        echo "${RED}${BOLD}FAIL: fprime $label${RESET}"
        exit 1
    fi
}
check
check 1
check 2
check 3
check 4
check 42
check 97
check 225225
check 8333325
check 9539
check -52
check 42 21
echo "$(tput setaf 2)$(tput bold)PASSED 🎉$(tput sgr 0)"
