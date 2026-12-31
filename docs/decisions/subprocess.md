# Process groups are not a session boundary

**NO-GO for real agents.** In both trials a grandchild started in a new
session kept the pipes and stayed alive after the leader was reaped and its
handle aborted. The same-group control disappeared. A pidfd made signaling
**one** process safe, not closing a tree. Keep dispatch, cancellation,
recovery and slot reuse dependent on a separately specified and independently
reviewed containment boundary. No change to the runner, CLI or oracle.

Generation Zero · existing ORBI · [#22](https://github.com/TrebuchetDynamics/bloodorbi/issues/22)
· run/attempt `8f9e7db2` · probe session `8f9e7db2/process` · model/cost unknown.
Frozen base `8c2f355343246600bce9140b94d50246bd97e80d`;
[measured code `eceef41370cdacbe60ec245b7e08ab21d1b6bd00`](https://github.com/TrebuchetDynamics/bloodorbi/tree/eceef41370cdacbe60ec245b7e08ab21d1b6bd00/compat).
[PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) supplied #5:
[smoke succeeded](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
on `4e6dea333b39bea7654d7b335fc2a646565405dd`, [one review round](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249443570),
merged as `e29927a9f406f00952830ddcc90210de0c01b4cd`. No later difference
through the frozen base in `bloodorbi`, `blood.pin`, `scripts`,
`docs/verification.md` or the [PR-head workflow](../../.github/workflows/toolchain.yml).

## What the pin supports

Use **standard Blood for disposable, bounded fixtures**. The [probe](../../compat/process/main.blood)
adds only a test binding to glibc `pidfd_open`, `pidfd_send_signal` and
`close` for the identity comparison. No C source, general supervisor or
production FFI grant. Shipped `map`/`show`, native symbols, pinned source
and live checks agree on the following distinctions:

| Need | Available | Limit |
| --- | --- | --- |
| Launch | `command` + `arg`, absolute path, `env = .Some(entries)` replaces, `.None` inherits. `spawn_io` with `SpawnOptions.piped()` makes a group and three pipes; `close_stdin` gives EOF. | Never interpolate a shell or inherit the runner environment. A clean environment alone doesn't revoke inherited descriptors or filesystem access. |
| Drain | [Separate nonblocking parent ends](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/process/capture.blood#L384-L412); alternate `read_stdout_within` / `read_stderr_within` on bytes. Zero budget polls once; `TimedOut` isn't zero bytes (EOF). | Sibling reads and `wait_within` can buffer internally. Caller prefix length isn't a memory bound. `close` decodes lossily; `run_bytes(cmd, limit)` truncates and stops the child, not a keep-running log policy. |
| Time and events | `Clock.now()` monotonic ns, `Signals` watcher with pollable fd, `Poll` finite waits and interrupt status. `IoChild` owns its pipe poller; use timed methods, not private FDs. | Command timeout zero means **unbounded**. `try_wait` / `wait_within` can reap; `pid()` then returns 0. `wait_no_reap` / `peek_child_exit` use `ProcSys` and `WNOWAIT`, not a durable ownership token. |
| Stop | `Process.kill` accepts positive PIDs, not groups. `ProcSys` exposes raw POSIX signals. Grouped `abort` uses KILL, not TERM/grace. | [Saved PGID after reap](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/process/spawn.blood#L869-L918) can become stale; group membership can change. [Abort clears the budget](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/process/capture/io_helpers.blood#L344-L355) before [blocking reap](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/process/capture/drain.blood#L234-L260). No hard cleanup bound. |
| Stable signal | The [private exit waiter](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/std/sys/process/capture/exit_wait.blood#L1-L34) can poll a pidfd, but doesn't give `IoChild` a public pidfd signal operation. The narrow binding held one through exit. | Both imports require `GLIBC_2.36` here, above the CLI floor. No fallback to a saved PID if unavailable. No descendant or restart guarantee. |

## Measured controls

Ubuntu 24.04.5 LTS, Linux `7.0.0-44-generic` x86-64, Ryzen 9 5900X,
glibc 2.39, AMD LLD 18.0.0, binutils 2.42, coreutils 9.4, Git 2.43.0,
strace 6.8, Bubblewrap 0.9.0, non-root with no effective capabilities.
[Pin](../../blood.pin) v0.0.28, source `c3b7430d145ebedb7248e0b92a86780d14c8c211`,
`blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)`. Bootstrap verified the
archive, installation and [compiler identity](../toolchain.md#identity).
`nm -D` on the native probe showed `posix_spawnp`, `posix_spawnattr_setpgroup`,
`pipe2`, `epoll_wait`, `signalfd`, `clock_gettime`, `kill`, `waitpid` and
the two pidfd imports; libc exported both. Symbol presence alone isn't a pass.

One comparison with a repeat for residuals and timing. The [check driver](../../compat/process.sh)
ran 30 selected upstream cases natively, 30 passed, zero refused/skipped.
These include partial pipe setup under `EMFILE`, failed drains, already-gone
children, canceled scopes, group cleanup after leader reap, inherited signal
masks, live watcher wake, real pipe readiness, hangup and poll cancellation.
The shipped-store probe checked and built with zero lint findings. Elapsed
µs include a 20 ms observation delay, plus 650 ms only for the survivor.
Bytes are observed stdout/stderr, not attempted writes.

| Case | First / repeat µs | Bytes | Observation both rounds |
| --- | ---: | ---: | --- |
| Normal split | 20440 / 20947 | 3 / 0 | `E2` alone rejected; stdin EOF released `82 AC`; decoded `€`, code 0. |
| stderr flood | 20722 / 20803 | 0 / 262144 | Exact `E` bytes, both EOFs. |
| Simultaneous | 20764 / 21062 | 262144 / 262144 | Alternating 4 KiB writes; distinct `O` and `E`, no mixing. |
| Bounded capture | 20862 / 20625 | 0 / 101 | Exact prefix, `truncated`, not timed out. |
| Missing executable | 20238 / 20182 | 0 / 0 | `NotFound`, no live handle. |
| Ignore TERM | 171641 / 171614 | 1 / 0 | 100 ms wait returned pending at 100517 / 100680 µs; pidfd TERM, watched self-INT during grace, pidfd KILL, signal 9 cached, stale signal 0 → `ESRCH`. |
| Same group | 21132 / 20936 | 1 / 0 | Leader exited 0, pipe held open, group abort, zero remaining at observation. |
| New session | 670911 / 670963 | 1 / 0 | **One live orphan** after abort, PPID 1, own PGID and SID. Gone only after its 600 ms self-expiry. |

Every child fixture checked the literal `two words; *` and empty argument
and exact environment `ONLY=canary`, excluding the parent canary. Every
case ended at **4 → 4** `/proc/self/fd` entries (includes enumeration),
**0** extra processes including zombies in private procfs. Only the new
session showed **1 → 0** at the two samples. PID 1 was Bubblewrap's reaper,
PID 2 the probe. No unrelated target existed in this namespace. The stale
probe used signal **0**, not a destructive reuse experiment. No forced PID
wrap, process crash recovery, uninterruptible kernel wait, arbitrary output
rate or real-agent trial. INT tested a second cancellation notification,
not every `EINTR` site. The independent wall guard, not `abort`, bounds the
experiment.

User, PID, network, IPC, UTS and cgroup namespaces succeeded. The visible
cgroup v2 directory and `cgroup.kill` tested writable; **no host controls
written**. A cgroup namespace changes visibility, not membership. No private
non-escapable delegation, admission-before-exec, kill or restart ownership
was established. That's missing containment evidence, **not** a kernel
failure. The live new-session survivor is a separate, reproducible limitation.

## Downstream contract (G3 / M2, EXTENDED proposal only)

- Preserve [ORBI's idle vs model wait and staged recovery](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L501-L523).
  New activity resets idle recovery. A tool result awaiting a model isn't
  idle; neither pipe silence nor age proves a dead session. Ancestry and
  start times inform diagnosis, never authorize a signal. Fixture times
  are not model or business timeouts.
- Before spawning, bind explicit attempt and session IDs to an independently
  owned, non-escapable lifetime scope and sole reaper. Deny if unavailable.
  Unlike the [reference environment](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/security.mdx#L25-L33),
  require an explicit descriptor and environment allowlist, no ambient
  credentials. Close unused stdin. Record only bounded sanitized counts,
  cause, phase, status, truncation and residuals with those IDs.
- On cancellation fence queued work. Drain both streams fairly with byte
  caps and incremental UTF-8 state. Use absolute monotonic deadlines:
  TERM only through owned handles, then KILL the **whole owned scope** on
  grace expiry. The fixture used 50 ms grace and 200 ms reap reserve.
  Recheck remaining time on interruption; never renew the budget. Stop
  reading at the drain cutoff even if another writer holds EOF open.
- Acquire a pidfd only while the direct child cannot be reaped elsewhere.
  Invalidate on exit; never rediscover from a stored PID, PGID, name or
  log. Close partial resources on spawn failure. Reap once, confirm scope
  empty and all handles closed before retry, recovery or slot reuse. After
  interruption or restart, require independently revalidated ownership;
  otherwise stop waiting at the cleanup bound, quarantine and escalate.
  No automatic fallback to host signals. A delegated per-attempt scope with
  external teardown is a **future qualification question**, not approved here.

## Reproduce and gate

Use a fresh disposable worker with the above capabilities, no credentials
or inherited sockets, [storage reserve](../research/storage.md) plus room
for a clean source clone and private tmpfs. Put genuine LLVM LLD first on
`PATH` (the initial `ld.lld` here was GNU ld; selecting the installed LLVM
linker fixed it). Run the [clean verification block](../verification.md#clean-run)
from the checkout root first. All its commands exited 0 on the measured
revision: offline smoke, 3/3 native CLI tests, zero lint findings, ELF build,
CLI smoke including `bogus` exit 2 and `version` exit 0, clean status and diff.
Then in Bash:

```bash
set -eu
umask 077
mkdir -p .orbi
timeout 90 git clone --depth 1 --branch v0.0.28 --single-branch https://github.com/anomalyco/blood.git .orbi/upstream
for topic in list language std ffi; do timeout 15 scripts/blood guide "$topic"; done
(
  cd bloodorbi
  timeout 15 ../scripts/blood map --sig 'std.sys.*' >../.orbi/map
  timeout 15 ../scripts/blood show std.sys.Process std.sys.Command std.sys.SpawnOptions std.sys.Clock std.sys.Signals std.sys.Poll std.sys.IoChild >../.orbi/show
  timeout 15 ../scripts/blood show std.sys.ProcSys std.sys.Signals std.sys.Exit std.sys.Stdio std.sys.Host >../.orbi/proc
)
sh -n compat/process.sh
timeout 450 env -i PATH="$PATH" sh compat/process.sh 8f9e7db2
timeout 5 nm -D /lib/x86_64-linux-gnu/libc.so.6 >.orbi/libc
timeout 5 nm -D .orbi/probe >.orbi/nm-tested
git diff --check
```

Use the assigned hexadecimal attempt for a new run. All above exited 0;
`NO-GO` means the **negative result reproduced**. Shell only drives tools,
checks capabilities and isolates tests. The driver verifies source revision
and cleanliness, runs upstream with the local launcher against pinned source
(180 s, 10 s/test), builds the independent Blood fixture offline against the
shipped store and runs both rounds inside an 8 s guard with 2 s kill reserve.
Never launch `.orbi/probe` directly. Nonzero or timeout means incomplete,
not contrary evidence. No namespace fallback. Negative control, exit **1**:

```sh
timeout 15 strace -f -qq -e trace=unshare -e inject=unshare:error=EPERM -o .orbi/deny.trace sh compat/process.sh 8f9e7db2
```

Observed `unshare user ns: Operation not permitted`, then `BLOCKED: need an
approved namespace worker` before test launch. Provision an approved isolated
worker; don't relax host policy. Keep raw traces out of Git.

**Release held.** Bind the delivery marker and attempt to the actual final
PR head, independent head CI, focused worker transcript, boundary review and
confirmed merge revision. The existing CI tests the CLI, **not** these
capabilities. Revalidate changed heads and check for later reverts. No
superseded check, issue closure or local report releases dependents; any
oracle change requires a separate reviewed decision.
