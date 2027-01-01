#!/bin/sh
# Build three isolated entry points and exercise only the non-display protocol.
set -eu
umask 077
mkdir -p .orbi
work=$(mktemp -d "$PWD/.orbi/form.XXXXXX")
trap 'rm -rf "$work"' EXIT
(
    cd compat/form
    export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
    timeout 60 ../../scripts/blood --frozen check --offline
    timeout 60 ../../scripts/blood --frozen lint
    timeout 90 ../../scripts/blood --frozen test --offline --engine native
    for entry in bad good oracle; do
        timeout 90 ../../scripts/blood --frozen build --offline "bloodorbi.form.$entry.main" -o "$work/$entry"
    done
)
cd "$work"
sha256sum bad good oracle
printf '%s\n' abc 0 1000 5 1 999 >fields
for arm in bad good; do
    timeout 5 env -i HOME="$work" PATH=/usr/bin:/bin \
        strace -f -qq -e signal=none -e trace=%net -e inject=%net:error=EPERM \
        -o network "./$arm" --replay <fields >"$arm.trace"
    test -f network && test ! -s network || { echo 'Expected no socket traffic' >&2; exit 1; }
    timeout 5 env -i ./oracle "$arm" <"$arm.trace"
done
printf '%s\n' 'dispatched=true' >dispatch
for wrong in bad.trace dispatch; do
    status=0
    timeout 5 env -i ./oracle good <"$wrong" || status=$?
    echo "good against $wrong: exit $status (expected 1)"
    test "$status" = 1
done
echo 'Quantity replay passed (no display)'
