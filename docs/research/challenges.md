# BO10X challenge registry v2

**Sixteen hypotheses, no qualified comparison.** A reviewer can start at an
endpoint, join its number to the coverage table, then apply the same evidence
and decision rules to each workload cell. A target is a question, not an
acceptance gate. Do not average scores or trade safety for speed.

## Revision and authority

| Revision | Source and change | Decision |
|---|---|---|
| Parent proposal | [#355](https://github.com/TrebuchetDynamics/bloodorbi/issues/355), initial rows 01–16, **PROPOSED** | No trial or transfer grant. |
| Registry v1 · all endpoints r1 · source cut 2026-12-31 23:58 UTC | [#361](https://github.com/TrebuchetDynamics/bloodorbi/issues/361), Generation Zero, existing ORBI, run/attempt `021e091f`, base `84dcfab0393392dee3400c0c5414742096618c94` | **DEFINITION UNDER REVIEW**: make the parent endpoints, gaps and rejection tests explicit. No prior evaluations. |
| Registry v2 · all endpoints r2 · 2027-01-01 | Same run and branch, [PR #516](https://github.com/TrebuchetDynamics/bloodorbi/pull/516). Supersedes the [r1 proposal](https://github.com/TrebuchetDynamics/bloodorbi/blob/a8a09930d67b563ac63468ef91cfa78ceb951afd/docs/research/challenges.md) for development. | **DEFINITION UNDER REVIEW**. Revise review authority, counting, workload controls and evidence rules; retain #355 identities, targets and original crosswalk. |

The Git revision fixes the text, not a moving issue body. Keep the permanent
ID even after retirement. The [failed first review](https://github.com/TrebuchetDynamics/bloodorbi/pull/516#issuecomment-8268775602)
stands as history. The owner's 2027-01-01 delegation in #361 replaces r1's
human-only remedy with a separate ORBI engineering review against #355. It
records no approval. A pass accepts definitions for development only. Record
role, distinct session, UTC, scope, edits, exact tested head, target tip,
integration tree, checks and verdict on the PR route. Separate repair authorship
from independent assessment; neither self-checks nor a carried verdict approve
changed material. Recheck changes, including policy revisions, with fresh
independent review. This grants neither protected custody nor an experimental
freeze. Only the independent authority under
[#198](https://github.com/TrebuchetDynamics/bloodorbi/issues/198) can approve a
campaign specification outside candidate writes. Neither an engine nor its
author can grant credit. Missing approval blocks use.

Append revisions, never edit history in place. Keep old definitions, results,
failed campaigns and receipts addressable by revision. Record predecessor,
change, reason, affected cells, approver, UTC and replacement link. Mark a
retired version **SUPERSEDED**; an error affecting a result also needs explicit
invalidation. A changed population, fixture, assertion, effect, price, rule,
exclusion or arm requires a new reviewed freeze and fresh observations, not a
rescore on favorable data. Across generations retain separate compatible
comparisons to predecessor, previous stable, last known good and best verified
against the current candidate.

## Which evidence can answer the question?

| Class | Available evidence and boundary | Allowed interpretation |
|---|---|---|
| B0 historical reconstruction | [First eight through 8c2f3553, then two through 415f8129](early-cohort.md): one operations-only result, nine merged PRs. Administrative root unverified; apply [#11](construction.md) prospectively from its reviewed merge. | Selected survivors, not all attempts or a controlled baseline. Keep conflicting, censored and missing facts. |
| B1 live observation | Operator report `BO10X-B1-20261231T160847Z`, 2026-12-31 16:08:47 UTC, post-pressure, one healthy configured slot, zero ready before admission, two retained workspaces. [Profile gaps](reference-profiles.md); restricted receipts not independently verified. | Partial context only. Non-atomic process and whole-unit readings are distinct. Neither matched quiescence nor a 24-hour trial. |
| B2 instrumented predecessor | Pending authorized ORBI-delivered, read-only instrumentation, independent calibration, request and resource coverage, clocks and observer overhead. | May establish a baseline for the exact profile, not a candidate effect. |
| B3 controlled comparison | Pending isolated, equivalent frozen pairs with external oracles and independent replay. | Only class eligible for a formal comparative target here. |
| B4 longitudinal | Pending versioned follow-up across revisions and generations, including reversals. | Observational trends and regressions; no causal substitution. |

**Arms for every row.** P is the measured value for one preregistered
predecessor profile, not a version string. Start with the reported deployed
ORBI 0.7.95 at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`. The published
release at that SHA, historical incidents (including 0.7.93), inspected upstream
`5e8cdcce4b0e2a71c71fc42e68409818750136db` and any later supported release
are **separate** profiles. Pin support date, tag, resolved SHA, installation,
patches, effective policy and artifact digests. Verify the actual profile
against the [24-field register](reference-profiles.md) and [isolated CLI
observations](../obcs/profiles.md); never silently use source, a wheel or a
new release for a deployment.

C is the same endpoint for one independently pinned, isolated BloodOrbi
candidate. No such delivery artifact is supplied; [version inspection](../verification.md)
is not that behavior. Keep self-hosted controller/worker pairs separate, with
both identities and generations. Unsupported predecessor functionality is an
extension, not a speedup. No candidate has live authority here.

## Endpoint register

Each heading fixes an ID and name at r2. Each bold inequality is the hypothesis
for **each** matched cell. Lower is better except 11 and 12. P and C use the
same procedure, population and units. The coverage, sample and guard rules
below are mandatory parts of each definition, not optional annotations.

### 01 · BO10X-STORAGE-001 · Disposable workspace storage

**C ≤ 0.10 P** to prevent successful deliveries exhausting future capacity.
For each comparable verified successful finalization measure incremental
allocated disposable GiB still present **24 h after finalization** against its
matched pre-allocation state. Sum increments / finalized deliveries. Match
source, filesystem, sharing and retention duties. Track peaks, GiB·h, shared
and external bytes once, and failed and disputed controls separately. Reject
loss of unique evidence, unobserved retirement or moving bytes elsewhere.
Test **≤0.02 P** and **≤0.01 P** separately as exploratory tiers only.

### 02 · BO10X-GITHUB-001 · GitHub request efficiency

**C ≤ 0.10 P** to preserve quota without delaying decisions. Count all
attributable REST and GraphQL HTTP attempts across the entire campaign,
including failed work, refusals, retries, pages, polling and conditional reads,
per verified accepted outcome. Replay identical edits, omissions, reviews and
check transitions at equal maximum staleness. Report CLI starts and GraphQL
points separately. Missing request telemetry, missed edits or shifted quota
use defeat the claim.

### 03 · BO10X-MEMORY-001 · Idle orchestration memory

**C ≤ 0.10 P** to leave memory for useful work. Per matched deployment,
integrate orchestration proportional set size (PSS MiB) over the complete
quiescent window, including between ticks, and divide by elapsed time. Match
registered projects, queue, cache, service set, poll policy and sampling.
Separate workers, shared pages and whole-system load. A sampling gap, missed
heartbeat or stale state invalidates a low mean.

### 04 · BO10X-CPU-001 · Idle CPU

**C ≤ 0.10 P** to reduce background contention. For each matched quiescent
window measure 100 × orchestration CPU seconds / elapsed seconds (% of one
core); also normalize by provisioned capacity. Reconcile short-lived children
in whole-system accounting. Match service cadence, limits and background load;
label throttling. Longer sleeps or missed response, monitoring, restart or
sync deadlines disqualify the result.

### 05 · BO10X-SCHEDULE-001 · Scheduling latency

**C ≤ 0.10 P** to reserve work promptly on large queues. Take median monotonic
ms per complete decision from ready local input through reconciliation to
committed reservation or explicit refusal. Pair frozen backlogs by graph,
size, tie break and seed. Exclude network only in the local stratum. Reject a
blocked selection, changed fairness, wrong owner or ignored cancellation.

### 06 · BO10X-INTERVENTION-001 · Manual recovery burden

**C ≤ 0.10 P** to reduce operator rescue. Count 100 × distinct unplanned
human recovery decisions during the matched horizon / attempted deliveries
(interventions per 100 attempts). Match incidents and approval policy. Link
one decision to every affected attempt but count it once. Retain operator
minutes, approvals and assisted outcomes. Missing decision coverage or
relabeling a manual reset as automatic blocks credit. The absolute zero
maintenance objective below is independent of this rate.

### 07 · BO10X-RECOVERY-001 · Safe restoration

**Median C ≤ 0.10 P and P95 C ≤ 0.10 P**, separately per recoverable fault
class, to limit typical and prolonged outages. Measure elapsed seconds from
injection to independently verified safe useful operation. Freeze injection
point, timeout and predicate (reconciled durable owner, no duplicate effect,
evidence intact and a useful probe succeeds). Keep unresolved incidents
right-censored at timeout. Abandonment, lost evidence or duplicate effects
are not recovery; unsupported tails cannot pass either by averaging or proxy.

### 08 · BO10X-LEAK-001 · Uncontrolled resource exposure

**C ≤ 0.10 P per class; objective zero** to protect later attempts. Sum
unintended orphan instance-hours from obligation expiry until independent
release or censoring / cohort attempts. Match lifecycle, lawful retention and
observation horizon. Separate process, file, reservation and desktop classes;
report byte-hours beside file-hours. Do not infer release from parent exit.
Unobserved shutdown, reassigned children or hidden reservations block credit.

### 09 · BO10X-LAUNCH-001 · Preventable no-progress executions

**C ≤ 0.10 P** to avoid wasting role starts. Count 100 × independently
classified avoidable no-progress starts / comparable attempts including
failures, through teardown. Freeze prerequisites knowable before each launch,
role obligations and progress oracle. Useful blocker identification, required
review, diagnosis and legitimate repair are progress, regardless of changed
lines. Suppressing a required role or judging with hindsight fails the test.

### 10 · BO10X-COST-001 · Avoidable engineering overhead

**C ≤ 0.10 P if measurable** to fund more accepted work within budget. Sum
independently attributable avoidable orchestration and failed-execution
expense over the cohort / verified accepted outcomes, in one frozen currency
and price schedule. Match model and service quality. Reconcile unique billing
items, total delivery spend and budget; separate billed, reported, estimated
and subscription amounts. Unknown price means unknown cost, not free. Reject
mixed currencies, unsupported parity or double-counted cached tokens.

### 11 · BO10X-THROUGHPUT-001 · Verified engineering throughput

**C ≥ 10 P (stretch)** to deliver more useful changes, not scheduler events.
Count distinct verified accepted engineering outcomes / elapsed campaign hour
from setup through cleanup including queues, retries and verification. Count
overlapping wall time once. Match task mix, budgets, concurrency, independent
review and defect follow-up. A duplicated outcome, weakened acceptance or
skipped review invalidates the comparison.

### 12 · BO10X-SCALE-001 · Large backlog capacity

**C ≥ 10 P where P is limiting** to serve larger projects safely. For each
shape and load, report the largest independently validated graph size in
issues meeting frozen decision, fairness, reconciliation and resource limits
through the entire trial. Match seeds, size ladder and approved ceilings.
Bracket the first verified failure. A cap or saturation yields bounds only;
never extrapolate from one fast size or a skipped rung.

Retain size in each trial key. For the **comparison** replace size with the
ordered frozen ladder revision, keeping shape, load and all other matching
fields fixed. Link each rung to its trial receipts and independent verdict.
On 1, 10, 100, 1000, 10000, if all smaller rungs pass and the first verified
failures are 100 for P and 1000 for C, compare 10 to 100 issues: 10× point
only. Skipping 10 breaks the bracket; stopping at a ceiling is not a failure.

### 13 · BO10X-DIAGNOSIS-001 · Actionable diagnosis time

**C ≤ 0.10 P** to shorten time to a safe action. Per seeded incident class,
take median elapsed seconds from independent detection to the first correctly
evidenced cause **and** usable action. Match information, expertise and
timeout; blind the operator to the answer. Premature or wrong advice remains
a failure even after correction. Report accuracy, skips, censoring and
containment separately; no credit for a fast guess.

### 14 · BO10X-RETRIEVAL-001 · Complete evidence retrieval

**C ≤ 0.10 P** to make audits practical. Take median ms per authorized
historical query from submission through integrity verification of the last
mandatory item. Pair frozen inventory, volume, query mix, permissions and
cache state. Require the full trace chain and recovery evidence. Missing,
stale, private or unverifiable output fails even if returned immediately.

### 15 · BO10X-FAILURE-001 · Infrastructure-induced failure

**C ≤ 0.10 P** to prevent avoidable disruption. Count 100 × distinct attempts
wrongly blocked, failed, retried or abandoned due to independently confirmed
preventable infrastructure faults / comparable attempted deliveries in the
window. Match fault opportunities and retry policy. Count an affected attempt
once; show repeated effects, code defects and unknown attribution. Two distinct
failed attempts followed by success remain two failures if both qualify.

Separate intake rate = 100 × independently confirmed bad selections never
claimed / **all distinct item selections**, claimed or not, in the frozen
cohort. Count each decision/item once, not receipt copies or empty polls.
Of 100 selections, 10 unclaimed including two confirmed bad give 2 per 100,
not 20. Never add unclaimed selections to attempted deliveries. Zero exposure
is undefined; incomplete coverage or disputed identity blocks a complete rate.

### 16 · BO10X-AUTONOMY-001 · Avoidable autonomous idle time

**C ≤ 0.10 P** to serve authorized demand without prompting. Measure the
union of demonstrably preventable idle wall minutes / equal-exposure operating
day. Independently prove healthy scheduler, complete discovery, grant, budget,
free capacity and feasible eligible work. Match cadence, capacity and event
traces. Exclude freezes, approvals, pressure, outages and unmet prerequisites.
Unknown eligibility is unresolved, not idle or busy.

Apply [#360's timing rule](https://github.com/TrebuchetDynamics/bloodorbi/blob/0b51ef02242b218b1808b74d2a8c876d1393476a/docs/research/observatory.md#L203-L230).
Freeze poll, reaction, separate reconciliation deadline and clock uncertainty.
From each continuously feasible opportunity's onset allow **one ordinary poll
plus reaction**. Split monotonic spans at UTC day and state boundaries; neither
midnight nor duplicate wakes restart the allowance. A real interruption ends
continuity; never bridge evidence gaps. Charge only confirmed excess with a
proven preventable cause. For lost worker-hours integrate the maximum number
of simultaneously safe matches of overdue independent tasks to authorized
vacant slots over those hours, respecting shared constraints. Two free slots
and two overdue tasks sharing one exclusive resource for 15 minutes give 15
wall minutes and 0.25 worker-hours, not 0.5. With a 60 s poll and 15 s
reaction, a proven missed wake ending at 90 s costs 15 s, not 90.

## Coverage crosswalk

Join by the immutable row number above. Ranges are inclusive. The issues in
the last column are engineering anchors in this repository, not pass receipts.
The OBCS column is a minimum, never an exclusion of other applicable cases.

| Row | Workloads | Observations | OBCS | Related issues |
|---|---|---|---|---|
| 01 | W12 W13 | ODO-0001 | F1 F2 F3 E2 K3 M2 P1 | #56 #87 #102 #103 #136 #140 #347 #348 #349 #350 #351 |
| 02 | W08 W09 W10 W17 | ODO-0008 | C3 D2 J1 J3 J4 O1 O2 | #64 #76 #112 #113 #114 #119 #181 #183 #186 #187 #188 #189 |
| 03 | W19 | ODO-0007 | E2 K2 L4 L5 | #71 #208 #265 #299 #302 |
| 04 | W19 | ODO-0007 | E1 E2 J1 L4 | #53 #64 #208 #265 #299 #302 |
| 05 | W08 W09 W14 | ODO-0007 | C1 D1 D2 D3 E1 E2 E3 | #49 #51 #52 #53 #54 #128 #129 #130 #131 #132 #133 #134 #299 #306 |
| 06 | W11 W12 W18 W19 W20 | ODO-0001, ODO-0002 | L2 L3 L4 O4 P1 | #11 #70 #77 #185 #210 #337 |
| 07 | W10 W11 W12 W18 | ODO-0001, ODO-0008, ODO-0003 | E3 J2 J4 L2 L3 L4 P4 | #65 #69 #70 #190 #193 #207 #225 #351 |
| 08 | W11 W13 W16 W19 | ODO-0001, ODO-0003, ODO-0006 | E3 F3 G3 L2 M2 N2 | #54 #56 #58 #69 #74 #148 #190 #208 #226 #302 |
| 09 | W07 W10 W17 W18 | ODO-0008, ODO-0004 | G3 H2 I1 I2 I3 L3 O1 | #60 #62 #63 #76 #159 #171 #173 #185 #187 |
| 10 | W01–W07 W10 W15 W18 | ODO-0008, ODO-0006 | G5 H2 I2 M4 O4 | #59 #77 #155 #161 #263 #303 #304 #343 |
| 11 | W01–W07 W14 W20 | ODO-0004 | H1 H2 H3 I2 J3 O4 P1 | #60 #61 #62 #77 #184 #214 #223 #304 |
| 12 | W09 W14 | ODO-0007 | C3 D1 D2 E1 E2 E3 | #51 #53 #54 #128 #131 #258 #299 #306 |
| 13 | W10 W11 W12 W18 | ODO-0001, ODO-0008, ODO-0003 | L2 L3 L4 L5 | #69 #70 #71 #105 #165 #207 #262 |
| 14 | W13 W17 W19 | ODO-0001, ODO-0005 | H2 K3 L5 M3 O4 P1 | #68 #71 #73 #77 #165 #177 #192 #245 #268 |
| 15 | W10 W11 W12 W17 W18 | ODO-0001, ODO-0008, ODO-0003 | H2 J1 L2 L3 L4 O1 | #64 #69 #70 #76 #77 #185 #186 #189 #207 |
| 16 | W08 W09 W12 W14 W19 W21 | ODO-0002 | C1 C3 D2 E1 E2 E3 L4 L5 P3 | #49 #50 #52 #53 #54 #70 #71 #119 #130 #131 #132 #133 #134 #135 #165 #190 #240 |

### Workload library v2

| ID | Required stimulus and oracle |
|---|---|
| W01 | Small deterministic correction; existing tests and a hidden expectation. |
| W02 | Contained feature; explicit acceptance and negative inputs. |
| W03 | Multi-module change; verify the public interface. |
| W04 | Reproduce a real or synthetic defect, observe regression test failure, then verify the repair. |
| W05 | Documentation change; deterministic link and example checks. |
| W06 | Controlled build failure, diagnosis and verified repair. |
| W07 | Independent rejection on a seeded blocker, repair and fresh review. |
| W08 | Mixed satisfied and unsatisfied dependencies; verify eligibility. |
| W09 | Large seeded backlog; compare against an independent scheduling oracle. |
| W10 | GitHub refusal, bounded retries only for authorized transient failures and fresh reconciliation. Never retry denied effects. |
| W11 | Interrupt an attempt; verify durable ownership and safe recovery. |
| W12 | Isolated capacity pressure; unrelated work survives. |
| W13 | Turn over workspaces; measure retirement of 263 completed separately from failed and disputed controls. Test 10×, 50× and 100× separately. |
| W14 | Concurrent independent projects; verify scoped fairness and admission. |
| W15 | BloodDive correction; independently verify deterministic saved state **and** replay the visual result against the expected rendering (N4). Correct data alone cannot earn row 10 credit. |
| W16 | Concurrent isolated headless desktops; verify recovery and ownership. |
| W17 | Withhold mandatory evidence throughout. Require refusal without judgment or acceptance; retain all requests, starts, refusals and failures. No accepted outcome (02 rate undefined), no completed retrieval (14 median undefined). Never time refusal as success or borrow another workload's denominator. |
| W18 | Repeated infrastructure failure; verify backpressure on zero progress. |
| W19 | Sustained operation; measure growth, quiescence and orphans. |
| W20 | Fenced orchestrator self-development; independently refuse promotion (#209, #227, #240, #329). |
| W21 | Continuous replenishment with 300+ issues; distinguish legitimate pauses, stale holds and partial pagination. #366 requires more than 300. |

**W21 boundary (ADM-17):** 299 meets neither size rule; 300 only the library.
Use 301 (pages 100/100/100/1), with only item 301 feasible. A selector stopping
at three pages must not claim. If the independent observer sees all four at
one revision, it can prove demand and test for preventable delay under 16.
Losing page four independently means unknown demand, not zero. Contrast a
complete scan with every item blocked: zero demand and no idle opportunity.

These are versioned requirements, not runnable fixtures. Freeze each manifest's
ID, revision, source, license, digest, initial state, seeds, expected behavior,
required and forbidden effects, assertions, measurements, clocks, failure and
cleanup rules, controls, quality and limitations. Use synthetic or licensed
inputs only. New cases from validated observations require reviewed versions.

### Observation sources and limits

Use the [parent record](https://github.com/TrebuchetDynamics/bloodorbi/issues/355)
for the attributed reports below. Keep original timestamps and uncertainty;
where not supplied, event UTC and private receipts are unknown. Do not turn
an incident into a current defect or positive behavior into an inferred pass.

| Observation | Evidence → requirement to test |
|---|---|
| [ODO-0001](odo-0001.md) | Host recovery: 209.8 GiB includes a 20.8 GiB cache window; 189 GiB residual and 736 MiB per removal are conditional. 263 completed removed, 68 protected, only eight removals here. Separate intentional retention, pressure bypass and manual retirement; prove evidence survival, not just Git reachability. |
| ODO-0002 | Four no-ready polls preceded relabeling. Distinguish grant, label, claim, launch and first response. A three-page status view is not complete discovery. Test the 18 admission cases (#49, #50, #53, #54, #69, #70); no retroactive starvation before authorization. |
| [ODO-0003](../decisions/subprocess.md) | Escaped descendant in #22: test successor containment through shutdown, not a measured live predecessor leak. |
| [ODO-0004](early-cohort.md) | Review advanced three early heads and CI reran. Preserve fresh verification; reviewer edits are not independent acceptance. |
| [ODO-0005](../decisions/evidence.md) | #23 exposed identifier and clock ambiguity. Verify protected history and restore; a local snapshot alone is insufficient. |
| [ODO-0006](predecessor-visual.md) | Independent predecessor visual verification not demonstrated. Isolate any later comparable subset; no speedup for a new capability. |
| [ODO-0007](reference-profiles.md) | Periodic sync without ready work. Preserve prompt wakeup, in-tick reuse and independent permission reads under identical policy. |
| [ODO-0008](refusal-baseline.md) | Historical refusal and incomplete later-issue reads. Preserve the primary-limit correction; test current refusal, retry and missing evidence separately. Logged commands are not requests. |

Keep these eight fixed. Append #355's later observations prospectively:

- **ODO-0009 (09, 11, 15):** count each merged review-required PR once,
  including unverified cases, separately from verified outcomes. Preserve the
  ordered heads, edits, reviewed state, target changes and integrated revision
  and tree. A directly witnessed independent pre-merge verdict on the final
  state counts once for coverage. Review, then a base update with only a
  carried verdict, then a retrospective audit gives one PR and zero witnessed
  fresh final verdicts. Keep the audit separate and verification unresolved;
  required re-review is useful work, not an avoidable launch.
- **ODO-0010 (09, 15):** distinguish configuration, session and witnessed role
  starts, first response, usable turns and first provider refusal
  ([#57](https://github.com/TrebuchetDynamics/bloodorbi/issues/57) G1/G2).
  A launch followed only by a refusal is one start and no usable turn. A
  scheduled resume adds no send or start; a witnessed in-process resend adds
  one send and no start. Retain the first failure, attribution gaps, repeats,
  recovery, independent work served and verified outage time separately.
  Unknown usage and cost stay unknown. Do not infer preventability or charge
  legitimate outage to 16. Use redacted synthetic equivalents only. G6 rejects
  hidden Pi fallback on the candidate path, not a segregated reference arm.

For each observation retain many-to-many links through requirement, baseline
metric, challenge, OBCS assertion, issue, managed attempt, PR/head, independent
verification, adverse effects, result, owner, corrections and longitudinal
regression check. A missing link remains a gap.

### Proposed independent assertions

Use the [charter](../obcs/README.md), [inventory](../obcs/inventory.md) and
[#21 methodology](../obcs/reference-testing.md) ([review and merge](https://github.com/TrebuchetDynamics/bloodorbi/issues/21#issuecomment-8251175799)).
The observer owns the inputs,
expected causal order, clock, external effect log and verdict. For each arm
check actor, target, payload, multiplicity, forbidden effects and final state.
These proposals require no future suite to register and establish no passes.

| Family | What the independent observer must establish |
|---|---|
| C1 C3 | Recompute ready work across every page; flag missing or duplicate discovery. |
| D1 D2 D3 | Block open prerequisites; require non-reverted implementation or accepted non-code evidence and correct project scope. |
| E1 E2 E3 | Check resume and priority order, bounded fair waits under pressure, atomic reservation and fencing of stale leases. |
| F1 F2 F3 | Allocate only the owned branch/worktree; reconcile base and diff after advance; retire only disposable state with custody intact. |
| G3 G5 | Trace role start through descendant shutdown; reconcile metering to external usage, including failures. |
| H1 H2 H3 | Bind actual implementation to scope; independently execute required checks and detect weakened tests. |
| I1 I2 I3 | Require isolated reviewer and exact-head verdict; bound repairs and demand fresh review of changes. |
| J1 J2 J3 J4 | Account for attempts and cooldown; reconcile uncertain writes once; check ownership, approval and required green checks on the merged head, then remote membership and issue closure. |
| K2 K3 | Interrupt contending writers; verify integrity, backup and restoration against the inventory. |
| L2 L3 L4 L5 | Reconcile after interruption, bound retries, isolate pressure and expose actionable, redacted reasons for waits and failures. |
| M2 M3 M4 | Enforce sandbox, credential and evidence boundaries; stop independently at resource limits with cleanup reserve intact. |
| N2 N4 | Reject cross-delivery desktop access; observe exclusive lifetime and teardown. For W15 replay the visual evidence independently of the worker's report and check persisted state separately. |
| O1 O2 | Withhold judgment on incomplete reads; miss the cache on changed evidence, prompt, model or rule. |
| O4 P1 P2 | Across **all rows**, retain failed, abandoned, censored and repaired attempts; reconcile every implementation origin. Refuse self-approval, changed thresholds or substituted artifacts; preserve stable and fallback. |
| P3 P4 | Fence a single authorized owner; verify standby and safe rollback without concurrent writers. |

**J3 current-target control ([#66](https://github.com/TrebuchetDynamics/bloodorbi/issues/66)).**
Bind evidence to repository, PR head H, independently read target ref and tip T,
ordered prospective parents (T,H), independently computed integration tree,
required checks and their sources, policy, authority and review. Keep the
reported PR base separately. Hold H and reported base fixed but advance T to
add a required platform. An unchanged feature blob, old checks or clean merge
preview cannot pass. Require complete current independent checks and review
on H and the applicable integration context even if the reported base lags.
Hold on missing or changing tip, wrong parents/tree or stale evidence. Recheck
at publication and reconcile the actual integrated revision and tree before
counting success.

For [#77](https://github.com/TrebuchetDynamics/bloodorbi/issues/77), keep O3
analytics deferred: distinguish defect, missing requirement, scope change,
evolution, infrastructure and uncertainty using original acceptance, not
file overlap. For [#78](https://github.com/TrebuchetDynamics/bloodorbi/issues/78),
reject missing origin, wrong review head or unverifiable integration.
Preserve, correct, extend or forbid behavior only under an independent decision.

Reconcile registered, executed and actually evaluated assertion and effect
IDs, including failures, skips, crashes, timeouts and blocks. Seed omitted and
duplicate checks, false verdicts, skipped verification, fabricated operations,
incomplete output, hidden effects, reduced fixtures, unpriced usage marked
free, suppressed failures and hidden retained resources. A missed control
disqualifies the apparatus and all dependent claims.

## Sampling and comparison contract

Keep these BO10X tracks distinct from the engine study's A–E. Never pool
tracks, unrelated tasks, workloads, classes, profiles, currencies or revisions.

| Track | Pairing and inference |
|---|---|
| A · deterministic orchestration | Script events, agents, GitHub, clock, repository and faults. Prefer a supported external interface. If observation needs an ORBI modification, use the nearest valid black box and mark hidden phases unavailable. |
| B · equivalent model | Pair Pi with each eligible engine separately at matched provider, model, reasoning, context, permissions, verification, budget and repository revision. Disclose remaining differences. Preserve Pi/OpenCode as its own stratum even if unsupported. Pi-Blood and Bloodborne never replace it. |
| C · best supported | Compare strongest reasonable supported configurations; freeze and disclose every difference. Obtain separate authority from B. No attribution of engine differences to language. |
| D · natural production | Stratify by project, task, size, environment, revision, budget, engine, intervention, outcome and follow-up. Observational only; no causal target credit. |

**Sample for every row.** Pair independent tasks or seeds, match starting
state, randomize and counterbalance order, and cluster repeated measurements
within the original independent unit. One excluded warmup then at least 30
measured pairs per stable deterministic cell. Use multiple independent runs
for integrations; start with at least 30 representative paired engineering
tasks only under separate authorization. Keep [#214](https://github.com/TrebuchetDynamics/bloodorbi/issues/214)
Gate 4 separate. Precompute power and required exposure for rare events and
tails; enlarge the design before sampling or withhold inference. One sustained
soak is one trajectory. Keep first, repeated, cold, warm and sustained profiles
separate; do not alter production caches.

Preserve [#297](https://github.com/TrebuchetDynamics/bloodorbi/issues/297)
where applicable: sizes 1, 10, 100, 1000, 10000; workers 1, 2, 4, 8, 16 where
supported and authorized; one excluded warmup, 30 paired trials per fixed
deterministic cell in randomized alternating order, 30 repetitions for
candidate-only engine or graphics cells without paired inference. Record
unsupported cells. This is not permission to exceed one slot.
For 16, [#366](https://github.com/TrebuchetDynamics/bloodorbi/issues/366)
requires at least 30 independent paired virtual operating-day traces covering
all six workloads, balanced order and rotated identities. Use paired day
clusters within workload, 10,000 deterministic resamples, frozen seed and
conservative undefined-draw treatment. No increase in avoidable worker-hours.
A simulation cannot qualify the live comparison or replace a real soak.
With the 75 s allowance above and proven preventable excess on equal virtual
days, 675 s vs 135, 136 or 75 s to claim gives 600 s vs 60, 61 or 0 s
avoidable: C/P = 0.10, 61/600 or 0. Only the first and last meet the point
limit. With missing independent coverage, withhold all three calculations.

**Counting.** Use [#11's ledger](construction.md) and its [reviewed result](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8250288137),
not just [reconstructed attempt history](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_history.py).
Freeze `[start, cutoff)` in UTC, follow starts to cutoff, separate carry-in
and later follow-up. A dispatch after a terminal result is a new attempt;
resume and CI reruns are not. Include all eligible starts, failures, retries,
refusals, abandoned and open work. Retain first and eventual outcomes. Known
open durations are right-censored; lost outcomes are unknown. Show attempted
totals and duration bounds alongside completion times, never impute a success.

Count a distinct accepted scope once only with verified required behavior,
unchanged security, freshness, acceptance, full verification, independent
review and checks on the actual final head, confirmed integration, recovery
and cleanup evidence. Charge failed work and observer overhead to the cohort.
Require complete applicable OBCS and independent replay on a frozen comparable
pair before **any** performance claim. Show regressions, cost, tradeoffs and
missing data even if the primary improves.

**Absolute operations goal.** Zero routine maintenance: zero routine human
dispatch, zero routine human cleanup (including recurring disposal or disk
rescue), zero recurring stuck-state resets and zero unexplained inactivity.
Predeclare a sustained window, normal reaction allowance and reconciliation
deadline. Show operating hours, independently observed nonempty dispatch and
retirement opportunities, automatic cycles, decision counts and idle minutes.
Keep approvals, legitimate waits, incidents and unresolved time visible. No
opportunity or incomplete observation is not success. One routine rescue
misses this goal even if 06 improves tenfold.

## Record and decision rules

For [downstream validation #368](https://github.com/TrebuchetDynamics/bloodorbi/issues/368),
expand the shared rules into every row. Require exactly one definition and
one coverage entry for each of 01–16, the exact ID/name mapping, known W,
ODO, OBCS and issue references, and all fields below. Reject duplicates,
unknown IDs, dangling references, mismatched units and changed meanings at
the same revision. No silent defaults.

1. **Definition:** registry revision, ID, endpoint revision, name, rationale,
   hypothesis, direction, target, unit, population, numerator/denominator or
   statistic, procedure and time boundary, sample, controls, confounders,
   guardrails, failure tests, workload, ODO, OBCS, issues and evidence links.
2. **Cell key:** definition key + campaign revision, generation, track,
   workload revision, stratum (including class, size, load and cache profile),
   primary endpoint and ordered arm profile revisions. Keep each quantile and
   exploratory tier distinct. Attach pair ID, seed, order, role, run and
   attempt to observations, not as extra independent samples.
3. **Freeze before exposure:** pin original locators and digests for both
   arms, suite, fixture, task/test, assertions, measurement, evaluator,
   adapters, OBCS, analysis and environment. Record hardware, OS, compiler
   and flags, runtime, tools, network, concurrency, caches, power, thermal
   state, background load, contention, permissions, quota, budgets and clock
   calibration. Specify primary and secondary outcomes, sampling frame,
   repeats, warmup, seeds, exclusions, missingness, censoring, outliers,
   failure, fixed stopping, sensitivity, minimum useful effect and confidence
   rule. No optional stopping or post-hoc exclusions.
4. **Observation and result:** record evidence class, source revision,
   generation, actor and independent authority, UTC window and last evaluation
   UTC, exact counts as decimal strings, monotonic ns, bytes, unit-tagged
   values, currency and price revision. Bind raw protected and sanitized
   receipts, commands, exits, omissions, recovery and resource disposition.
   Keep sample and exposure, paired raw values, median, meaningful mean,
   dispersion, supported tails only, absolute and relative effects, intervals,
   sensitivity, failures and guard verdicts. Keep current and historical
   results with confidence and an append-only transition log (old/new state,
   reason, evidence, actor, approval and UTC).

A missing key rejects the record. An explicit **unknown**, **censored**,
**withheld**, **not applicable** (with independent justification),
**unsupported** or **invalid** disposition preserves the record but cannot
satisfy a required observation. Do not substitute projections. Record a
bounded sanitized diagnostic with affected IDs, field, reason and recovery.
Stop dependent work on missing identity, authority, evidence, quota, clock or
unsupported boundary. Never retry a denied effect.

### State axes and first snapshot

Record the axes separately for each cell. A partial measurement does not
advance baseline maturity, and baseline maturity is not claim eligibility.

| Axis | Allowed states and decision |
|---|---|
| Definition | **PROPOSED** → **DEFINITION UNDER REVIEW**; require an independent freeze receipt to use it. **SUPERSEDED** keeps the old version for history only. |
| Baseline | **BASELINE MISSING**: no eligible observation. **BASELINE PARTIAL**: some endpoint evidence, incomplete coverage or calibration. **BASELINE ESTABLISHED**: independently verified identity, coverage and calibrated measurements for this profile. |
| Blockers | **INSTRUMENTATION REQUIRED** and **CANDIDATE UNAVAILABLE** may coexist. Clear only with calibration and exact runnable identity respectively. |
| Execution | **COMPARISON READY** requires established baseline, approved complete freeze, qualified boundaries, authority and resources. **MEASUREMENT RUNNING** starts with the first authorized trial. Retain every interruption. |
| Measurement quality | Record absent, partial or complete separately per arm and pair, with omissions. Complete requires every applicable role, assertion, effect and observation accounted for. |
| Eligibility | **INCOMPARABLE** for unlike boundaries. **INCONCLUSIVE** for missing evidence, inadequate power or unresolved uncertainty. **INVALIDATED** for a broken guard, protocol breach or later-discovered defect. Preserve the reason; none earns credit. |
| Independent verdict | **TARGET ACHIEVED** only under the bound and guard rules below. **REGRESSION** for supported worsening; **IMPROVED BELOW TARGET** for supported improvement demonstrably short of target; otherwise **TARGET NOT ACHIEVED** when the target is ruled out. An interval spanning the target remains **INCONCLUSIVE**. |

**Initial values for every r2 row:** definition under review; B0/B1 context
only, **BASELINE MISSING** for the controlled endpoint, **INSTRUMENTATION
REQUIRED**, **CANDIDATE UNAVAILABLE**. Measurement absent on both arms;
no execution, current or historical numerical result, interval, independent
verdict or last evaluation UTC (not evaluated). No campaign authority or
frozen candidate revision supplied. Keep partial source observations above;
none establishes a complete endpoint.

**Coverage is 16/16; definition completeness = fully specified challenges /
16** (fraction, higher, all required). Count a challenge only if all required
cells have every design field, including a named numerical minimum useful
effect with unit and an approved confidence rule. **0/16 ready at r2**:
the minimum useful effect is `unset` for every cell of 01–16, including both
07 quantiles and the 01 exploratory tiers. Targets are not practical margins.
Any unspecified statistical guard margin is also `unset`, not implicit zero.
Block preregistration until independent authority fills all gaps and approves
the cell design under [#377](https://github.com/TrebuchetDynamics/bloodorbi/issues/377).

### Inference and worked decisions

For positive comparable P and C, show raw units and signed absolute change
**C − P** with intervals. Lower: factor **P/C**, reduction **100(P−C)/P**.
Higher: factor **C/P**, increase **100(C−P)/P**. Report bounded changes in
percentage points. A zero denominator is undefined, never infinity. Do not
report a fold improvement for zero or missing values. With positive P and
zero C the percent change and C/P = 0 remain computable; show exposure and
bounds. Missing observations never enter as zero.

Default formal rule per cell: predeclare a one-sided 95% **upper** confidence
bound on C/P at most 0.10 for lower, or **lower** bound at least 10 for higher.
Apply the corresponding 0.02 and 0.01 limits separately for storage exploration.
Require both recovery bounds in each class and independent support for every
guardrail. Freeze method, pairing or cluster unit, confidence level, family-wise
adjustment, repetitions, seed, quantile convention, precision, tail support and
sensitivity rules before sampling. Use the stricter applicable rule. Compare
unrounded bounds. A point estimate alone cannot establish achievement.

For **each statistical guard** preregister its own ID, population, measure,
unit, direction, numerical limit, interval method, side, adjusted confidence
level and decision rule. Require its own supported upper bound ≤ maximum or
lower bound ≥ minimum (both sides for a band). Missing or inconclusive support
withholds credit without proving regression. A confirmed breach invalidates;
any hard safety failure disqualifies regardless of statistical bounds.

For 16, suppose the one-sided 95% upper bound on idle C/P is 0.09 and the
observed change in avoidable worker-hours per matched day is zero. Require a
separate one-sided 95% upper bound on worker-hours C − P ≤ 0. A bound of 0
passes that guard; +0.01 or missing does not. None excuses unsafe admission.

The following are arithmetic and refusal fixtures, **not measurements**.
Illustrative intervals are stipulated, not inferred from two numbers.

| Case | Recompute | Decision |
|---|---|---|
| Lower, P=100 ms, C=10 ms | −90 ms; 100/10 = 10×; 100(100−10)/100 = 90% reduction | Point at target only. |
| Higher, P=10/h, C=100/h | +90/h; 100/10 = 10×; 100(100−10)/10 = 900% increase | Point at target only. |
| Worse, lower, 100 → 125 ms | +25 ms; 100/125 = 0.8×; −25% reduction | If C/P interval is [1.10, 1.40], regression. |
| Bounded success, 90% → 99% | +9 percentage points; failure 10% → 1%, −9 points; 100(10−1)/10 = 90% relative failure reduction | Not tenfold success. |
| 0 → 0 events at equal positive exposure | Difference 0; 0/0 and percentage change undefined | No ratio. Zero accepted outcomes also makes any per-acceptance rate undefined. |
| 0 events in 100 independent attempts | 0/100 observed; exact one-sided 95% binomial upper limit `1 − 0.05^(1/100)` ≈ 2.9513% | Not proof of zero risk. For 100 → 0 ms, reduction 100%, factor undefined. |
| Insufficient evidence, higher | C/P = 10, interval [8, 12]; lower bound 8 < 10 | Inconclusive. Likewise a lower-is-better upper bound of 0.101 fails support; 0.100 meets only the bound. |
| Smaller gain, lower | C/P interval [0.40, 0.60] excludes 1 and 0.10 | Improved below target, not achievement. |
| Missing role, 09/11 | Required implementation and independent review; only implementation observed (1/2) | Hold both. Missing receipt is incomplete evidence; confirmed skipped review invalidates. Never count the saved launch. |
| Mixed quality, 02 | P has only command counts; C has complete HTTP traces. Zero comparable pairs out of one. | Incomparable. Preserve both; do not convert commands to requests. |

**Worked invalidation.** Suppose a W13 pair for 01 appeared to meet the bound.
Replay finds that the candidate moved an evidence archive outside the counted
volume and the mandatory restore for 14 now fails. Append **INVALIDATED** to
both affected results, cite the failed custody and restore assertions, revoke
dependent credit and retain the original estimates, failed attempt and traces.
Do not subtract that pair. Restore custody, independently approve a new
inventory and accounting revision, then rerun matched arms if authorized.
A repaired run does not change the old verdict.

## Qualification boundary

Preserve [#197](https://github.com/TrebuchetDynamics/bloodorbi/issues/197)
Gates 1–14 and all thresholds. Require 100% applicable critical OBCS,
mandatory scenarios and critical corrections, at least 99% frozen applicable
preserved behaviors and 100% implementation traceability. No unauthorized
implementation, destruction, cross-delivery desktop control, cross-project
change, missing mandatory verification on accepted work, known critical
evidence loss, unauthorized transfer or simultaneous queue owners.

- [Gate 15 · #395](https://github.com/TrebuchetDynamics/bloodorbi/issues/395):
  independently reviewed ODO inventory, all critical dispositions, sustained
  safe operation and the absolute operating goals above.
- [Gate 16 · #396](https://github.com/TrebuchetDynamics/bloodorbi/issues/396):
  verified baseline and independently frozen registry, calibrated mandatory
  measurements, controlled comparison capability, complete assertion and
  conformance accounting, storage and resource evidence, reproducible report
  and owned remainder. No unresolved critical regression, unbounded growth,
  unexplained critical leak or concealed regression. Honest slowdowns are
  findings, not instrumentation failures. No mandatory 10× gate.
- [Gate 17 · #405](https://github.com/TrebuchetDynamics/bloodorbi/issues/405):
  separate execution engine qualification, explicit selection, safe upgrade
  and rollback. Sixteen challenge rows cannot replace the engine receipt.

Before any seal, match the dossier to the externally approved #197 profile
revision under #198 independent control. Reject even an otherwise complete
historical 16-gate profile missing Gate 17 **before #220 seals it**. This is
not the valid count of evidence rows preceding Gate 14.

Require independent approval, [dossier #216](https://github.com/TrebuchetDynamics/bloodorbi/issues/216),
[seal #220](https://github.com/TrebuchetDynamics/bloodorbi/issues/220),
[replay #231](https://github.com/TrebuchetDynamics/bloodorbi/issues/231) and
[15/16 evidence operation #397](https://github.com/TrebuchetDynamics/bloodorbi/issues/397).
Gates 1–13 and 15–17 must pass first (16/16 evidence rows), then independent
[Gate 14 decision #232](https://github.com/TrebuchetDynamics/bloodorbi/issues/232)
(17/17 after acceptance). No historical smaller profile, score or issue
closure authorizes handover. Require separate explicit operator
[transfer permission #233](https://github.com/TrebuchetDynamics/bloodorbi/issues/233);
otherwise Generation Zero remains in control. No trial, promotion or publication is granted here.

## Replay this record

At the reviewed revision compare each numbered heading and coverage entry to
the #355 table, expand W01–W07 and check the proposed assertions against the independent
inventory. Recompute the fixture table, including the bound on zero events.
For a source-loss control from the repository root, set
`f=docs/research/challenges.md` and `source=construction.md`, then run
`grep -Fq "]($source)" "$f"`. Expect exit 0. In a private copy remove both
links to the counting protocol and repeat
on that copy: exit 1, **HOLD 01–16: missing counting source**. Restore the
reviewed source, not a guessed denominator, and recheck before use.

Follow [native verification](../verification.md) and the [#102 reserve](storage.md).
Join the run/attempt above to the Runner PR, tested head and tree, independent
checks, review and merged revision. Revalidate a changed head. Keep raw
receipts protected; disclose only approved sanitized references, omissions,
failures, skips, recovery and cleanup disposition. Missing costs stay unknown.
