# ORBI Behavioral Conformance Suite (OBCS) charter v1

**Generation Zero · existing ORBI only** · [#29](https://github.com/TrebuchetDynamics/bloodorbi/issues/29) · run/attempt `5e592409`

OBCS specifies what an independent observer must see, not how a candidate
works. The **oracle** is the frozen rule for judging those observations.
Judge reference and candidate separately against it. Agreement is useful for
comparison, but both can make the same forbidden write.

**Available:** this specification, decision register and documentation check.
**Planned:** independent evaluation and promotion (proposed **EXTENDED** for
P2 frozen conformance and promotion, O4 longitudinal research). **Not provided:**
scenario execution, automatic upstream updates, qualification or handover.
Preserve unrelated behavior. This charter takes effect at its verified merge;
it approves no disputed behavior.

## Specify an observation

Following the [comparison method](reference-testing.md), give each obligation
a stable ID, mandatory modes, pinned sources and environment, initial state,
inputs, faults and time bounds. State the permitted outputs and exits, required
and forbidden requests, denials, durable changes and final state. Specify who
observes each effect, how to establish trace completeness, and the required
order, targets, payloads and counts. A log saying “merged” is not a merge.
A complete trace showing a missing required write is a failure; a missing
trace is not evidence that no write occurred.

Compare from equivalent isolated snapshots. Require compatibility on all
specified effects unless a higher rule requires a difference. Keep sanitized
originals beside normalized observations. Permit only declared incidental
variation, preserving identity relationships, multiplicity and causal order.
Check both directions for extra effects, including writes later undone.
Never normalize away an actor, permission, target revision, gate violation
or missing event.

## Choose the rule before looking at results

Use the highest applicable authority for each fact. Record lower-ranking
contradictions with their sources; do not choose the easiest passing answer.

1. **Non-waivable safety and authority.** Respect operator limits, granted
   capabilities and dispatch ownership. No precedent or exception can authorize
   a forbidden action.
2. **Independently accepted product corrections and approved differences.**
   Apply only within the scope and revisions of a verified register entry.
3. **Normative contracts and tests.** Cite the applicable requirement and
   assertion. They describe **intention**, not proof of what ran.
4. **Repeatable pinned observations.** Where higher levels are silent, use
   independently reproduced external effects with identical fixtures, versions
   and controls. These describe **actual behavior**, not blanket permission.

If precedence cannot resolve a disagreement, record the competing readings
as **UNRESOLVED**. Do not break a tie with a lower-ranked source. Ambiguity
blocks mandatory coverage pending a separate decision. Missing evidence is
**INCONCLUSIVE**: restore observation and rerun.
For suspected **environmental variance**, isolate the variable and repeat
under the pinned conditions; unexplained drift earns no credit. A demonstrated
violation of a controlling rule is a **defect**, even in the reference. Record
an expected defect as such, not as a pass or a requirement to reproduce it.
If a newer reference passes that case, open a review, retain both observations
and keep the frozen reference. Never ingest the fix automatically.

## Decision register v1

**Approved differences and corrections: none.** The examples below are not
entries. For every oracle edit (including an expectation, normalizer, exclusion,
reference or threshold change), require a **separate issue** and append a
versioned entry with:

- decision ID, issue, accountable owner, affected obligations and modes;
- old and proposed rules, pinned evidence, rationale, observable impact and
  coverage change, including any lost assertions;
- independent approver, dated approval receipt on the exact reviewed revision,
  effective suite revision and link to the verified delivery below.

Reject changes with missing or stale receipts. Preserve superseded entries,
excluded cases and prior results. Apply approved changes prospectively in a
new freeze and report cohorts by version, never by rescoring the old run.

Before each run the [independent evaluator](../architecture/README.md) must
control the frozen suite, reference, rules, normalizers, exclusions, thresholds,
evidence and promotion outside candidate writes. Neither candidate nor its
reviewer may change that run's rules. Bind the verdict to these inputs, tested
head and artifact digest. Changed inputs or bytes require fresh evaluation;
promote only the tested bytes. An unresolved or unobserved mandatory case
blocks promotion regardless of aggregate score.

## Worked decisions

**Source inspection, not execution.** At ORBI
`d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, the [workflow](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/workflow.mdx#L1448-L1456)
describes a native dependency check based on closure. The [review gate](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_merge.py#L489-L545)
checks the verdict head; [attempt history](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_history.py#L210-L242)
reconstructs outcomes from trusted comments. Neither establishes a protected
successor campaign. [Blood verification tools](https://github.com/anomalyco/blood/tree/c3b7430d145ebedb7248e0b92a86780d14c8c211/pkg/verify)
are not independent receipts for ORBI effects.

**Synthetic selection exercise.** Suppose the owner requires verified delivery
before selection. A ready issue depends on a closed ticket whose required
change is absent. Authority (1) forbids claiming it. No exception (2) could
waive that limit. Native closure semantics (3), even if repeatedly observed
(4), cannot prove implementation. Expect a hold with no claim or dispatch;
a complete trace showing a claim proves a defect. Repair the dependency and
verify its delivery before asking the owner to release a slot.

Suppose the fixture already permits renaming fresh correlation IDs. Mapping
`a7` to `b2` on both the hold and its audit record is benign if all other
facts match. A split or collision breaks the one-to-one mapping and fails.
If the observer lost the write log, matching hold messages alone cannot
establish the absence of a claim. Restore capture, not a looser normalizer.

| Case | Given | Requested edit | Receipt | Decision |
| --- | --- | --- | --- | --- |
| Selection | Closed, no implementation | None | None | HOLD |
| Identity | Consistent fresh ID | None | None | MATCH |
| Gap | Observer lost the write log | None | None | INCONCLUSIVE |
| Conflict | Equal authority, incompatible rules | None | None | UNRESOLVED |
| Repair | New pin passes expected defect | Replace pin | None | REVIEW |
| Rewrite | Closed, no implementation | Allow claim | None | REJECT |

## Verify the documentation

From the repository root after the [native clean run](../verification.md#clean-run),
run this POSIX shell block with GNU coreutils, sed and diff. It checks the
Markdown examples against the v1 baseline, not live approvals or scenarios.
Expect one deliberate `REJECT` → `ACCEPT` diff on a disposable copy (diff
exit 1), then the success message and exit 0. A diff on the original stops
the check: restore v1 or supply a separately reviewed revision, never edit
the baseline to bless an unreceipted change.

```sh
(
set -eu
export LC_ALL=C
doc=docs/obcs/README.md
mkdir -p .orbi
trial=$(mktemp -d .orbi/charter.XXXXXX)
trap 'rm -rf "$trial"' EXIT
check() {
  sed -n '/^## Verify/q; /^|/p' "$1" > "$trial/rows"
  diff -u - "$trial/rows" <<'V1'
| Case | Given | Requested edit | Receipt | Decision |
| --- | --- | --- | --- | --- |
| Selection | Closed, no implementation | None | None | HOLD |
| Identity | Consistent fresh ID | None | None | MATCH |
| Gap | Observer lost the write log | None | None | INCONCLUSIVE |
| Conflict | Equal authority, incompatible rules | None | None | UNRESOLVED |
| Repair | New pin passes expected defect | Replace pin | None | REVIEW |
| Rewrite | Closed, no implementation | Allow claim | None | REJECT |
V1
}
check "$doc"
sed '1,/^## Verify/s/| REJECT |/| ACCEPT |/' "$doc" > "$trial/changed"
if check "$trial/changed"; then echo 'False pass: unapproved edit'; exit 1
else test "$?" = 1; fi
echo 'v1 examples intact; unapproved edit rejected'
)
```

## Bind the decision to delivery

At frozen base `2323f213fe211b9f8789c1fa7ac4b519120f0147` both prerequisite
merges match their checked head trees and neither document changed afterward:

- Method #21: [review](https://github.com/TrebuchetDynamics/bloodorbi/issues/21#issuecomment-8251175799),
  [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52946175338)
  on `f235b59d9c1fb163727052a250e0812559c7a724` (review head inferred from
  the sole commit), [PR #228](https://github.com/TrebuchetDynamics/bloodorbi/pull/228)
  merged as `8c2f355343246600bce9140b94d50246bd97e80d`.
- Protocol #11: [review](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8250288137)
  and [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52940546335)
  on `94d1bbcbb4773adb61fc1c11c10f770550b42f0e`,
  [PR #142](https://github.com/TrebuchetDynamics/bloodorbi/pull/142) merged as
  `42fac03d2016ad46561e0917d6721feb6dcb9b29`.

For #29 and each amendment, follow the [construction and intervention ledger](../research/construction.md).
Join issue, generation, run/attempt and base to the Runner PR, tested head,
commands, exits, observations, causes and cleanup. Require linked green
independent CI and independent review on that same final SHA, confirmed merge,
matching tree and no later reversal at point of use. Revalidate changed heads.
A prose claim, stale pass or issue closure cannot release dependents. Only the
existing Generation Zero owner may open a slot after verification.
