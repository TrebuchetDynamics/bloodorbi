#!/bin/sh
# Check driver only. Never run a child fixture outside the disposable namespace.
set -eu
blocked() { echo "BLOCKED: $*" >&2; exit 1; }
case ${1-} in ''|*[!0-9a-f]*) blocked 'supply the hexadecimal attempt ID' ;; esac
echo "attempt=$1 session=$1/process"
[ "$(id -u)" != 0 ] || blocked 'need an unprivileged worker'
[ "$(stat -fc %T /sys/fs/cgroup)" = cgroup2fs ] || blocked 'need cgroup v2'
cg=$(sed -n 's/^0:://p' /proc/self/cgroup)
[ -n "$cg" ] && [ -d "/sys/fs/cgroup$cg" ] || blocked 'unknown cgroup'
# Inspect only: this is NOT a grant to create, populate or kill a host scope.
if [ -w "/sys/fs/cgroup$cg" ] && [ -w "/sys/fs/cgroup$cg/cgroup.kill" ]; then
    echo 'cgroup v2: directory and kill file writable; containment unverified'
else
    echo 'cgroup v2: no writable scope; containment unavailable'
fi
sandbox() {
    seconds=$1; shift
    timeout -k 2 "$seconds" env -i PATH=/usr/bin:/bin HOME=/tmp BLOODORBI_PARENT=canary \
        bwrap --unshare-user --unshare-pid --unshare-net --unshare-ipc --unshare-uts \
        --unshare-cgroup --new-session --die-with-parent --cap-drop ALL \
        --ro-bind /usr /usr --symlink usr/bin /bin --symlink usr/lib /lib \
        --symlink usr/lib64 /lib64 --proc /proc --dev /dev --tmpfs /tmp "$@" </dev/null
}
sandbox 5 -- /bin/true || blocked 'need an approved namespace worker'
read -r tag revision <blood.pin
digest=$(sed -n '2s/ .*//p' blood.pin)
src=.orbi/upstream
[ "$(git -C "$src" rev-parse HEAD)" = "$revision" ] || blocked "need Blood $tag source at $revision"
dirty=$(git -C "$src" status --porcelain --ignored)
[ -z "$dirty" ] || blocked 'need clean upstream source'
lld=$(command -v ld.lld)
case $(timeout 5 "$lld" --version) in *'LLD '*) ;; *) blocked 'need LLVM LLD' ;; esac
result=$(sandbox 180 --ro-bind "$src" /src --tmpfs /src/.git --chdir /src \
    --ro-bind scripts /work/scripts --ro-bind blood.pin /work/blood.pin \
    --tmpfs /work/.tools --ro-bind ".tools/$digest/install" "/work/.tools/$digest/install" \
    --ro-bind "$lld" /tools/ld.lld --setenv PATH /tools:/usr/bin:/bin \
    --setenv BLOOD_JOBS 1 --setenv BLOOD_NO_VERDICT_CACHE 1 \
    -- /work/scripts/blood test --offline --engine native --timeout 10 \
    std/sys/process_tests.blood std/sys/process/io_tests.blood std/sys/process/spawn_tests.blood \
    std/sys/signals_tests.blood std/sys/poll_tests.blood \
    -k 'IoChild ' -k 'a single-child run returns' -k 'a child already gone' \
    -k 'a failed second drain' -k 'pipe creation hits EMFILE' -k 'Command.env overrides' \
    -k 'proc_exit_waiter uses kernel' -k 'waitid WNOWAIT' -k 'a live watcher reads' \
    -k 'a live poll queue wakes' -k 'a real child spawned while' -k 'system poll wakes on a real pipe' \
    -k 'system poll delivers more than' -k 'a system poll wait ends early') || {
    status=$?; echo "$result" >&2; exit "$status"
}
echo "$result"
case $result in
    *'executed=30 passed=30 failed=0 skipped=0 refused=0'*) ;;
    *) blocked 'expected 30 executed upstream cases on this pin' ;;
esac
(
    cd compat/process
    blood() {
        seconds=$1; shift
        timeout "$seconds" env -i PATH="$PATH" BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 \
            ../../scripts/blood --frozen "$@"
    }
    blood 60 check --offline
    blood 60 lint
    blood 90 build --offline -o ../../.orbi/probe
)
sandbox 8 --ro-bind .orbi/probe /probe -- /probe
echo 'NO-GO: new-session descendant survived group abort; real agents held'
