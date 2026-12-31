# How much space must survive a retained delivery?

**Generation Zero · [#102](https://github.com/TrebuchetDynamics/bloodorbi/issues/102) · run/attempt `20689810` · 2026-12-31**

**Keep the per-checkout bootstrap.** A second checkout nearly doubled the
retained bytes. One independent installation saved **434,790,400 bytes**
across two checkouts, but only under one cooperating owner. Neither sharing
experiment established an immutable publisher boundary between agents.
No-go for sharing until separately specified and reviewed. No change to
bootstrap, linker selection, cleanup authority or dispatch.

For the separate host-wide retirement of 263 worktrees and unresolved evidence
custody, see [ODO-0001](odo-0001.md). Its free-space deltas are not checkout costs.

## Admission forecast (not measurements)

For one early delivery at a time, budget in MiB (1,048,576 bytes):

- Leave `R = max(2048, local floor) + max(512, local cleanup reserve)`
  **free**. Cleanup space is not staging space.
- Allow **1,152** for one active toolchain, build and sequential smoke or
  recovery work. A local checkout retained about 427 MiB; round up to **448**
  per retained checkout. The smoke can additionally hold one bad input, one
  staged archive and one expansion (`144 + 144 + 288` MiB), not another
  concurrent verifier. Preserve damaged bytes; a replacement is new work.
- Separately allow **128** per delivery for runner state and evidence, or
  more if required. This is a planning allowance, not a log limit: the
  excluded run directory already occupied 119,721,984 bytes at one reading,
  mostly agent support files. Budget source, Git, other loads and any larger
  evidence obligation separately.

Thus, before those allocations, plan `R + 1280 + 576 × retained`: **3,840,
4,416, 4,992 MiB** for zero, one or two retained deliveries at the minimum
reserve. With existing retained bytes already debited by `df`, require at
least `R + 1280` MiB available for a fresh slot, plus other outstanding
obligations. Don't double count occupied space or credit hoped-for cleanup.
If bounds, ownership or capacity are unknown, **hold admission**. Resolve
capacity with the owner; don't evict a disputed checkout to pass the gate.

## Measured allocated bytes

Each row includes a complete bootstrap and [native verification](../verification.md).
Cold starts A, warm reruns A without verdict reuse, second starts B with A
retained. Peak and final cover the **whole fixture**, including shared bytes,
logs and harness. Reclaimable is the measured private subtree of the active
checkout (A, A, B respectively), **only** after evidence is preserved and the
owner has verified identity, retention policy and cleanliness. Not a promise
of a particular change in filesystem free space.

| Layout | Run | Sampled peak | Final | Reclaimable |
|---|---|---:|---:|---:|
| Local | Cold | 458371072 | 447393792 | 447348736 |
| Local | Warm | 452055040 | 447401984 | 447356928 |
| Local | Second | 905887744 | 894930944 | 447426560 |
| Shared archive | Cold | 458371072 | 447397888 | 297664512 |
| Shared archive | Warm | 449241088 | 447401984 | 297668608 |
| Shared archive | Second | 756043776 | 745070592 | 297668608 |
| Independent | Cold | 458436608 | 447459328 | 12673024 |
| Independent | Warm | 447467520 | 447463424 | 12677120 |
| Independent | Second | 470339584 | 460140544 | 12677120 |

- **Tool and recovery:** installed payload 284,995,584–285,089,792 per
  installation; keep the verified archive (149,681,457 logical bytes) for
  offline recovery. The shared archive directory occupied 149,688,320;
  the independent root including archive and fixture sources occupied
  434,741,248. Never reclaim these with just one consumer. The ordinary
  verified `.tools` and build outside the fixtures occupied 447,266,816
  and 131,072 bytes at a separate reading.
- **Verification:** each checkout retained 12,468,224–12,480,512 in `.cache`
  and 131,072 in `build`. All nine runs executed and passed three native
  tests, zero skipped/refused, and passed the real CLI smoke. Warm was not
  free: native tests still executed and temporary space was still needed.
- **Evidence:** latest bootstrap and verification logs occupied 4,096 each
  in the fixture; they are overwritten per phase. The sanitized cumulative
  study transcript occupied 8,192 outside it. Retain evidence independently
  of any reclaimable worktree.

GNU `du -sB1` counts allocated storage on this 4,096-byte-block filesystem.
The foreground sampler sums `find -printf '%b'` in 512-byte units during
verification, sleeping 50 ms between scans, and includes the final reading.
These are observed high-water samples, not exact maxima or quotas. Short
spikes, concurrent renames and delayed allocation affect counts. Preflight
uses larger operation budgets, **not** peaks inferred from changes in `df`.
The first local run exited 1 when `du` lost a renamed cache entry during B.
Discarded that arm and repeated it once with `-ignore_readdir_race` for live
samples only; admission and final scans still fail on errors. No other arm
was repeated.

## Reproduce at the reviewed revision

The [#5 receipt](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
[PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) and
[green job](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
identify head `4e6dea333b39bea7654d7b335fc2a646565405dd`, reviewed and merged
as `e29927a9f406f00952830ddcc90210de0c01b4cd`. `git merge-base --is-ancestor`
and `git diff --exit-code` against the frozen [study base](https://github.com/TrebuchetDynamics/bloodorbi/tree/42fac03d2016ad46561e0917d6721feb6dcb9b29)
both exited 0 for ancestry and unchanged `scripts blood.pin bloodorbi
.github/workflows/toolchain.yml docs/verification.md` respectively. No revert
of the contract. The [check](storage.sh) is POSIX shell solely to drive those
processes, fault fixtures and Linux disk probes; no alternative Blood runtime.

Use a fresh assigned, unprivileged Linux x86-64-v3 checkout with the frozen
base available locally, the [documented prerequisites](../toolchain.md)
and genuine LLVM LLD first on `PATH`. Observed glibc 2.39, coreutils 9.4,
tar 1.35, strace 6.8, LLD 23.1.5.
The initial `ld.lld --version` reported GNU ld 2.42; selecting the installed
LLVM tools directory repaired this environmental problem. No linker bypass.
[Blood v0.0.28](../../blood.pin) at `c3b7430d145ebedb7248e0b92a86780d14c8c211`
reported `blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)`;
[compiler digest](../toolchain.md#identity) matched. Use the pin as data.

```sh
set -eu
umask 077
export LC_ALL=C R=2560  # raise R to the combined local minimum if higher
unset TAR_OPTIONS
git rev-parse HEAD
linker=$(timeout 5 ld.lld --version)
case $linker in *'LLD '*) echo "$linker" ;; *) echo 'Need LLVM LLD on PATH' >&2; exit 1 ;; esac
case $R in ''|0*|*[!0-9]*|????????*) echo 'Invalid reserve' >&2; exit 1 ;; esac
test "$R" -ge 2560 || { echo 'BLOCKED reserve below minimum' >&2; exit 1; }
# Reject unknown bounds and existing outputs before acquisition.
base=42fac03d2016ad46561e0917d6721feb6dcb9b29
extra=$(git ls-files -o -- scripts bloodorbi)
git diff --quiet "$base" -- blood.pin scripts bloodorbi &&
    test -z "$extra" && test "$(stat -fc %S .)" = 4096 ||
    { echo 'BLOCKED unknown inputs or filesystem' >&2; exit 1; }
for output in .tools build; do
    test ! -e "$output" && test ! -L "$output" ||
        { echo "BLOCKED existing $output; use a fresh checkout" >&2; exit 1; }
done
if test ! -e .orbi && test ! -L .orbi; then mkdir .orbi; fi
test "$(id -u)" != 0 && test -d .orbi && test ! -L .orbi &&
    test "$(stat -c %u .orbi)" = "$(id -u)" &&
    test "$(stat -c %d .orbi)" = "$(stat -c %d .)" ||
    { echo 'BLOCKED need owned local run directory' >&2; exit 1; }
free=$(timeout 5 df -B1 --output=avail . | awk 'NR==2 {print $1}')
need=$(((R + 1152 + 1536) * 1048576))
echo "before acquisition: available=$free required=$need"
test "$free" -ge "$need" || { echo 'BLOCKED disk' >&2; exit 1; }
mkdir .orbi/acquire
mkdir .orbi/acquire/tmp
export TMPDIR="$PWD/.orbi/acquire/tmp"
cat >.orbi/acquire/tar <<'SH'
#!/bin/sh
set -eu
if [ "$1" = -xzf ]; then
    free=$(timeout 5 df -B1 --output=avail . | awk 'NR==2 {print $1}')
    need=$(((R + 1536 + 288 + 208) * 1048576))
    echo "before extraction: available=$free required=$need" >&2
    test "$free" -ge "$need" || { echo 'BLOCKED disk' >&2; exit 1; }
fi
exec /usr/bin/tar "$@"
SH
chmod +x .orbi/acquire/tar
PATH="$PWD/.orbi/acquire:$PATH" timeout 240 scripts/bootstrap
timeout 300 scripts/verify
# Offline from here; ordinary verification above uses only bundled inputs.
sh -n docs/research/storage.sh
timeout 1200 sh docs/research/storage.sh "$R"
git diff --check
```

Before the single acquisition, after runner provisioning, allowed **2,688 MiB**
additional (1,152 ordinary plus 1,536 aggregate scratch): needed 5,502,926,848
available including reserve; observed 5,603,782,656. The acquisition used
`PATH="$PWD/.orbi/acquire:$PATH" timeout 240 scripts/bootstrap` with a local
pre-extraction `tar` probe forwarding to GNU tar. Before `-xzf`, `df` showed
5,453,971,456 free. `tar -tzvf` on the digest-verified input, summing
`(int(($3+4095)/4096)+1)*4096` per member, gave 285,368,320 padded bytes;
required ≤800 MiB and room for that plus 208 MiB, scratch and reserve.
The reproduction above uses the resulting 288 MiB expansion allowance.
Use only these known inputs. Ordinary `scripts/verify` exited 0 before
replay; its sampled footprint including tools was 458,387,456 bytes.

The check takes the combined reserve in MiB. It checks free and aggregate
allocated bytes before source copies (2 MiB), archive copies/streams (144),
extractions (288), verification (256 extra against the calibrated native run)
and after trials. These conservative allowances apply to this fixed workload
in an exclusive slot, not arbitrary builds, quotas or competing writers.
Unknown inputs or `BLOCKED disk` / `BLOCKED scratch` mean stop; re-establish
bounds or capacity before a new authorized attempt. No filling the disk.
Minimum observed comparison checkpoint free: **3,986,534,400**. Each control
or comparison ran alone; all trial roots, including the discarded attempt,
were removed. Only trial-owned scratch, never installed ORBI or another
checkout, was eligible. The normal toolchain, build and run evidence remain.

For attribution, the first `timeout 1200 sh docs/research/storage.sh 2560`
completed controls before the sampling failure. The successful continuation
used `sed 's/^for arm in controls local /for arm in local /' docs/research/storage.sh >.orbi/repeat.sh`
then `timeout 1200 sh .orbi/repeat.sh 2560` (exit 0). The published check
combines those cases; its Git blob is `744eab8c720aa166525aa34a1fee3c40ec3feb8b`.

## What the comparison does and does not authorize

The local arm streams only this delivery's verified archive through a fake
`curl` as in [smoke](../../scripts/smoke). The archive arm redirects just
archive reads in the disposable bootstrap to one verified read-only copy,
extracting separately. The independent arm bootstraps once into a separate
read-only root, points both fixture bootstraps there and keeps writable
home, cache, temporary files and build per checkout. No PATH compiler,
symlink or writable shared cache. The pinned tree check before execution,
archive check at bootstrap and [verification script](../../scripts/verify)
remain in force. The independent root saves most bytes but increases the
impact of damage; neither mode bits nor a digest check preclude a same-UID
writer changing a file after inspection. No live cross-agent mount, locking,
quota or crash-durability result. Missing publisher isolation is **not** a
compiler failure.

In the separate control root (443,576,320 final bytes), each rejection
exited **1**: simulated insufficient space and excess scratch, intentionally
mismatched expected UID (no privileged ownership changes), writable shared
and group-writable private inputs, link impersonation, missing installation,
interrupted stream, partial archive, false linker, failing native assertion
(`2 != 0`, two passed, one failed) and same-size compiler substitution.
Interrupted publication left no entry. A miss said `Run scripts/bootstrap
first`; substitution said `installation SHA-256 mismatch` on **both**
bootstrap and launch, leaving the damage intact despite an available good
archive. Preserve and investigate that installation, don't treat it as a
miss. The PATH trap was never executed.

**[F3](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/runner.py) /
[A4](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pilot_setup.py) · CORRECTED proposal only.**
Keep disputed work and evidence; clean independently identified resources
only under the existing owner's policy. This is not an oracle change or
conformance pass.

[PR #176](https://github.com/TrebuchetDynamics/bloodorbi/pull/176) records
this delivery. The measurement table and replay script were checked at
[`96b2921ac28a5858c92dd2ecb253d18ce228eabf`](https://github.com/TrebuchetDynamics/bloodorbi/commit/96b2921ac28a5858c92dd2ecb253d18ce228eabf);
the [native job on that revision](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52943257600/job/163914452441)
passed. That receipt does **not** cover later edits. Require the Runner's
final PR head, matching [head CI](../../.github/workflows/toolchain.yml),
independent review and confirmed merge. CI runs the native contract, not
this capacity study.
Revalidate changed inputs; never release dependents on this record, a
superseded check or closure alone.
