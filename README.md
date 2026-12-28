# Secondary Wax canary tap

This tap verifies independent delivery of [Wax Canary](https://github.com/uinaf/wax-canary).
The [installation check](trial/release.sh) compares the installed binary with the
immutable release on Apple silicon, Linux arm64 and Linux x64.

Create `wax-review` at the current main commit. Dispatch
[Update canary formula](.github/workflows/formula.yml) from main with the
latest stable version without `v`. Inspect the signed branch before opening
a PR. A rerun only verifies the existing review commit. If the first run
stopped before pushing, confirm the branch still points to main and start
a new dispatch. After merge, dispatch the same version to verify signed history.
