# Verify the native BloodOrbi CLI

Start at a clean checkout on Linux x86-64-v3 with glibc 2.27+ and the
[bootstrap prerequisites](toolchain.md). For linking and process checks use
GNU binutils, genuine LLVM `ld.lld` first on `PATH`, `file`, `cmp` and `strace`
with permission to trace your own children. On Ubuntu 24.04 the additional
packages are `binutils lld file diffutils strace`. No provider, credentials,
previous executable or display is needed.

## Clean run

Run this block at the final head. Both status listings must be empty. The
[Ubuntu PR job](../.github/workflows/toolchain.yml) checks out the PR head and
uses the same [application check](../scripts/verify) after bootstrap.

```sh
set -eu
git rev-parse HEAD
git status --porcelain
sh -n scripts/bootstrap
sh -n scripts/blood
sh -n scripts/verify
sh -n scripts/verify-obcs
timeout 240 scripts/bootstrap
timeout 15 scripts/blood --version
timeout 15 scripts/blood --help
timeout 15 scripts/blood --help-all
timeout 180 scripts/smoke
timeout 300 scripts/verify
timeout 300 sh scripts/verify-obcs
git diff --check
git status --porcelain
```

Expect Blood 0.0.28, `Offline toolchain smoke passed`, zero lint findings,
48 native tests executed and passed (seven CLI and 41 execution, none skipped
or refused), an ELF 64-bit x86-64 executable and `Native CLI smoke passed`.
The CLI tests use Blood's argument, memory filesystem and capture layers
and check mixed findings in different orders. The shell drives tools and
observes processes; an independent [Blood reader](../scripts/check-cli.blood)
checks the release binary's JSON. YAML provisions the Ubuntu job. Test verdict
reuse is disabled. A cached verdict or a build alone is not a test run.

