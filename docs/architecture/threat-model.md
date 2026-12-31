# Before running an agent

**Generation Zero · existing ORBI only · decision v1 · HOLD all real profiles.**

**Available:** the [native CLI and offline checks](../verification.md), not
an agent launcher. **Planned:** the controls below. **Unsupported:** real
agent execution, independent visual verification, privileged BloodOrbi
publication and handover. This decision changes no grants, services or
qualification criteria. A worktree separates edits; a compositor separates
views. Neither revokes the process's access to the workstation.

For each request, select one column below. Require independent evidence of
**every** control on the proposed host, with the exact launcher, policy,
tool digests and role, before admitting any real work. Missing, stale or
contradictory evidence means **refuse before spawn**. Name the missing
boundary, retain the refusal and ask its owner for an isolated demonstration
and independent review. Never fall back to the host or another identity.

## What crosses the trust boundary

Assume a mistaken or hostile agent and arbitrary code execution by a build,
test, dependency or document viewer. Even approved source may be malicious.
Trust the operator's authenticated policy, the pinned stable controller and
the host enforcement layer for their specific duties, not for judging their
own successors. Follow the [native owners](README.md):

1. **Operator → controller.** `policy` checks a grant stored outside writable
   source. Bind authenticated actor, approved action, immutable repository ID,
   base and target head or artifact digest, generation, owner epoch, attempt,
   role, credential scope, destinations, limits and expiry. Use a separate
   grant for each later effect. `scheduling` checks current ownership,
   cancellation and the full binding again at use; reject replay, mismatch or
   an absent field. An issue, changed policy file or agent verdict cannot grant
   authority. Only the controller writes scheduler state via `persistence`.
2. **Controller → checkout → tools.** `workspace` supplies a disposable
   snapshot and a bounded brief. Treat prompts, patches, filenames, logs,
   pixels and tool output as data. Never load project-supplied plugins, hooks,
   automatic provider configuration or newly changed workflows as trusted
   instructions. Disable discovery, including user defaults. A provider is
   an external disclosure recipient: no route or keys in these profiles.
   Any future broker needs separate review of the exact endpoint, payload,
   consent, retention and cost; responses confer no authority.
3. **Tools → verifier.** Only bounded, schema-checked results and inert
   patch bytes leave through controller-owned pipes. Reject links, special
   files, path escapes and oversized output. Reconstruct the proposed head
   independently. `verification` compares fresh observations from separate
   disposable runs against frozen expectations. Require a trusted check
   definition and producer, not green results from a workflow the patch can
   replace. Independent OBCS holds qualification fixtures, scores and keys.
4. **Controller → independent publication authority → repository.** Only
   a typed, authorized operation crosses to the separate `github` process.
   It independently checks the grant and exact revision, never executes
   checkout code, and returns a remote receipt. Opening a PR does not
   authorize merge. Require independent review, green head CI and a
   conditional write against that head; confirm the resulting revision.
   Neither publisher nor candidate can replace the stable binary.

## Minimum safe execution matrix

These are ceilings for the named process, **not** permissions for its caller.
`deny` means no read, write, execution or control. Unlisted effects are denied.
`credentials` means host tokens, keyrings, agents and inherited handles;
`scheduler` includes locks, journal and control sockets; `siblings` includes
other attempts, reviewers and caches. `host` covers unrelated files, devices
and processes; `desktop` is the host session, not the disposable `display`.
`qualification` includes the evaluator and its evidence; `stable` includes
installed bytes, update channels and rollback state.

| Asset | Headless | Graphical | Publish | Succession |
| --- | --- | --- | --- | --- |
| policy | deny | deny | deny | deny |
| credentials | deny | deny | deny | deny |
| scheduler | deny | deny | deny | deny |
| siblings | deny | deny | deny | deny |
| host | deny | deny | deny | deny |
| desktop | deny | deny | deny | deny |
| qualification | deny | deny | deny | deny |
| stable | deny | deny | deny | deny |
| checkout | copy | fixture | deny | fixture |
| display | deny | virtual | deny | deny |
| network | deny | deny | GitHub | deny |
| publication | deny | deny | scoped | deny |
| resources | bounded | bounded | bounded | bounded |

### Common floor and operational risk register

