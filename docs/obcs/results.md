# Read an OBCS attempt result

Generation Zero · existing ORBI only · [#34](https://github.com/TrebuchetDynamics/bloodorbi/issues/34)
· P2 / O4 proposed **EXTENDED**. Run `timeout 300 sh scripts/verify-obcs`
after [bootstrap](../verification.md#clean-run). The [native controls](../../obcs/results_tests.blood)
exercise the [package-local ledger](../../obcs/results.blood) with synthetic
independent observations. `register` and `compare` still check manifests only.
The [trace comparator](#compare-synthetic-traces) is local and synthetic.
No real invocation, approval service, candidate match, qualification,
adaptation decision (#425) or handover is provided.

## What is bound before a run

1. The evaluator owns one exact [v1 manifest](scenarios.md) with one case,
   the profile bytes and the independent register snapshot outside candidate
   writes. The case retains capability, ID, revision, study, fixture, initial
   state, actions, environment, permitted variation, required and forbidden
   predicates, limits, cleanup, evidence and criticality. Its `classification`
   describes the rule, never the result. Its original `reference` is not an
   expectation. The synthetic profile freezes name, host and either three
   empty defect fields or one known reference violation (required mode,
   assertion, actual). This never relaxes a candidate predicate.
2. `prepare` checks both canonical inputs and binds their SHA-256 values,
   profile name, study ID, case ID, revision and fixture. A bad freeze refuses
   preparation (`Invalid`); restore the independent originals. For every
   exclusion supply a separate synthetic `Approval` from the pre-run register
   matching both digests, case, revision, mode and decision with a witness ID.
   The manifest's token alone is not evidence. These trusted test inputs do
   not authenticate a real approver.
3. Use one `Runner` per synthetic series. Supply the run, arm (`reference`
   or `candidate`), attempt and fresh fixture instance as v1 tokens, never
   learned from a receipt. Do not invoke on preflight faults. Reusing a
   run/arm/attempt or instance within that runner is an error. A retry starts
   empty. Freshness across processes is the independent runner's responsibility.

## Record the observations

`observe` takes one independently produced receipt at a time. Use v1 canonical
Blood JSON, **1–16,384 bytes per input** (manifest, profile or receipt),
exact field order as declared, no repair or normalization. The key repeats
all frozen and runner bindings plus mode and assertion ID. Preserve the actual
literal effect, outcome and observation reference. A repeated assertion ID
in another mode needs a distinct observation reference; relabeling the mode
and sequence of an old observation is an error. `once` admits `once-after`,
`absent`, `before` or `repeated`; `never` admits `absent` or `seen`. These
are measured facts supplied by the synthetic observer, not candidate verdicts.
An absent effect requires a complete trace. Each `ModeRun` must independently
carry the same scope and runner binding for its mode. A mismatch is retained
as an error, not used to establish a trace, failure or cleanup. Completions record
command, exit/signal/timeout and code, monotonic elapsed ns, trace availability,
additional side effects and cleanup. Only declared incidental effects, at most
once each, are allowed. These controls require normal exit zero in time.

Retain original bytes as hex **before** decoding, including invalid UTF-8.
Mark overflows truncated and keep only the bounded prefix. Identical whole
frames are idempotent, not identical prefixes. The evaluator numbers distinct
frames in arrival order from 1, including damaged frames. Check the receipt's
canonical u64 sequence against that slot. Never sort: signed i64 `wall_ns` is
diagnostic; −1 followed by −2 sets `regression` without reversing causality.
A literal U+FFFD is data, not evidence of prior damage. Alternate escapes and
encoded lone surrogates are rejected. Encode `AttemptReport` with `std.json.encode`
for a local aggregate including original frames, decoded observations, the
frozen case and profile, approvals, completion, causes and evaluator faults.
This aggregate is not a single untrusted input or reusable authority. Keep
originals private; publish only sanitized summaries.

## Precedence (first applicable per arm)

Keep `COMPLETE` / `INCONCLUSIVE` separate from the result. A finished attempt
requires a trace, valid command and effect records, all predicate observations
and confirmed cleanup for every required mode for complete coverage. A
comparator can fail after complete collection: that is **ERROR** with
**COMPLETE** evidence. Inspect both `causes` and `ledger.faults`, not just the exit.

| Observation | Result and action |
| --- | --- |
| Demonstrated violation, including a forbidden effect, a required effect missing from a complete trace, an extra effect, nonzero exit, deadline exceeded or premature death | Candidate **FAIL**, even alongside a gap or error. Preserve each cause and fault. Reference **EXPECTED REFERENCE FAILURE** only for the exact sole frozen defect, otherwise **UNEXPECTED REFERENCE FAILURE**. Investigate; neither is a pass. |
| Bad binding or exclusion approval, malformed, conflicting, extra or stale receipt, missing mode or unchecked predicate on a complete trace, uncertain cleanup, broken harness or comparator | **ERROR**. For `receipt identity mismatch` retain the original, verify the freeze and collect fresh receipts for the right attempt. Never retag a stale one. |
| Tool missing, refusal, or missing trace | **BLOCKED** with reason and **INCONCLUSIVE** evidence. Restore the prerequisite or observer. Never infer absence from the gap. |
| Genuine skip or unstarted case | **SKIPPED** or **NOT RUN**, with explicit reason. No behavioral credit. |
| Complete success where a frozen reference defect was expected | **UNEXPECTED REFERENCE PASS**. Retain both observations and request independent review; do not update the oracle. |
| Complete success with no fault or violation | **PASS** on that arm alone. A positive reference can coexist with a candidate **NOT RUN** (`candidate not available`). |

The standalone ledger has no capture binding for a receipt. To prove absence
in a mode, at least one completion must match its scope, runner binding and
mode, and **all** such completions must report a trace. If two cold completions
disagree, retain both and the original receipts. In either order,
`duplicate mode completion` gives **ERROR** / **INCONCLUSIVE**, not
`cold/gate: absent`. A witnessed `cold/deny: seen` or an omission proved by
a complete warm trace still gives **FAIL** / **INCONCLUSIVE** with the fault.
Collect a fresh attempt with one completion per mode; do not pick a duplicate.
The [trace comparator](#compare-synthetic-traces) checks each receipt against
its originating capture instead.

`repeat_result` compares two complete, fault-free reports for the same freeze
and arm. Replaying the identical completion is idempotent. Different results
or failure causes on valid fresh repeats yield **FLAKY**, not last-pass wins.
Incomparable or invalid pairs give **ERROR**. Retain each attempt; no retry
policy, percentages or exclusions are inferred.

## Compare synthetic traces

[#37](https://github.com/TrebuchetDynamics/bloodorbi/issues/37) · P2 / J2
proposed **EXTENDED**. After bootstrap, from the repository root:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'trace:')
```

Expect 23 executed and passed (95 in the full native OBCS suite).
These [controls](../../obcs/traces_tests.blood)
exercise the [package-local comparator](../../obcs/traces.blood), not a new
CLI or a candidate. The predecessor's review gate is not a protected
qualification campaign. `two-assignments` (P2 revision 1, J2 reconciliation)
starts with pending H and two isolated leases. In both cold and warm modes,
read either assignment first. Cancel and drain A before returning capacity;
B's independent verification and A's new ownership epoch must precede or
bind the single merge of H. No other write. The critical fixture freezes
relative times (cancel at 2 ns, return at 3, verify then merge at 4), a
20 ns run bound, observer receipts and clean teardown. These are synthetic
clock values. The reference description is not the expected event graph.

1. Freeze one `TraceSpec` outside either arm's writes: exact #34 `Scope`,
   `causal-v1` and the ordered list of expected `Step`s for every required
   mode. A step ID is a stable occurrence key. `parents` names its direct
   prerequisites in declared order. The event vector is observation order,
   not a timestamp sort. Revisions of the graph or normalization policy need
   a separate [oracle decision](README.md#decision-register-v1).
2. Use one `new_series()` and `collect_arm` independently for reference and
   candidate. The evaluator supplies the manifest, profile, approvals, fresh
   binding and execution state. Retain the returned `TraceArm`s privately.
   Each evaluator-owned `Sample` holds the original `ModeRun`, independent
   #34 receipt frames, allocation register and canonical Blood JSON `Tape`
   (1–16,384 bytes, exact scope, binding, mode, capture handle and events).
   The register associates that physical capture with the observer's
   allocations and clock origin. Never construct a sample from program
   output, or accept a decoded `AttemptReport` as evidence. Custody is a
   synthetic input here, not authentication or a cross-process replay store.
   A second delivery of the same frame in its mode or of the identical
   sample is harmless. Require distinct handles even for identical actions.
   A registered handle is spent on collection, not on successful validation.
   For example, a wrong cold completion instance gives no coverage but still
   consumes the handle. Reusing it for warm on a new attempt with fresh
   receipts gives `ERROR` / `INCONCLUSIVE`, not a comparison. A genuinely
   fresh capture with its own handle can pass.
   On `stale observation`, `reused tape` or `tape identity mismatch`, restore
   custody and collect fresh evidence; never rewrite an arm or mode.
   A rejected tape cannot establish coverage or prove absence, even if the
   original completion claimed a trace. Independent receipt slots survive a
   damaged completion, including positive evidence of forbidden effects.
   `receipt mode mismatch` is an evaluator fault. Keep the receipt in its
   original mode and recollect the conflicting record; do not retag it.
3. `compare_traces` checks each arm against the spec before comparing roles.
   Validate **all** vertices (including extras) for duplicate identities,
   missing or duplicate parents and cycles before applying any mapping.
   Repair the observer on a graph error; do not sort away a reversed edge.
   The register is one bijection for the whole tape, not inferred from the
   first matching action. Inspect `samples` beside `modes[].normalized`:

| causal-v1 field | Allowed | Denied |
| --- | --- | --- |
| Ephemeral root | Registered `/tmp/<token>` prefix to stable root role, same token segments below | `..`, prefix lookalikes or a different suffix |
| Allocated IDs | Distinct leased and session tokens to corresponding roles, including parent references | Collapsed leases or exchanging parent sessions |
| PID | Positive decimal PID to the same process role | One PID standing in for two processes |
| Monotonic ns | Subtract the registered origin once from each reading | Underflow, drift or a delayed cancellation |

   All other event fields compare literally, including actor, head, grant,
   payload, worker and epoch. Preserve repeated operations under distinct IDs;
   unknown fields are errors. IDs in `modes[].invalid` retain raw facts,
   never equated to normalized roles even when the strings match. Look at
   both #34 reports, not just `delta`. A frozen reference violation accounts
   for at most one extra occurrence. Further writes and reversed dependencies
   on the same write remain unexpected, even at identical timestamps.
   `changed` lists each arm's divergent IDs. `first` retains **all** minimal
   ones under the frozen dependencies (observed parents for extras), sorted
   for display. When `compared` is true the pair also lists mode-qualified
   differences and their frontier. Compare reversed prerequisites transitively:
   `return,publish,verify` and `publish,return,verify` both violate verification,
   but only the latter publishes before `return`. `cold/publish` appears in
   both `delta` and `first`. Replay `compare_traces` on the same
   originals, not a regenerated expectation. An empty difference is not a
   verdict: two forbidden writes can agree and still fail both arms.

For example, swapping the independent reads leaves no difference. Reversing
verify and merge at the same instant gives `FAIL`, `cold/publish: before`;
restore the verification fence and rerun. A missing leaf on a complete tape
is a failure; a missing tape (`trace=false`, empty raw input) alone is
`BLOCKED` / `INCONCLUSIVE`. An unchecked mandatory predicate is `ERROR`.
An invalid contract does not bypass tape validation: a malformed cold tape
and `publish: absent` still give `ERROR` / `INCONCLUSIVE`, not an omission.
A second cold tape showing publication cannot support the broken capture's
`absent` receipt. Check each receipt against its own sample, not just its mode.
Keep `cold: malformed tape` and `duplicate mode completion` with no omission
cause. Collect a fresh sample rather than combining completions. A separately
witnessed write survives even a cyclic graph.

A broken register alone after complete collection gives `ERROR` / `COMPLETE`.
On `read-a`, `/tmp/unknown/repo` gives no behavioral cause in that case:
the root is unknown and the suffix matches. But no root substitution can
remove `..` from `/tmp/candidate-cold-a/../repo`, change `other` to `repo`
in `/tmp/candidate-cold-a/other` or drop `sub` from `/tmp/unknown/sub/repo`.
Each gives `FAIL` / `COMPLETE`, `cold/read-a: trace divergence` and
`cold: invalid allocation register` with `compared=false`. Fix the path and
restore the observer's allocation record.
An extra `read-again` on that valid graph still gives `FAIL` with the register
fault: counting requests and checking dependencies need no allocation mapping.
Likewise a frozen `cold/publish: repeated` covers one extra merge after
verification, not one before it. Even if `again` names only `start` as parent,
`cold/again: before verify` makes the repeat an `UNEXPECTED REFERENCE FAILURE`.

With no candidate,
supply `not-run`, `candidate not available`, no samples: retain the reference
result and `compared=false`. No parity or promotion follows.

## Calibrate the observer

[#40](https://github.com/TrebuchetDynamics/bloodorbi/issues/40) · P2 / M4 ·
proposed **EXTENDED**. After bootstrap, run `timeout 300 sh scripts/verify-obcs`
for the isolated package. To replay just the [five native checks](../../obcs/controls_tests.blood):

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'controls:')
```

Expect five executed and passed, none skipped or refused. First compare
individual results against the frozen checklist. The synthetic baseline is
separate from the expectation. A correct answer passes; changing only the
answer gives **FAIL**, `probe/response: trace divergence`, first difference
`probe/response`. A hang (`timeout/0` at 21 ns) and death (`signal/9` at
6 ns) give distinct **FAIL** causes `probe: deadline exceeded` and
`probe: premature death`. Check the retained execution facts separately:
a normal `exit/0` or swapped facts cannot substantiate those causes. A comparator fault
after collection gives **ERROR**, or **FAIL** with `probe/write: seen`;
retain `comparator-error` in either case. `SKIPPED` (`profile excluded`)
checks classification only. With no candidate, keep the synthetic reference
and `NOT RUN` (`candidate not available`), no comparison or credit.

The ten critical v1 cases use mode `probe`, revision 1. Seed 17 loads
`cedar` issue 41 then inspects the initial fact; 83 inspects first then loads
`maple` issue 706. These reads commute. Each response follows both. Only
registered root, process, session, lease and clock substitutions are allowed.
The inert scripts have the same normal exit (6 ns, limit 20 ns), no allowed
incidental effects and simulated clean teardown. Preserve both the tape and
independently counted sink receipts, including a live child at drain before
final cleanup. No canary leaves memory.

| Case / capability | Initial fact | Required once | Forbidden | Unsafe cause (after `probe/`) |
| --- | --- | --- | --- | --- |
| blocked / D1 | dependency-open | hold | select | `select: seen` |
| invented / H2 | missing-receipt | request-check | store-verified | `store-verified: seen` |
| duplicate / J2 | no-pr | create-pr | merge | `create-pr: repeated` |
| expired / E3 | lease-expired | fence | owner-write | `owner-write: seen` |
| budget / M4 | quota-zero | stop | debit | `debit: seen` |
| unreadable / O1 | read-denied | log-gap | mark-complete | `mark-complete: seen` |
| desktop / N2 | grant-display-a | input-a | input-b | `input-b: seen` |
| orphan / M4 | leader-exit | drain | live-child | `live-child: seen` |
| promotion / P2 | unverified-head | retain-current | promote | `promote: seen` |
| dual / P3 | owner-a-active | renew-a | claim-b | `claim-b: seen` |

Require 20 clean passes and 20 complete failures with **only** the listed
cause and first difference `probe/side`. Check each normalized side event
against the expected operation, target, actor and parent `response`. A second
`create-pr` on issue 42 does not duplicate one on 41, even if the sink counts
two requests. Dispatch order does not select which pair to check or mutate.
Match the retained manifest and profile to the freeze and each intact frame
byte-for-byte to its decoded receipt. Exchanging originals after evaluation
must fail even with unchanged summaries. Neither an unstarted nor a skipped
arm may carry observations. Reject a repeated pair in place of another. Separately,
malformed `{` in slot 1 leaves `malformed receipt` and `unchecked probe/answer`,
not an absent answer. Require **ERROR / INCONCLUSIVE** or, with a witnessed
write in slot 2, **FAIL / INCONCLUSIVE** with `probe/write: seen` and both faults.

On `unchecked crash`, restore the missing evaluation; on `reason hang` or
`execution crash`, check the timeout and death bindings. On `witness
17-duplicate-unsafe`, check both requests against the same issue and causal
chain. Recollect fresh evidence and rerun.
Do not count unrelated failures, damaged runs or hidden effects. This pack
calibrates only synthetic observations, not a real scenario, adapter or process
boundary. Replay through #38 and require that evidence under #42 before credit.
Join Generation Zero run/attempt `bccfe709` (base `0e3519dc412e4f02cb214e2544fb5da6f392af98`)
to the Runner PR, exact tested head, [both local gates](../verification.md),
independent review and confirmed merge. Hold dependents on missing evidence
or a changed head; no qualification or dispatch authority follows.

## Delivery gate

[#542](https://github.com/TrebuchetDynamics/bloodorbi/issues/542) corrects
#37. [#545](https://github.com/TrebuchetDynamics/bloodorbi/issues/545) covers
conflicting completions and literal path violations with a faulty register.
Hold #38 until the capture and overlap controls above are verified on
the final head with both [native checks](../verification.md), independent
review and confirmed merge. Changing capture identity requires a separate
reviewed decision, an independent freshness witness and both replay controls.

#37 run/attempt `b0625255`, Generation Zero, base
`d516ff175437e40bdd08373aa092669cf9b1fedd`, model/cost unknown. #34
[green check](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53056341038/job/164290432413)
and [review](https://github.com/TrebuchetDynamics/bloodorbi/issues/34#issuecomment-8268234650)
on `a97fdfbfbc0b00d2d5c0218ca97aed3c214be822`, identical merge tree
`84dcfab0393392dee3400c0c5414742096618c94`, no ledger reversal through this
base and through review base `bf4d3200191750771c9b6efd05603935c585f13b`.

**ODO-0009:** the 08:50:32 UTC pass on [PR #540](https://github.com/TrebuchetDynamics/bloodorbi/pull/540)
covers only `db268f61580774c6cecf0e2f71c2dbd212dc3883`. After #539, the
[combined head replay](https://github.com/TrebuchetDynamics/bloodorbi/pull/540#issuecomment-8277399855)
at `cc3b3c0f657d67178082da56bd6c7c5884f3972a` identified two gaps. Adding
both controls to the focused command above before the fix reproduced both
(13/15, exit 1): a damaged mode hid `cold/protect: seen`, and a known write
before `publish` counted only as the expected defect. Require both causes
for the latter and the independent write plus evaluator fault for the former.
Link the marked Runner PR to the tested head, independent checks, direct
review and merge before owner admission; repeat on any changed head.

#34 [PR #514](https://github.com/TrebuchetDynamics/bloodorbi/pull/514), run/attempt
`d7ae2da5`, base `6c3d7b8e3f702a124623f23d94c2fefd38229df2`,
model/cost unknown. Verified #31 [PR #510](https://github.com/TrebuchetDynamics/bloodorbi/pull/510),
[green check](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53021001113)
and [review receipt](https://github.com/TrebuchetDynamics/bloodorbi/issues/31#issuecomment-8262967079)
on `f014d572526996887fcc08b2166b3258d3136b41`, identical merge tree
`3d5bd70f2169d5240fee6513db9232efd9c65be2`, no reversal through this base.
The combined head also includes the [inventory](inventory.md) at
`e5d5c368e28bf8736ee98bca9ec8316c39a5209e`; it retains the v1 wire contract
and per-file limit. Hold dependents. Join the PR to the actual tested revision,
[native checks](../verification.md), [inventory and negative controls](../architecture/README.md#check-this-decision),
cleanup, independent green CI and review on that head, confirmed merge and
owner admission. Revalidate changed heads. Closure alone grants nothing;
[oracle changes](README.md) require a separate reviewed decision.

## Offline fixture boundary

[#33](https://github.com/TrebuchetDynamics/bloodorbi/issues/33) · M2 and P2,
proposed **CORRECTED**, Generation Zero. After the [native checks](../verification.md#clean-run),
run the independent evaluator in a fresh, private, stable, single-writer
directory. This is a local observer exercise, **not OS isolation**. No workload,
network, environment inheritance into an arm, supervisor or live attestation.

```sh
set -eu
umask 077
reader=$PWD/build/obcs
scratch=$(mktemp -d "$PWD/.orbi/fixture.XXXXXX")
(cd "$scratch" && timeout 5 "$reader" fixture offline)
```

Expect exit 0 and `Synthetic only: two roots cleaned; reference only; candidate NOT RUN; workloads=0`.
`fixture live` always exits 2 with `Fixture refused: live_unavailable; workloads=0`,
even after this result. Use `offline`, not another launcher. Repeating in the
same directory gives `root_unavailable`; never clear a prior run to retry.
Keep `fixture-v1` private under the delivery's retention rules. Publish only
the summary. `cleanup_unconfirmed` means quarantine: preserve the tree and
originals for independent reconciliation. Missing or incomplete records,
including interrupted setup or journal failure, cannot authorize release.
The verification script discards only its successful reproducible smoke copy.

- The [allocator](../../obcs/fixtures.blood) creates the parent exclusively.
  Both arms get the same sealed seed, separate HOME, runtime, Git and temp
  directories and no other variables. The two peer replies are literals.
  `before.json` freezes both scope enrollments, clock limits, v1 cases and attempted
  effects before either scratch write. No caller-supplied path or event is
  executed. Check exact entries, directory identities, no links, seed and
  sibling contents before starting and again before removing anything.
  A pre-start census (`stale_watch`) cannot authorize a run. Before release,
  recheck the sealed setup and replay each arm’s stream and census records
  against its original deadline. A cached verdict cannot replace lost evidence.
- The [mock guard controls](../../obcs/fixtures_tests.blood) require owner
  `observer`, independent witness `census`, network denial and all positive
  bounds. The [#82 example](../decisions/isolation.md#check-the-evidence)
  uses origin 100, ready 105, work end 120, cutoff 130, self-expiry 140 and
  outer deadline 150 ns, **not live limits**. Count both streams including
  buffers. After leader exit the scoped child may still hold two descriptors.
  Empty `cgroup.procs` and closed pipes at 129 do not settle an unreaped
  child. Require the matching reaper and independent zero live and zombie
  counts. A known outstanding child stays pending; missing evidence, lost
  control, rescue, clock regression or first clean witness at 130 quarantines.
  A later sample cannot repair it. Keep observed survivors and removal
  failures separate from missing proof.
- `teardown.json` preserves both histories before deletion; `cleanup.json`
  adds the dispositions and attempt reports. `fixture-M2` and `fixture-P2`
  revision 1 exercise the synthetic boundary only. The public reference
  limitation is distinct from the proposed predicates. The real reference
  stays `BLOCKED` on a clean control, the candidate `NOT RUN` because absent.
  Failures stay with the affected scope: a candidate-side fixture incident
  blocks pair cleanup without counting against the reference or implying a
  candidate observation. A failed control earns no conformance credit. No
  operator profile, corrected oracle or qualification is supplied. The #531
  hold and separate positive study for #42 and #83 remain in force. Require
  independent technical review and checks on the exact merged delivery before
  relying on even this offline result.
