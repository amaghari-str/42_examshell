#!/bin/bash
source ../../../main/colors.sh
file1=ft_list_remove_if.c
file2=../../../../rendu/ft_list_remove_if/ft_list_remove_if.c

gcc -w -o out1 "$file1" main.c || exit 1
gcc -w -o out2 "$file2" main.c || exit 1

# 1. test
    gcc -Werror -Wall -Wextra -o out1 "$file1" main.c
    gcc -Werror -Wall -Wextra -o out2 "$file2" main.c

    ./out1 > out1.txt 2>/dev/null
    ./out2 > out2.txt 2>/dev/null

    if ! diff -q out1.txt out2.txt >/dev/null ; then
        out1=$(cat out1.txt)
        out2=$(cat out2.txt)
        echo "$(tput setaf 1)$(tput bold)FAIL$(tput sgr 0)"
        echo "${GREEN}Expected Output:${RESET} \"$out1\""
        echo "${RED}Your Output:${RESET}     \"$out2\""
        rm out1 out2 out1.txt out2.txt 2>/dev/null
        exit 1
    fi
# Remove first element
gcc -w -o out1 "$file1" main.c
gcc -w -o out2 "$file2" main.c

./out1 "String aa" > out1.txt 2>/dev/null
./out2 "String aa" > out2.txt 2>/dev/null

if ! diff -q out1.txt out2.txt >/dev/null; then
    echo "$(tput setaf 1)$(tput bold)FAIL: Remove head$(tput sgr 0)"
    rm -f out1 out2 out1.txt out2.txt
    exit 1
fi
echo "$(tput setaf 2)$(tput bold)PASSED: Remove head$(tput sgr 0)"


# Remove middle element
./out1 "String bb" > out1.txt 2>/dev/null
./out2 "String bb" > out2.txt 2>/dev/null

if ! diff -q out1.txt out2.txt >/dev/null; then
    echo "$(tput setaf 1)$(tput bold)FAIL: Remove middle$(tput sgr 0)"
    rm -f out1 out2 out1.txt out2.txt
    exit 1
fi
echo "$(tput setaf 2)$(tput bold)PASSED: Remove middle$(tput sgr 0)"


# Remove last element
./out1 "String dd" > out1.txt 2>/dev/null
./out2 "String dd" > out2.txt 2>/dev/null

if ! diff -q out1.txt out2.txt >/dev/null; then
    echo "$(tput setaf 1)$(tput bold)FAIL: Remove tail$(tput sgr 0)"
    rm -f out1 out2 out1.txt out2.txt
    exit 1
fi
echo "$(tput setaf 2)$(tput bold)PASSED: Remove tail$(tput sgr 0)"


# No matching element
./out1 "not found" > out1.txt 2>/dev/null
./out2 "not found" > out2.txt 2>/dev/null

if ! diff -q out1.txt out2.txt >/dev/null; then
    echo "$(tput setaf 1)$(tput bold)FAIL: No match$(tput sgr 0)"
    rm -f out1 out2 out1.txt out2.txt
    exit 1
fi
echo "$(tput setaf 2)$(tput bold)PASSED: No match$(tput sgr 0)"


rm -f out1 out2 out1.txt out2.txt

    rm out1 out2 out1.txt out2.txt 2>/dev/null
    echo "$(tput setaf 2)$(tput bold)PASSED 🎉$(tput sgr 0)"
    exit 0
