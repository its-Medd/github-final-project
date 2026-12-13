#!/usr/bin/env bash

IFS= read -r -p 'Enter the principal amount: ' principal || exit 1
IFS= read -r -p 'Enter the annual interest rate (%): ' rate || exit 1
IFS= read -r -p 'Enter the time period in years: ' years || exit 1

number='^([0-9]+([.][0-9]+)?|[.][0-9]+)$'
if [[ ! $principal =~ $number || ! $rate =~ $number || ! $years =~ $number ]]; then
    printf '%s\n' 'Enter a non-negative number for each input.' >&2
    exit 1
fi

LC_ALL=C awk -v principal="$principal" -v rate="$rate" -v years="$years" \
    'BEGIN { printf "The simple interest is: %.2f\n", principal * rate * years / 100 }'
