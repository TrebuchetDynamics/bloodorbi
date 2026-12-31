# Local evidence: replace one validated JSON snapshot under a sibling lock

**Select derived JSON for OBCS and the early slice.** This decision covers
one bounded record in a private local directory, not append, a multi-file
transaction or a durable event history. Use monotonic deadlines; wall time
is evidence only. **No-go** for hostile or shared paths, power-loss guarantees
or leases that must survive restart or suspend. Keep those uses held until
respecified. A4 / K1 **EXTENDED** proposal, not an oracle change or a pass.

Generation Zero · existing ORBI · [#23](https://github.com/TrebuchetDynamics/bloodorbi/issues/23)
· run/attempt `8ba1ee92` · model/cost unknown. Frozen base
`d3a0a79a95b9dbf9bc1b7fdd0de3aaf642acaef4`;
[measured revision `2ab2e24de623552ce0d5afce117190e5d7828181`](https://github.com/TrebuchetDynamics/bloodorbi/tree/2ab2e24de623552ce0d5afce117190e5d7828181/compat/data).
[PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) supplied #5:
[green smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
at `4e6dea333b39bea7654d7b335fc2a646565405dd`,
[one review round](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249443570),
merged `e29927a9f406f00952830ddcc90210de0c01b4cd`. Verified ancestry and no
revert or net change through the frozen base in `bloodorbi`, `scripts`,
`blood.pin`, `docs/verification.md` or the PR workflow.

## Record boundary

The [native fixture](../../compat/data/main.blood) models a v1 record with
two required strings. The version belongs to the fixed filename. Example
(exact UTF-8, no final newline): `{"id":"9007199254740993","note":"λ😀"}`.
This is a compatibility vector, not the complete downstream event schema.

- **JSON: 41 bytes.** Cap the whole encoded record **before decoding**
  (256 bytes in this probe), then `std.json.decode_bytes<Event>` with
  `@std.Json(deny_unknown_fields: true)`. Require byte equality with
  `std.json.encode` and a decimal ID that parses as `u64` and prints back
  identically. Also bound fields before encoding and check the result size.
  This deliberately accepts only this writer's spelling, not general JSON
  canonicalization. No trimming, normalization, inferred defaults or ignored
  extensions. Change the version for a schema change.
- `λ😀` round-tripped; `\ud83d\ude00` decoded as 😀. Default decoding
  [replaces](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/json/parse.blood#L434-L439)
  a lone `\ud800` with U+FFFD. The initial decode-only assertion failed
  (exit 101); exact re-encoding rejects that repair and alternate escapes.
  Default derives can skip unknown keys; strict decoding rejected `x`.
  Invalid UTF-8, truncation, a second value, missing fields, an escaped
  duplicate `id`, numeric ID, `01` and overflow all failed publication.
  256 bytes validated; a valid 257-byte candidate failed both the byte gate
  and bounded file read. Each rejected replacement left the old bytes readable.
- `u64` parsed `18446744073709551615` exactly and refused one more. `f64`
  read `9007199254740993` as `9007199254740992`. Keep identities as strings
  end to end; never route them through a floating-point consumer. Opaque
  identifiers such as run IDs stay opaque. Use strings for exact ns on wire.
- **[bind.Pack](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/bind/pack.blood#L1-L61):
  24 bytes** for the same fields. Derived `pack`, `reader_with_limit`,
  `unpack` and `finished` round-tripped both strings, refused truncation,
  invalid UTF-8, trailing data and oversize. No field names: an extra suffix
  is rejected only by finishing, and reordered same-type fields can silently
  change meaning. The saved 17 bytes don't justify a binary version envelope
  and separate inspection tooling for comparison receipts.

## Publication and time contract

1. Require an owned stable working directory, private `0700` store, `077`
   umask and a fixed leaf. Reject any other spelling **before** opening,
   including empty, absolute, `..`, trailing slash or NUL. `lstat` rejected a
   substituted store link. `Fs.read_regular_bounded_nofollow` rejected a leaf
   link; it [still follows parents](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/fs.blood#L2080-L2090).
   Raw `Fs.write_atomic` replaces a symlink rather than refusing it. These
   checks do not defeat concurrent path swaps. No untrusted writers, path
   components, mounts or inherited permissions; fail closed without isolation.
2. `Fs.try_lock_path` opens a [sibling sentinel](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/fs/lock.blood#L1-L46).
   Reserve it permanently; never replace or unlink a live lock. A symlink
   failed and mode `000` gave **EACCES**, not contention. Locking is advisory,
   not fencing. Under the exclusive lock re-read and validate the old regular
   single-link `0600` snapshot. Require the expected generation before a real
   update; no blind retry or takeover based on timestamps. The probe tests
   replacement, not initial admission or stale-generation recovery.
3. `AtomicFile.create(path, 384)` creates an exclusive `0600` sibling.
   `write_all`, abort on error. Injected ENOSPC after **one real byte** left
   the old file and no temp. A separate writer paused at that same point;
   the contender observed `LOCK_NB` → `EAGAIN` and the complete old bytes.
   Killing the holder before rename released the lock but left **one**
   one-byte temp. Never promote it. Clean only identified, owned remnants
   after proving quiescence. Retry acquired the lock, changed the inode and
   read back the exact new bytes at `0600` before release.
4. `commit_durable_staged(.Stable)` traced file `fsync`, same-directory
   `renameat`, directory `fsync`. Upstream injected sync, close and rename
   faults preserved the old target. **SyncDir failure is already published**:
   quarantine and reconcile, don't claim success, roll back or blindly replay.
   Linux directory sync [suppresses EINVAL/ENOTSUP](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/fs/os.blood#L844-L866).
   Visibility isn't power-loss durability. No actual disk exhaustion, crash
   of the host, storage-cache validation or network filesystem trial.
5. Set one absolute deadline from `Clock.now()`; recompute remaining time,
   never renew on retry. The fake wall stepped **100 → 50 ns** at monotonic
   9 ns; rollback was reported and expiry still occurred at **10 ns**.
   Record `std.time.wall_ns()` as signed UTC epoch ns, flag regression and
   order by sequence, not timestamps. Linux [CLOCK_MONOTONIC](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/rt/sys.blood#L33-L39)
   excludes suspend; a [refused clock read returns zero](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/rt/sys.blood#L137-L153).
   Reject invalid/regressing elapsed readings or overflow; don't persist a
   monotonic deadline as portable authority. A deadline can't bound blocked I/O.

## Reproduce and gate

Unprivileged Ubuntu 24.04.5, Linux `7.0.0-44-generic` x86-64, ext4,
glibc 2.39, LLD 19.0.1, binutils 2.42, Git 2.43.0, strace 6.8, Bubblewrap
0.9.0. From a fresh checkout with the [native prerequisites](../verification.md),
acquire once, then work offline. Stop on any pin mismatch. Bootstrap verified
[archive and installed tree](../../blood.pin), compiler SHA-256
`988ce52183d0709b86602a9cc49d8a83282b25a636c196c384806868568cba10`,
`blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)`. Source tag and release
identity are separate checks, not proof of a reproducible compiler build.

```sh
set -eu
umask 077
mkdir -p .orbi
timeout 240 scripts/bootstrap
timeout 90 git clone --depth 1 --branch v0.0.28 --single-branch https://github.com/anomalyco/blood.git .orbi/upstream
for t in list language std ffi; do timeout 15 scripts/blood guide "$t" >.orbi/"$t"; done
sh -n compat/data.sh
timeout 240 sh compat/data.sh
git diff --check
```

The [check driver](../../compat/data.sh) only invokes the frozen offline
compiler and isolates scratch. All above exited 0; zero lint findings, four
summary lines ending `retry published new inode 0600`. Scratch removed;
clean status. During development the identical probe was traced with
`timeout 240 strace -f -qq -e trace=fsync,rename,renameat,flock,kill -o .orbi/data.trace sh compat/data.sh`
(exit 0). Keep traces private. Negative control: with GNU ld masquerading as
`ld.lld`, `timeout 20 sh compat/data.sh` exited **1**, `BLOCKED: need LLVM LLD first on PATH`.
Selecting genuine LLVM LLD fixed the environment, not the pin.

Pinned source tests (separate isolated worker step, requires permitted
user/PID/network namespaces and writable private tmpfs):

```sh
set -eu
read -r tag revision <blood.pin
src=.orbi/upstream
test "$(git -C "$src" rev-parse HEAD)" = "$revision"
dirty=$(git -C "$src" status --porcelain --ignored)
test -z "$dirty"
digest=$(awk 'NR==2{print $1}' blood.pin)
timeout -k 2 180 env -i PATH=/tools:/usr/bin:/bin HOME=/tmp BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 \
  bwrap --unshare-user --unshare-pid --unshare-net --new-session --die-with-parent --cap-drop ALL \
  --ro-bind /usr /usr --symlink usr/bin /bin --symlink usr/lib /lib --symlink usr/lib64 /lib64 \
  --proc /proc --dev /dev --tmpfs /tmp --ro-bind "$src" /pin --tmpfs /pin/.git --tmpfs /src --chdir /src \
  --ro-bind scripts /work/scripts --ro-bind blood.pin /work/blood.pin --tmpfs /work/.tools \
  --ro-bind ".tools/$digest/install" "/work/.tools/$digest/install" --ro-bind "$(command -v ld.lld)" /tools/ld.lld \
  -- /bin/sh -ec 'cp -R /pin/. .; exec /work/scripts/blood "$@"' sh test --offline --engine native --timeout 10 \
  std/sys/fs_tests.blood std/sys/fs/lock_tests.blood std/sys_time_tests.blood std/time_tests.blood \
  std/json_tests.blood std/json/derive_fields_tests.blood std/bind/pack_tests.blood std/bind/bind_tests.blood \
  -k 'Fs.write_atomic ' -k 'Fs.read_regular_bounded_nofollow uses' -k 'AtomicFile' \
  -k 'lock_path stays held' -k 'SystemFs rejects directory' -k 'sentinel naming' \
  -k 'Clock.Live reads' -k 'Clock.sleep returns' -k 'a derived struct' \
  -k 'strings decode, validate' -k 'integers, Number.text' -k 'Pull.with_surrogates' \
  -k 'reader_with_limit accepts' -k 'invalid discriminants, integer' -k 'all scalar widths'
```

Source `c3b7430d145ebedb7248e0b92a86780d14c8c211`. First with a read-only
source cwd: exit 1, **21/22**; `P1-2` writes bare relative test files.
One repeat above with a writable disposable copy: exit 0, **22/22** native,
zero skipped/refused; source remained clean and tmpfs was discarded.
Missing namespaces or a read-only test cwd block the experiment; neither
is evidence against replacement. No fallback to live storage.

The [clean verification block](../verification.md#clean-run) also exited 0
on the measured revision: offline smoke, 3/3 native tests, zero lint findings,
ELF build, CLI smoke including `bogus` exit 2 and `version` exit 0.
[PR-head CI](../../.github/workflows/toolchain.yml) now runs the focused
probe as well. **Release held** pending the matching run/PR, actual final
head and green independent checks, pinned worker evidence, independent
review and confirmed merge revision. Revalidate changed heads and check
for reverts. Neither this report, superseded results nor closure releases
dependents. Requalify the pin before upgrades; any difference affecting the
oracle needs a separate reviewed decision.
