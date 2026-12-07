# Contributing to Dealership Finance

All contributions, bug reports, bug fixes, documentation improvements, enhancements, and ideas are welcome.

Dealership Finance is a Django + React car-dealership project with a standalone Bash simple interest calculator. Contributions to the calculator should remain usable without running the web application.

## Community expectations

Read and follow `CODE_OF_CONDUCT`. Be respectful, offer constructive feedback, and avoid including personal information, credentials, or real customer financial data in issues, examples, or commits.

## Reporting bugs and suggesting improvements

Search existing issues before opening a new one. For a bug report, include:

- A clear summary and steps to reproduce the problem.
- Your operating system, Bash version, and awk implementation when relevant.
- The exact inputs, expected result, actual result, and any error message.
- A small reproducible example using fictional data.

For enhancements, explain the use case and proposed behavior. Discuss large changes in an issue before implementing them. Report sensitive security concerns privately to an uninvolved maintainer using their GitHub profile contact information rather than posting exploit details publicly.

## Development workflow

1. Fork this repository on GitHub and clone your fork using its actual clone URL.
2. Create a focused branch from an up-to-date `main`:

       git checkout main
       git pull --ff-only
       git checkout -b fix/calculator-validation

3. Make a small, clearly scoped change. Preserve the Apache 2.0 license and existing attribution notices.
4. Update documentation and tests or reproducible checks for any behavior changes.
5. Review your changes and commit them:

       git diff --check
       git add README.md simple-interest.sh
       git commit -m "Improve calculator input validation"
       git push -u origin fix/calculator-validation

   Adjust the staged paths and commit message to match your change.

6. Open a pull request from your branch to this repository's `main` branch. Summarize the change, link the related issue, and describe the checks performed.
7. Respond constructively to review feedback. A maintainer will review the contribution before merging.

## Calculator checks

Run from the repository root:

    bash -n simple-interest.sh
    printf '10000\n5\n2\n' | bash simple-interest.sh
    printf '1000\n5\n0.5\n' | bash simple-interest.sh
    printf '1000\n0\n1\n' | bash simple-interest.sh
    printf '0\n5\n1\n' | bash simple-interest.sh

Expected simple interest values are `1000.00`, `25.00`, `0.00`, and `0.00` respectively. Verify that negative values, text, empty input, and premature end of input produce an error and nonzero exit status:

    if printf '%s\n' '-100' '5' '1' | bash simple-interest.sh; then
        echo 'FAIL: negative principal was accepted'
    else
        echo 'PASS: invalid input was rejected'
    fi

Use ShellCheck if available. Keep financial inputs explicit: principal in one currency, annual rate as a percentage, and duration in years. Do not silently change the simple-interest formula into a compound-interest calculation.

For Django or React changes, include the relevant setup instructions and test commands in the pull request. Do not introduce backend or frontend dependencies into the standalone Bash utility.

## License

By submitting a contribution for inclusion, you agree to license it under the Apache License, Version 2.0, as described in `LICENSE`, unless explicitly stated otherwise under the license's contribution terms.