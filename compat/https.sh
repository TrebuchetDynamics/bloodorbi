#!/bin/sh
# Offline compatibility check only. No client, credential or fixture process.
set -eu
umask 077
mkdir -p .orbi
work=$(mktemp -d "$PWD/.orbi/https.XXXXXX")
trap 'rm -rf "$work"' EXIT
(
    cd compat/https
    export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
    timeout 60 ../../scripts/blood --frozen check --offline
    timeout 60 ../../scripts/blood --frozen lint
    timeout 90 ../../scripts/blood --frozen build --offline -o "$work/probe"
)
cd "$work"
timeout -k 2 8 env -i PATH=/usr/bin:/bin HOME="$work" \
    strace -f -qq -e signal=none -e trace=%net -e inject=%net:error=EPERM \
    -o network ./probe </dev/null
# Some library builds try local sockets during startup. Keep every denial
# in force; reject even an attempted Internet socket or any other trace.
awk '
    /^[0-9 ]*socket\(AF_UNIX, .* = -1 EPERM .*\(INJECTED\)$/ { denied++; next }
    { print "Unexpected network trace" > "/dev/stderr"; exit 1 }
    END { print "Denied AF_UNIX socket calls:", denied + 0 }
' network
echo 'HTTPS BLOCKED: no independent guard or TLS receipts; requests=0'
