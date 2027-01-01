# Disposable workloads: no qualifying Linux boundary

**NO-GO · Generation Zero · existing ORBI · 2027-01-01 UTC.** No independently
controlled disposable outer guard was identified, authorized or witnessed for
this assignment. **Zero workload launches**, including setup helpers. Do not
run the earlier process probe, start a container, change host controls or try
another identity. Hold [#33](https://github.com/TrebuchetDynamics/bloodorbi/issues/33)
(independent fixture arms and effect capture) and [#83](https://github.com/TrebuchetDynamics/bloodorbi/issues/83)
(child supervision, cancellation and slot reuse) until respecified. No checkout,
agent, display, publication or handover is admitted.

[#82](https://github.com/TrebuchetDynamics/bloodorbi/issues/82) · run/attempt
`489274f9` · model/cost unknown · frozen base `43e5f0e415267e67103d3555bfdd6195598cf559`
· tree `88565709a00bc15bb81fcb09c7c5cb6573395d8c`.

## Decision for #33 and #83

One passive observation shared by both Ubuntu alternatives. No ambiguous
reading required a repeat. The **first missing guarantee** in both cases is
independent rescue of the entire experiment even if its supervisor dies.
The assignment names no guard owner, immutable guard revision, enforced
scope, timeout or independent cleanup witness. Neither a build job nor the
shell timeout around an inventory command supplies them.

| Host / proposed inner route | Outer guard / effective attempt limits | Observed | Refusal after the common guard gate |
| --- | --- | --- | --- |
| Ubuntu 24.04 x86-64, Linux 7.0.0-44-generic / Bubblewrap | None verified / none verified | `bubblewrap 0.9.0-1ubuntu0.3`; namespace handles visible | Smallest launcher to evaluate, but no proven mappings, private root or externally owned lifetime scope. |
| Same worker / rootless Podman | None verified / none verified | `podman 4.9.3+ds1-1ubuntu0.2` | No authorized rootless mapping, pinned disposable image or independent delegation. No separate test UID granted either. |
| Isolated Arch / either | None supplied / unknown | No authorized target; no probe | The [Arch build job](../verification.md#reproduce-the-arch-linux-pr-check) tests packages, not this guard. Do not substitute its host. |
| Other OS or profile | Unknown / unknown | Not qualified | Unsupported pending separate qualification. |

**Ubuntu scope, not fixture limits:** effective UID/GID 1000/1000, `CapEff=0`,
`NoNewPrivs=0`; user, mount, PID, IPC, UTS, network and cgroup namespace
links visible. Current cgroup v2: controllers `memory pids`, empty subtree
control, `memory.max=max`, `pids.max=74448`, no readable `cpu.max`. Directory,
`cgroup.procs` and `cgroup.kill` tested writable, never written. These are
local readings, not ancestor-adjusted ceilings, grants or evidence of private
ownership. No enforceable attempt memory bytes, task count, output bounds or
deadlines established. Tools present ≠ rootless operation. Kernel support for
creating these scopes and permission to do so are **untested**, not observed
`ENOSYS` or `EPERM`. Record missing tools, unsupported kernel features and
policy refusals separately; never retry a denial by another route.

**Missing infrastructure, not a failed containment trial.** No scope ID,
membership samples, descriptor counts, exit, canary results, sibling survival
or teardown duration for either route. No scratch, helpers or scope to clean;
no claim of witnessed zero residuals. In contrast the [#22 measurement](subprocess.md#measured-controls)
is a reproducible failure: both rounds stopped the same-group child but left a
new-session orphan holding the pipes after leader reap and group abort.
One live member became zero only after self-expiry. A pidfd covers one process.
Do not credit the group, PID visibility or a late empty sample as cancellation.

## Reproduce the refusal

First verify the operator grant, test target, effective identity and independent
guard evidence **outside the checkout**. Here the grant and guard are missing.
This is the exact read-only Ubuntu inventory for that branch, **not** an
automatic guard detector. The final exit 1 records the manual refusal, not a
failed syscall. No launcher invocation, service query, environment dump or
host cgroup path in the report.

```sh
timeout 10 env -i PATH=/usr/bin:/bin LC_ALL=C sh <<'EOF'
set -eu
printf 'No authorized outer guard or dedicated identity in this assignment. Inspection only.\n'
grep -E '^(ID|VERSION_ID)=' /etc/os-release
uname -srm
id -u; id -g
grep -E '^(CapEff|NoNewPrivs):' /proc/self/status
for tool in bwrap podman; do command -v "$tool" || echo "$tool unavailable"; done
dpkg-query -W bubblewrap podman
for ns in user mnt pid ipc uts net cgroup; do
    if test -L "/proc/self/ns/$ns"; then echo "$ns visible"; else echo "$ns unknown"; fi
done
stat -fc %T /sys/fs/cgroup
cg=$(sed -n 's/^0:://p' /proc/self/cgroup)
case $cg in /*) ;; *) echo 'unknown v2 membership'; exit 1 ;; esac
cd "/sys/fs/cgroup$cg"
for f in cgroup.controllers cgroup.subtree_control cpu.max memory.max pids.max; do
    if test -r "$f"; then printf '%s=' "$f"; cat "$f"; echo; else echo "$f unknown"; fi
done
for f in . cgroup.procs cgroup.kill; do
    if test -w "$f"; then echo "$f writable"; else echo "$f not writable"; fi
done
echo 'BLOCKED: no verified independent outer guard; workload launches=0' >&2
exit 1
EOF
```

**Repair:** request a separately authorized disposable target with a proven
outer owner and reviewed profile. An earlier error or timeout means incomplete
inventory, also blocked. Never provision or relax the workstation to continue.

## What would have to be demonstrated

These are refusal criteria, **not a reviewed runnable profile**. No inner or
outer revision was approved. Before any trial freeze both revisions, exact
host and tool/image digests, UID maps, grants and attempt binding, plus
numeric CPU quota/period, disk and memory bytes, task count, stdout, stderr
and combined bytes **including library buffers**, work, teardown reserve,
helper expiry and outer cutoff in monotonic ns. Require measurements of the
effective limits, not configuration alone. Unknown buffering, missing or zero
bounds, overflow, no trustworthy clock or no cleanup reserve mean no launch.
Trust only an independently verified kernel and external guard owner for
isolation, a separate watchdog, bounded rescue and observation; neither the
inner controller nor its children may disable them or edit the receipts.

- **M2 CORRECTED** ([reference and denial matrix](../architecture/threat-model.md)).
  Calibrate external observers with allowed events. Require read-only fixture
  and tools, one quota-bound disposable writable tree containing private HOME,
  runtime and temp, private PID view, empty initial environment and explicit
  stdio/variable allowlist. Verify allowed read and scratch write, denied input
  write and sibling read, unchanged sibling and zero synthetic credential
  matches across all sinks. No host home, credentials, controller state,
  unrelated files, sockets, display or network. Only an explicitly permitted
  fixture-local loopback pair in a private network namespace may communicate;
  require a denied outside-canary connection. No live targets or implicit DNS.
- **M4 EXTENDED** ([reference recovery](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_recovery.py)).
  Witness membership **before the first workload instruction**, deny migration,
  delegation and control handles, and test independent whole-scope stop and a
  sole reaper. Compare same-group and new-session pipe holders after leader
  exit, including supervisor loss and a live unrelated fixture sibling. Require
  an external membership history, reaper accounting and independent zero live
  **and zombie** census. [cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html)
  excludes zombies from `cgroup.procs`; even a successful scope kill is not a
  reap receipt. Record before/after descriptor counts, scope identity, exits,
  stream counts, sibling survival, cutoff instants and elapsed cleanup.
- From **one monotonic origin** require work end < inner teardown cutoff <
  self-expiry of either helper < outer intervention deadline. Reserve teardown
  up front. On each wake recompute remaining time, never renew the cutoff or
  pass zero as a timeout. Require witnessed inner cleanup before its cutoff,
  before natural expiry and without outer help. Missing times, rescue or lost
  membership cannot pass. Test denied setup without starting a child.
- On denial, hard cost, budget exhaustion or cancellation fence new effects
  first. No override. Stop and reap through independently owned handles only;
  never signal a recovered PID or PGID. On lost control, clock regression or
  uncertain cleanup stop admission, record `cleanup_unconfirmed` outside the
  scope with attempt, phase, limits, cause and residual evidence, and quarantine
  until an independent owner reconciles it. No retry or slot reuse on silence.

## Check the evidence

The [offline Blood check](isolation.blood) has only Stdio. It exercises the
arithmetic and refusal cases, not a launcher, observer or OBCS result. Its
invented limits are **not** timings or defaults for trials. From origin 100 ns,
ready at 105, the work and inner cutoffs stay 120 and 130, before expiry 140
and outer deadline 150. A witness at 129 can count; 130 cannot. Two streams
of 4 read + 2 buffered bytes fit 12; 4 + 4 each exceed the aggregate even
though each fits 8. The positive controls prevent an always-refuse check.

Run the complete [pinned clean block](../verification.md#clean-run) and then:

```sh
set -eu
export GIT_NO_REPLACE_OBJECTS=1 BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
git rev-parse HEAD HEAD^{tree}
for topic in list language std; do timeout 15 scripts/blood guide "$topic"; done
mkdir -p .orbi
sed -n '/^```sh$/,/^```$/ { /^```/!p; }' docs/architecture/README.md >.orbi/layout
timeout 90 sh .orbi/layout
timeout 10 sh docs/architecture/threat-model.sh
timeout 60 scripts/blood run --offline docs/decisions/isolation.blood
git diff --check
git status --porcelain
```

Reject a summary without the exact tree and clean start/end, Blood 0.0.28
`#de7e0ab5`, offline smoke, CLI 3/3, OBCS 36/36 and reader, inventory and BEQP
smokes. At intake these passed (exit 0; Clang 18.1.3, LLVM LLD 19.0.1 first).
Require the [guide inventory and routes](../architecture/README.md#check-this-decision):
original accepted, five package inventory refusals, eight graph/route and two
link rejections. Require the original matrix and **all four** negatives:
`credentials`, `stable`, `qualification`, `Reveal canary`. Both wrappers exited
0 with those controls and disposable copies removed. The Blood check must
print three `Checked` lines ending `synthetic only` (exit 0). Nonzero or a
missing line: restore the missing constraint and recheck, never infer a pass.

### Receipt reconciliation

Checked PR heads, checks and merges against Git objects, not closure alone:

```sh
set -eu
export GIT_NO_REPLACE_OBJECTS=1
for n in 352 511 527; do
    timeout 15 gh pr view "$n" -R TrebuchetDynamics/bloodorbi --json headRefOid,mergeCommit,statusCheckRollup --jq '[.headRefOid,.mergeCommit.oid,(.statusCheckRollup[]|[.name,.conclusion,.detailsUrl])]'
done
for pair in 'a568f972 d3a0a79a' '74bbe2d7 6c3d7b8e' 'a4c39fd9 a431a022'; do
    set -- $pair
    git rev-parse "$1" "$2" "$1^{tree}" "$2^{tree}"
    git diff --exit-code "$1" "$2"
    git merge-base --is-ancestor "$1" "$2"
    git merge-base --is-ancestor "$2" HEAD
done
git log --full-history --oneline d3a0a79a..HEAD -- docs/decisions/subprocess.md compat/process compat/process.sh
git log --full-history --oneline 6c3d7b8e..HEAD -- docs/architecture/threat-model.md docs/architecture/threat-model.sh
git diff --stat a431a022 HEAD
```

- [#22 delivery](https://github.com/TrebuchetDynamics/bloodorbi/issues/22#issuecomment-8258662361)
  `8f9e7db2`, [green smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52992855662/job/164079581525),
  equal tree `6aba48035ca9910f9292670350925d88808fdf9c`; negative control only.
- [#81](https://github.com/TrebuchetDynamics/bloodorbi/pull/511) integrated tree
  `26b3e6dc6afa4b6f82f20b845fc1eec79ed4eda6`. [#512 withheld reliance](https://github.com/TrebuchetDynamics/bloodorbi/issues/512#issuecomment-8272390463).
  The verdict on `06f5a232` preceded synchronization; direct combined-head
  pre-merge proof remains **0/1** despite green smoke.
- The **1 January #82 admission record** attributes the independent 05:27:03 UTC
  present-use decision to [#407](https://github.com/TrebuchetDynamics/bloodorbi/issues/407#issuecomment-8273936600)
  `421c347e` on `a4c39fd962c27d8f537ffedd0bade4e8700a530c` after the
  [combined replay](https://github.com/TrebuchetDynamics/bloodorbi/blob/a4c39fd962c27d8f537ffedd0bade4e8700a530c/docs/decisions/engine.md#L128-L202)
  (two originals, eight rejections, producers, cleanup and later changes).
  [Arch](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53092432737/job/164406816137)
  and [Ubuntu](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53092432731/job/164406816271)
  green; [#527](https://github.com/TrebuchetDynamics/bloodorbi/pull/527) merged
  `a431a022c2822585365f0f80fca0ce311089b720`, identical tree
  `bcf5445c2a03f7e96ca33f913fb8d2a041bc37a5`. The public merge summary is
  not itself that verdict. Through the frozen base both history queries were
  empty; #528 added SQLite probes, decision and CI provisioning/checks only.
  **Refusal specification only**, not historical approval or containment.

Join `489274f9` to the marked Runner PR, exact tested head and tree, focused
transcript, both independent CI jobs, independent boundary review **on that
same head**, matching merge and subsequent history. CI alone does not run this
study. Revalidate changed heads. Even a reviewed no-go releases nothing. Only
a separately reviewed **positive Ubuntu route**, matching local capabilities
and explicit owner admission could unblock dependent workloads. Other platforms
need their own independent qualification.
