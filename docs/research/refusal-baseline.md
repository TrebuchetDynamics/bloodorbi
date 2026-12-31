# When did Insights lose the evidence needed to judge?

**ODO-0008 · [#359](https://github.com/TrebuchetDynamics/bloodorbi/issues/359) · Generation Zero**

BO10X-GITHUB-001 · BO10X-LAUNCH-001 · BO10X-FAILURE-001

On 21 December 2026, **966** logged `gh` starts reportedly occurred strictly
**after** the first refusal in their respective runs. The public table sums
to **975** under its own “after” label. Neither number measures HTTP
requests. The evidence warrants withholding suspect judgments, not declaring
five cache entries invalid or attributing the incident to today's release.

## Incident crosswalk

| Grade and source | Population or boundary | Observation | Limit |
| --- | --- | --- | --- |
| Reported · [public incident #2757](https://github.com/orbi-build/orbi/issues/2757) | 14 deployments sharing one token; 15 `orbi insights` executions at 04:00:02 local, including two instances on one deployment | Six finished without reworked deliveries. Nine on eight deployments continued to `insights_failed` without a report. | Journal counts by unit, not network traces. Local offset unknown. |
| Attributed · protected operator aggregate supplied in #359 | All 15 executions | 2,411 launches; 220 primary refusal signals; 211 `insights_change_issue_unreadable` warnings; 17 post-refusal judge starts; nine failed runs. | Agrees with the public fleet totals; overlapping observations, not independent samples. No raw records supplied. |
| Reported and attributed · both sources | Nine failed executions only, counting the two instances separately | 2,392 launches; 809 distinct command fingerprints **summed within runs**. | The other six account for 19 launches by subtraction. No fleet-wide distinct count. |
| Reported · #2757, run A | End-of-run cache file | 48 deliveries marked `judged`. | Could include earlier weeks. Not 48 observed new judgments or writes. |
| Derived · arithmetic below | Same nine failed executions | 1,583 repeat occurrences beyond first sightings. | Neither unique repeated keys nor demonstrably avoidable reads. |

Count one logged `INFO command=gh` launch per execution event, including
failed commands and reset probes. Within each run subtract one first sighting
per distinct fingerprint, then sum: **2,392 − 809 = 1,583**. Do not deduplicate
across timers, or infer that the smaller set would suffice. The historical
fingerprint normalization and event-level joins are unavailable. Compare
avoidable repeats only at equal coverage, authorization and freshness: a new
page, changed head or fresh permission check can require another read.

### Two boundaries, not two estimates to average

For each failed run let **R** be its first observed refusal, not the start of
the command that caused it, a later warning, or the time work was invalidated.
Compare command **starts** on the same clock to R. Exclude ties from `start > R`;
retain them separately. Do not impose one fleet cutoff.

| Count | Value | Source and rule |
| --- | ---: | --- |
| Strict starts | 966 | Operator aggregate: sum of starts strictly later than each run's R. |
| Public “Commands after first refusal” | 975 | #2757 rows A–H including both F instances: 520 + 241 + 109 + 58 + 21 + 11 + 3 + 11 + 1. |
| Trigger-inclusive starts | 975 only if disjoint | Union of the 966 starts and nine distinct first-trigger commands, one per failed run. Subtract any overlap; do not include every tie. |

The public “First refusal after” column sums to 1,417; 2,392 − 1,417 = 975.
The difference of nine is **consistent with** including the triggers, not proof
of the public counter's implementation. Require command identities, timestamps,
resolution and refusal linkage to settle membership. Do not silently add nine
to the public column or reinterpret 966 as requests saved.

**Unknown:** actual request count (one CLI launch can issue several requests),
cache hits, quota consumed or remaining by resource, pricing and total cost.
The public report includes 220 `gh api rate_limit` probes, already commands,
not extra refusals. Signals, warnings and starts need not map one-to-one.

## How far can a judgment be traced?

The following are **attributed aggregates**, not a reconstructed cache lineage.
Keep the units separate; a session can have multiple changes and missing pairs.

| Evidence | Count | Permitted inference |
| --- | ---: | --- |
| Judge starts after the run's refusal | 17 | Exposure to incomplete input, not evidence of completion. |
| Time-matched transcripts | 17 | Temporal correlation only; not authenticated start-to-result links. |
| Context documents | 16 | Do not impute a complete context to an unmatched transcript. |
| Documents with gaps | 12 | 15 missing pairs across those documents; not 15 failed sessions. |
| Cache change-set matches | 5 | Correlated candidates, not proven cache hits, writes or authorship. |
| Also matching reason and gap | 2 | Subset of five, stronger correlation but still uncertain contamination. |
| Confirmed invalid cache entries | unknown | None established by these sources; not a finding that none exist. |

An observed gap supports **incomplete context**. A matching decision is
**suspect**: withhold reuse and flag dependent reports without deleting history.
To confirm invalid evidence, independently join the required revision manifest
and failed read to the actual judge input, attempt/session, output digest and
committed cache version, showing the omission or mismatch in that record.
Trace publication separately. Even a proven invalid input does not prove that
the conclusion was false or that a later change fixed a defect.

## Historical behavior versus correction

Public records checked once on **2026-12-31 18:13 UTC**; pinned source checked
at **18:14 UTC**. These are reports and source inspection, not execution.

- **H · reported incident.** #2757 names v0.7.93 `69e9cfe8` and describes the
  primary refusal being caught as an unreadable later issue. Reads and judging
  continued. The operator aggregate has no installation receipt binding each
  older run to those bytes. Actual historical version **unverified**.
- **Correction.** [ORBI PR #2763](https://github.com/orbi-build/orbi/pull/2763)
  merged 2026-12-25 at `2a27201fa3dedc5f0f326f62924eab6d8f88aa2d`.
  At **R · v0.7.95** `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, the
  [later-issue read](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/insights.py#L239-L305)
  rethrows `GitHubRateLimited` before the generic handler. Other command
  failures or malformed evidence can still leave only PR text. Test primary
  refusal separately from other loss; neither is a successful empty history.
- **Limits of the fix.** [Per-tick reuse](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/tick_reads.py#L13-L23)
  excludes trust reads and does not establish cross-timer containment.
  [Cache replacement](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/insights_cache.py#L33-L53)
  is atomic, but [verdict reuse](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/insights.py#L419-L460)
  checks status and verdicts against change IDs, not complete evidence identity.

Use the [reference register](reference-profiles.md): **B1** is the reported
one-slot deployment at R, not an authenticated install. Keep then-current
source U, future supported releases, candidate C and self-hosted S separate.
Record actual revision, artifact, effective settings, clock, scope and initial
cache state for each arm. Reject substitutions. Before crediting #2763, exercise
the released bytes with isolated synthetic responses and observe downstream
requests, launches, persistence and exit. A merge, a version string and a
rethrow alone cannot prove those effects. **Not run** for any arm here.

## Regression input: refusal while work is pending

**Proposed, synthetic only.** An independent observer supplies two repositories
A and B, one shared credential/resource **X** (GraphQL), and an independently
budgeted healthy scope **Y** for B. Use opaque identities, no live credentials.
Freeze original issue revision, accepted criteria, linked implementation and PR,
verified head, linkage window, all pages and required later-issue revisions.
A complete empty window has a witnessed terminal page. Missing, denied, stale,
malformed or interrupted evidence is not empty.

Record execution, ordered event, monotonic time, command and child request IDs,
fingerprint, scope, evidence generation and session. Observe actual starts, not
queue insertions. The following offsets are milliseconds on one synthetic clock;
sequence distinguishes equal times for safety, not for the strict metric.

| Time / sequence | Input | Required observation |
| --- | --- | --- |
| 0 / 1 | A has a previously complete snapshot. Judge J is running against it; another job waits. | One carry-in session; no new launch. Track its dependent report. |
| 1 / 2 | A starts command P on X to refresh history. Page one succeeds; page two is pending. | One launch, two request attempts. P will trigger the refusal. |
| 2 / 3 | Another A command T starts on X just before R at the same clock value. | One launch, one request already in flight. T is a tie, not a strict start or trigger. |
| 2 / 4 | Observe P's primary refusal R on page two; the required later issue is unreadable. | Close X across both repositories immediately. Hold dependent work before any next dispatch; no retry or speculative lookup. |
| 2 / 5 | Try to take the waiting job and request another X page for B. | Both suppressed, even before durable invalidation. A different repository does not restore X. |
| 3 / 6 | Invalidate A's generation, expire its cached evidence and offer another A job. | Revoke outstanding authority, reject enqueue, flag prior dependent results and reports. Neither job reaches a judge. |
| 4 / 7 | J returns late; T also finishes. B has complete unrelated work on Y. | Preserve J's outcome in quarantine, not as a verdict or cache hit. T cannot repair the gap. Permit one B read and local cleanup within budget. |
| 5 / 8 | Restart with A renamed and stale mapping; try the old job again. | Retain the hold and quarantine. No inferred rebind, new dependent start, authoritative write or report. |

Before recovery expect **two A launches, three X requests, zero strict A starts,
one trigger-inclusive start, zero new dependent judges, one quarantined outcome**.
B's separate execution makes zero X requests and one Y request. Negative control: insert one actual A launch
on X at time 3 after invalidation. Strict becomes **1**, inclusive **2**; fail
containment even if it produced no report. A launch after sequence 4 but tied
with R would also violate containment despite adding zero to the strict count.

For the affected run expect nonzero exit and bounded diagnostics such as
`github_rate_limited reset=<epoch>` and `insights_failed` naming the refused
operation and incomplete history. Confirm A's immutable identity and authorized
mapping, wait for reset and budget, then allow **one** controlled recovery probe
in a new authorized attempt. Require fresh complete history before readmitting
work; do not promote J. Missing reset, authority, identity, quota, evidence,
clock or unsupported observation boundary: record affected rows and reason,
keep dependent credit withheld and never retry a denied effect. Preserve
cancellation and cleanup reserve; discard synthetic state after capturing effects.

## Proposed independent assertions

Apply the [OBCS charter](../obcs/README.md) to external observations, not the
candidate's own success messages. These are inputs, not a conformance result.

| Owner or family | What an independent observer should reject |
| --- | --- |
| [#64](https://github.com/TrebuchetDynamics/bloodorbi/issues/64) · C3, J1 | A lost page reported as empty; unaccounted transport attempts, reads or writes through cooldown, multiple recovery probes or a global stop of healthy Y. |
| [#76](https://github.com/TrebuchetDynamics/bloodorbi/issues/76) → [#187](https://github.com/TrebuchetDynamics/bloodorbi/issues/187) · O1 | Lookup, enqueue, dequeue, launch or authoritative persistence without rechecking a current immutable completeness token. Test partial success and permission loss as well as refusal. |
| #76 → [#188](https://github.com/TrebuchetDynamics/bloodorbi/issues/188) · O2 | Reuse after changing any repository, issue, criteria, evidence or implementation revision, scope, expiry, policy, classifier, prompt, provider or model. Reject partial writes and unproven legacy entries; verify withdrawal lineage. |
| [#189](https://github.com/TrebuchetDynamics/bloodorbi/issues/189) · G3, L2, L3, L4 | Unowned or unbounded sessions, lost late outcomes, restart without reconciliation, infrastructure failure called a defect, retry loops or cleanup blocked by X. Compare pre/post-restart effects and stale mapping recovery. |
| D2, J3, J4 | Closure alone credited as implementation; merge without authority, exact-head review and nonempty passing required checks; completion without remote membership, merge and closure receipts. Track cleanup separately. |
| H2, I1, I2, I3 | Self-attested verification, malformed or stale verdict, reviewer changing the tested bytes, repair without fresh isolated review or unbounded repetition of the same failure. |
| [#77](https://github.com/TrebuchetDynamics/bloodorbi/issues/77) · O3, O4 | Inferring causation from file overlap or dropping failed attempts. Separate infrastructure, changed scope, evolution, defect and unresolved cases in the [#11 ledger](construction.md). |

Replay by summing the nine public rows column by column, comparing the supplied
aggregate separately, then walking the ordered inputs and the forbidden insert.
Retain failures and unknowns. Implementation belongs to #112–114 and #186–189.
This record grants no performance ratio, promotion or handover. Preserve #197
and Gates 1–14. For sustainability (15) and performance evidence (16), require
a frozen comparable pair, independent replay, complete applicable OBCS and
unchanged security, acceptance, freshness, verification, review, recovery and
cleanup. Predeclare the interval and threshold; report losses and tradeoffs.
A failed guard or zero denominator yields no ratio.