The separate [OBCS check](../scripts/verify-obcs) builds `build/obcs` from
an isolated package copy with no sibling application. Expect zero lint
findings, 169 native tests passed (eight reader, six registry, 15 result ledger,
eight BEQP, 23 causal trace, 15 fixture, 14 [F3 retention](obcs/results.md#retention-and-interruption),
15 [measurement](research/measurement-format.md), 26 [benchmark integrity](research/benchmark-integrity.md),
five [sensitivity controls](obcs/results.md#calibrate-the-observer),
three [H3 integrity cases](obcs/results.md#detect-weakened-verification),
seven [A installation and CLI checks](obcs/results.md#installation-and-safe-first-run),
eight [D1 and D3 dependency checks](obcs/results.md#scoped-dependency-barriers),
16 [E1 and E2 admission checks](obcs/results.md#admission-order-and-fairness);
none skipped or refused), deliberate process refusals for a missing prior,
hard-linked inputs and a changed requirement at the same revision, then
`OBCS reader smoke passed`. The inventory smoke checks 69 empty-set gaps,
67 gaps with two synthetic bindings and rejection of missing, linked, swapped,
oversized, unexpected or unpinned inputs, then `OBCS inventory smoke passed`.
The [BEQP replay](obcs/manifest.md) compares canonical offline records across
locales and rejects changes, private input and writable or substituted intake,
then prints `BEQP replay smoke passed`. The [offline fixture control](obcs/results.md#offline-fixture-boundary)
requires exact stdout and stderr (including LF), rejects an extra line, checks
both removal records, live refusal before and after synthetic cleanup and no
reuse of the observer directory, then prints `OBCS offline fixture smoke passed`.
See the [v1 authoring guide](obcs/scenarios.md) and [inventory guide](obcs/inventory.md)
for recovery, and the [result precedence table](obcs/results.md) and
[local comparison guide](obcs/results.md#compare-synthetic-traces) for ledger and trace controls.
The standalone ledger checks conflicting trace flags in both orders: no
omission in the disputed mode, but a witnessed violation or an omission
proved in a different mode still counts.
The trace replay checks fresh versus reused captures after a damaged completion
and rejects absence on a broken tape even with a contract error or a second
completion for the same mode. Despite a bad register it detects a duplicate
request, a `..` path escape and a changed suffix without guessing the root.
It distinguishes two premature publications by whether they also precede
`return` and checks timing even for a frozen repeat.
To run only the native suite vectors after bootstrap:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native)
```

For the 15 measurement tests alone, including the three fixed JSON inputs,
run the [exact-byte replay and digest check](research/measurement-format.md#replay-the-chain).
These are pre-suite contract checks, not BO10X results.
For the separate 26 benchmark integrity checks, follow the
[per-key and assertion replay](research/benchmark-integrity.md#replay). The
weakened copy there must fail the raw ownership control.

## Replay engine observations

From the root after bootstrap:

```sh
(cd bloodorbi && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'execution:')
```

Expect 41 executed and passed. This is the package-local [execution v1](architecture/execution.md#operation-contract)
seam, not a CLI command or an engine trial. Start a `Recording` with the
controller's current key. Call `observe` once per sealed record, including
rejected and truncated records. The controller supplies `Capture`, **not**
the engine. Nonzero handles refer to immutable private records (including
manifest and pin), not credentials or guessed IDs. `NotCreated` precedes
allocation, `NoId` means the protocol has none, `Missing` is a gap. A missing
attempt, lease or expected native session on an otherwise matching receipt
is a gap, not proof of another owner. A replay binds its handle even when the native event ID
already identifies a duplicate; conflicting reuse is not counted again.
On an ID-less channel require exclusive custody, one outstanding turn and a stable
original record handle across replay. Without this association don't attribute
by time or content. Use separate operation IDs for concurrent activities of
the same kind and each physical submission. Keep each native request and its
stop on the same producer/channel with the same request ID. Concurrent turns
on one channel need distinct request IDs. Check each terminal against all
open broker submissions, even when its operation has an engine start or ack.
Without a matching engine turn, the terminal must uniquely identify its
submission by request ID (or `NoId` for one exclusive turn).
An ID-less engine turn and a competing ID-less submission leave a `Partial`
gap in either terminal order. Operation labels cannot resolve the ambiguity;
the journal retains both terminals and still counts the physical submission.
Even if the engine starts turn 1 with ID 10 and then starts turn 2 with ID 11
**after** the ID-less send and usable reply for turn 2, closing turn 2 first
cannot resolve the overlap. Both orders still give `Partial`. The same is
true if the submission and reply carry ID 10, which collides with turn 1.
With ID 11 on both the submission and reply, both matching terminals count
in either order and this replay has no gap.

Queued steering and follow-ups require matching dispositions before exit.
Queue a follow-up on a distinct operation. For ID-less turns, wait for the
prior terminal before delivery. Delivery may precede a start or ack for the
new turn, but delivery on an already started or acknowledged operation is a
`Conflict`. The new turn needs its own terminal. A late broker send remains counted
but cannot establish a usable turn. An ambiguous reply or a usable reply
first observed after the terminal or process exit cannot close a gap. If a
conflicting record changes operation, neither operation can rely on that
record for authority or restore evidence. Parents name earlier journal positions.
Validated pairs also carry dependencies: a tool result depends on its start
without requiring a redundant native parent. A terminal records `UnknownOutcome`
if its operation or a causal ancestor's operation still has an unverified
required write, a running tool or an open model request. This holds even
when ambiguous attribution prevents terminal credit. In the ID-less replay,
link both terminals to a pending write on operation 3: either arrival order
leaves `UnknownOutcome` after readback. With no links, the unrelated write
can finish before exit and the gap stays `Partial`. Foreign or invalid
captures cannot establish these links. Later readback cannot erase a gap at
either boundary. Match a required write and its readback by operation and
request ID (including `NoId`).

Native counters order one producer/channel only; UTC may regress. A valid
but unattributable terminal occupies its counter without settling a turn.
With engine starts 10 and 11 at counters 1 and 2 and the ID-less send between
them, link **only turn 1** to a pending write. Terminals at counters 3 and 4
leave `UnknownOutcome` in either order, even when turn 2 arrives first.
Invalid captures cannot fill a missing counter.

Synthetic examples for one fact: `v1 tool-start`, `{"v":1,"event":"tool-start"}`
plus LF, or that JSON prefixed with `data: ` and followed by two LFs. Split
anywhere, including inside UTF-8. The recorder keeps size, SHA-256 of at most
4096 bytes and the opaque reference, never the text. Unknown kinds and parse
failures remain inspectable through that reference. `frame_counts` separates
unknown records from known normalized ones; bad includes gaps and conflicts.
Only `Normalized` facts contribute to semantic counts. Synthesis cannot
supply reported usage or price. `evidence_gap` reports
missing evidence, **not** a verdict. On `UnknownOutcome` reconcile the
original operation with independent readback; do not resubmit. A stale frame
needs the matching attempt and lease, not relabeling.

#419 trace links only: OBCS-ENGINE-PROTOCOL, SESSION, USAGE and RECOVERY;
BO10X-HARNESS-018 frame accounting. ODO-0010 startup/refusal and recovery
controls cover BO10X-FAILURE-001 and BO10X-HARNESS-017. Compare a scoped
broker reply to its witnessed submission, not local readiness, stdout or a
scheduled resume. A native resume response alone remains `Unverified`;
require an independently verified copy and matching observed position for
`Restored`. After process exit a new continuation claim stays in the journal
but cannot establish live recovery in that scope. No candidate, conformance,
grant or performance result follows.

## Reproduce the Arch Linux PR check

On a Linux x86-64-v3 Docker host with HTTPS access to Docker Hub, the Arch
Linux Archive and GitHub releases, start at the clean, committed PR head:

```sh
git rev-parse HEAD
time timeout 900 sh scripts/verify-arch
```

The [Arch job](../.github/workflows/arch.yml) uses Ubuntu 24.04 only as the
Docker host. The [launcher](../scripts/verify-arch) pins the official Arch
`base-devel-20261227.0.654923` **linux/amd64 manifest** by digest and uses only the
matching `2026/12/27` package snapshot. Pacman provisions binutils, Clang, LLD,
file, diffutils and strace inside the disposable container. The launcher drops to
UID/GID 1000 with no capabilities or new privileges **before** unpacking
`git archive HEAD`. No host mounts, `.git`, working edits, credentials or
host compiler cache are passed in. The container and temporary tar are
removed on exit; Docker may retain the public base image.

Check the logged head, `ID=arch`, non-root UID, Clang, linker and Blood versions,
and elapsed time. Expect the same clean-run results above. Only the first
bootstrap needs the release download. `scripts/smoke` tests offline cache
reuse with a rejecting `curl` and requires exit 1 for a changed archive and
a damaged installation in its disposable copy. A pull, package, tracing,
cache verification or native test failure fails the job; there is no host
retry. Check the pinned manifest and snapshot availability or child tracing
support rather than granting privileges or bypassing verification.

For each attempt retain the **Arch Linux / native** and **Blood toolchain /
smoke** check links with the PR head SHA. Compare both `version` and
`--version` lines in both logs against `bloodorbi 0.1.0-dev` (exit 0).
Missing or superseded checks are incomplete. Require both checks and
independent review on the final head and record the merge before admitting
dependent work. This check does not establish A1/A4 conformance.

## Disposable workload gate

For existing ORBI's [BloodDive receipt](research/blooddive.md#repeat-from-the-worktree-root),
repeat the public source comparison on the exact reviewed head. Exit 0 verifies
source only; `executable BLOCKED` means no visual trial or display fallback.

Neither native job proves containment. For the [Linux isolation decision](decisions/isolation.md),
check the exact-tree receipts and run the offline refusal controls. Without an
independently verified outer guard, stop before launching even a test child.
The measured profile is **no-go** for fixture runs and child supervision.

For the [GitHub HTTPS decision](decisions/github-https.md), run
`timeout 240 sh compat/https.sh` after bootstrap with libcurl development
files installed. This Ubuntu PR check tests offline response handling and
library options only. Expect `HTTPS BLOCKED` even on exit 0. Do not start a
loopback fixture without independent authorization and containment.

## Disposable quantity form v1 (#124)

Generation Zero, existing ORBI only. This is the **application-side** prerequisite
for [#10's N3/N4 trial](research/predecessor-visual.md#consent-and-future-obcs-n-cases-extended-not-a-pass),
not a change to OBCS or permission to run a desktop. The [Ubuntu PR job](../.github/workflows/toolchain.yml)
adds `libgtk-3-dev` for the [typed GTK 3 dialog binding](../compat/form/gtk.blood).
Only the fixture links GTK; no extra runtime, server, browser or driver. After
bootstrap on Linux x86-64, run from the root:

```sh
git rev-parse HEAD HEAD:compat/form
timeout 240 sh compat/form.sh
```

Frozen source identities: tree `2507f7fa905de2520a89d5a2f29e8264bcc4e796`
with [pinned Blood](../blood.pin), entries `bloodorbi.form.bad.main` (bad-v1)
and `bloodorbi.form.good.main` (good-v1). Don't select by window appearance.
The [check](../compat/form.sh) lints, runs [eight native tests](../compat/form/form_tests.blood),
builds both and `bloodorbi.form.oracle.main` offline, prints executable SHA-256s
and removes its private directory on exit. The binaries run `--replay` only,
with no display environment and a required empty network trace. Native tests
also exercise the sealed comparison using synthetic observations and captured
stdio, without opening a window. For just the tests:

```sh
(cd compat/form && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 90 ../../scripts/blood --frozen test --offline --engine native)
```

Each process starts empty. Feed one synthetic field per LF-terminated line
(max eight fields, 32 bytes each); each calls the same [Save handler](../compat/form/form.blood)
as one dialog response. No accounts or real data. Private stdout starts with
`VERSION replay`, then reset and one snapshot per handler: cumulative count,
exact field at Save, entire append-only store and inline error. The last three
are compact JSON values separated by spaces. The [independent oracle](../compat/form/oracle.blood)
compares the complete bytes, including final LF, against literals, not a
recalculation using the validator or a dispatch receipt.

| Handler | Quantity | good-v1 store | bad-v1 store |
| ---: | --- | --- | --- |
| 0 | empty | `[]` | `[]` |
| 1 | `abc` | `[]` | `[]` |
| 2 | `0` | `[]` | `[0]` |
| 3 | `1000` | `[]` | `[0]` |
| 4 | `5` | `[5]` | `[0,5]` |
| 5 | `1` | `[5,1]` | `[0,5,1]` |
| 6 | `999` | `[5,1,999]` | `[0,5,1,999]` |

**Offline replay requires all six Saves.** The sealed #10 trial instead requires
reset and exactly the first four Saves (`abc`, `0`, `1000`, `5`), ending with
`[5]` on good-v1 or `[0,5]` on the seeded bad-v1. The `1` and `999` boundary
checks belong only to replay. Neither comparison accepts a prefix: a replay
cut after `5` lacks both the boundaries for replay and the fresh marker binding
for a trial. Never trim or relabel a stream.

Only nonempty ASCII digits representing 1–999 save once and clear the error;
bad-v1 deliberately also accepts zero. Rejection leaves the store unchanged,
requests quantity focus and sets `Enter a whole number from 1 to 999`.
`oracle bad` matching means **defect reproduced**, not a fix. Expect both
scheduled matches, exit 1 with `Rejected good replay: expected reset and six exact Save observations`
for the bad trace and a fake dispatch, then `Quantity replay passed (no display)`.
An unexpected mismatch, extra/missing event, unknown reset, nonzero fixture exit
or incomplete stream invalidates the run. Check the tree, entry, input order and
private readback, then restart offline; never retry an uncertain click.

**Future launch requirements, not a launch instruction.** Require separate
approval and proven isolation per the [capability table](research/predecessor-visual.md#capability-table).
Use fresh disposable Sway/Wayland only, `GDK_BACKEND=wayland`, GTK 3.24.41,
1280×720 at scale 1, `LC_ALL=C.UTF-8`, Adwaita and `gtk-font-name=DejaVu Sans 11`
in the private GTK settings. Pin DejaVu Sans 2.37 regular TTF SHA-256
`ae7b7855e115a5966d8b1b3f80f254ccc117ec86f9965e202ee2940453837280`;
verify effective settings, no substitutions. A 480×220 scroll case is additional,
not a replacement. GTK limits the entry to 32 characters.

For each role and arm, a trusted custodian would start one `oracle ARM --trial`
with private non-terminal pipes. It seals a fresh random marker's SHA-256 in
memory **before** emitting exactly 16 lowercase hex bytes. Relay only those bytes
to the matching form's `--form` stdin and close that input. Keep pipes, processes
and readback inaccessible to the observer and driver. The marker appears on the
form; the application header replaces `replay` with its digest, never the text.
Return the independent visual transcription plus LF followed by the unmodified
application stream to the waiting oracle (4096 bytes maximum, then EOF).
Missing or mismatched readings or traces fail. Bound the whole trial externally,
discard private state on exit and prove cleanup. Neither marker agreement nor
these offline tests prove real focus, input, scrolling, unclipped text, fresh
frames or observer independence. No screenshot is an oracle input.

Join [#124](https://github.com/TrebuchetDynamics/bloodorbi/issues/124) run/attempt
`7ff643d4` (base `159228c8fd354636aa8b9ef778db08af90de22fc`) to
[PR #550](https://github.com/TrebuchetDynamics/bloodorbi/pull/550),
exact tested head, executable hashes, negative controls and cleanup. Require
both independent PR checks and review on the final head, confirmed merge and no
later reversal. Hold dependents; no visual qualification or release by closure.

## What `scripts/verify` runs

The standalone [package](../bloodorbi/package.blood) lives below the root
because Blood rejects a cache inside its package directory. The launcher keeps
its verified installation and cache in the sibling `.tools/`. Only the bundled
standard library is needed; [package.lock](../bloodorbi/package.lock) freezes
an empty dependency set. The pin has no `fmt` verb; use `lint` without `--fix`.
To reproduce the compiler stages or rebuild offline with the verified cache:

```sh
(
    set -eu
    mkdir -p build
    export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
    cd bloodorbi
    timeout 30 ../scripts/blood --frozen pkg fetch --offline
    timeout 60 ../scripts/blood --frozen check --offline
    timeout 60 ../scripts/blood --frozen lint
    timeout 120 ../scripts/blood --frozen test --offline --engine native
    timeout 180 ../scripts/blood --frozen build --offline --release -o ../build/bloodorbi
)
file build/bloodorbi
```

The smoke stage runs the release binary with `env -i`, a test-owned search
path and a fresh empty `HOME` also used as the working directory. `strace`
follows children, forces network syscalls to fail with `EPERM` and records
file, network, input and launch activity. Reject network attempts, worker
creation, another exec, stdin reads and filesystem mutations, even if the
final home is empty. Require `rmdir` cleanup. These checks witness this
binary and fixtures; they aren't a sandbox.

### Historical #5 mapping

Keep these four human observations byte-exact (final LF, other stream empty):

| Command | Exit | Only output |
| --- | ---: | --- |
| `build/bloodorbi version` | 0 | stdout: `bloodorbi 0.1.0-dev` |
| `build/bloodorbi --version` | 0 | stdout: `bloodorbi 0.1.0-dev` |
| `build/bloodorbi` | 0 | stdout: `Usage: bloodorbi version \| --version` |
| `build/bloodorbi bogus` | 2 | stderr: `Unknown command. Usage: bloodorbi version \| --version` |

Use `version` instead of `bogus` to recover.

### Candidate diagnostics (#84)

The [command reference](../README.md#command-reference) defines the v1 wire
format. These are separate candidate probes, **not** changes to the
[frozen #5 map or synthetic expectations](obcs/results.md#frozen-inputs-and-observations).
No parity result follows. Compare both identity spellings and bare help as
above (4601–4603); retain the human usage error (4604). For A2 exercise the
following through `timeout 300 scripts/verify`:

- With a separate empty absolute `PATH`, require `doctor --json`,
  `bogus --json`, `bogus`, `doctor --json` to exit **3, 2, 2, 3**. Both
  missing-Git captures must match byte for byte (4616 candidate probe).
  The JSON usage error names `unknown`, has no checks and does not probe
  the platform or Git. Human `doctor` reports both checks on stderr at 3.
- Check both version forms with `--json`. Reject an extra non-UTF-8 argument
  and an unknown `--json=...` format at 2 without exposing the canary.
- Append a private directory with a non-UTF-8 name to the empty search path.
  Put a directory, non-executable file and then executable file named `git`
  there: expect 4, 1 and 0 respectively. Neither the path nor the fixture's
  invalid bytes may appear in output. Never run the fixture. Check human
  success too (4605 candidate probe).
  With that executable present, Blood's `OS=Windows_NT` Env simulation
  suppresses host architecture discovery: expect 4 with the Git result
  retained. This exercises unsupported handling, **not** the 4624 x86-64-v2
  fault or a run on another OS.

Each machine call requires empty stderr. The reader decodes each stdout
capture, compares its code to the recorded process exit, checks every field
and requires exact single-document re-encoding plus LF. For just the native
negative and aggregation cases after bootstrap:

```sh
(cd bloodorbi && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'doctor:')
```

Expect four executed and passed.

## Diagnose a failure

- **Toolchain or environment:** a missing cache, digest mismatch, unsupported
  dependency, missing linker or unavailable tracer blocks verification. Follow
  [installation recovery](toolchain.md#failures-and-rollback); never change the
  pin to match a download. `ld.lld --version` must report LLVM LLD, not GNU ld.
- **Compile error:** a rejected load, type or ownership diagnostic identifies
  the source location. Fix that before interpreting any test totals.
- **Application test:** a native assertion names the case and source line and
  reports `failed=1`. Fix the behavior and rerun `scripts/verify`.

To prove failure propagation after bootstrap, run this separate negative
control. Expect exit **1**, `2 != 0`, 47 passed and one failed, before the
release build. Only the disposable copy is changed and discarded.

```sh
(
    set -eu
    mkdir -p .orbi
    trial=$(mktemp -d .orbi/assertion.XXXXXX)
    trap 'rm -rf "$trial"' EXIT
    cp -R scripts blood.pin bloodorbi .tools "$trial/"
    sed -i 's/assert main()? == 2/assert main()? == 0/' "$trial/bloodorbi/main_tests.blood"
    (cd "$trial" && timeout 300 scripts/verify)
)
```
