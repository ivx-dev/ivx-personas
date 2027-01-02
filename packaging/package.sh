#!/bin/sh
# One person's package, checked and packed:
#   packaging/package.sh persona-NAME NINA-CAR IVX-HMI OUT
# Needs go, rpmbuild, python3 with yaml, and mender-artifact (or MENDER_ARTIFACT=its path). Unsigned: the fleet's release key signs it when it is published to the depot.
set -eu
umask 022   # a folder that a group may write is refused by the car
top=$(cd "$(dirname "$0")/.." && pwd)
plugin=$1 car=$(cd "$2" && pwd) hmi=$(cd "$3" && pwd)
mkdir -p "$4"
out=$(cd "$4" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-$(git -C "$top" log -1 --format=%ct -- "$plugin")}
export SOURCE_DATE_EPOCH
stage=$work/stage/usr/share/ivx/plugins
mkdir -p "$stage"
cp -r "$top/$plugin" "$stage/"
find "$stage" -type d -exec chmod 0755 {} +
find "$stage" -type f ! -perm /111 -exec chmod 0644 {} +
# The package's licences and notices go into CREDIT.md: her core refuses a person's package with a file that it does not
# know, and this one it knows. CC0's text goes where NOTICE names it for this person.
{
    printf '\n## This package\n\n'
    cat "$top/NOTICE"
    ! grep -q "^$plugin/.*CC0" "$top/NOTICE" || { printf '\n## CC0 1.0\n\n'; cat "$top/licences/CC0-1.0.txt"; }
    printf '\n## Apache License 2.0\n\n'
    cat "$top/LICENSE"
} >> "$stage/$plugin/CREDIT.md"
(cd "$car/core" && GOWORK=off go run ./cmd/nina-car-persona-pack -check "$stage/$plugin")
version=$(sed -n 's/^version: *//p' "$stage/$plugin/plugin.yaml")
rpmbuild -bb "$top/packaging/persona.spec" --target noarch --define "_topdir $work/rpm" --define "stage $work/stage" \
    --define "plugin $plugin" --define "version $version"
python3 -B "$hmi/market/release.py" plugin --machine any -o "$out" "$work/rpm/RPMS/noarch"/*.rpm
