# Read an OBCS attempt result

Generation Zero · existing ORBI only · [#34](https://github.com/TrebuchetDynamics/bloodorbi/issues/34)
· P2 / O4 proposed **EXTENDED**. Run `timeout 300 sh scripts/verify-obcs`
after [bootstrap](../verification.md#clean-run). The [native controls](../../obcs/results_tests.blood)
exercise the [package-local ledger](../../obcs/results.blood) with synthetic
independent observations. `register` and `compare` still check manifests only.
No real invocation, trace comparator, approval service, candidate match,
qualification, adaptation decision (#425) or handover is provided.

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

`repeat_result` compares two complete, fault-free reports for the same freeze
and arm. Replaying the identical completion is idempotent. Different results
or failure causes on valid fresh repeats yield **FLAKY**, not last-pass wins.
Incomparable or invalid pairs give **ERROR**. Retain each attempt; no retry
policy, percentages or exclusions are inferred.

## Delivery gate

[PR #514](https://github.com/TrebuchetDynamics/bloodorbi/pull/514), run/attempt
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
