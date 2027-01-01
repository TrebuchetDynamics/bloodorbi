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
# Inventory the Ubuntu development package outside the probe. curl_version()
# can trigger OpenLDAP hostname resolution even without a transfer.
timeout 10 /usr/bin/curl-config --version
timeout 10 /usr/bin/curl-config --ssl-backends
sha256sum /usr/lib/x86_64-linux-gnu/libcurl.so
cd "$work"
timeout -k 2 8 env -i PATH=/usr/bin:/bin HOME="$work" \
    strace -f -qq -e signal=none -e trace=%net -e inject=%net:error=EPERM \
    -o network ./probe </dev/null
test -f network && test ! -s network || {
    echo 'BLOCKED: expected an empty network trace; inspect the linked library offline' >&2
    exit 1
}
echo 'HTTPS BLOCKED: no independent guard or TLS receipts; requests=0'
