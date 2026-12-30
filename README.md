# Secondary Wax canary tap

This tap verifies independent delivery of [Wax Canary](https://github.com/uinaf/wax-canary).
The [installation check](trial/release.sh) compares the installed binary with the
immutable release on Apple silicon, Linux arm64 and Linux x64.

Follow the primary tap’s [manual review steps](https://github.com/uinaf/homebrew-wax-canary#manual-review)
in this repository. Create `wax-review` from this tap’s `main` and use this
tap’s [Update canary formula](.github/workflows/formula.yml) for every
dispatch, including the signed history check after merge.
