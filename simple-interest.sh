#!/usr/bin/env bash
# Dealership Finance: standalone simple interest calculator.
# Licensed under the Apache License, Version 2.0; see LICENSE.

set -euo pipefail
export LC_ALL=C

if ! command -v awk >/dev/null 2>&1; then
    printf 'Error: awk is required but was not found on PATH.\n' >&2
    exit 1
fi

# Accept nonnegative decimal notation with at most 15 total digits.
# Limiting input size keeps calculations within ordinary floating-point range.
validate_number() {
    local value="$1"
    local label="$2"
    local digits

    if [[ ! "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
        printf 'Error: %s must be a nonnegative decimal number (example: 12.5).\n' "$label" >&2
        exit 1
    fi

    digits="${value//./}"
    if (( ${#digits} > 15 )); then
        printf 'Error: %s must contain at most 15 digits.\n' "$label" >&2
        exit 1
    fi
}

printf 'Principal amount: '
if ! IFS= read -r principal; then
    printf '\nError: missing principal amount.\n' >&2
    exit 1
fi
validate_number "$principal" 'Principal amount'

printf 'Annual interest rate (%%): '
if ! IFS= read -r rate; then
    printf '\nError: missing annual interest rate.\n' >&2
    exit 1
fi
validate_number "$rate" 'Annual interest rate'

printf 'Time period (years): '
if ! IFS= read -r time; then
    printf '\nError: missing time period.\n' >&2
    exit 1
fi
validate_number "$time" 'Time period'

# awk handles decimal arithmetic; Bash integer arithmetic would truncate it.
# Rate is an annual percentage, and time is expressed in years.
awk -v principal="$principal" -v rate="$rate" -v time="$time" 'BEGIN {
    interest = (principal * rate * time) / 100
    total = principal + interest
    printf "Simple interest: %.2f\n", interest
    printf "Total amount: %.2f\n", total
}'