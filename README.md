# Dealership Finance — Simple Interest Calculator

A Bash simple interest calculator for the finance utilities of a Django + React car-dealership project. It estimates simple interest from a principal amount, annual interest rate, and time period supplied by the user.

## Project context

The full-stack project uses Django for its backend and React for its frontend. This repository's standalone command-line finance utility is `simple-interest.sh`. It can be used independently of the web application; no Django server, React development server, or database is required to run it. Web integration is outside the scope of this utility.

## Calculation

    Simple interest = principal × annual rate × time / 100
    Total amount = principal + simple interest

- **Principal:** the original amount borrowed, in your chosen currency.
- **Annual rate:** the yearly interest percentage; enter `5` for 5%, not `0.05`.
- **Time:** the loan duration in years; enter `0.5` for six months.

Use the same currency throughout. The script does not perform currency conversion. This is a simple-interest estimate, not a compound-interest, amortization, APR, or dealership financing quotation. It excludes taxes, fees, down payments, and repayment schedules.

## Requirements

- Bash 4 or newer
- A POSIX-compatible `awk` executable available on `PATH`

On Windows, use WSL or another environment providing Bash and awk.

## Run

From the repository root:

    bash simple-interest.sh

Alternatively:

    chmod +x simple-interest.sh
    ./simple-interest.sh

Enter nonnegative decimal values without currency signs, percent signs, commas, spaces, or scientific notation. Use a leading zero for values below one. Inputs may contain at most 15 digits in total. Zero is valid for any field.

## Example

    $ bash simple-interest.sh
    Principal amount: 10000
    Annual interest rate (%): 5
    Time period (years): 2
    Simple interest: 1000.00
    Total amount: 11000.00

Results are displayed to two decimal places. Floating-point arithmetic is suitable for an educational estimate, not financial accounting.

## Quick checks

    printf '10000\n5\n2\n' | bash simple-interest.sh
    printf '1000\n0\n1\n' | bash simple-interest.sh
    printf '1000\n5\n0.5\n' | bash simple-interest.sh

The expected interest values are `1000.00`, `0.00`, and `25.00`, respectively. Invalid input or premature end of input produces an error and a nonzero exit status.

## Repository files

- `README.md` — project description and usage instructions.
- `simple-interest.sh` — interactive calculator.
- `LICENSE` — Apache License, Version 2.0.
- `CODE_OF_CONDUCT` — community standards and enforcement process.
- `CONTRIBUTING.md` — contribution guidelines.

## Contributing

All contributions, bug reports, bug fixes, documentation improvements, enhancements, and ideas are welcome. Read `CONTRIBUTING.md` and `CODE_OF_CONDUCT` before participating.

## License

Licensed under the Apache License, Version 2.0. See `LICENSE` for the full terms.