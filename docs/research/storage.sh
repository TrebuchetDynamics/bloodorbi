#!/bin/sh
# #102: offline filesystem/process check, not an installer. See storage.md.
# Fixture scripts deliberately expand their own variables, not ours.
# shellcheck disable=SC2016
set -eu
umask 077
export LC_ALL=C
unset TAR_OPTIONS
fail() { echo "$*" >&2; exit 1; }
bytes() { usage=$(du -sB1 "$1"); echo "${usage%%[[:space:]]*}"; }

# The expansion and verification budgets apply only to these exact inputs.
base=42fac03d2016ad46561e0917d6721feb6dcb9b29
git diff --exit-code --quiet "$base" -- blood.pin scripts bloodorbi || fail 'BLOCKED changed inputs'
extra=$(git ls-files -o -- scripts bloodorbi)
[ -z "$extra" ] && [ "$(stat -fc %S .)" = 4096 ] || fail 'BLOCKED unknown bounds'
case ${1-} in ''|0*|*[!0-9]*|????????*) fail 'Supply combined floor and reserve in MiB' ;; esac
[ "$1" -ge 2560 ] || fail 'BLOCKED reserve below minimum'
export reserve=$(($1 * 1048576))
uid=$(id -u)
[ "$uid" != 0 ] && [ -d .orbi ] && [ ! -L .orbi ] || fail 'Need private worktree and unprivileged owner'

# Check metadata without following links. An immutable input must also deny owner writes.
safe() {
    bad=$(find "$1" ! -uid "$uid" -print -quit) || fail 'unreadable owner'
    [ -z "$bad" ] || fail 'unsafe owner'
    bad=$(find "$1" ! -type d ! \( -type f -links 1 \) -print -quit) || fail 'unreadable tree'
    [ -z "$bad" ] || fail 'symlink, hard link or special file'
    bad=$(find "$1" -perm "/$2" -print -quit) || fail 'unreadable modes'
    [ -z "$bad" ] || fail 'writable cache'
}
digest=$(awk 'NR==2 {print $1}' blood.pin)
export input="$PWD/.tools/$digest/release.tar.gz"
safe .tools 022
[ -f "$input" ] || fail 'Run scripts/bootstrap first'
sum=$(sha256sum <"$input")
[ "${sum%% *}" = "$digest" ] || fail 'archive SHA-256 mismatch'

