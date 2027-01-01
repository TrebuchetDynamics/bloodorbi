#!/bin/sh
# Process and independent-reader boundary for the two Blood storage probes.
set -eu
umask 077
case $(timeout 5 ld.lld --version) in
    *'LLD '*) ;;
    *) echo 'BLOCKED: need LLVM LLD first on PATH' >&2; exit 1 ;;
esac
mkdir -p .orbi
work=$(mktemp -d "$PWD/.orbi/storage.XXXXXX")
holder=
cleanup() {
    if [ -n "$holder" ]; then
        kill -KILL "$holder" 2>/dev/null || :
        wait "$holder" 2>/dev/null || :
    fi
    rm -rf "$work"
    echo 'Private storage removed'
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

reader() {
    timeout 5 env -i sqlite3 -batch -bail -init /dev/null "$@"
}
reader -version

# Read-write reopen allows SQLite itself to recover a hot rollback journal.
check() {
    actual=$(reader "$1" "PRAGMA integrity_check; PRAGMA foreign_key_check;
        PRAGMA journal_mode; PRAGMA user_version;
        SELECT count(*) FROM sqlite_schema WHERE type='index' AND name='by_owner';
        SELECT id FROM owner ORDER BY id;
        SELECT id, owner_id FROM evidence ORDER BY id;")
    expected="ok
delete
1
0
1
1|1"
    if [ "$2" = 2 ]; then
        expected="ok
delete
2
1
1
2
1|1
2|2"
    fi
    [ "$actual" = "$expected" ] || {
        echo "Unexpected $1 snapshot (wanted v$2): $actual" >&2
        exit 1
    }
    echo "$1 v$2: complete schema, owners and evidence; integrity and FK clean"
}

interrupt() {
    rm -f ready
    env -i ../probe "$1" >ready &
    holder=$!
    timeout 3 sh -ec 'until grep -qx ready ready; do sleep 0.02; done'
    if [ "$1" = before ]; then
        if [ "$engine" = native ]; then test -s state.db-journal; fi
        timeout 3 env -i ../probe contend
    fi
    kill -KILL "$holder"
    status=0
    wait "$holder" || status=$?
    holder=
    test "$status" = 137
    echo "SIGKILL $1 commit: $status"
}

for engine in native bsqlite; do
    echo "=== $engine ==="
    (
        cd "compat/storage/$engine"
        export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
        build_limit=90
        if [ "$engine" = bsqlite ]; then
            build_limit=120
            cp package.lock "$work/expected.lock"
            timeout 60 ../../../scripts/blood pkg fetch
            cmp package.lock "$work/expected.lock"
        fi
        timeout 60 ../../../scripts/blood --frozen check --offline
        timeout 60 ../../../scripts/blood --frozen lint
        build="$engine build (limit ${build_limit}s)"
        echo "$build: starting"
        timeout "$build_limit" ../../../scripts/blood --frozen build --offline -o "$work/probe" || {
            status=$?
            echo "$build: failed (exit $status)" >&2
            exit "$status"
        }
        echo "$build: complete"
    )
    if [ "$engine" = native ]; then
        readelf -d "$work/probe" >"$work/links"
        grep -F 'Shared library: [libsqlite3.so.0]' "$work/links"
        timeout 5 env -i "$work/probe" info
    fi
    root=$PWD
    for pass in 1 2; do
        echo "pass $pass"
        mkdir "$work/$engine-$pass"
        cd "$work/$engine-$pass"
        timeout 5 env -i ../probe init
        check state.db 1
        interrupt before
        check state.db 1
        interrupt after
        check state.db 2
        if [ "$engine" = native ]; then
            timeout 5 env -i ../probe backup
        else
            reader state.db '.backup backup.db'
        fi
        reader restored.db '.restore backup.db'
        check restored.db 2
        cd "$root"
    done
done