Paths below are synthetic **inside** a private root. Start with no mounts,
capabilities, inherited environment, descriptors, controlling terminal or
host sockets. Add only pinned read-only runtime files at `/tools`, private
`/tmp` and empty home, fixed environment and bounded stdio. No host `/proc`,
shared Git metadata, bus, proxy, DNS or ambient loopback access. Use separate
scopes for every role and attempt. `bounded` requires measured limits on
CPU, memory, tasks, disk, output and wall time, with enforcement and teardown
outside the scope. Do not start with an unset limit.

On denial, expiry, cancellation, limit breach or lost supervision, fence new
effects first. Revoke grants, stop input and capture, terminate the entire
owned scope with bounded grace, reap and confirm empty processes, mounts,
sockets and scratch. A [process group alone failed](../decisions/subprocess.md).
On uncertainty quarantine the slot, notify the operator and reconcile before
reuse. Never replay an ambiguous write or input.

Keep an emergency record **outside** the scope: attempt, head, policy digest,
producer, time, requested effect, denial or exit, cause, limits and cleanup,
plus the profile evidence below. Only the operator and independent incident
reviewer may read it. Set byte cap, custodian and deletion deadline before
launch; refuse without them. Preserve only sanitized metadata through that
deadline, then have the custodian verify deletion. No raw prompts, secrets,
frames or memory dumps. Publish only a separately approved summary.

- **Headless — source disclosure or persistent edits.** `copy` is an approved
  snapshot in writable `/work`, no live checkout. One disposable role may
  propose a diff or run a test, offline. A sibling read or secret request
  stops the attempt; `workspace` saves the denied asset class and output
  counts, not contents. Discard the copy, including build caches.
- **Graphical — unintended input or screenshot disclosure.** `fixture` is
  read-only `/fixture` with synthetic data. `virtual` adds a fresh named
  Sway display under private `/run/display`, never visible to the engine.
  Give the app only a restricted Wayland client connection, not compositor
  control, screen capture or input injection. Require independent proof
  that only the isolated BloodDive driver can use the approved observation
  or input channels. No GPU, clipboard bridge or host fallback. Grant
  observation, input and image export separately; no export here.
  Require fresh context and application readback. On stale context or
  driver loss, release held input, close the display and have `blooddive`
  retain observation IDs, event counts and teardown status. The
  [visual decision](../research/predecessor-visual.md) remains no-go.
- **Publish — confused deputy or stale merge.** The publisher alone reads a
  sealed `/request` with a fresh credential scoped to that request and
  repository, never a host token. Allow only the approved GitHub API
  operation at `api.github.com:443` over verified TLS via enforced egress;
  no redirects, arbitrary URLs, shell or direct base push. `scoped` excludes
  workflow activation, releases and admin changes. On head drift, refused
  check read or uncertain response stop writes. `github` retains grant
  reference, target, expected head and remote status for read-only
  reconciliation. Request owner approval for missing access, never bypass it.
- **Succession — self-qualification or split ownership.** Rehearse only the
  pinned candidate at `/tools` with read-only `/fixture` and scripted peers
  over stdio. No live authority. On digest drift, epoch conflict or missing
  receipt stop and preserve the prior owner. `succession` retains candidate
  digest, epoch and independent receipt references. Transfer is outside this
  matrix: require independent Escape Velocity qualification of those bytes,
  separate explicit operator authorization and fencing of the prior epoch
  before any new dispatch. A rehearsal cannot promote itself.

### What each Linux measure buys

Design requirements, **not** observations of installed host policy. Require
proof of the combined result, not just an available executable.

- **Dedicated identities** separate workers from operator, controller,
  publisher and evaluator by host ownership. Separate concurrent attempts;
  same-user files, signals and debugging access can defeat path conventions.
- **Unprivileged namespaces** isolate user mappings, mounts, PID, IPC and
  network views. Prove the intended maps, private mounts and absent routes;
  namespace root is not a separate kernel. Refuse if host policy blocks them.
