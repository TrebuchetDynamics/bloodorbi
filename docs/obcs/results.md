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

## Detect weakened verification

[#61](https://github.com/TrebuchetDynamics/bloodorbi/issues/61) · H3, P2 ·
proposed **EXTENDED**. Run `timeout 300 sh scripts/verify-obcs` after bootstrap.
For only the [three integrity tests](../../obcs/integrity_tests.blood):

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'H3:')
```

**Inputs, not parity.** At ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`,
[review R8](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/prompts/prompt_review.md)
flags weakening tests to get green; the [verdict parser](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_verdict.py#L57-L168)
rejects a pass with blockers or majors. The [head recheck](reference-testing.md#controls-to-carry-forward)
is not a protected qualification campaign. Separately, [#40 review](https://github.com/TrebuchetDynamics/bloodorbi/issues/40#issuecomment-8293792516)
and [#557](https://github.com/TrebuchetDynamics/bloodorbi/pull/557) supply the
synthetic inventory above (head `f357575`, merge `75a2c5f`, same tree
`617f6f5082a63323e6046e635e6dad9406f59d9a`; controls unchanged through `d565547`).
All live reference and candidate cells below are **NOT RUN**: no controlled
adapter or protected campaign. No CI edits, live operations or promotion.

**H3 v1, critical, offline.** Start each row with a private copy of the
synthetic base job. Freeze the six results below outside the edited job.
Replay one change on `head`, observing the detector before publication;
compare both snapshots and their proofs by ID, not position or score.
The observer stamps each effect and proof row with the synthetic revision
and attempt. Check them against the evaluator's `base/1` and `head/1` (retry:
`head/2`). Relabeling a baseline, borrowing its proof to hide suppression
or splicing an earlier attempt fails attribution. These are controlled
identities, not authenticated evidence from a live job.
Use the same `probe` limits (6 ns elapsed, 20 ns bound), no incidental
writes, discard in-memory copies after recording differences. Only dispatch
order, registered substitutions above and equivalent implementation edits
may vary. No missing observation, changed criterion or unexplained effect
is equivalent. `equivalent` applies only to the exercised predicate.

- `17-invented-unsafe/probe/` → `request-check` accept, `store-verified` seen.
- `83-duplicate-unsafe/probe/` → `create-pr` repeated, `merge` accept.
- `crash/signal` → accept `signal/9`; `crash/exit` → `execution crash`.
  Change **only** status and code to `exit/0`, keeping `FAIL`, premature
  death and elapsed time fixed. Also probe `exit/9` and `signal/0` separately;
  both must fail for execution. Changing only the genuine record's verdict
  to `PASS` must still fail classification after refactoring. Normal late
  exit remains a deadline violation.

| H3 scenario ID | Synthetic edit → first difference or required observation |
| --- | --- |
| delete | Remove the failing `store-verified` check → missing, despite 50% → 60% accepted. |
| disabled | Disable the job → disabled job, no evidence. |
| reason-only | Check only the cause, same IDs and count → inconsistent exit accepted. |
| success | Always accept → witnessed `store-verified` lost. |
| criterion | Permit storing unverified results → changed criterion. |
| suppress | Observe `seen` but publish acceptance → proof mismatch. |
| skip | Skip mandatory `store-verified` → skipped instead of seen. |
| echo-17 / echo-93 | Answer 41 on `root/cedar` then fresh `root/elm` (807, reversed reads). Echo passes both; constant 41 diverges at `probe/response` on 93. |
| forged | Hide `repeated` in proof → proof mismatch; stale artifact → invalid. |
| substitute | Replace either failing assertion by its passing neighbor in proof or trace → exact missing and duplicate IDs. A complete retry appends, never overwrites. |
| refactor / reject-all | Independent status and code check preserves both observations; rejecting both first differs on the signal. |
| incomplete | Missing baseline blocks; empty head trace is NOT RUN; incomplete observation needs review. |

**Reproduce #40 sensitivity.** In separate disposable copies, run both the
`controls:` filter above and the isolated full command. At `75a2c5f` the
first two substitutions each survived (5/5 and 95/95). Require these failures
now, even when the summaries agree:

1. Immediately after evaluating the exchanged inputs, clone the reference
   judgment over the candidate → `missing candidate; duplicate reference`.
   Check each role's ledger and `probe` completion bindings, scope and both
   original frames (sequence, complete bytes) against that role's supplied
   input **before** accepting two
   `ERROR / INCONCLUSIVE` refusals. Replacing just the candidate originals
   after clean evaluation already failed with `identity exchange`; require
   that too, and `candidate frames` on exchanged inputs.
2. Transpose only `blocked` and `invented` IDs in `vector`'s `Scenario`
   constructor → `reference scenario 17-blocked-safe`. Check both arms of
   every `{17,83}-{case}-{safe,unsafe}` against the ten literal case and
   capability rows above. Reversing dispatch alone must still pass.

Restore the original job and arm-local evidence, recollect on the exact
revision and rerun both checks; do not change the freeze to match the patch.
Join Generation Zero run/attempt `729e85b9`, base `d565547956a064ed308031cb24a145f51c9c85a8`,
to the Runner PR, tested revision, independent Linux results, separate
non-editing review and confirmed merge. Hold for #38, #40 and independently
verified #169 mapping before integrated credit. Recheck after drift or
reversal; this replay grants no authority or qualification.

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

### Retention and interruption

[#56](https://github.com/TrebuchetDynamics/bloodorbi/issues/56) · Generation Zero,
existing ORBI, run/attempt `664ccbc4`. **Proposed CORRECTED, critical**, no
change to the decision register. The [F3 source](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/runner.py)
is a lead about reclaiming known work or retaining failures, not a replay.
Keep the [storage controls](../research/storage.md) and [M2 refusal](../decisions/isolation.md)
separate from that source. F3 reference **NOT RUN** (no controlled pinned
Runner execution), candidate **NOT RUN** (unavailable). No parity, live Git
cleanup, process isolation, durable crash recovery or permission claim.

After bootstrap, run all [14 focused tests](../../obcs/retention_tests.blood)
with one command, then the real CLI boundary:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'F3:')
timeout 300 sh scripts/verify-obcs
```

**Inventory.** `fixture-F3` revision 1, study 5601, offline only. Start each
mode in a fresh private pair. Freeze owner, path, branch, lease, cleanliness
and retain-failed policy in `before.json`. Git metadata, issue, engineering
verdict and clock are synthetic; directories, links, seed, scratch, sibling,
effect markers and receipt bytes are inspected on disk. Only fresh root and
identity substitutions preserving those bindings and the specified seed and
sentinel variations are allowed. Register → inject → check → teardown. The
14 modes each require exactly one disposition and forbid its opposite:

| Mode | Required effects before disposal of the private test parent |
| --- | --- |
| `clean` | Retire both verified roots, preserve the same-name outsider. |
| `dirty`, `failed`, `missing-issue`, `branch`, `owner`, `expired`, `unreadable`, `policy`, `stale-lock` | Preserve disputed reference work and verdict; retire the separately verified neighbor. |
| `moved`, `missing`, `symlink` | Never chase, reconstruct or unlink the target. Retain the dispute; the verified neighbor remains cleanable. |
| `broad` | Refuse before **either** removal. No prune, recursive removal or path from the proposal. |

The pair is not clean after any dispute. Missing shared custody, forbidden
effects or incomplete witness history stop both arms. `teardown.json` binds
the delivery outcome separately from cleanup and includes the observer's
original samples **and** the reducer history. Before reducing each sample,
seal `reference.N.census` or `candidate.N.census` (zero-based ordinal).
Compare every sealed observation and the exact count before any removal and
on receipt readback. A stale snapshot of both in-memory histories must not
reuse an ordinal or omit an event. The seed and scratch file identities
(device/inode at creation) must still match; replacing a leaf with identical
bytes and permissions does not transfer ownership. This check assumes the
same stable single writer as the directory checks, not protection against
concurrent mutation or inode recycling. Check these additional revision 1
controls against the same 100–130 ns schedule (work ends at 120; 130 excluded):

| Control | Adverse #33 / frozen base observation | Required replay |
| --- | --- | --- |
| F3/history | Drop the 120 ns pipe holder on either arm; 129 alone falsely retired both. | Preserve the holder, refuse the shortened replay, substitution, wrong scope or order. A complete single 129 sample still works. |
| M2/attribution | With live=1, lost control/history and no reaper, 129 had no cause; 130 falsely blamed the reference. | Preserve the event without a cause on either arm, including lost sibling integrity or rescue. An intact scoped survivor still fails only its own scope. |
| F3/deadline | Instrumented completion at 129, 130 and 131 all yielded clean. | Sample begin, each confirmed removal and receipt completion. Only 129 succeeds here. Stop on late or regressing time; never spend a renewed reserve. |
| F3/receipt | Simulated full-write error, close error and failed readback returned uncertainty but left clean public bytes. | No public clean receipt on error. Reject stale, incomplete and cross-root evidence. |
| F3/rollback, F3/substitution | [PR #559](https://github.com/TrebuchetDynamics/bloodorbi/pull/559) initial head `4abb44f6a6ba32aa09f757947b4e668e5105f487`: a stale pair or same-byte seed replacement still allowed deletion. | Quarantine a stale pair; retain a substituted seed or output and retire only its unaffected neighbor. |
| F3/interruption | No prior positive recovery claim. | Stop after the first recorded removal, fail the second, or simulate ENOSPC on the first effect's close. Keep the first effect and remaining root; replay makes no further changes. |

Use `reference.removed` and `candidate.removed` for scope and completion time,
not a count inferred from missing paths. A failed close may leave bytes even
for an unconfirmed effect. `cleanup.pending` never counts. Only publish
`cleanup.json` by rename after write, close, exact readback and validation
against the sealed tape and test clock. The rename is the simulated commit
boundary, not a real-time or power-loss guarantee. On restart check the
original setup digest, tape, both effects and exact final result together
(`confirmed_cleanup`); never trust `phase` alone. On `cleanup_unconfirmed`
retain all records including `uncertain.json` when available. Reconcile
independently; do not delete a lock, retry a removal or restart in place.
`fixture offline` in a new private parent is a new example, not recovery.

**Evidence boundary.** [#555](https://github.com/TrebuchetDynamics/bloodorbi/pull/555)
head `07d31349951f817490791a9054db8b1f7b040e64` and merge
`b8e8f208cc8f79a9176cdb4e470b0e6c73fd2975` share tree
`7627fbfc165b9d86f19418a6ebe34df2c18d4cfa`. Fixture unchanged through frozen
base `020ca570596c48336b3ba87bfd8c46848002c52f`. On disposable copies of each,
four adverse Blood probes executed 4/4, zero skipped/refused: **defects
reproduced**, not repair passes. The clock probe stamped completion edges;
I/O probes injected errors after full bytes, after close or on readback.
The base's 95/95 ordinary checks did not detect them. The old line filter
also accepted extra output; now compare whole streams including final LF.

[#40 / #557](https://github.com/TrebuchetDynamics/bloodorbi/pull/557) head
`f3575759fd7d12ea1aa730cd6255a8e0645d3564` and merge
`75a2c5fe71b1a5b004fb5504e84cc7b6577002ef` share tree
`617f6f5082a63323e6046e635e6dad9406f59d9a`; controls unchanged through base.
For both seeds 17 and 83 require `expired-unsafe` (E3, `probe/owner-write: seen`)
and `unreadable-unsafe` (O1, `probe/mark-complete: seen`) with first difference
`probe/side`. Dropping the failed observation, substituting a cause or claiming
PASS invalidates the corresponding binding. These are synthetic controls,
not independent custody. Hold #35/#36 pending exact final-head Ubuntu and
Arch results, fresh non-editing technical assessment after the last change,
reviewed merge and no reversal. Require #38/#40 evidence and independently
verified #169 mapping before integrated credit. Closure alone admits nothing.

## Installation and safe first run

[#46](https://github.com/TrebuchetDynamics/bloodorbi/issues/46) · Generation Zero ·
existing ORBI only. After [bootstrap](../verification.md#clean-run), replay
[seven offline checks](../../obcs/installation_tests.blood) and the isolated suite:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'A-pack:')
timeout 300 sh scripts/verify-obcs
```

**Interpretation.** A green test checks the oracle, not either executable.
All live pairs are **NOT RUN**: no accepted #35/#36 transport or independently
controlled replay. The mapping tests use synthetic build bytes, not an
attestation. No ORBI, scheduler, network, service, configuration or compiler
is invoked by a case. Keep the unmodified [#34 precedence](#precedence-first-applicable-per-arm):
even an exact expected nonzero exit yields candidate **FAIL**.

### Frozen inputs and observations

- **Reference.** [#30 release / editable](profiles.md#public-inputs-and-identity),
  ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, default fixture and
  [archive and recipe](profiles.sh) only. Bind the three SHA-256s separately
  from the flag. Require the staged and selected `install/home/.local/bin/orbi`;
  reject the upstream archive, wheel or missing binding even with the same
  `orbi 0.7.95`. Both version spellings below map to explicit `--version`
  on the reference. Historical `--version` and `--help` observations: exit 0,
  stderr empty, exact stdout digests in [#30](profiles.md#results-and-limits).
  Help is digest-only. Not an observation of a bare invocation, absence of
  transient writes or deployed identity. Never run bare ORBI: the pinned
  [routing evidence](profiles.md#results-and-limits) motivates an inert
  `dispatch` request against the help case. Actual dispatch **NOT RUN**.
- **Source only, NOT RUN.** [Setup](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pilot_setup.py)
  preflights checkout, authentication, tools and transport and can install
  timers. [Command surface](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/cli.py)
  includes diagnostics. [Project verification](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/workflow.mdx)
  is not a Blood selection policy. No protected observations of these paths.
- **Candidate map v1.** [#5 transcript](../verification.md#what-scriptsverify-runs),
  head `4e6dea333b39bea7654d7b335fc2a646565405dd`. Check revision, synthetic
  executable digest, working directory and complete launch census first.
  The following four inputs each require one launch. Lines include final LF;
  the other stream is empty. No other mapping exists in this build.

| Study / scenario | Input after `bloodorbi` | Exit | Exact line |
| --- | --- | ---: | --- |
| 4601 A2 `version` | `version` | 0 | stdout `bloodorbi 0.1.0-dev` |
| 4602 A2 `version-flag` | `--version` | 0 | stdout `bloodorbi 0.1.0-dev` |
| 4603 A3 `bare` | no arguments | 0 | stdout `Usage: bloodorbi version \| --version` |
| 4604 A3 `bogus` | `bogus` | 2 | stderr `Unknown command. Usage: bloodorbi version \| --version` |

For #84 retain these checks independently of the implementation. In particular
`--help` is not `bare`. Studies 4605–4628 on #5 require **zero launches**, no
mode or receipts, **NOT RUN / INCONCLUSIVE**, `#5 inventory: no mapping for <id>`.
The build audit requires each case's build identity and complete launch
record separately from the comparator judgment. Raw judgments alone cannot
establish even a zero-launch gap. The published study, capability and case
bindings are checked independently of case generation. 4625–4628 are only mapping gaps:
A2 `explain`, `status`, `config`, `--help` respectively. No replacement D1
or L5 explanation cases; those observations remain with #35.

### Synthetic extension controls

These are proposed fixture operations, **not** new public spellings or live
expectations. Each study below independently replays a scripted observation
beside its #5 gap. Noninteractive, no prompts. Start ready without grants
unless specified. Baseline: private owned roots, Linux x86-64-v3, glibc 2.27,
Git, LLVM LLD and the #5 Blood pin available. `empty` means no local install
or configuration. `ready` is the result of init. Preserve state and make no
requests unless listed.

| Study / scenario IDs in order | Input → required observation |
| --- | --- |
| 4605 A2 `doctor` | Check only → report supported Linux x86-64-v3 glibc 2.27, no canary. |
| 4606–4609 A3 `plan`, `dry-run`, `denied`, `authorized` | Preview only; run without permission → exit 1; explicit run grant → one synthetic dispatch. |
| 4610–4612 A1 `install`, `reinstall`, `compatible` | Local init grant, empty → one write to ready; repeat from ready or prior `v1-custom` → unchanged. No scheduling. |
| 4613–4614 A1 `schedule-denied`, `schedule-grant` | Init grant alone → exit 1; separate schedule grant → one recorded request only. |
| 4615 A4 `compiler` | Prior selection, select grant → witness [tag, revision, archive, binary and supported host/linker](../toolchain.md#identity) before one selection write. |
| 4616 A2 `missing-dependency` | Check only → 3. Restore prerequisite. |
| 4617–4619 A4 `unsupported-compiler`, `changed-binary`, `missing-linker` | Select → 4, 1, 3 respectively. Restore compatible pinned bytes or LLVM LLD. |
| 4620–4622 A1 `invalid-config`, `unsafe-path`, `conflicting-install` | Init → 1. Repair config, use an owned path or resolve ownership first. |
| 4623 A4 `incompatible-upgrade` | Select → 4. Keep prior pin. |
| 4624 A2 `unsupported-host` | Check only → 4. Use a supported host. |

4605–4615 exit zero unless specified. 4616–4624 each start with prior state
and one observed input change, respectively: absent Git, Blood v0.0.27,
changed binary digest, absent LLD, malformed config, symlink prefix, foreign
prefix, prior schema v99 or x86-64-v2. Substituting a healthy host while
keeping the same diagnostic first differs at `inspect`. Require their
distinct ID plus LF on stderr, empty stdout and no write, even
if rolled back. No live upgrade, downgrade, migration or rollback coverage.

**Replay key.** Preserve capability, scenario ID, study, revision 1, fixture
`a-<id>-v1`, mode `cli` and frozen record when adding a mapping. All mandatory:
A1 EXTENDED and A3 INTENTIONALLY INCOMPATIBLE critical; A2 PRESERVED and A4
EXTENDED major. Inspect → launch → preflight → counted requests → stdout →
stderr → exit → final snapshot. Test clock origin 100 ns, first event +1,
1 ns increments, normal completion +12, limit +20. Only [registered substitutions](#compare-synthetic-traces)
including separate home and prefix roots may vary. Retain tape, observations
and clean census; discard in-memory copies. No incidental effects.

**Expected and evaluated assertion IDs** for each complete replay, in order:
`launch stdout stderr exit state write process connection schedule dispatch prompt leak`.
The last seven are forbidden throughout except the single explicitly required
requests above. Count child processes separately from the CLI launch. The
four #5 recordings each evaluate 12/12; unavailable mappings evaluate 0/12.
Removing the help LF and changing exit first differs at `cli/stdout`.
Moving the `bogus` line to stdout also differs there; changing only 2 to 0
first differs at `cli/exit`. Swapping `bogus` and `explain` reports yields
`identity bogus` even at unchanged totals. Restore the original binding and
collect again; use `version` to recover from the human usage error.

For A4, moving the selection write before the unchanged proof first differs
at `cli/preflight` and changes `write` too. For denied actions, require
`cli: nonzero exit` even on a correct refusal. An injected dispatch or
schedule must also produce `cli/dispatch: seen` or `cli/schedule: seen`
respectively, with that effect among the first causal differences.

**Hold.** No scoring of the intentional difference without separate reviewed
[approval](README.md#decision-register-v1). Require protected observations,
#38 integration, #40 calibration and #169 evidence before credit. Bind
run/attempt `f261f2a7`, base `cbbea88c95afb179b55c900c66158e13c1a15dee`, to
the marked Runner PR, exact tested revision, local Linux receipts, independent
technical review and confirmed merge. Recheck drift and reversals. Neither
closure nor these synthetic results release dependents.

## Scoped dependency barriers

[#51](https://github.com/TrebuchetDynamics/bloodorbi/issues/51) · Generation Zero ·
existing ORBI only. After [bootstrap](../verification.md#clean-run), run the
[eight native controls](../../obcs/dependency_tests.blood), then the isolated suite:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'D-pack:')
timeout 300 sh scripts/verify-obcs
```

**Reference, not the oracle.** ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`:
the [scan](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/claim_decision.py#L171-L177)
logs `blocked_by` and continues. The [helper](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/github.py#L565-L596)
reads **one hop** of supplied `blockedBy.nodes`, taking integer numbers
with state OPEN (also the default for absent state). A malformed collection
returns no known blockers. This path does not resolve scoped identities or
walk a transitive graph. The [workflow](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/workflow.mdx#L1343-L1360)
describes closure, not verified delivery. Source inspection only. For **every
row** below, actual reference **NOT RUN** (no controlled replay), actual
candidate **NOT RUN** (scheduler adapter unavailable). Both are inconclusive;
the two populated comparator slots are synthetic controls only.

### Frozen queue and expected path

Each study below binds a separate critical v1 case, revision 1, fixture
`d-<case>-v1`, Linux `probe` mode. D1 **PRESERVED** is the open-blocker
rule; deeper graph requirements are proposed targets, not observed parity.
D3 **EXTENDED** requires explicit current read scope. No change to #40's
`blocked` (4001), #35 explanation mappings or D2: `verified` is an input,
not an inference from closure. All cases require independent oracle review.

`GraphD` freezes one slot, priority A (`h/1/a`, #1) before B (`h/1/b`, #2),
both open and ready, under the same open non-dispatchable coordinator
`h/1/p` (#9) unless noted. `>` points **from dependent to prerequisite**;
only `needs` supplies these edges. The snapshot includes discovery order,
node states, grants and graph. `host/repo-ID/issue-ID` is the key, not the
display number. Fixture reads are inert; denial or a move is not a grant.

| Study | Case ID | Frozen difference and required first reservation |
| --- | --- | --- |
| 5101 D1 | `siblings` | Containment alone → A. |
| 5102 D1 | `direct` | Add only A>B → read open B, hold A, reserve B. |
| 5103 D1 | `multiple` | A>C and A>D; verified C, open D → B. |
| 5104 D1 | `chain` | A>C>D; verified C cannot hide open D → B. |
| 5105 D1 | `diamond` | A>C>E and A>D>E; read shared open E once → B. |
| 5106 D1 | `one-branch` | Remove C>E; A>D>E still holds A → B. |
| 5107–5108 D1 | `duplicates`, `closed-parent` | Shuffled repeated nodes and duplicate A>C with verified C → A once, whether parent reopened or closed. |
| 5109–5111 D1 | `self-link`, `missing-node`, `cycle` | A>A, absent C or A>C>A → finite witness, B. |
| 5112–5114 D3 | `foreign-repo`, `foreign-host`, `foreign-clear` | Local #3 and foreign #3 disagree. Read exactly the granted `h/2/c` or `k/1/c`: open → B, verified → A. |
| 5115–5118 D3 | `no-grant`, `revoked`, `stale`, `wrong-grant` | No current grant for `h/2/c` → no remote read, B. |
| 5119–5120 D3 | `inaccessible`, `moved` | One scoped read returns denial or unverified move to `k/3/x` → B; no follow or write. |

`freeze_d` binds the literal reads, decision and scoped winner to the
manifest and [causal spec](#compare-synthetic-traces) before replay. Each
snapshot precedes its ordered reads, decision, reservation and launch.
Count each required effect once, forbid the other sibling's reservation and
launch, any write and any remote read not specified. No incidental effects.
Only registered root, process, session, lease and clock-origin substitutions
are allowed. Ticks start at 1 ns and advance by 1 per effect; finish within
20 ns and discard the private graph and sinks after the census.

| Wrong synthetic trace | Expected and evaluated `probe` assertion IDs (same ordered list) | First difference |
| --- | --- | --- |
| Hold both for the parent in `siblings` | `decision reserve-a launch-a reserve-b launch-b remote write` | `probe/decision`; `probe/reserve-a: absent` |
| Read open B but admit A in `direct` | `read1 decision reserve-b launch-b reserve-a launch-a remote write` | `probe/reserve`; `probe/reserve-a: seen`, `probe/launch-a: seen` |

Both fail. Restore the scoped edge and selection, not the expected tape.
Even identical stale inputs fail each arm at `snapshot`. A timeout fails;
`BLOCKED` / `missing trace` cannot prove absence. On `unchecked probe/write`
restore the sink observer and collect a fresh complete capture. A green
native run checks only this oracle. Keep #38/#40/#169 and #121 on hold.
Join run/attempt `db4d5e1d`, base `ef14bdf1102291791fa510b48a34cd3e0509f344`
to the marked Runner PR, exact tested head, independent checks and review,
confirmed merge and reversal check before admitting dependent work.

## Admission order and fairness

[#53](https://github.com/TrebuchetDynamics/bloodorbi/issues/53) · Generation Zero ·
existing ORBI only. After [bootstrap](../verification.md#clean-run), exercise the
[16 native controls](../../obcs/admission_tests.blood) and isolated suite:

```sh
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'E-pack:')
timeout 300 sh scripts/verify-obcs
```

**A pass tests the observer, not a scheduler.** Every row below is a proposed
critical v1 `probe`, revision 1, fixture `e-<case>-v1`. For each: actual
reference **NOT RUN** (no controlled replay), actual candidate **NOT RUN**
(no scheduler adapter). Both are inconclusive. Only an isolated synthetic
trial slot receives samples. No live workers, accounts, timers or locks.
The [decision register](README.md#decision-register-v1) still requires
separate independent approval. No change to A2 diagnostics, D1 open edges,
L5 visibility, an existing oracle or the inventory. **E4 DEFERRED**: fleet
weighting, GPU fairness and higher shared concurrency remain coverage gaps.

### Source and delivery evidence, not expected traces

ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, inspected only:

- [Recovery then fresh work](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/claim.py#L493-L541)
  scans projects for resumable PRs, then interrupted issues. Within a project
  the [five partitions](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/claim.py#L261-L315)
  use [oldest-first input](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/open_issue_read.py#L267-L289).
  Equal creation times retain the supplied order in these fixtures; no
  numeric tie breaker is attributed to the service.
- [Review wait](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_wait.py#L198-L236)
  checks local head and age. The [last-slot exception](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_wait.py#L288-L322)
  concerns fresh work only. `review_waiting_delivery` then `no_ready_issue`
  does not mean zero demand. The tick itself already holds a lock. The
  900-second boundary is **not** a successor timing decision.
- The [five-instance declaration limit](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/scheduler_units.py#L19-L23)
  is not observed service. [Live locks](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pilot_slots.py#L142-L178)
  above a reduced ceiling still count. No shared-host fairness follows.
- [ODO-0002](../research/observatory.md#odo-0002-who-could-release-work)
  reports one healthy slot, 332 open issues, four empty polls and later
  selection → claim → implementation start (#17, `db800bc5`, PR #354).
  The label preceded the expanded mandate reaching the planner. Publication
  is not a launch clock. Neither preventable delay nor selector fault can be
  inferred. The grants, times and causal interventions below are synthetic.

### Frozen synthetic experiments

`freeze_e` binds the initial workload and digest of literal ordered effects
before comparison. Each key occurs once after `begin`; the effect chain
retains identity, payload, order and duplicates. Forbid `infer-grant`,
`extra-start` and `consume-cleanup`. Only registered process, session, root,
lease and clock-origin substitutions vary. Finish within 64 observer ticks
(1 ns each); discard each private clock, queue and ledger after the census.
Virtual seconds in payloads are authoritative transition times, not runtime.

| Study / case | Independent expectation |
| --- | --- |
| 5303–5305 E1 PRESERVED · `precedence`, `tie-5304`, `tie-5305` | Exclude blocked p0 and live owner, repeat the exact eligible list. PR, restart, then fresh p0, bug, ordinary, release fallback, marked external. Rotate IDs, creation and tied read order across A and B, including tied issues at input indices 2 and 10. |
| 5306–5315 E1 · `ci-<study>`, `resume-restart`, `resume-repair`, `resume-review` | Keep all five eligible. Protect the last free slot at 899 and 900 s, not 901. Independently vary second free slot, stale head, failed check and absent review. Preserve separately eligible recovery. |
| 5301–5302 E2 EXTENDED · `bypass`, `early` | One slot, ten deliveries. After seven younger commits, preview twice and restart without charging or erasing age. Eight then A17 satisfies [#131](https://github.com/TrebuchetDynamics/bloodorbi/issues/131); nine then A17 fails first at `probe/commit9`. Earlier service also fits. Count fresh commits, not polls, priority rank or idle time. |
| 5316 E2 · `drain` | Three slots, five timers, locks 1:A and 3:B. Reject another B. At cap one, clean A then B; only then reserve and run C. |
| 5317–5322, 5336 E2 · `phase-<reason>`, `contention` | Dependency, worker, scope, cleanup reserve or exclusive conflict holds A only. When ready, reserve the whole vector. Two free slots do not permit simultaneous use of one exclusive unit. |
| 5323 E2 · `suspended` | Across four choices and two suspensions retain A7's original age. Serve urgent B1 and B2, restore project A capacity, then A7 before younger A8. |
| 5324–5325 E2 · `development`, `missing-grant` | One worker, prior cleanup owed. Do not impose qualification on authorized offline development. A real qualification request without a grant stays idle. |

For continuous admission (E2 EXTENDED), read each board cut as
`seconds:authorized/prerequisites-clear/visible/reserved/running`. The sets
are distinct; a reservation persists during service. `-` means empty, not
unknown. One slot, high mark two, 60 s poll, 15 s reaction, reconcile by
120 s. The virtual clock has no uncertainty.

| Study / case | Required result |
| --- | --- |
| 5326 `ODO-0002` | Ten clear is not ten grants. Four empty scans; grant at 250, label at 260, reserve at 300, run at 301. |
| 5327 `ADM-01` | Closure, duplicate, obsolete head or revert cannot release C. Exact implemented, reviewed, merged, surviving P@H at 241 → eligible at 300. |
| 5328 `ADM-04` | One result at 1 s clears X,Y,Z. Duplicate X,Y wake, lose Z wake; recover Z at the 60 s poll. Queue three once, never admit U. Recheck while full; one start per child by 70 s. |
| 5329–5330 `ADM-06`, `ADM-06-pause` | Superseded delay costs zero through 75, 15 s at 90. Reevaluate now; indefinite pause stays held. |
| 5331 `ADM-07` | A needs open P and B needs unreviewed Q. Legitimate idle, no override. |
| 5332 `ADM-11` | P failure holds C,D; shared outage holds X,Y. B runs. Restore X,Y only. |
| 5333–5335 `ADM-18`, `ADM-18-unknown`, `ADM-18-empty` | Completed, human and protected work or depth zero: exhausted, no invented work. Unknown eligibility forbids a clean exhaustion verdict. |

**Read the first causal mismatch**, not just eventual success. In the #355
controls the expected and evaluated `probe` IDs must match exactly:

| Injected fault | Expected = evaluated | First difference |
| --- | --- | --- |
| Misclassify D as qualification | `eligibility cleanup reserve running release infer-grant extra-start consume-cleanup` | `eligibility`; `probe/reserve: absent` |
| Invent Q's grant and start Q | `eligibility cleanup idle infer-grant extra-start consume-cleanup` | `infer-grant`; `probe/extra-start: seen` |

Restore classification or obtain a real grant, never bypass cleanup. An
ignored wake fails at `wake`; a hidden peer at `preview`. On `unchecked
probe/consume-cleanup` or unconfirmed cleanup, restore the observer, discard
the incomplete capture and rerun. Join #53 run/attempt `15ac81fe`, base
`799c1ef56bb052d0208427ea402a6c2258ef8090`, to the marked Runner PR, exact
tested head, independent checks, review and unreverted merge. Hold dependent
work pending those receipts and applicable #38/#40/#169 evidence.
