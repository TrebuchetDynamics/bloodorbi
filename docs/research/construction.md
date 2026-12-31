# Counting BloodOrbi construction and interventions

**Protocol v1 · Generation Zero · [#11](https://github.com/TrebuchetDynamics/bloodorbi/issues/11) · run/attempt `5e39b250`**

Count a change once, and only credit what independent evidence supports.
This protocol takes effect at its reviewed merge (record the merge SHA and
UTC time as the version). Earlier observations, including the root audit,
are **retrospective**, not preregistered. Freeze revisions before each new
window; publish amendments prospectively without overwriting old results.

**Available:** manual reconciliation and the worked check below. At ORBI
`d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`, [P1 scene classification](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_scene.py#L77-L103)
uses gathered issue and PR facts; [O4 attempt history](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_history.py#L210-L242)
reconstructs attempts from trusted comments. Neither proves who changed a
tree. Requiring independent receipts is a proposed **EXTENDED** comparison,
not an OBCS pass or a change to the oracle. Oracle changes require a separate
reviewed decision. Collection, a reviewed feature inventory and Escape
Velocity scoring are future work. No automatic attribution or transfer.

**Baseline for this record:** `TrebuchetDynamics/bloodorbi`
(`R_kgDOWoyXww`), issue `I_kwDOWoyXw88AAAABuW8xhg`, frozen base
`cb654ee0d56eb681e1f16d9d4821c2e7c1a37621`. The [bootstrap PR](https://github.com/TrebuchetDynamics/bloodorbi/pull/6)
has a [successful Ubuntu check](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52931632259/job/163875677932)
on `55899fe15c615f20e94efc42c15b1e10cff0f286`. Its merge
`a081f0bd7a6ee3c7a1dbae92e186ca9f9da5a7e4` has the same tree and is an
ancestor of the base. The pin, bootstrap, launcher and smoke script remain
unchanged there; the workflow adds native verification. This establishes
which tools to use, not a verification result for #11.

## What to record

Use UTC ISO 8601 (`Z`). Before observing, fix the repository, target branch,
starting SHA and half-open interval **[start, cutoff)**. At cutoff preserve
the ending SHA and receipt snapshot revision. Count events by occurrence,
not publication time. Count attempts starting in the window as a cohort;
follow them only to cutoff. Mark still-running attempts **right-censored**
with elapsed time to cutoff; retain later outcomes as linked follow-up, not
new starts. Missing times or lost outcomes are `unknown`, not censoring.
Report carry-in work separately from new starts. Keep corrections dated.

Preserve these fields or an explicit `unknown` for each record. Explain any
`not applicable` entries. Publish sanitized references, never private
records, credentials, prompts or deployment details.

- **Identity:** GitHub owner/repo, immutable repository ID, issue number and
  node ID, generation, owning orchestrator and source SHA, executing binary
  version and digest, run ID and attempt ID, start/end, agent role, engine,
  model if known, prompt revision. Link retries to the original approved
  scope and prior attempt. A new dispatched try after a terminal outcome
  is a new attempt; a resumed session or another CI job is not.
- **Change:** frozen base, source commits and parents, PR ID/URL, tested head
  and tree, toolchain pin, OBCS revision or explicit pre-suite status, exact
  commands, exits, expected and observed outcomes, cause and bounded evidence.
  Include failed, skipped, refused, cancelled and abandoned work.
- **Disposition:** independent CI job links, head and verdict; independent
  review link, head, verdict and fixes; merge time, SHA, parents, target tree;
  cleanup result and remaining artifacts; exceptions, incidents, reversals
  and costs. For each fact retain the independent receipt reference, issuer,
  capture time and immutable revision or digest. Distinguish observed facts
  from inferred links; a missing receipt stays `unknown`, never zero or pass.
- **Intervention ledger:** one row per distinct human decision, keyed by its
  source receipt, linked to issue/run/attempt and affected revisions. Record
  UTC time, phase, actor role, trigger, action, authority, before/after state,
  outcome and evidence. Classify initial scope, routine approval, mid-run
  direction or rescue, manual implementation and transfer separately. Count
  repeated messages about one decision once. Count both the decision and the
  affected delivery, not one decision per commit. A human redirect, retry or
  repair during execution makes the result assisted even if checks pass.
  Report routine gates separately. Claim unassisted execution only with
  complete coverage and no such intervention; otherwise report unknown or
  assisted. Do not infer absence from silence.

## Reconcile before credit

1. Enumerate every new target commit and every proposed source commit,
   including failed branches. Match both ways to independently preserved
   dispatch, attempt, change, CI, review and integration receipts. Record
   gaps on either side. An author string, branch, marker, ancestry, PR link
   or closed ticket is a lead, not proof. An **unmatched commit** (including
   a missing required PR), **manual implementation** or **material tree
   discrepancy** is an incident: record cause, affected SHAs, evidence,
   disposition and repair; withhold affected credit pending reconciliation.
   Never attribute manual work to the agent.
2. Compare the independently tested and reviewed final head tree with the
   merged tree, not commit messages. Treat any unexplained difference as
   material; isolate base advances and revalidate the actual candidate. A
   changed head invalidates old passes. Require attributable receipts, green
   independent checks and review on the same final SHA, confirmed merge and
   matching content before credit or dependent admission. Link the result
   to that SHA, PR, checks, review and merge. Even then only the current
   owner may release a slot. Exceptions cannot substitute for missing proof.
3. Keep separate counts, **not a sum**:
   - Administrative events (including zero-file initialization), read-only
     operations and human decisions are not construction deliveries.
   - Count each distinct file-bearing source SHA once against its parent
     (empty tree for a root), including docs, tests and failed work. Count
     integration SHAs separately (merge, squash or backport); link them to
     their sources rather than counting them again as source commits. A
     fast-forward creates no extra commit. Reconcile conflict edits too.
   - Count one verified delivery per original approved change at its first
     qualifying merge. Map retries, equivalent patches, squashes, backports
     and merges to that same change using the source-to-target receipts;
     ambiguous matches stay unknown. Keep actual attempt and commit counts.
   - Record reverts separately by reversal SHA and original change; retain
     gross history and report surviving deliveries separately. Withdraw
     affected capability credit until independently reverified. A restoration
     is not a second first delivery.

Keep a milestone series per generation: first verified build, first target
integration, independently demonstrated parity, Escape Velocity qualification,
explicitly authorized transfer and stabilization. For each, retain criterion
and revision fixed in advance, first qualifying UTC time, binary/head and
receipts, and subsequent regressions. Fix the stabilization interval and
failure criteria before transfer. Report unreached milestones at cutoff as
censored when observed throughout, otherwise unknown. A rehearsal is not a
handover; qualification and operator authorization are separate gates.

## Measures

- **Churn:** for each landed change once, compare the target immediately
  before and after integration. Sum text additions and deletions separately
  from Git `--numstat --no-renames --diff-algorithm=myers`; report binary
  paths separately, not as zero lines. Split product, tests, docs and other
  files by reviewed paths. Keep reversals and replica backports separate;
  never add source diffs to the squash delta. Compare stable named test IDs
  before/after: set additions and removals separately, mapped renames neither.
  Distinguish tests written from executed, passed, failed and skipped.
- **Reliability:** verified successes / (verified successes + known terminal
  non-successes) for construction attempts. Include failed retries and
  cancellations; list open, unknown and excluded operations alongside. Report
  first-attempt outcomes separately so eventual repair cannot erase failures.
- **Features:** before any Escape Velocity scoring, separately review and
  freeze a public inventory URL, immutable revision, unique capability IDs,
  scope, acceptance oracles, evidence requirements and scoring cutoff.
  Denominator = all distinct in-scope IDs at that revision, including planned,
  unsupported, failed and unknown items. Numerator = distinct IDs passing
  their complete oracle on the scored revision with surviving independent
  evidence. Report numerator / denominator, never ticket or commit counts.
  No partial credit or post-result exclusions. A revised inventory requires
  another review and a new series. Without the freeze, do not score.
- **Cost per verified capability:** sum independently receipted construction
  charges incurred in the window once by billing item, including failed work,
  retries, review and open work. Record units, currency, price revision and
  allocation basis; separate human time. Divide by distinct newly verified
  inventory IDs still passing at cutoff. Missing charges make total and rate
  unknown; show known subtotal. For every ratio a known zero denominator
  means **undefined**, not zero or perfect reliability. Publish raw counts.

## Worked observations

The [published initialization audit](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248534653)
(run `834696c0`, 2026-12-31T08:12:04Z to 08:12:46Z, 42 seconds) found
parentless `1f6b1fb8c31daa46afedbb353d9c252851753255`, unsigned, with the
empty tree, no entries and no diff records. Both Git dates are 07:58:51Z.
**Root** is one administrative candidate, origin unverified, exception pending
in that receipt. **Audit** is one later operations result, not authorship
proof or a second initialization. Together: zero implementation, integration
or verified delivery; no construction attempts, reliability undefined.
The audit reports no content incidents, but does not establish a complete
human decision history. Both decision counts remain `unknown`.

All times below are on 2026-12-31 UTC, window [07:58:51Z, 09:00:00Z).
Only the first two rows are observations. The remaining rows form a separate
synthetic exercise, not additions to repository history. Event rows show
the observation time for unknown outcomes, start for open attempts and
completion for terminal attempts.

| Case | UTC | Admin | Source | Integration | Verified | Decisions | Incidents | Attempt | USD | New IDs |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | --- | ---: | ---: |
| Root | 07:58:51Z | 1 | 0 | 0 | 0 | unknown | 0 | none | unknown | n/a |
| Audit | 08:12:46Z | 0 | 0 | 0 | 0 | unknown | 0 | ops | unknown | n/a |
| Empty | 08:20:00Z | 1 | 0 | 0 | 0 | 0 | 0 | none | 0 | 0 |
| Fail | 08:25:00Z | 0 | 1 | 0 | 0 | 0 | 0 | failed | 2 | 0 |
| Decide | 08:30:00Z | 0 | 0 | 0 | 0 | 1 | 0 | none | 0 | 0 |
| Repair | 08:40:00Z | 0 | 1 | 1 | 1 | 0 | 0 | passed | 3 | 2 |
| Orphan | 08:45:00Z | 0 | 1 | 0 | 0 | 0 | 1 | unknown | 1 | 0 |
| Open | 08:50:00Z | 0 | 0 | 0 | 0 | 0 | 0 | open | 1 | 0 |
| Cut | 09:00:00Z | 0 | 0 | 0 | 0 | 1 | 0 | none | 0 | 0 |

- **Empty** is another unsigned, zero-file initialization in the exercise:
  no implementation credit. **Fail** starts at 08:21Z, adds source A and
  fails a test. A retry begins at 08:28Z. At 08:30Z a human directs a
  correction (**Decide**). **Repair** adds B, passes independent checks
  and review, then lands A+B as one matching squash. Two source commits,
  one integration, one assisted delivery, zero unassisted. A target diff of
  +12/−4 and test IDs `{a,b}` becoming `{b,c,d}` give 12 additions,
  4 deletions, 2 tests added, 1 removed.
- **Orphan** has a dispatch receipt at 08:42Z. Source C has a billing receipt
  but no PR at 08:45Z: one incident, attribution and outcome unknown,
  no credit. **Open** is censored at 600 seconds. **Cut** is a decision
  exactly at cutoff, counted next window.
- Synthetic totals: 1 administrative event, 3 source commits, 1 integration,
  1 verified delivery, 0 reverts, 1 decision, 1 incident. Reliability **1/2**
  (first try failed), plus 1 unknown and 1 open. Suppose the repair proves
  two new IDs in a frozen three-ID inventory, the third unsupported. Feature
  count **2/3**; cost **(2 + 3 + 1 + 1) / 2 = USD 3.50** per new capability.
  An empty inventory or no new passes makes the respective ratio undefined.

## Reproduce the example check

From the repository root after [native verification](../verification.md),
run this block with POSIX shell, Git, GNU coreutils, sed and awk. Use a
checkout containing the root, not a shallow tip. Shell checks the Markdown
fixtures and local Git metadata only, not OBCS or live receipts.
Expect exit 0 including `Rejected: Repair` (exit 1 on an isolated copy with
inflated squash credit). On a real rejection, reconcile the row with its
receipts and correct the count before publishing.

```sh
(
set -eu
export LC_ALL=C
doc=docs/research/construction.md
root=1f6b1fb8c31daa46afedbb353d9c252851753255
stamp=$(date -u -d '2026-12-31T07:58:51Z' +%s)
meta=$(timeout 10 git --no-replace-objects show -s --format='%P:%T:%at:%ct:%G?' "$root")
test "$meta" = ":4b825dc642cb6eb9a060e54bf8d69288fbee4904:$stamp:$stamp:N" || {
  echo 'Rejected: compare root metadata with the published audit' >&2
  exit 1
}
check() {
  timeout 10 awk -F ' *[|] *' '
    function reject(why) { print "Rejected:", why; bad=1; exit 1 }
    function ratio(n,d) { return d ? n/d : "undefined" }
    BEGIN {
      split("Root Audit Empty Fail Decide Repair Orphan Open Cut", cases, " ")
      split("07:58:51Z 08:12:46Z 08:20:00Z 08:25:00Z 08:30:00Z 08:40:00Z 08:45:00Z 08:50:00Z 09:00:00Z", times, " ")
      split("none ops none failed none passed unknown open none", attempts, " ")
    }
    /^\| / && $2 != "Case" && $2 !~ /^-/ {
      if (NF != 13 || $2 != cases[++rows] || $3 != times[rows] ||
          $10 != attempts[rows]) reject("row " $2)
      if (rows <= 2) {
        if ($4 != ($2 == "Root") || $5 != 0 || $6 != 0 || $7 != 0 ||
            $8 != "unknown" || $9 != 0 || $11 != "unknown" || $12 != "n/a") reject($2)
        next
      }
      for (i=4;i<=9;i++) if ($i !~ /^[01]$/) reject($2)
      if ($3 >= "09:00:00Z") {
        if ($8 != 1) reject($2)
        next
      }
      if ($4 != ($2 == "Empty") || $5 != ($2 ~ /^(Fail|Repair|Orphan)$/) ||
          $6 != ($2 == "Repair") || $7 != $6 || $8 != ($2 == "Decide") ||
          $9 != ($2 == "Orphan") || $11 !~ /^[0-9]+$/ || $12 != 2*$7) reject($2)
      admin+=$4; files+=$5; integrations+=$6; verified+=$7; decisions+=$8; incidents+=$9
      outcomes[$10]++; usd+=$11; ids+=$12
    }
    END {
      if (bad) exit 1
      if (rows != 9 || admin != 1 || files != 3 || integrations != 1 ||
          verified != 1 || decisions != 1 || incidents != 1 || outcomes["open"] != 1 ||
          outcomes["unknown"] != 1 || outcomes["passed"] != 1 || outcomes["failed"] != 1 ||
          ratio(verified,verified+outcomes["failed"]) != 0.5 || ratio(ids,3) != 2/3 ||
          ratio(usd,ids) != 3.50 || ratio(0,0) != "undefined") reject("examples or totals")
    }
  ' "$1"
}
check "$doc"
mkdir -p .orbi
bad=$(mktemp .orbi/count.XXXXXX)
trap 'rm -f "$bad"' EXIT
sed '/^| Repair /s/ 1 | 1 | 1 / 1 | 1 | 2 /' "$doc" > "$bad"
if check "$bad"; then echo 'False pass'; exit 1; else test "$?" = 1; fi
echo 'Examples valid; inflated squash rejected'
)
```
