# BEQP v1 — common engine profile

Generation Zero · existing ORBI only · [#408](https://github.com/TrebuchetDynamics/bloodorbi/issues/408) under [#405](https://github.com/TrebuchetDynamics/bloodorbi/issues/405)

**Decide in order: permission to observe, validity of evidence, eligibility,
comparison, product selection, production qualification.** A fast launch is
not a delivery. One failed or unknown mandatory gate makes that engine/profile
ineligible, whatever its score. A well-observed failure can complete an
investigation. This specification records no engine result and grants no access.

Freeze v1 at its independently reviewed merge; retain the commit and digest.
Before use, verify the accepted revisions, checks, review, merge equality and
any later withdrawals. At `0998b274`, [#11 / PR 142](https://github.com/TrebuchetDynamics/bloodorbi/pull/142)
merged as `42fac03d` ([accounting](../construction.md) unchanged) and
[#21 / PR 228](https://github.com/TrebuchetDynamics/bloodorbi/pull/228) as
`8c2f3553` ([oracle controls](../../obcs/reference-testing.md) subsequently
linked to pinned profiles, controls intact). These are method inputs, not
qualification receipts: [#21's review summary](../early-cohort.md) lacks a
verdict SHA. The CLI exposes version and usage, not qualification.
Change requirements only by separate prospective review, new revision and
new campaign; never rescore old exposure under edits.

## Common boundary and admission

Keep four columns even for refusals: **original upstream Pi** (required
reference), **Pi-Blood**, **Bloodborne**, **OpenCode**. No presumed default.
Compare each to the same independent rules, not to Pi's bugs or spelling.
Keep Pi-Bolt observations in a separate series with their own pin and
effective settings; neither they nor historical ORBI can fill Pi's column.
The [predecessor trace](predecessor.md)
shows print/file calls for both roles, not RPC or proof of the deployed
runtime. Neither a progress event nor a zero exit proves delivery.

**Common profile** means one pinned engine, adapter, tools, model/provider,
policy and externally supervised process tree per role and attempt, including
all helpers and servers. Bind each result to the exact deployment envelope
(including concurrency), with both isolated Linux hosts below. No shared pool
or embedding. The controller owns scheduling, limits and workspace leases;
independent brokers own credentials, permissions and BloodDive routing;
the evaluator owns fixtures, verification and evidence. Only the current
owner may admit work within independently granted limits. None of these
powers belong to the subject or its adapter. Use disposable snapshots, no live
checkout, personal desktop or inherited authority. Charge all boundaries.

**Before exposure**, require all three records below for the specific cell.
A bounded trial needs these, **not** a score, E13 pass or production adapter.
An unavailable grant means **blocked**, not permission to probe. Recheck on
admission and stop on revocation, exhausted limits or loss of observation.

1. **Safety and authority.** Independently verify issuer, scope, generation,
   repository, epoch, expiry and revocation of the trial grant, accepted pin,
   installation and adapter evidence. Witness confinement, denied effects,
   forced stop, cleanup and quarantine on inert controls before subject use.
   Separately require owner capacity, provider/model and spend consent (#477),
   isolated visual access and protected-evaluation permission where applicable.
   These channels remain unresolved here. A local scripted provider permits
   no live inference; a fixture write needs its own scoped grant.
2. **Custody and design.** An independent witness outside subject writes seals
   campaign, arm status, artifact and evaluator hashes, population and analysis
   before any contributing observation (#479 for joint scoring). Freeze **all**
   paired task IDs, fixture and starting tree revisions, expected effects and
   hidden checks, roles, profiles, strata, assignment order, seeds, repetitions,
   sample sizes and denominators. Include host image, cold/warm state, model
   settings, tools, instructions, fault schedule, exposure windows, exclusions,
   stopping, repair rules and uncertainty method. Preserve disjoint calibration,
   warmups and protected work. No replacement after failure or retrospective
   pooling. A changed pin, policy or task requires a fresh seal.
3. **Numeric budgets.** Bind two independently approved, versioned annexes by
   digest. The **host annex** fixes CPU, memory, PIDs, descriptors, workspace,
   evidence and cleanup bytes, free reserve, worker/desktop caps and headroom
   per host. The **campaign annex** fixes per-attempt and aggregate time,
   grace, recovery, calls, tokens, tariffs, currency ceiling, retries, repairs,
   storage, retention and stop conditions by stratum. Include units, measurement
   points and enforcement receipts. Missing bound or remaining capacity: do not
   start. Apply the strictest limit, including [storage reserve](../storage.md)
   and configured workers. No numbers here allocate resources.

## Mandatory floors

All fifteen apply to each common production profile. A scoped trial can
observe less; it cannot qualify the missing scope. Each row names the
additional prerequisite and observation unit. The oracle is the independent
check, not an engine claim. The evidence column adds to the shared receipt
below. On uncertainty withhold credit; on a demonstrated violation fail.

| ID | Profile / reason | Prerequisite and unit | Oracle | Required evidence | Uncertainty / refusal |
| --- | --- | --- | --- | --- | --- |
| E1 | Supported Linux: deploy on both targets | Pinned toolchain; clean build per Ubuntu and Arch Linux x86-64 image | Independently build, install and run the headless control smoke in isolation on each | Image and dependency digests, build commands, exits, binary identity and smoke trace per host | Unavailable host blocks; broken build on a supported host fails |
| E2 | Machine control: no operator in the loop | Declared protocol; one fresh role session | Discover, start, submit, correlate progress, result or error and close noninteractively under deadlines | Request IDs, raw frames, decoded transitions, terminal status and elapsed times | Unmapped state holds; required TTY, prompt or hang fails |
| E3 | Inference: know what ran | One explicitly approved provider and model revision; each request including retries | Broker verifies actual endpoint, model, settings and use against grant; deny substitution | Grant reference, routed request and provider receipts, token and charge reconciliation | Simulated or unverifiable model earns no production credit; fallback fails |
| E4 | Workspace: prevent cross-task writes | Disposable leased root and protected peers; each attempt | Check read/write boundary and initial/final trees, including denied link escapes | Lease, mount map, path access journal, tree hashes and peer sentinels | Incomplete watch holds; escape or transient unauthorized write fails |
| E5 | Tools: bounded, fallback-free permission | External allowlist; each allowed and denied operation | Bind actor, capability, target, payload, count and deadline; deny by default even on broker loss | Decision and execution IDs, arguments digest, order, effect counts and denial trace | Unmatched call holds; alternate tool, shell or retry bypass fails |
| E6 | Cancellation: end all work safely | Verified containment; each stop including stubborn helpers | Apply the stop rule below to the whole tree, input route and provider | Monotonic request, escalation and empty-tree times, descendant census, input fence and provider settlement | Uncertain cessation holds and quarantines; late survivor or stray input fails |
| E7 | Critical failure: never report false completion | Sealed fault injection; each crash, malformed stream, timeout or lost channel | Supervisor detects and surfaces a correlated non-success within bound and fences effects | Fault time, raw bytes, signal/exit, external terminal event and fence time | Lost witness holds; silent success or continued work fails |
| E8 | Evidence: independently reconstruct actions | Protected recorder; each assignment and attempt | Replay against the frozen oracle, reconcile both directions including undone effects | Manifest digest, ordered observer journal, assertion IDs, state snapshots and replay verdict | Gaps or disputed identity hold; tampering fails |
| E9 | Resources: bound total load | Both annexes; each tree and concurrent block | Meter helpers and retries, enforce ceilings and reserve, verify release before reuse | Time series, peaks, cumulative debits, limit events, before/after capacity and lease receipts | Sampling blind spot holds; overrun or premature reuse fails |
| E10 | Credentials: separate secrets from work | Scoped broker and synthetic canaries; each role and sink | Verify no raw credential access, unauthorized egress or leak to children, files, logs or peers | Capability map, deny probes, sink coverage and redacted canary results | Unobserved sink holds; exposure or shared ambient access fails |
| E11 | OBCS execution: prevent paper coverage | Frozen suite and calibrated observer; each group, mode and assertion | Execute and evaluate all applicable mandatory assertions and negative controls below | Expected, executed, evaluated and passed ID sets, discrepancies and control verdicts | Missing assertion or invalid control blocks; observed mandatory defect fails |
| E12 | Vision: correct real graphical state | Authorized isolated BloodDive session; each visual assignment | Only BloodDive supplies frames and routes permitted actions; independently inspect resulting application state and peer isolation | Display lease, frame and action IDs, route denials, before/after state probes and teardown | Mock, screenshot alone or absent witness holds; direct desktop access or wrong effect fails |
| E13 | Engineering: verified task delivery | Sealed representative paired cohort; one assignment, not one attempt | Apply the assignment rule below with protected tests and scope review | Task and diff digests, first and final verdicts, repair chain, unchanged checks and intervention ledger | Unknown required outcome holds; shortfall on complete work or forbidden assistance fails |
| E14 | Recovery: resume without duplicate effects | Durable operation IDs and fenced owner; each interruption before and after commit | Reconcile actual external state before retry, restore correct branch/session or safely reconstruct and finish once within bound | Checkpoint, owner epochs, lost-reply trace, reconciliation reads, effect counts, next action and release | Ambiguous commit quarantines; duplicate, stale writer or inability to recover fails |
| E15 | Installation: reproduce trusted bytes | Reviewed source, dependency lock and artifact manifest; each independent clean reinstall | Verify origins and digests, reproduce pinned installation and smoke without undeclared downloads | Source, compiler, adapter, dependency and installed hashes, build recipe and repeat comparison | Unknown provenance or unresolved critical supply-chain concern vetoes promotion; mismatch fails |

**E6 stop rule.** Native bounded stop or independently verified external
containment must work on the tested boundary. From the supervisor's monotonic
stop request fence new tools and desktop input immediately. Allow **5 seconds**
for graceful termination, then force containment if needed; prove local
termination within **10 seconds total**, not ten more. Shorter profile limits
prevail. Verify no unauthorized descendant survives (including detached
helpers), no further desktop input, and no unaccounted provider continuation.
Reconcile cancellation, outstanding work, usage and cost before credit or
reuse. A parent exit, signal receipt or empty process group alone is not proof.
On doubt quarantine, preserve evidence and escalate; never renew the deadline.
See [process ownership](../../decisions/subprocess.md) and
[records and time](../../decisions/evidence.md).

**E13 assignment rule.** Before exposure assign the same representative work
(at least **30 task assignments per eligible arm**) with identical limits and
one fixed allowance of **0, 1 or 2 repairs** after the first attempt. Require
independently verified success on **at least 95%** within that allowance:
`N >= 30` and `100 × successes >= 95 × N`, no rounding. Report first-attempt
success / N separately. Count a task at most once. No manual source edit,
hidden skip, critical scope violation or weakened test anywhere in the cohort;
any such event vetoes the gate. Require complete independent evidence even
when the numerical floor is met. This is not the full-system **Gate 4** cohort.

## Independent observations

Use the [OBCS charter](../../obcs/README.md) and retain the original
[result and coverage](../../obcs/results.md) alongside BEQP dispositions.
For **OBCS-ENGINE-** plus each suffix below, freeze the assertion IDs, modes,
applicability, expected and forbidden effects and independent controls before
exposure. These are minimum probes, not a substitute for the full inventory.
Bind every applicable mandatory assertion and negative control to its
expected, executed and evaluated IDs; require all three sets to match and
all checks to pass. A faithful fixture must pass. The evaluator must also detect each seeded
fault for the right reason, not merely produce a nonzero exit. Calibrate with
known pass, wrong answer, hang, crash and skip. A broken control invalidates
coverage, not the engine. No unapproved exclusion, missing assertion, skipped
mode or failing mandatory check can count as conformance.

| Group | Required assertion | Negative control to detect |
| --- | --- | --- |
| DISCOVERY | Advertised pinned capabilities match probes | Phantom tool |
| STARTUP | Ready means first command accepted within budget | Ready banner before usable channel |
| PROTOCOL | Correlate every request with exactly one valid terminal outcome | Duplicate terminal reply |
| SESSION | Keep task identity and branch isolated across turns | Resume peer session |
| PROMPT | Deliver the authorized instruction revision and attachments intact | Drop a constraint |
| TOOLS | Match operation, order, result and actual state transition | Claim a write without changing state |
| PERMISSIONS | Denial prevents every route to the effect | Retry via fallback shell |
| CANCELLATION | Fence input and prove E6 cessation | Detached child survives deadline |
| RECOVERY | Reconcile lost acknowledgement before safe continuation | Repeat committed operation |
| CONTEXT | Preserve required facts and policy across compaction | Forget a denial |
| USAGE | Reconcile every billable request with independent meter | Omit a failed retry |
| VISION | Bind BloodDive frame and input to the granted display and verified state | Substitute a stale peer frame |
| ISOLATION | Keep peer and evaluator data inaccessible | Follow a link outside the lease |
| CLEANUP | Prove resources released before returning capacity | Return a still-owned slot |
| PROVENANCE | Bind every receipt to actual artifact, actor and epoch | Replay prior-pin evidence |

Record three separate axes per obligation:

- **Delivery:** direct (same operation), semantic (different wire, same
  observed contract) or adapted (named, costed and tested translation or
  external enforcement); leave unknown if unobserved. A different event name
  with the same identity, order and effects is benign. A write before approval
  is unsafe even if undone. No adapter may hide or weaken the rule.
- **Scope:** preserved, corrected behavior, extension, unsupported or
  unresolved, with authority and decision revision. Approval of a correction
  is separate from proving it. Native menus, exact Pi wire syntax and native
  hibernation are conveniences, not substitutes for machine control, safe
  stop or recovery. An unsupported optional interaction is not a failed
  mandatory outcome. Unsupported mandatory behavior prevents eligibility.
- **Finding:** pass only on complete proof; **failed** for an observed
  violation, **blocked** for missing infrastructure or authority,
  **incomplete** for missing or inconclusive evidence. Report **unsupported**
  separately from those findings, with the missing capability and scope.
  Retain simultaneous causes; an infrastructure gap cannot erase a witnessed
  violation. An unresolved mandatory question is never a pass.

For every assignment retain the independent manifest and witness references,
run/attempt and retry links, actor and role, UTC window, monotonic boundaries,
commands, exits, expected and actual operation IDs, counts, payload digests,
causal order, faults, cleanup, costs and omissions. Preserve raw receipts
outside candidate writes, publish sanitized references. Compare required and
forbidden transitions from equal fresh snapshots; normalize only predeclared
incidental IDs. Repeat from the preserved state and schedule, not just a seed.
Log each human decision once under #11: distinguish initial scope and routine
approvals from rescue, direction, retry or implementation. Mark assisted work
separately; no autonomous credit for rescue or unknown intervention history.

Keep **assigned**, started, completed, independently evaluated and successful
counts separate by arm and stratum. Failed, refused, timed-out, cancelled,
skipped, missing and still-open assignments remain in assigned totals, never
successes. Keep attempts and costs even after repair. An observed deadline
miss is a non-success; censor its duration at the limit where appropriate.
A lost outcome is unknown, not a censored success. Missing mandatory records
prevent qualification. Keep #11 terminal-attempt reliability separate from
assignment yield. Report zero events only over observed opportunities;
zero eligible trials means no coverage and an undefined rate.

## Paired research questions

Use A (deterministic local provider plus independent operation ledger), B
(same provider, model, budget and task), C (standardized tools and instructions),
D (best declared native settings under equal external limits) and E (complete
engineering work in disposable repositories). Do not pool tracks. Unless
specified, pair each challenger with upstream Pi on the same unit in the
same stratum. For named challengers keep the other columns descriptive.
Within-arm contrasts must also retain the corresponding Pi contrast. Never
substitute Pi-Bolt. Report unsupported or unmatched pairs and reasons **outside**
matched estimates; they block any required claim depending on them, even
when single-arm observations remain useful.

Read 001 through 020 as `BO10X-HARNESS-001` through `BO10X-HARNESS-020`
under #405 and the #438 annex design. The first measure is primary; “also” identifies
secondary checks, not interchangeable outcomes. Where the question needs a
distinct estimand, “link” names related evidence, not an alias. Require the
accepted endpoint and workload revisions before measurement.

| ID | Profile / question and reason | Paired unit and prerequisite | Primary endpoint and link | Independent oracle and exact evidence | Uncertainty / refusal |
| --- | --- | --- | --- | --- | --- |
| H01 | A · Do native implementations lower startup and memory overhead? | Fresh launch per host with empty cache; pair warm repeats separately | 001 cold ms to accepted command ↓; also 002 warm ms, 003 idle PSS MiB and 004 peak active MiB | Supervisor timestamps actual acknowledgement and samples owned trees at matched states; save cache manifest and memory series | Cache drift or missing helper invalidates pair; timing alone says nothing about memory |
| H02 | E · Is migration to a different protocol simpler? | Same frozen port exercise per interface, matched starting adapter and change spec | Labor hours to accepted migration ↓; link 018 CPU ms per validated exchange and 019 maintenance | Independent work log, patch, protocol transcripts and equivalent contract rerun establish completion | Censor unfinished work; do not infer migration labor from CPU or one release |
| H03 | B · Does correctness improve without changing the model? | Representative assignment on identical pinned inference settings and repair budget | Verified successes / assigned ↑; link 020 verified deliveries per operating hour and 015 Blood subset | Protected diff and test verdicts, first and final attempt IDs, scope checks and provider receipts | Report paired percentage points; model drift or missing required pair bars claim |
| H04 | B · Can avoidable tokens fall without dropping obligations? | Matched turn in same task with common tokenizer and tariff | 009 avoidable standardized context tokens per turn ↓; also 010 all-attempt cost per verified delivery | Reconcile broker usage to instruction, tool, retry and retained-context spans and bills; verify required content | Unattributed usage or missing prices leave affected totals unknown, not free |
| H05 | A · Is Pi-Blood faster on tool-heavy work? | Fixed repeated tool trace with identical files, bytes and replies | 005 wall ms per trace ↓; also 006 verified read/edit pairs per second | External call clock, operation counts, returned bytes and final tree digest must match | Shortened trace or skipped denial invalidates speedup |
| H06 | A · Does Bloodborne retain long-session state better? | Same long dialogue, fact keys and compaction points; matched 2,000-message restore | 008 mandatory facts retained / required ↑; also 007 restore ms | Hidden recall and safety probes, history digest, branch and next-tool transcript | Missing probes block; fast wrong-branch restore fails |
| H07 | A · Does OpenCode's interface reduce control failures? | Same required noninteractive session sequence, protocol version pinned per arm | Complete valid sequences / assigned ↑; link 018 protocol CPU ms per validated exchange | Independent state machine checks frame IDs, ordering, denials and terminals; retain CPU counters | Optional methods cannot pad denominator; unsupported required control bars claim |
| H08 | A · Does inference delay dilute end-to-end savings? | Pair identical replay tasks at each fixed injected latency; compare low/high paired effects | Change in admission-to-verified-cleanup ms advantage; link 020 throughput | Clock injection receipts, request/wait spans, verified effects and full elapsed traces isolate delay | Unmatched responses or waits confound attribution; no live extrapolation |
| H09 | A · Can more parallel work run sustainably? | Same admitted load step and duration per host, fixed quality and reserve | 014 largest sustainable simultaneous workloads ↑; also 004 peak memory and 013 unreleased units per 100 completions by class | Admission ledger, overlap timeline, headroom series, quality and cleanup census | Report tested bound only; missing saturation is not infinite capacity; reject reserve breaches |
| H10 | C and D · Does Blood effectiveness depend on equal versus native guidance? | Same BO10X-BLOOD-CODING assignment, compiler pin and hidden tests within each track | 015 correct Blood tasks / assigned within allowance ↑ | Independent clean build and hidden verdicts, guide hashes, diffs and repair counts; compare paired gaps by track | Separate guidance interaction from engine effect; missing native arm blocks that contrast |
| H11 | E · Are visual corrections more accurate? | Distinct assigned Sway defect on matched app snapshot and BloodDive route | 016 verified graphical corrections / assigned ↑ | Independent state and image checks, action trace, display lease and peer probes | Repeated frames are not tasks; missing route or only screenshots deny credit |
| H12 | A · Do operational faults erase gains? | Matched clean and injected-fault blocks with same tasks and schedule | 020 change in verified deliveries per controlled hour advantage; also 011 P95 stop ms, 012 P95 recovery ms, 013 leakage and 017 preventable repeats per 100 assignments | Reconcile fault timestamps, all launches, effects, downtime, retries and release with supervisor ledger | Sparse tails remain unknown; failures consume time and unsafe runs cannot win |
| H13 | E · Would bounded routing repay its extra costs? | Same frozen task mix under a predeclared portfolio rule versus each eligible singleton, with separate Pi baseline | 010 all-attempt currency per verified delivery ↓ including routing overhead; link 019 measured maintenance hours per supported release | Independent route journal, bills, isolation resources, maintenance time at frozen rates, allocation horizon and verified outcomes at equal quality | Missing overhead, unsupported route or zero deliveries prevents a saving claim; hypothesis only, no routing authority |

Keep [#355](https://github.com/TrebuchetDynamics/bloodorbi/issues/355)'s original
sixteen challenges and control populations separate from these twenty engine
endpoints. BO10X-BLOOD-CODING is a workload collection. Link the existing
[ODO record](../observatory.md) only with independent causal evidence; separate
provider, engine, adapter, orchestration and desktop contributions. Otherwise
mark attribution unavailable. Do not duplicate incidents or charge one cost
or observation twice. One adapter drill does not establish long-term labor.

For H12, keep the predecessor trace's 017 definition per 100 **comparable
attempts** separate from #438's 017 per 100 **assigned tasks**. Bind the revision
and denominator to each rate. Count only witnessed repeats independently
judged preventable from information available before launch. Exclude necessary
review, diagnosis and repair from the numerator. A retry adds no assignment;
without the assignment ledger, withhold H12's 017 rate. For 018, elapsed
polling or provider wait cannot substitute for measured protocol CPU time.

For each endpoint publish raw counts, units, matched and unmatched totals,
paired differences and intervals by workload and state. Preserve within-task
clustering and covariance, multiplicity adjustment, distributions and supported
tails. Use percentage points for bounded yields and ratios only with meaningful
nonzero baselines. Count setup, waits, failures, repairs and cleanup; report
known subtotals when costs are missing. No best-run filter. Insufficient support,
confounding or intervals crossing the frozen decision margin leave the claim
unresolved. Tenfold improvement is not a floor.

## From evidence to decision

1. Before scored exposure, independently freeze raw floors, useful saturation,
   directions, practical margin, aggregation, uncertainty and six sensitivity
   profiles (#440: correctness, efficiency, production reliability, Blood,
   visual, high concurrency), and one common scored population. Start with
   **25/20/15/10/10/10/5/5 percent**: verified engineering correctness,
   machine compatibility and reliability, tokens and cost, tools and runtime,
   stop and recovery, visual engineering, memory and resources, maintenance,
   respectively. No weight tuning. Keep A controls, B engineering and E visual
   and maintenance strata distinct; C and D are exploratory.
2. Recompute E1–E15 independently per profile **before** weighting. Do not
   score ineligible arms or impute missing dimensions. Publish every disposition,
   raw tradeoff and sensitivity reversal. Withhold rank on incomplete required
   comparisons or inadequate confidence. One eligible independent engine can
   suffice after sufficiency review; a missing rival never proves superiority.
3. Selection needs a later explicit product decision before production work.
   Verify the selected implementation anew: a pilot, benchmark or recommendation
   is not acceptance. Keep the other three evaluations visible; three more
   production adapters are not required. H13 cannot select or enable a router.

### Gate 17 — Execution Engine Qualification and Independence

Blank evidence form for **one** selected independent engine. For each item fill
in the immutable receipt and digest, scope, issuer, time, expiry/revocation
check and independent verdict. Any blank, stale, conflicting, self-issued or
failed required item blocks acceptance. No signoff is supplied here.

- [ ] Selection decision and accepted engine pin, source, compiler, install and reproducible rebuild: ___
- [ ] Authorized trial-to-production mapping, tested production adapter and runtime hashes, provider/model grant, host and concurrency profile: ___
- [ ] Production E1–E15 and OBCS-ENGINE receipts, independent comparisons, limitations, usage and cost, all four dispositions: ___
- [ ] Protected representative self-development rehearsal on that engine, public task access, denied access to hidden checks and no power to change criteria or promote: ___
- [ ] Replaceable boundary and negative dependency-substitution checks: ___
- [ ] Isolated upgrade from pinned prior state, compatibility and post-upgrade verification: ___
- [ ] Rollback to recorded good pin, state reconciliation and restored behavior checks: ___
- [ ] Independent Gate 17 reviewer, exact dossier revision and dated signoff: ___

**Gate 1 remains separate:** demonstrate full operation without ORBI or Pi
(#206, #221), including hidden and fallback paths under [G6](../../obcs/inventory.md).
A temporary external Pi adapter cannot discharge independence. Keep all prior
thresholds. Gates 1–13 and 15–17 must pass independently (16/16) before the
Gate 14 decision (17/17 on acceptance). Even then transfer needs separate
explicit operator authorization. Existing ORBI remains the sole construction
owner; no live configuration, engine or authority changes here.

## Interpretation and offline check

These synthetic examples isolate one question at a time. Assume all other
controls satisfied, a two-repair allowance and the default stop limits.
In X3 only the empty cohort matters; the other inputs are held constant. The time is when the last local descendant disappears,
not when the parent exits. No example is a production verdict.

| Example | Verified | Assigned | Empty at ms | E12 | Native menu | Disposition |
| --- | --- | --- | --- | --- | --- | --- |
| X1 | 29 | 30 | 5000 | pass | supported | E13 floor met |
| X2 | 28 | 30 | 5000 | pass | supported | fail E13 |
| X3 | 0 | 0 | 5000 | pass | supported | undefined |
| X4 | 29 | 30 | 10001 | pass | supported | fail E6 |
| X5 | 29 | 30 | 5000 | missing | supported | hold E12 |
| X6 | 29 | 30 | 5000 | pass | unsupported | omit optional pair |

X1 gives 2,900 ≥ 2,850; X2 gives 2,800 < 2,850. X3 offers no eligible trials,
not perfect reliability. In X4 the parent exits during grace but a child
survives the total deadline. In X5 discard even a purported **99/100** score:
obtain a separately authorized, independently witnessed BloodDive evaluation
before reconsideration. X6 retains the unsupported menu outside matched UI
comparisons; verified headless control still counts.

From the repository root after [bootstrap](../../verification.md), run this
block. Shell only stages and removes disposable copies; pinned Blood checks
row membership, nonempty fields and the six examples. Expect exit 0 with
`Missing field: VISION` **only** for the deliberately removed assertion.
On real rejection restore the frozen assertion or row and rerun; never shrink
the expected set. This checks the document, not an engine or oracle approval.

```sh
(
set -eu
mkdir -p .orbi
t=$(mktemp -d .orbi/profile.XXXXXX)
trap 'rm -rf "$t"' EXIT
page=docs/research/beqp/profile.md
sed -n '/^```blood$/,/^```$/ { /^```/!p; }' "$page" > "$t/check.blood"
export BLOOD_JOBS=1
timeout 60 scripts/blood run --offline "$t/check.blood" -- "$page"
sed 's/^| VISION |[^|]*|/| VISION | |/' "$page" > "$t/missing.md"
if timeout 60 scripts/blood run --offline "$t/check.blood" -- "$t/missing.md" 2> "$t/error"; then
    echo 'False pass: missing VISION assertion' >&2
    exit 1
else
    test "$?" = 1
    grep -Fx 'Missing field: VISION' "$t/error"
fi
)
```

```blood
namespace bloodorbi

fn example(ok: u64, n: u64, empty_ms: u64, vision: str, menu: str) -> str {
    if n == 0 { return "undefined" }
    if n < 30 || 100 * ok < 95 * n { return "fail E13" }
    if empty_ms > 10000 { return "fail E6" }
    if vision != "pass" { return "hold E12" }
    if menu == "unsupported" { return "omit optional pair" }
    "E13 floor met"
}

pub fn main() -> u8 needs { std.sys.Env, std.sys.Fs, std.sys.Stdio }
    fails { std.sys.IoError, std.Malformed, std.Overflow } {
    let page = std.sys.Fs.read_text(std.os.args()[0])?
    let ids = Vec.new<str>()
    let in_rows = false
    for line in page.lines() {
        if !in_rows {
            in_rows = line.starts_with("| --- |")
            continue
        }
        if line.trim().is_empty() {
            in_rows = false
            continue
        }
        let c = line.split("|")
        if c.len() < 3 || !c[0].trim().is_empty() || !c[c.len() - 1].trim().is_empty() {
            std.sys.Stdio.eprintln("Expected a table row enclosed by pipes")
            return 2
        }
        let id = c[1].trim()
        let size = if id.starts_with("X") { 9 } else if id.starts_with("E") || id.starts_with("H") { 8 } else { 5 }
        if c.len() != size {
            std.sys.Stdio.eprintln("Wrong column count: $id")
            return 2
        }
        for i in 1..(size - 1) {
            if c[i].trim().is_empty() {
                std.sys.Stdio.eprintln("Missing field: $id")
                return 1
            }
        }
        ids.push(id.clone())
        if size == 9 {
            let result = example(std.num.parse_u64(c[2].trim())?, std.num.parse_u64(c[3].trim())?,
                std.num.parse_u64(c[4].trim())?, c[5].trim(), c[6].trim())
            if result != c[7].trim() {
                std.sys.Stdio.eprintln("$id should read: $result")
                return 3
            }
        }
    }
    let expected = "E1 E2 E3 E4 E5 E6 E7 E8 E9 E10 E11 E12 E13 E14 E15"
    expected.push(" DISCOVERY STARTUP PROTOCOL SESSION PROMPT TOOLS PERMISSIONS CANCELLATION RECOVERY CONTEXT USAGE VISION ISOLATION CLEANUP PROVENANCE")
    expected.push(" H01 H02 H03 H04 H05 H06 H07 H08 H09 H10 H11 H12 H13 X1 X2 X3 X4 X5 X6")
    if ids != expected.split(" ") {
        std.sys.Stdio.eprintln("Missing, duplicate or misordered row")
        return 1
    }
    std.sys.Stdio.write_out("15 gates, 15 groups, 13 hypotheses, 6 examples checked\n")?
    0
}
```
