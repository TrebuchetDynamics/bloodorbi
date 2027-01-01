# Local transactions: use the distribution's libsqlite3 in DELETE mode

**Select the narrow Blood binding for K1/K2, not a product database.** Both
engines passed the local row and lock checks. Only the system route demonstrated
an in-process backup, a configurable wait at the contested operation and
recovery after flushing uncommitted pages. It also picks up distribution
security fixes without replacing Blood. No C shim, second application runtime,
network filesystem or WAL is required. This is a proposed **EXTENDED**
comparison: the [predecessor](../architecture/README.md#state-authority-and-evidence)
has no global transaction. No conformance pass or oracle change.

Generation Zero · existing ORBI · [#25](https://github.com/TrebuchetDynamics/bloodorbi/issues/25)
· run/attempt `e0ab6e93` · model/cost unknown · frozen base
`117cd32482bc5c0f88ef058579c28f4be64c0df4` · [probe revision
75351526d33c1e2ba7830f94c8dd18b07c54e4ef](https://github.com/TrebuchetDynamics/bloodorbi/tree/75351526d33c1e2ba7830f94c8dd18b07c54e4ef/compat/storage).
Verified #5 [PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80):
[green smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
on `4e6dea333b39bea7654d7b335fc2a646565405dd`, [review and merge](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
identical tree at `e29927a9f406f00952830ddcc90210de0c01b4cd` in ancestry.
No subsequent changes to CLI, pin, bootstrap, launcher or `scripts/verify`
through the base; the verification contract added OBCS and Arch checks.

## Reproduce on local Linux x86-64-v3

Use the [clean run](../verification.md#clean-run) prerequisites including Git,
Clang and genuine LLVM LLD. Add `libsqlite3-0` (runtime), `libsqlite3-dev`
(link) and `sqlite3` (reader) on Ubuntu 24.04; Arch `sqlite` supplies all
three. Only the comparison needs the CLI. Allow HTTPS to GitHub for initial
bootstrap and package fetch. The [driver](../../compat/storage.sh) takes no DB
path. Run from a private local worktree, **never against an existing store**.

```sh
set -eu
git rev-parse HEAD
timeout 240 scripts/bootstrap
timeout 15 scripts/blood --version
# Ubuntu (Arch: pacman -Q sqlite)
dpkg-query -W libsqlite3-0 libsqlite3-dev sqlite3
timeout 240 sh compat/storage.sh
git diff --check
# From a Docker host, repeat at committed HEAD inside the pinned Arch job:
timeout 900 sh scripts/verify-arch
```

[Blood 0.0.28](../../blood.pin) `#de7e0ab5`, store `#b6a0044a`.
The [bsqlite lock](../../compat/storage/bsqlite/package.lock) pins 0.1.0 from
`pkg/bsqlite` at `c3b7430d145ebedb7248e0b92a86780d14c8c211`. The first
`pkg fetch` must populate the provenance receipt (`--frozen` alone refused a
cold cache); require unchanged lock bytes, then frozen check, lint and offline
build. No application dependency or capability is added. `BLOCKED: need LLVM
LLD first on PATH` (exit 1) was a tool gap: put real LLD and system Clang
before local aliases, check `clang -print-prog-name=ld.lld`, rerun. Missing
packages, invalid receipts or unavailable CI block evidence, not an engine
verdict. Never bypass pin verification.

The 240 s storage check allows 90 s for the native frozen offline build and
120 s for the bsqlite build. If the driver reports
`bsqlite build (limit 120s): failed (exit 124)`, it exits with 124 before
bsqlite pass 1. Inspect the build log and elapsed time before rerunning.
Probe deadlines remain 3 s each for readiness and contention and 5 s per
setup, info, backup or reader command.

## Observations and limits

One focused comparison per platform, two fresh fixtures per engine, exit 0,
zero lint findings. Shell only handles tools, process faults and the independent
reader. Both native executables ran; `readelf -d` required `libsqlite3.so.0`
for the [system probe](../../compat/storage/native/main.blood). Its runtime
version and source ID matched the reader. It prints every compile option:
58 on Ubuntu, 54 on Arch; both `THREADSAFE=1`, `MUTEX_PTHREADS`,
`DEFAULT_PAGE_SIZE=4096`, `DEFAULT_SYNCHRONOUS=2`, `TEMP_STORE=1`.

- **Ubuntu 24.04.5** Clang/LLD 18.1.3, Noble security `3.45.1-1ubuntu2.15`,
  source `2024-01-30 16:01:20 e876e51a0ed5c5b3126f52e532044363a014bc594cfefa87ffb5b82257ccalt1`.
  `/usr/share/doc/libsqlite3-0/changelog.Debian.gz` records the WAL-reset fix
  in `.13` (LP #2171337) and FTS5 security patches in `.15`.
- **Arch** Clang/LLD 23.1.7, [pinned image and signed package snapshot](../../scripts/verify-arch)
  `2026/12/27`, `sqlite 3.55.0-1`, source
  `2026-12-07 14:18:39 c63252be05c68d554991a6c822b67595ea358916c16f2c27d1c611000e56alt1`.
  This is the Arch package revision, not a claim of pristine upstream bytes.

| Test | System library | [Pinned bsqlite](../../compat/storage/bsqlite/main.blood) |
| --- | --- | --- |
| Bound owner + evidence, commit 1, explicit rollback 9 | Only `1` and `1\|1` survived | Same |
| Duplicate owner, orphan evidence with FK enabled | `SQLITE_CONSTRAINT` (19), extended 1555 and 787 | `Error.Constraint`, `PrimaryKey` and `ForeignKey` |
| Second writer under held transaction | `BEGIN IMMEDIATE` → `SQLITE_BUSY` (5), 100 ms timeout; Ubuntu 100.41–100.48 ms, Arch 100.47–100.50 ms | `open_rw` → `Error.Busy` before a connection timeout can be set; Ubuntu 55–61 μs, Arch 50–60 μs |
| SIGKILL before commit, then reopen | `sqlite3_db_cacheflush`, nonempty journal; v1, no new index or rows | v1; private changes only, not a torn publish test |
| SIGKILL after commit, before close | v2, `by_owner` index, exactly owners 1, 2 and evidence `1\|1`, `2\|2` | Same |
| Restore to a different file | Blood called [online backup](https://www.sqlite.org/backup.html); CLI `.restore` recovered complete v2 | Quiescent CLI `.backup` and `.restore` recovered v2; no Blood backup demonstrated |

The parent waits up to 3 s for readiness, requires child signal status 137,
and bounds the contender to 3 s (monotonic operation under 2 s, native at
least 90 ms). New `sqlite3` processes reopen read-write for hot-journal
recovery and compare **all** rows, index presence and `user_version` after
setup, each kill and restore. Require `integrity_check=ok` and no
`foreign_key_check` rows. Negative control: a private v1 fixture containing
only the owner passed physical integrity but the same reader rejected it with
`Unexpected partial.db snapshot (wanted v1): ok` (exit 1). All private probe
directories removed. No power cut, torn sector, mid-commit kill, online
restore under load or hostile directory was tested.

The [bsqlite file contract](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/pkg/bsqlite/README.md#file-access-and-limits)
requires an exclusive rollback writer lease. Its `exec_params` prepares,
binds and releases each statement before closing the owning database.
Fail-fast contention is **not** data loss. The lease, private staging and
need for an external backup in this test are why we decline that route,
not evidence of corruption. Never mix engines on one open store.

## Contract for a later persistence owner

- Support only reviewed distribution builds on the tested ABI. Record package
  revision, vendor fixes, source ID and options; require maintained security
  updates and rerun both probes on any library, platform or Blood change.
  An upstream version string or newer package alone is not qualification.
- Keep a private 0700 directory, umask 077, local filesystem with working
  locks and sync. Require rollback `DELETE` and [synchronous EXTRA](https://www.sqlite.org/pragma.html#pragma_synchronous)
  (includes directory sync after unlink). Set foreign keys before transactions.
  Use [BEGIN IMMEDIATE](https://www.sqlite.org/lang_transaction.html) and
  commit migration with version, transition with ordered evidence and intent.
  No claim until successful commit. Busy is a bounded conflict, never empty
  state. On integrity or uncertain commit failure stop, quarantine, reopen and
  verify or restore a verified backup offline. Reconcile external effects
  separately before retry. Record attempt, phase, code and cleanup result.
- The [FFI allowlist](../../compat/storage/native/package.blood) is probe-only.
  Pointer slots are 64-bit on both targets, opaque and process-local; never
  persist or share them. Static NUL-terminated literals outlive calls; integer
  bindings copy values. Library-owned identification strings are borrowed,
  not freed. Check step and extended error before finalize; finish every
  initialized backup before closing either connection, finalize statements
  before close, close even a non-null failed open. No callback, retained
  Blood buffer or arbitrary SQL input. Assertions terminate the disposable
  probe; product error handling and other value lifetimes need separate review.
- **WAL held.** Require a demonstrated [WAL-reset fix](https://www.sqlite.org/wal.html)
  (3.51.3+, fixed 3.50.7/3.44.6 or verified vendor backport), same-host
  shared memory, sidecar permissions, FULL sync and tested checkpoint,
  concurrent-reader/writer, crash and restore policy. Under separate review,
  quiesce clients, verify backup, switch one connection and check returned
  mode, reopen and requalify. To reverse, drain users, checkpoint, return to
  DELETE and verify; never detach `-wal` or copy only a live main file.

**Hold dependents.** Join this run to the marked Runner PR, exact final head,
[Ubuntu](../../.github/workflows/toolchain.yml) and [Arch](../../.github/workflows/arch.yml)
head logs, independent boundary review and confirmed merge revision. Check
for later reverts. Revalidate any changed head; neither these observations,
an earlier green check nor issue closure authorizes release or transfer.