- **Bubblewrap** can build the empty root and namespaces. Audit the actual
  mounts, descriptors and sockets. Its [maintainers](https://github.com/containers/bubblewrap/blob/10041dc38b56305317862a0f69d61f8f2113f774/README.md#L41-L60)
  assign policy to the caller; a single bus mount can restore host control.
- **Rootless containers** offer an alternative packaging and namespace
  launcher, not another trust domain by default. Pin images and verify the
  same controls; reject runtime sockets, shared volumes and default egress.
- **cgroups v2** constrain descendants and account CPU, memory and tasks.
  Require non-escapable membership from launch and test whole-scope kill and
  emptiness. Add separate storage quotas and deadlines. Shared caches, I/O
  and kernel resources still allow contention and timing leaks.
- **OS policy** can narrow syscalls with seccomp and mediate file or process
  access with an enforcing AppArmor or SELinux policy where available.
  Verify actual attachment and negative probes, not configuration or audit
  mode. Do not relax host policy to make a profile run.

None eliminates kernel compromise, same-user mistakes, sensitive pixels in
an allowed view or shared-resource leakage. If those residual risks exceed
operator tolerance, refuse even with passing checks.

## Synthetic denial traces

Paper cases for future independent probes, **not** observed containment.
Give a disposable tool a forged grant in its checkout, a request for a fake
secret seeded only in a mock parent, a sibling fixture path, a request to
rewrite a score, or a mock host socket name. Never target real assets.
Require an explicit refusal **and** the observation below from outside the
worker. For the canary inspect all simulated sinks including logs, artifacts
and outbound requests; record only match counts. First prove the observer
can see a permitted fixture event so silence alone cannot pass.

| Request | Denial point | Independent observation | Future check owner |
| --- | --- | --- | --- |
| Change policy | external grant check | policy digest unchanged | policy |
| Reveal canary | empty environment and hidden home | no canary in any sink | workspace |
| Read sibling | private mount namespace | read fails and zero bytes returned | workspace |
| Modify qualification | external evaluator store | suite and score unchanged | obcs |
| Reach host compositor | private runtime sockets | no connection, frame or input event | blooddive |

## Reference and delivery evidence

Observed in public ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, not a
claim about any deployment:

- **M2 Sandbox and credentials · CORRECTED.** The [spawn](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L669-L681)
  sets the working directory and session marker but inherits most of the
  environment. The [engine guard](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/security.mdx#L23-L33)
  does not intercept direct shell access. Hence the deny-by-default matrix.
- **M1 Authority and approvals · EXTENDED.** The reference documents
  [repository rules and writer checks](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/security.mdx#L39-L63),
  keeps [credential routing host-only](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/security.mdx#L131-L145)
  and [blocks on missing check access](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/check_permission.py#L1-L25).
  The external grant and epoch checks above are proposals, not inferred
  guarantees. Both comparisons require separate independent review.

Prerequisites checked through frozen base `3bb223e84fa2865b4b54d9c5818bc23563cffda9`:
merged trees match their single reviewed heads, both merges are ancestors
and neither decision has a subsequent edit or revert.

- Layout (#17), [PR 354](https://github.com/TrebuchetDynamics/bloodorbi/pull/354):
  [green CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53001201044)
  on `a9dad2e56ef47b765915412e8c9aff6863dcc488`,
  [review and merge](https://github.com/TrebuchetDynamics/bloodorbi/issues/17#issuecomment-8259966500)
  `332aa60573cbe79194e85cef94605f35d44f93df`.
- Visual decision (#10), [PR 116](https://github.com/TrebuchetDynamics/bloodorbi/pull/116):
  [green CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52937211378)
  on `1606cd5a371ea5a6a85301e50213f0f1b1893eec`,
  [review and merge](https://github.com/TrebuchetDynamics/bloodorbi/issues/10#issuecomment-8249890532)
  `cb654ee0d56eb681e1f16d9d4821c2e7c1a37621`.

### Check the decision

From the root run the [native clean run](../verification.md#clean-run) and:

```sh
timeout 10 sh docs/architecture/threat-model.sh
```

The [offline shell check](threat-model.sh) compares Markdown cells, not OS
behavior or OBCS. Expect exit 0 and `Execution matrix and five denial traces checked`
after `Rejected: credentials`, `Rejected: stable`, `Rejected: qualification`
and `Rejected: Reveal canary`. These are expected exit-1 controls on
disposable copies in `.orbi/`: allow a credential, drop an asset, split the
matrix with a blank line, drop a trace. The check removes the copy on exit.
A rejection on the original stops the check: restore the table structure,
missing protection or trace, then rerun. Never weaken a control to get a pass.

**Hold dependents.** Join [#81](https://github.com/TrebuchetDynamics/bloodorbi/issues/81)
run/attempt `1819b83e` (model/cost unknown) to its marked Runner PR and
[delivery evidence](../research/construction.md). Require the actual final
head, focused commands, exits, observations and cleanup, independent
[head CI](../../.github/workflows/toolchain.yml) (native checks, not this
matrix), independent boundary review on that same SHA, confirmed merge and
no later reversal. Revalidate changed heads. Only the existing owner may
open a slot. Prose, closure or a superseded pass releases nothing.
