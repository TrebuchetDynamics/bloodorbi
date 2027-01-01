#!/bin/bash
# Source receipt only. Use Bash for pipefail across the in-memory streams.
set -euo pipefail
export PATH=/usr/bin:/bin LC_ALL=C
umask 077
mkdir -p .orbi
work=$(mktemp -d .orbi/blooddive.XXXXXX)
trap 'rm -rf "$work"' EXIT
libc=/usr/lib/x86_64-linux-gnu/libc.so.6

preflight() {
    test -f "$1" && test ! -L "$1" || { echo 'missing blood.pin' >&2; return 1; }
    sum=$(sha256sum <"$1") || return 1
    test "${sum%% *}" = 8f5a4c4c79569048530d59506045643f1c140b3d7ea8fa8417d97519b8a89f2c || {
        echo 'changed blood.pin' >&2; return 1
    }
    test -f "$2" && test -s "$2" || { echo 'missing libc.so.6' >&2; return 1; }
}
source_sum() {
    sum=$(sha256sum) || return 1
    test "${sum%% *}" = a02bbfa4eb506980f764394e3dd17c3ba4b1dad39d70e445344388e38baaf784 || {
        echo 'source SHA-256 mismatch' >&2; return 1
    }
    echo "$sum"
}

refuse() {
    reason=$1; shift
    status=0
    "$@" 2>"$work/error" || status=$?
    test "$status" = 1 && test "$(cat "$work/error")" = "$reason" || {
        echo "Expected refusal: $reason" >&2; exit 1
    }
    echo "Rejected: $reason"
}
preflight blood.pin "$libc"
refuse 'missing blood.pin' preflight "$work/absent" "$libc"
sed '2s/^6/0/' blood.pin >"$work/changed"
refuse 'changed blood.pin' preflight "$work/changed" "$libc"
refuse 'missing libc.so.6' preflight blood.pin "$work/absent"
refuse 'source SHA-256 mismatch' source_sum </dev/null
sha256sum "$libc"

rev=1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f
get() {
    timeout 20 curl -qfsS --proto '=https' --max-time 15 --max-filesize 1048576 "$1"
}
# Independent basis: GitHub's recursive Git tree, not the archive checksum.
get "https://api.github.com/repos/TrebuchetDynamics/blooddive/git/trees/$rev?recursive=1" |
    jq -er --arg rev "$rev" 'select(.sha==$rev and .truncated==false) |
        .tree[] | select(.type!="tree") | [.mode,.sha,.path] | @tsv' |
    sort -k3 >"$work/git"
(cd "$work" && echo '0d53363fec11f1dc5026fad0cd12ef3eb46c6272b4f5a4efef94799155a1d31e  git' | sha256sum -c -)
for pass in first repeat; do
    mkdir "$work/$pass"
    (
        cd "$work/$pass"
        # Never unpack upstream files into the checkout or run upstream code.
        archive=$(get "https://codeload.github.com/TrebuchetDynamics/blooddive/legacy.tar.gz/$rev" | base64 -w0)
        bytes() { printf '%s' "$archive" | base64 -d; }
        bytes | source_sum
        # shellcheck disable=SC2016 # tar's child expands the member variables.
        bytes | tar -xz --to-command='
            set -eu
            case $TAR_MODE in 0664) mode=100644;; 0775) mode=100755;; *) exit 1;; esac
            blob=$(git hash-object --stdin)
            printf "%s\t%s\t%s\n" "$mode" "$blob" "${TAR_FILENAME#*/}"
        ' | sort -k3 >files
        cmp ../git files
        echo "$pass: all 68 Git blobs and modes match"
    )
done
echo 'BloodDive source verified; executable BLOCKED'
