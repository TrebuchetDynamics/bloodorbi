#!/bin/sh
# Drive the native compatibility assertions in a fresh, private working directory.
set -eu
umask 077
case $(timeout 5 ld.lld --version) in
    *'LLD '*) ;;
    *) echo 'BLOCKED: need LLVM LLD first on PATH' >&2; exit 1 ;;
esac
mkdir -p .orbi
work=$(mktemp -d "$PWD/.orbi/data.XXXXXX")
trap 'rm -rf "$work"' EXIT
(
    cd compat/data
    export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
    timeout 60 ../../scripts/blood --frozen check --offline
    timeout 60 ../../scripts/blood --frozen lint
    timeout 90 ../../scripts/blood --frozen build --offline -o "$work/probe"
)
cd "$work"
timeout -k 2 8 env -i ./probe </dev/null