cleanup() {
    [ "$(stat -c %d:%i:%u "$work")" = "$identity" ] || fail 'Disputed trial root; preserve'
    chmod -R u+w "$work"
    rm -rf "$work"
}
start() {
    free=$(df -B1 --output=avail . | awk 'NR==2 {print $1}')
    [ "$free" -ge $((reserve + 4194304)) ] || fail 'BLOCKED disk'
    work=$(mktemp -d "$PWD/.orbi/storage.XXXXXX")
    export work TMPDIR="$work/tmp" PATH="$work/bin:$PATH"
    identity=$(stat -c %d:%i:%u "$work")
    trap cleanup EXIT
    trap 'exit 1' HUP INT TERM
    mkdir "$work/bin" "$TMPDIR"
    # Called again inside the real bootstrap immediately before streaming and extracting.
    cat >"$work/bin/admit" <<'SH'
#!/bin/sh
set -eu
used=$(du -sB1 "$work")
used=${used%%[[:space:]]*}
free=$(df -B1 --output=avail "$work" | awk 'NR==2 {print $1}')
echo "used=$used free=$free next_MiB=$1" >&2
need=$(($1 * 1048576))
[ $((used + need)) -le 1610612736 ] || { echo 'BLOCKED scratch' >&2; exit 1; }
[ "$free" -ge $((reserve + need)) ] || { echo 'BLOCKED disk' >&2; exit 1; }
SH
    cat >"$work/bin/curl" <<'SH'
#!/bin/sh
set -eu
admit 144
cat "$input"
SH
    cat >"$work/bin/tar" <<'SH'
#!/bin/sh
set -eu
if [ "$1" = -xzf ]; then admit 288; fi
exec /usr/bin/tar "$@"
SH
    printf '%s\n' '#!/bin/sh' 'touch "$work/unexpected"' 'exit 1' >"$work/bin/blood"
    chmod +x "$work"/bin/*
    export shared="$work/shared"
}
checkout() {
    admit 2
    mkdir "$1"
    cp --reflink=never -R scripts blood.pin bloodorbi "$1/"
}
bootstrap() { timeout 240 "$1/scripts/bootstrap" >"$work/bootstrap.log"; }
reject() {
    reason=$1; shift
    rc=0
    ( "$@" ) >"$work/rejected" 2>&1 || rc=$?
    [ "$rc" = 1 ] || fail "Expected exit 1: $reason (got $rc)"
    grep -F -- "$reason" "$work/rejected" || fail "Expected: $reason"
}
finish() {
    admit 0
    [ ! -e "$work/unexpected" ] || fail 'PATH compiler selected'
    cleanup
    trap - EXIT
    [ ! -e "$work" ] || fail 'Trial retained'
    echo "clean $arm free=$(df -B1 --output=avail . | awk 'NR==2 {print $1}')"
}

# Separate control checkout; never corrupt a comparison or the acquired input.
controls() {
    reserve=9223372036854775807 reject 'BLOCKED disk' admit 0
    reject 'BLOCKED scratch' admit 1536
    checkout "$shared"
    uid=$((uid + 1)) reject 'unsafe owner' safe "$shared" 022
    reject 'writable' safe "$shared" 222
    chmod g+w "$shared"
    reject 'writable' safe "$shared" 022
    chmod g-w "$shared"
    ln -s "$input" "$shared/link"
    reject 'symlink' safe "$shared" 022
    rm "$shared/link"
    reject 'Run scripts/bootstrap first' timeout 15 "$shared/scripts/blood" --version
    printf '%s\n' '#!/bin/sh' 'printf partial' 'echo interrupted >&2' 'exit 1' >"$work/bin/curl"
    reject interrupted bootstrap "$shared"
    [ -z "$(ls -A "$shared/.tools")" ] || fail 'Partial publication'
    printf '%s\n' '#!/bin/sh' 'printf partial' >"$work/bin/curl"
    reject 'archive SHA-256 mismatch' bootstrap "$shared"
    printf '%s\n' '#!/bin/sh' 'admit 144 && cat "$input"' >"$work/bin/curl"
    bootstrap "$shared"
    printf '%s\n' '#!/bin/sh' 'echo "GNU ld (fixture)"' >"$work/bin/ld.lld"
    chmod +x "$work/bin/ld.lld"
    reject 'Need LLVM LLD' timeout 300 "$shared/scripts/verify"
    rm "$work/bin/ld.lld"
    sed -i 's/assert main()? == 2/assert main()? == 0/' "$shared/bloodorbi/main_tests.blood"
    admit 256
    reject '2 != 0' timeout 300 "$shared/scripts/verify"
    grep 'passed=2 failed=1' "$work/rejected"
    cache=$shared/.tools/$digest
    printf X | dd of="$cache/install/blood" bs=1 conv=notrunc status=none
    reject 'installation SHA-256 mismatch' bootstrap "$shared"
    reject 'installation SHA-256 mismatch' timeout 15 "$shared/scripts/blood" --version
    [ "$(dd if="$cache/install/blood" bs=1 count=1 status=none)" = X ] || fail 'Damage overwritten'
}

# Foreground pipeline: sample allocated blocks while verification runs. Carry the
# producer's actual status explicitly, not the status of the sampling process.
measure() {
    admit 256
    rm -f "$work/status"
    {
        rc=0
        timeout 300 "$dir/scripts/verify" >"$work/verify.log" 2>&1 || rc=$?
        echo "$rc" >"$work/status"
    } | (
        count=0
        while [ ! -s "$work/status" ]; do
            count=$((count + 1))
            [ "$count" -le 6100 ] || fail 'Sampling limit'
            # Blood renames temporary cache entries during a scan. Only tolerate
            # that race for live samples, never for admission or final totals.
            blocks=$(find "$work" -ignore_readdir_race -printf '%b\n')
            printf '%s\n' "$blocks" | awk '{n+=$1} END {print 512*n}'
            sleep 0.05
        done
    ) >"$work/samples"
    [ "$(cat "$work/status")" = 0 ] || { cat "$work/verify.log" >&2; fail 'Verification failed'; }
    grep 'executed=3 passed=3 failed=0 skipped=0 refused=0' "$work/verify.log"
    grep 'Native CLI smoke passed' "$work/verify.log"
    admit 0
    final=$(bytes "$work")
    peak=$(awk -v max="$final" '$1>max {max=$1} END{print max}' "$work/samples")
    echo "$arm $phase $peak $final $(bytes "$dir") $(bytes "$dir/build")"
    (cd "$work" && du -sB1 -- */.tools/*/install */.tools/*/.cache */build *.log)
    if [ "$arm" != local ]; then echo "shared=$(bytes "$shared")"; fi
}

compare() {
    case $arm in
        archive)
            admit 144
            mkdir "$shared"
            cp --reflink=never "$input" "$shared/release.tar.gz"
            chmod -R a-w "$shared" ;;
        independent)
            checkout "$shared"
            bootstrap "$shared"
            chmod -R a-w "$shared" ;;
    esac
    dir=$work/a
    for phase in cold warm second; do
        if [ "$phase" = second ]; then dir=$work/b; fi
        if [ "$phase" != warm ]; then
            checkout "$dir"
            mkdir "$dir/tmp"
            TMPDIR=$dir/tmp
            # Redirect only the fixture's archive or tools path. The independent
            # installation gets a private writable home per checkout, not per pin.
            case $arm in
                archive)
                    sed -i '/^    timeout 185 curl /,+1d; s|\$1/release.tar.gz|$shared/release.tar.gz|g; s|\$stage/release.tar.gz|$shared/release.tar.gz|g' "$dir/scripts/bootstrap" ;;
                independent)
                    mkdir -p "$dir/.tools/$digest"
                    sed -i 's|^tools=.*|tools=$shared/.tools|; /export HOME=/s|\$cache|$root/.tools/$digest|g' "$dir/scripts/bootstrap" ;;
            esac
        fi
        if [ "$arm" != local ]; then safe "$shared" 222; fi
        safe "$dir" 022
        bootstrap "$dir"
        safe "$dir" 022
        measure
        safe "$dir" 022
        if [ "$arm" != local ]; then safe "$shared" 222; fi
    done
}

for arm in controls local archive independent; do
    (
        start
        if [ "$arm" = controls ]; then controls; else compare; fi
        finish
    )
done
