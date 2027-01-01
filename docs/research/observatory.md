# ORBI Dogfooding Observatory

**Charter and disposition register v1 · [#360](https://github.com/TrebuchetDynamics/bloodorbi/issues/360) · Generation Zero · Gate 15: HOLD**

The Observatory records what happens while ORBI builds BloodOrbi. For each
significant observation, identify what to preserve, correct, add or deliberately
retain and why. Record the cost of doing so, even when no useful ratio exists.
An expensive safeguard stays protected. A diagnosis is not a fix, and a fix
is not evidence of improvement.

**First reading:** eight significant observations, including one positive;
four critical risks (01, 03, 05, 08). All eight have proposed actions below.
None has an independent ODO disposition here. The initial list is not a
measured operating interval. No qualification rate or speed claim follows.

## Scope and custody

Revision 1 transcribes the initial list in [#355](https://github.com/TrebuchetDynamics/bloodorbi/issues/355),
read 2026-12-31 UTC, updated 19:20:45Z (SHA-256 of the UTF-8 issue body,
no added newline: `899db04286088828c4d329caaaf4f341913668987dbee16ee9dccf4d9e2e1077`).
Local sources are at BloodOrbi `84dcfab0393392dee3400c0c5414742096618c94`.
Keep B0 reconstruction and B1 operator observations separate from prospective
intake, B2 instrumentation, B3 matched trials and B4 longitudinal follow-up.
Route the parent's later ODO-0009 (carried review) and ODO-0010 (provider
rejection) to prospective intake, not into the eight or the synthetic cases.

Use the [reference profiles](reference-profiles.md). Reported B1 is ORBI
0.7.95 at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, one slot after pressure.
The release R resolves there but does not authenticate the installation.
Keep historical incidents, R, then-current upstream
`5e8cdcce4b0e2a71c71fc42e68409818750136db`, later supported releases,
isolated candidate and self-hosted controller/worker pairs distinct. Bind
each receipt to actual artifact, effective policy, environment, workload,
cache, clocks, quota and authority. Split on drift; never substitute by name.

Use [#11](https://github.com/TrebuchetDynamics/bloodorbi/issues/11)'s
[construction ledger](construction.md) from its reviewed merge `42fac03d`
and [#21's method](../obcs/reference-testing.md) from `8c2f3553`. The
[early cohort](early-cohort.md) links both successful head checks and merge
trees; #21's review summary lacks a verdict SHA. These are method inputs,
not protected verdicts. Compare effects against independent expectations,
not merely against the predecessor.

### Intake and review

1. **Before intake**, the independent reviewer freezes the repository,
   generation, profile, UTC interval `[start, cutoff)`, clocks and error
   bounds, source manifests and coverage, deadlines and materiality rules.
   Safety, evidence, authorization and delivery-blocking events are **always
   significant**, even once or without measured loss. Also include any
   intervention, missed policy deadline, unexpected resource retention,
   regression or newly observed behavior worth protecting because it prevents
   an error or verifies recovery. Keep other reports with independent exclusion
   reasons. Uncertain significance stays in scope. Change rules prospectively.
2. **On occurrence**, the custodian records facts before interpretation.
   Immediately escalate suspected critical harm (unsafe effect, lost control,
   broken evidence integrity or compromised acceptance) to the operator;
   hold dependent work. Otherwise mark adverse impact material and record
   beneficial behavior as positive. Keep reports, refutations and failed attempts. Never ask an implementation
   agent, candidate or affected owner to adjudicate its own case.
3. **At every admission and release**, check applicable holds, ownership,
   current profile and regressions. Review open items daily during observation,
   at incident recovery and before qualification. Set each receipt's expiry
   and each owner's next review date at intake. A missed deadline, stale or
   revoked source, changed head, contradiction or recurrence reopens the row;
   alert the independent reviewer and operator immediately, invalidate affected
   decisions and require fresh reconciliation. Never silently renew evidence.
4. **At cutoff**, the reviewer replays both directions below and signs the
   version, exceptions, counts and remaining actions. Record carry-in and
   still-open exposure separately. Count by occurrence, not report time;
   right-censor known ongoing work at cutoff. Missing times are unknown.
   Append late discoveries to a corrected version of the affected window;
   retain the old result and invalidate dependent claims.

The [independent custodian #9](https://github.com/TrebuchetDynamics/bloodorbi/issues/9)
keeps the original manifests, access and retention decisions, receipt digests,
revisions, issuer, capture UTC and restore proof outside candidate writes.
Separate public, restricted and synthetic evidence. Publish only approved
redacted references, bounds and omissions; [#367](https://github.com/TrebuchetDynamics/bloodorbi/issues/367)
owns any protected handoff. A local snapshot, Git head or agent summary
cannot replace an independent copy. Missing identity, authority, evidence,
quota, clock or unsupported observation boundary: **HOLD**. Record a bounded
diagnostic with source, affected IDs, first missing fact and safe next action.
Seek authorized evidence or a fresh window; never retry a denied effect.

### Record and reconcile

- Assign one permanent ODO ID per distinct incident or behavior. Append
  revisions with UTC, author, predecessor, reason, sensitivity, severity,
  first/last occurrence, recurrence count, exposure, observed vs attributed
  facts, alternative causes, loss bounds, operator impact, owner and due date.
  Unknown is not zero. Link duplicate reports to the same occurrence; retain
  **every** affected attempt. Reopen a recurrence of the same unresolved
  failure; link genuinely distinct incidents rather than merging by symptom.
- Store each link with its endpoints, revisions, scope, evidence and time.
  Allow many sources, attempts, interventions, requirements, challenges and
  assertions per ID and many IDs per remedy. Trace to GitHub issue → existing
  ORBI run/attempt and base → PR, tested head and tree → independent checks
  and review → integration, cleanup → comparison, side effects and regression
  check. Include exact commands, versions, outcomes, skips, recovery and
  resource disposition. Reverse every link, including superseded results.
- Independently enumerate grant and hold changes, discovery and reservation
  records, journals, faults, resource and disposal receipts, interventions,
  GitHub changes, checks and reviews, including unsuccessful and unclaimed
  work. Match each source item to a row, duplicate or reasoned exclusion;
  match each row and claim back to the original source and affected attempts.
  Reconcile counts **and identities**. Unmatched, conflicting, inaccessible
  or missing expected records block completeness, not just the affected sum.
- A disposition counts only when an independent reviewer confirms the facts
  and limits, class, decision and rationale, protected receipts, accountable
  owner and dated follow-up. Require a tested remedy and regression result
  for closure, or an independently justified retention decision with a
  regression check. Explicit non-applicability needs independent reasons.
  An owned pending fix is not a pass; a disputed, stale or reopened decision
  earns no current credit. Preserve prior decisions and dissent.

**Disposition completeness** = unique independently dispositioned significant
observations / all unique significant observations in the fixed interval
(higher; show counts by severity and class). Require 100% critical accounting.
Unknown inventory or empty exposure is **unassessed**. Count one routine
maintenance episode per continuous dispatch, disposal or reset need; count
unplanned human recovery decisions once per distinct decision across all
attempts. Report unplanned person-minutes separately (union per person),
link affected deliveries as assisted, and separate mandated policy approvals
and their time. Repeated messages do not multiply decisions. A required
manual refill or cleanup is maintenance even if called an approval.

## Initial disposition register

All rows start at **v1, proposed**, observed in the public record on
2026-12-31 UTC. The first table is the source inventory; the second joins on
the numeric suffix. PR heads identify **evidence deliveries**, not subsequent
repairs. Public studies report their own tests; restricted aggregates are
attributed to the operator via #355 and the linked studies, not verified raw
facts. Unless stated, exact event times, incident binaries, recurrence beyond
the sample, affected attempt identities, human minutes, loss upper bounds,
model and cost are unknown.

| ID · severity · access | Mandatory source and existing ORBI evidence | Observation, competing explanation and impact |
|---|---|---|
| ODO-0001 · critical · restricted | [#356 recovery](odo-0001.md) · `c83a5d70` [PR 434](https://github.com/TrebuchetDynamics/bloodorbi/pull/434) `d3f5d1e5` | One reported host rescue after admission stopped. +209.8 GiB includes +20.8 cache; residual 189.0, about 736 MiB per removal only under exclusive attribution. 263 removed (eight BloodOrbi), 68 protected. Normal retention, pressure bypass and manual removal differ. Reachable heads do not settle custody for any of 263; concurrent frees possible. |
| ODO-0002 · material · restricted | [#355 B1](https://github.com/TrebuchetDynamics/bloodorbi/issues/355) · [#17 start](https://github.com/TrebuchetDynamics/bloodorbi/issues/17#issuecomment-8259669655) `db800bc5` [PR 354](https://github.com/TrebuchetDynamics/bloodorbi/pull/354) `a9dad2e5` | One queue investigation after two approved admissions, four empty polls. Grant timing, holds, discovery and selection differ. Operator investigated; no established avoidable minutes. See chain below. |
| ODO-0003 · critical · public | [#22 probe](../decisions/subprocess.md) · `8f9e7db2` [PR 352](https://github.com/TrebuchetDynamics/bloodorbi/pull/352) `a568f972` | New-session descendant survived group abort in both trials, one per trial; same-group control gone. Self-expiry, not controller cleanup, explains final zero. Successor containment risk blocks real agents; not a measured live ORBI leak. |
| ODO-0004 · positive · public | [#358 head and CI ledger](early-cohort.md) · `fd76d784` [PR 482](https://github.com/TrebuchetDynamics/bloodorbi/pull/482) `fb06a0a6` | Review edits and checks on changed heads: PR 6 `9ddec7e7→55899fe1`, 142 `eefd5c0d→94d1bbcb`, 176 `96b2921a→f3ace493`. Three rechecks protect against stale evidence. Multiple commits alone could precede review. Fresh independent acceptance and defects avoided not established. |
| ODO-0005 · critical · public | [#23 data probe](../decisions/evidence.md) · `8ba1ee92` [PR 353](https://github.com/TrebuchetDynamics/bloodorbi/pull/353) `1c47fde5` | One vector rounded `9007199254740993` down by one via float. Simulated wall rollback did not move monotonic expiry; zero can signal clock failure. Encoding or clock ambiguity can misassociate receipts, not proof of tampering. One locked snapshot cannot establish append history or quantify loss. |
| ODO-0006 · material · public | [#10 visual study](predecessor-visual.md) · `a406d5fd` [PR 116](https://github.com/TrebuchetDynamics/bloodorbi/pull/116) `1606cd5a` | One source study: separate review process, no demonstrated independent visual replay. Tool availability or shared artifacts could explain apparent coverage. Hold visual acceptance; neither universal impossibility nor a timed predecessor failure. |
| ODO-0007 · material · public | [#357 source comparison](reference-profiles.md) · `0e5309ec` [PR 442](https://github.com/TrebuchetDynamics/bloodorbi/pull/442) `ac34f35c` | R syncs on service ticks even without ready work. Freshness policy or background activity may explain overhead. Actual B1 cadence and sustained CPU, memory and response cost unknown; non-atomic process samples are not whole-unit exposure. |
| ODO-0008 · critical · restricted | [#359 reconstruction](refusal-baseline.md) · [historical incident](https://github.com/orbi-build/orbi/issues/2757) · [PR 489](https://github.com/TrebuchetDynamics/bloodorbi/pull/489) `07510be6` | 2026-12-21 local, reported 0.7.93 `69e9cfe8`: nine of 15 executions failed without reports. 966 strict post-refusal CLI starts vs public 975, possibly trigger inclusion, not HTTP counts. 17 judge starts, five cache correlations possibly pre-existing; invalid verdict count unknown. Withhold suspect reuse. |

### Actions and regression obligations

The owner column identifies the responsible function and GitHub follow-up,
not an accepted assignment or a new dispatch. **For every row:** owner
acknowledgment and due date pending independent intake; remedy run, PR/head,
CI, review, integration and cleanup pending authorized delivery; independent
verification and regression replay **NOT RUN** here (no approved observation
pack); comparison unavailable without matched arms. The last column states
what must be checked next. Numeric endpoints join to the table below.

| ID · endpoints | Proposed OBCS need and decision | Owner and GitHub remediation | Independent regression check |
|---|---|---|---|
| 01 · 01 06 07 08 13 14 15 | PRESERVED retention holds; EXTENDED restore before retirement | Custodian [#9](https://github.com/TrebuchetDynamics/bloodorbi/issues/9), retention operator [#103](https://github.com/TrebuchetDynamics/bloodorbi/issues/103), storage [#351](https://github.com/TrebuchetDynamics/bloodorbi/issues/351) | Restore each required bundle; pressure must spare disputed work and sole copies. |
| 02 · 06 16 | PRESERVED lawful waits; EXTENDED authorized refill and explanation, not a proven selector correction | Admission [#362](https://github.com/TrebuchetDynamics/bloodorbi/issues/362) / [#363](https://github.com/TrebuchetDynamics/bloodorbi/issues/363); incident diagnosis [#364](https://github.com/TrebuchetDynamics/bloodorbi/issues/364) | Replay ADM-01–18; no backdated grant, duplicate claim or lost wake. |
| 03 · 07 08 13 15 | EXTENDED G3/M2 containment, not group-only success | Session lifecycle [#58](https://github.com/TrebuchetDynamics/bloodorbi/issues/58), recovery [#190](https://github.com/TrebuchetDynamics/bloodorbi/issues/190) | Witness all descendants gone before reuse, including after restart; spare unrelated processes. |
| 04 · 09 11 | PRESERVED new-head CI even at higher cost; EXTENDED independent verdict binding | Review [#62](https://github.com/TrebuchetDynamics/bloodorbi/issues/62), merge [#181](https://github.com/TrebuchetDynamics/bloodorbi/issues/181) | Edit after checks; reject old green and self-acceptance, require fresh checks and independent review on current head. |
| 05 · 14 | PRESERVED strict snapshot; EXTENDED protected history and exact identity | Evidence [#68](https://github.com/TrebuchetDynamics/bloodorbi/issues/68) and #9 | Reject rounded IDs, missing sequence, invalid clock and stale writer; restore without inventing order. |
| 06 · 08 10 | EXTENDED N2/N4, no predecessor speedup | Visual verification [#75](https://github.com/TrebuchetDynamics/bloodorbi/issues/75) | Independent isolated state and pixel replay, deny host or shared desktop, verify teardown. Compare only a later matched subset. |
| 07 · 03 04 05 12 | PRESERVED prompt wake, in-tick reuse and separate permission reads; retain sync pending evidence | Scheduling [#53](https://github.com/TrebuchetDynamics/bloodorbi/issues/53), soak [#208](https://github.com/TrebuchetDynamics/bloodorbi/issues/208) | Match poll and freshness policy, inject ready work and permission change; reject savings from missed wakes or stale trust. |
| 08 · 02 07 09 10 13 15 | CORRECTED historical primary refusal; PRESERVED R rethrow; EXTENDED incomplete-input stop | API [#64](https://github.com/TrebuchetDynamics/bloodorbi/issues/64) / [#186](https://github.com/TrebuchetDynamics/bloodorbi/issues/186), judgment [#76](https://github.com/TrebuchetDynamics/bloodorbi/issues/76) | [Upstream PR 2763](https://github.com/orbi-build/orbi/pull/2763) covers primary refusal, not all malformed or failed reads. Test each, retry bounds, cache identity and no dependent judgment. |

## ODO-0002: who could release work?

This is the operator's public-safe account in #355 (snapshot
`BO10X-B1-20261231T160847Z`), **not** an independent journal replay. Preserve this partial order, not a reconstructed stopwatch:

1. After the two approved admissions, the 2026-12-31 **16:08:47 UTC** B1
   snapshot reported one healthy configured slot, zero ready, two retained
   workspaces. Around 213 GiB free did not prove all resource gates clear.
   The **16:10** board showed 332 open: 288 planning holds, 37 owner
   decisions and seven parents. Ten predecessor tasks lacked open
   prerequisites; this is a subset, not ten extra issues or ten grants.
2. Four subsequent no-ready polls preceded the first release. An empty
   ORBI delivery-label scan can be correct while policy withholds work.
   The Kit diagnostic stops at three pages of 100. That limit neither
   bounds primary GitHub enumeration nor proves the deployed selector
   truncated its own query. Reconcile all three views at matched revisions,
   including membership changes, not just totals.
3. GitHub recorded **#17 ready before the expanded mandate reached the
   planner**. Reported journal order: selection → fresh claim → Pi
   implementation start. The public start notice at **16:31:49** is a
   publication, not the grant, label, claim, launch or first-response clock.
   Exact effective grant and event times, including first response, are
   unavailable here. The operator investigated inactivity; #17, #29 and
   #30 were revalidated and all ten left planning. Do not infer ten launches
   or retroactively charge mandatory pauses.

**Decision:** separate enrollment policy from dispatch and observer coverage.
No confirmed excess interval can be derived. Keep the gap open with
[#53](https://github.com/TrebuchetDynamics/bloodorbi/issues/53) (incident
replay), #364 (diagnosis) and [#366](https://github.com/TrebuchetDynamics/bloodorbi/issues/366)
(paired evaluation). No independent personal owner receipt is available.

### Before timing idle work

Freeze ordinary poll period, reaction allowance, reconciliation deadline,
clock uncertainty and workload **before** classification. None is established
for this historical interval. Split elapsed time at UTC midnight and every
change of grant, hold, health, coverage, demand, resources, budget or assignment.
Use monotonic durations. Require a healthy controller and fresh independent
complete enumeration of otherwise eligible, in-scope work. A partial selector
can be the cause only with that independent evidence. Exclude real pauses,
approvals, dependencies, exhaustion, outages, pressure and occupied capacity.
Record unknown intervals separately; never fill gaps or bridge clock breaks.

For each continuously feasible opportunity, allow one ordinary poll plus
reaction time from opportunity onset. Do not restart the allowance on duplicate
wakes. Count **only confirmed excess** beyond the allowance with an evidenced
preventable cause (e.g. stale hold, missed wake or failed refill). Track actual
reconciliation against its own deadline. Union charged spans for wall minutes
per operating day. Separately integrate the maximum simultaneous safe match
of overdue independent tasks to vacant authorized slots, respecting shared
constraints, in worker-hours. Neither backlog nor vacancy alone is demand.

**Synthetic boundary:** freeze 60 s poll + 15 s reaction, reconciliation by
120 s. At 75 s charge nothing; at 90 s a proven missed wake costs 15 s,
not 90. For a separate #364 example **after each allowance**, four vacant
slots for 15 minutes, one independent overdue task throughout and another
for the last five give 15 wall minutes and `10 × 1 + 5 × 2 = 20` slot-minutes
(1/3 worker-hour), not 60. Shared exclusive work permits only one match.
These are virtual inputs, not a slot change or a B1 estimate.

| Admission family owner | Independent checks to retain |
|---|---|
| [#49](https://github.com/TrebuchetDynamics/bloodorbi/issues/49) | ADM-08 owner-only, ADM-09 reserved generation, ADM-15 pause after selection, ADM-16 grant revision: labels and stale previews cannot authorize. |
| [#50](https://github.com/TrebuchetDynamics/bloodorbi/issues/50) | ADM-02 exhaust pages, ADM-03 find ordinal 301, ADM-05 respect milestone scope, ADM-17 reject partial, repeated or mixed-revision pages even at unchanged counts. |
| [#53](https://github.com/TrebuchetDynamics/bloodorbi/issues/53) | ADM-01 require implemented prerequisite, ADM-04 reconcile lost/duplicate fan-out, ADM-06 distinguish stale hold from pause, ADM-07 explain real blockers, ADM-11 isolate failure, ADM-18 distinguish exhaustion from unknown. |
| [#54](https://github.com/TrebuchetDynamics/bloodorbi/issues/54) | ADM-13 fence expired reservations until reconciled; ADM-14 race claims without exceeding the cap. |
| [#69](https://github.com/TrebuchetDynamics/bloodorbi/issues/69) | ADM-12 interrupt before/after effects; recover without lost work or duplicate launch. |
| [#70](https://github.com/TrebuchetDynamics/bloodorbi/issues/70) | ADM-10 preserve reserve under pressure and reevaluate once on fresh recovery without lifting an owner pause. |

## BO10X to OBCS crosswalk

The #355 endpoint numbers above join to these **proposed independent
assertions**, not executable scenarios or passes. Preserve the full parent
population, units and controls. The [capability inventory](../../obcs/registry.blood)
and [#29](https://github.com/TrebuchetDynamics/bloodorbi/issues/29)
[oracle policy](../obcs/README.md) govern classification changes. The evaluator
owns inputs, expected effects and verdicts; record expected, executed and
actually evaluated assertions separately. Missing or skipped is not passing.

| No. · endpoint | Required capabilities | What the independent observer checks |
|---|---|---|
| 01 · BO10X-STORAGE-001 | F1 F2 F3 E2 K3 M2 P1 | Match owner, base/head, reserve and restored inventory before disposal; reconcile incremental disposable GiB at +24 h per verified success. |
| 02 · BO10X-GITHUB-001 | C3 D2 J1 J3 J4 O1 O2 | Count actual HTTP attempts per accepted outcome including failed pages. Verify complete fresh inputs, cache identity, checks, merge and closure. |
| 03 · BO10X-MEMORY-001 | E2 K2 L4 L5 | Integrate idle PSS between ticks, check contention, pressure isolation and heartbeat coverage; reject sample gaps. |
| 04 · BO10X-CPU-001 | E1 E2 J1 L4 | Account CPU seconds per elapsed second and poll traffic including children; verify timely priority wake under the same limits. |
| 05 · BO10X-SCHEDULE-001 | C1 D1 D2 D3 E1 E2 E3 | Time complete local decision through reservation/refusal; verify prerequisites, scope, resume order, fairness and unique lease. |
| 06 · BO10X-INTERVENTION-001 | L2 L3 L4 O4 P1 | Reconstruct recovery decisions per 100 attempts across retries; detect hidden help, unbounded retry and unrelated stalls. |
| 07 · BO10X-RECOVERY-001 | E3 J2 J4 L2 L3 L4 P4 | Check median and P95 fault-to-safe-operation separately; fence stale owners, reconcile ambiguous effects, closure and rollback exactly once. |
| 08 · BO10X-LEAK-001 | E3 F3 G3 L2 M2 N2 | Track orphan instance-hours per attempt by class through release or censoring, including descendants and desktops but not lawful retention. |
| 09 · BO10X-LAUNCH-001 | G3 H2 I1 I2 I3 L3 O1 | Classify avoidable no-progress starts per 100 attempts using prior knowledge; protect useful diagnosis, independent review and bounded repair. |
| 10 · BO10X-COST-001 | G5 H2 I2 M4 O4 | Reconcile avoidable cost per accepted outcome with usage and independent stop limits; retain verification and review isolation. |
| 11 · BO10X-THROUGHPUT-001 | H1 H2 H3 I2 J3 O4 P1 | Count verified accepted outcomes per campaign hour once; reject weakened tests, stale checks, self-review and missing provenance. |
| 12 · BO10X-SCALE-001 | C3 D1 D2 E1 E2 E3 | Bracket largest valid graph per shape; verify complete membership, blockers, ordering, fairness and exclusive ownership at the limit. |
| 13 · BO10X-DIAGNOSIS-001 | L2 L3 L4 L5 | Time detection to correct evidenced cause and usable action; reject unsafe retry or misdiagnosed pressure even if fast. |
| 14 · BO10X-RETRIEVAL-001 | H2 K3 L5 M3 O4 P1 | Time authorized retrieval through last validated item; reject stale, incomplete or exposed evidence and test denied access. |
| 15 · BO10X-FAILURE-001 | H2 J1 L2 L3 L4 O1 | Count confirmed preventable infrastructure failures once per affected attempt per 100, separate defects and unknowns; reject judgment after missing reads. |
| 16 · BO10X-AUTONOMY-001 | C1 C3 D2 E1 E2 E3 L4 L5 P3 | Replay the authority epoch, eligible set, safe matches, allowance and causes above; reject unauthorized refill or hidden inactivity. |

Across all rows [#70](https://github.com/TrebuchetDynamics/bloodorbi/issues/70)
requires bounded retry and scoped pressure response;
[#77](https://github.com/TrebuchetDynamics/bloodorbi/issues/77) O4 must recover
failed, assisted and censored observations without inferring a defect from
file overlap (O3 deferred). [#78](https://github.com/TrebuchetDynamics/bloodorbi/issues/78)
P1/P2 must reject untraceable changes, candidate-edited expectations and
self-promotion. [#378](https://github.com/TrebuchetDynamics/bloodorbi/issues/378)
owns later trace evaluation, not intake.

## Worked reconciliation and refusal

**Real inventory:** compare the eight bold ODO bullets in #355 with the
first table in both directions, then join the action table by suffix.
Eight matched, no extra or missing initial IDs. A study repeating the parent's
report is corroborating context, not another occurrence. For example, one
04 links three PRs; 01 and 05 share #9. Reverse the endpoint links against
all sixteen parent rows. This reconciles the **published list only**. The
underlying attempt, custody and opportunity inventories remain incomplete.

**Synthetic histories only.** Freeze `[00:00, 01:00)` UTC on 2026-12-31,
with four versioned source records A–D, three significant IDs, complete custody and
independent review at 00:40 and cutoff. Times below are UTC minutes.

| ID | Source → history → decision | At 00:40 | At cutoff |
|---|---|---|---|
| Positive | A at :05, a fresh permission read prevented a stale write. At :15 reviewer retains the extra read despite cost; API owner must replay revocation at next release (J1, 02). | 1 | 1 |
| Disputed | B at :10 reports a manual reset affecting attempts one and two; C at :12 repeats it. One decision, one episode, six unplanned minutes, not two decisions. A separate required approval is not rescue. Owner disputes preventability; reviewer requires independent cause analysis from operations before next admission (L3, 06). | 0 | 0 |
| Reopened | D at :20 records a critical restore gap. At :35 reviewer verifies repair and restore against the manifest. At :50 a second occurrence in D v2 invalidates that repair. Reopen same ID, retain both attempts and the earlier verdict; custody owner must reverify before admission (K3, 14). | 1 | 0 |

Forward: A → positive, B and C → disputed, D → reopened. Reverse: all
four source identities recovered once, three distinct IDs. Completeness goes from
**2/3 to 1/3**, critical from **1/1 to 0/1**. Gate 15 stays held; a prior
signature cannot mask recurrence. Drop C in a private copy: even unchanged
incident counts must fail the four-source check. Restore C and reconcile.

For a public-source negative control, from the worktree root run
`grep '^| ODO-0003 .*\[#22 probe\](\.\./decisions/subprocess\.md)' docs/research/observatory.md`
(exit 0). Remove just that link in a private copy and repeat on the copy
(exit 1). Report **HOLD ODO-0003: missing #22 probe** for 07, 08, 13 and 15.
Restore the pinned source and repeat both joins; do not erase the failed read.

## Qualification boundary

Under [#197](https://github.com/TrebuchetDynamics/bloodorbi/issues/197) and
[#395](https://github.com/TrebuchetDynamics/bloodorbi/issues/395), require a
complete independently reviewed inventory, protected evidence, accountable
follow-up and sustained automatic cycling with positive measured admission
**and** retirement opportunity. Require zero routine human dispatch, routine
cleanup and unexplained inactivity. Suppressed critical incidents, unowned
hazards, disguised rescue, lost independent evidence, missed refill despite
confirmed opportunity or an incomplete horizon block Gate 15 regardless of
score. Preserve legitimate waits and report unexplained time separately.

[Gate 16](https://github.com/TrebuchetDynamics/bloodorbi/issues/396) is separate.
Only compare a frozen comparable pair with complete applicable OBCS,
independently replayed evidence, unchanged security, acceptance, freshness,
verification, independent review, recovery and cleanup and a predeclared
interval supporting the claimed threshold. Failed guard: invalid comparison.
Zero denominator: no ratio. Report smaller gains, losses, uncertainty and
tradeoffs; a slowdown alone does not invalidate sound measurement.

Preserve Gates 1–14. The current extended profile requires 1–13 and 15–17
before the independent Gate 14 decision. Existing ORBI alone delivers;
no score, investigation or qualification transfers authority. For this
record join run/attempt `f83a0ffb` to the Runner's PR, tested head, checks,
review, integrated tree and resource disposition under #11. Those later
receipts are pending publication; revalidate changed heads.
