#!/bin/bash
# Points Casks/almanac.rb at Almanac's latest release, if it is newer.
# Needs gh, signed in or with GH_TOKEN set. Changes the file; doesn't commit.
set -euo pipefail
cd "$(dirname "$0")/.."
cask=Casks/almanac.rb
repo=ericwb/almanac

tag="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
new="${tag#v}"
[[ "$new" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Ignoring $tag: not a version like v1.2.3"; exit 0; }
old="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
if [ "$new" = "$old" ] || [ "$(printf '%s\n' "$old" "$new" | sort -V | tail -1)" = "$old" ]; then
  echo "Up to date: cask $old, latest release $new"
  exit 0
fi

# The release can exist before its disk images do; the next run picks them up.
assets="$(gh release view "$tag" --repo "$repo" --json assets --jq '.assets[].name')"
for slug in apple-silicon intel; do
  for f in "Almanac-$new-$slug.dmg" "Almanac-$new-$slug.dmg.sha256"; do
    grep -qxF "$f" <<<"$assets" || { echo "Waiting: $tag has no $f yet"; exit 0; }
  done
done

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" --repo "$repo" --dir "$tmp" --pattern 'Almanac-*.dmg*'
(cd "$tmp" && shasum -a 256 -c ./*.sha256)
sum() { shasum -a 256 "$tmp/Almanac-$new-$1.dmg" | cut -d' ' -f1; }

NEW="$new" ARM="$(sum apple-silicon)" INTEL="$(sum intel)" perl -pi -e '
  s/^(  version ")[^"]*/$1$ENV{NEW}/;
  s/^(  sha256 arm:\s+")[^"]*/$1$ENV{ARM}/;
  s/^(\s+intel: ")[0-9a-f]{64}/$1$ENV{INTEL}/;
' "$cask"
for want in "$new" "$(sum apple-silicon)" "$(sum intel)"; do
  grep -qF "\"$want\"" "$cask" || { echo "Couldn't update $cask" >&2; exit 1; }
done
echo "Updated almanac $old -> $new"
