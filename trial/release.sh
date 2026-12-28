set -euo pipefail
case "$(uname -sm)" in
  'Darwin arm64') target=macos-arm64 ;;
  'Linux x86_64') target=linux-x64 ;;
  'Linux aarch64') target=linux-arm64 ;;
  *) exit 1 ;;
esac
tap=uinaf/wax-canary-secondary
formula=$tap/wax-canary
test "$(git -C "$(brew --repository "$tap")" rev-parse HEAD)" = "$GITHUB_SHA"
test ! -e Casks
test "$(git ls-files Formula)" = Formula/wax-canary.rb
brew trust --formula "$formula"
version=$(brew info --json=v2 "$formula" | jq -er '.formulae[0].versions.stable')
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
archive=wax-canary-$version-$target.tar.gz
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "v$version" -R uinaf/wax-canary -p "$archive" -D "$work"
gh release verify-asset "v$version" "$work/$archive" -R uinaf/wax-canary
unset GH_TOKEN
tar -xzf "$work/$archive" -C "$work" wax-canary
brew audit --strict "$formula"
brew install "$formula"
installed="$(brew --prefix "$formula")/bin/wax-canary"
cmp "$work/wax-canary" "$installed"
if [[ "$target" == macos-arm64 ]]; then
  codesign --verify --strict --all-architectures --check-notarization \
    -R='identifier "dev.uinaf.wax-canary" and anchor apple generic and certificate leaf[subject.OU] = "54QY62678F" and notarized' "$installed"
fi
brew test "$formula"
"$installed" --version
"$installed" --version --json | jq -e --arg version "$version" '.version == $version'
actual=$("$installed" --target)
printf 'Installed target: %s\n' "$actual"
test "$actual" = "$target"
if [[ "$version" != 0.5.0 ]]; then
  test "$("$installed" --archive)" = "$archive"
fi
shasum -a 256 "$work/$archive" "$installed"
