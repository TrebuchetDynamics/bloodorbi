# Which ORBI is the BO10X reference?

**Keep B1 as reported, not as a benchmark.** At **2026-12-31 16:08:47 UTC**
the operator described a one-slot deployment after resource pressure. Warm
state was unknown. The reported source matches the release, but neither a
release nor a clean checkout establishes what ran. **No comparable pair yet.**

Generation Zero · existing ORBI only · [#357](https://github.com/TrebuchetDynamics/bloodorbi/issues/357)
· run/attempt `0e5309ec` · BloodOrbi base `3c8afceb67c7d4b15b7094ae31f11c6f9e4fbd3d`.
Use **B1** as the protected alias for the operator description in #357.
Keep the mapping and raw receipts with the operator; none were supplied for
independent verification. No host or service probe.

## Reference register at the cut

| Arm | Identity and evidence | Permitted use | Complete fields |
|---|---|---|---:|
| H · historical | [Incident #2757](https://github.com/orbi-build/orbi/issues/2757), filed 2026-12-22, reports 0.7.93 at `69e9cfe8`; [tag target](https://github.com/orbi-build/orbi/blob/69e9cfe84fe52429e25ea5ddb1d02b4646dc4a09/src/orbi/insights.py#L239-L270) | Reconstruct the refusal case, not current behavior. No incident installation receipt. | 0/24 |
| B1 · deployed | Operator reports ORBI 0.7.95 at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66` | Post-pressure, one slot, neither warm nor cold established. No independent deployment binding. | 0/24 |
| R · latest released then | [v0.7.95](https://github.com/orbi-build/orbi/releases/tag/v0.7.95), published 2026-12-25 10:26:23 UTC; [release source](https://github.com/orbi-build/orbi/tree/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66) | Public source at release; not a claim about a particular installation. | 1/24 |
| U · inspected upstream | [main at 5e8cdcce4b0e2a71c71fc42e68409818750136db](https://github.com/orbi-build/orbi/tree/5e8cdcce4b0e2a71c71fc42e68409818750136db), also 0.7.95 | Source comparison only; never floating `main`. | 1/24 |
| C · candidate | No frozen successor artifact or controlled workload receipt. The [native version CLI](../verification.md) is not a delivery engine. | Behavior unavailable; not run. | 0/24 |
| S · self-hosted | No independently qualified controller → worker artifact pair or isolated rehearsal receipt. | Behavior unavailable; not run. No dispatch authority. | 0/24 |

**Discrepancy record · 2026-12-31.** The [frozen release record](https://github.com/orbi-build/orbi/blob/5e8cdcce4b0e2a71c71fc42e68409818750136db/docs/release-v0.7.95.mdx#L6-L12)
and public Git refs agree: annotated tag `c25e8c8375f19e17e7ca7324e5e2e7b2736e302a`
peels to R, not U. The release page is mutable; use the pinned record and
commit, not its “latest” label. U is two commits ahead (release docs, then
README badge). Only README and documentation/index files differ. Both `src/orbi` trees are
`1f32b65ec92ca7fe6d45fe9050496851a508bdc8`. The [#30 isolated observations](../obcs/profiles.md)
found identical version and help for both editable sources and the published
wheel, with no config and with a synthetic host override. Those flags exit
before config loading. This verifies neither effective defaults nor the B1
install form. Preserve #30's separate recipe, artifact and fixture digests.

## What changed, and where?

- **ODO-0008 · BO10X-GITHUB-001.** H reported continued judgment after a
  primary refusal. At R (thus in the reported B1 revision) [Insights #2757](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/insights.py#L249-L305)
  rethrows the primary limit. Other failed or malformed later-issue reads can
  still leave only PR text. Test these separately; neither an old refusal nor
  missing evidence is a successful empty read. [#2756](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/human_review_gate.py#L20-L27)
  skips per-candidate reads for unchanged human-review waits, not all reads.
- **ODO-0007 · BO10X-CPU-001 / BO10X-SCHEDULE-001.** The tracked [service sync](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/engine_source.py#L1-L22)
  runs before runner work on each service tick, even without ready work.
  The source track defaults to `main`; selecting `release` is a host choice.
  Neither the actual channel nor cadence follows from B1's SHA. Separate idle
  sync, unchanged waits and ready dispatch. [#2750](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/open_issue_read.py#L35-L46)
  excludes priority-only labels from the query. That does not prove complete paging.
- **BO10X-MEMORY-001 / scheduling.** R's [retention defaults](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/worktree_retention.py#L37-L53)
  specify 168 hours after closure and keep failed worktrees. [#2759](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/storage_capacity.py#L1-L38)
  gates claims and can bypass age for closed worktrees under disk pressure;
  the default free-space floor is 2048 MiB. Disk reclamation is not a RAM
  improvement. Do not credit a successor for fixes already in R or infer
  that B1 exercised them.

[Source defaults](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L160-L175)
include one slot and human review off. B1's reported count agrees; inheritance
versus an explicit setting is unknown. #30's `human_review_gate = true` is
fixture input, not observed policy. At claim, [tracked repository policy](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config.py#L4-L24)
on the default branch overrides allowed host keys individually, not [host-only settings](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config_read.py#L97-L110)
such as retention, concurrency and sync track. Record the policy revision,
read outcome and winning source per key. A failed read is not proof of omission.

## Protected inventory and completeness v1

Freeze these **24** fields before capture. For each arm, revision and UTC
capture, count one per numbered field only with independent evidence for
**all** its parts bound to that arm. Divide by 24 (higher is more complete).
Keep unknowns, unverified settings and unavailable engines in the denominator.
Only **01** is established for R and U. Resolving a reported public SHA does
not authenticate an incident or deployment. All other cells are gaps, not
zero-valued settings. Never copy fields from another experiment.

| Fields | Required protected values and provenance |
|---|---|
| 01–03 | 01 repository, commit and version; 02 install form, executable and runtime digests; 03 clean-tree proof or exact local patch and untracked input digests |
| 04–08 | 04 host configuration and effective overrides; 05 tracked policy revision and resolution; 06 retention, pressure history, floor and cleanup reserve; 07 sync channel, timers and cadence; 08 concurrency cap, active slots and competing work |
| 09–13 | 09 Pi; 10 [Blood pin](../../blood.pin) and actual compiler; 11 OpenCode; 12 BloodDive (each tool needs version and digest); 13 compiler options, target and build mode |
| 14–20 | 14 OS, kernel and ABI; 15 filesystem, mount and storage limits; 16 cache layers, reset or warm-up proof; 17 CPU topology, affinity and limits; 18 memory limits and pressure; 19 swap policy and usage; 20 thermal and power state |
| 21–24 | 21 provider, model revision and inference settings; 22 workload, fixture digest and initial queue; 23 UTC and monotonic clock bounds and calibration; 24 authority, quota, remaining budgets and stop limits |

The construction pin is Blood 0.0.28 (`c3b7430d145ebedb7248e0b92a86780d14c8c211`),
not a B1 measurement. Keep values and raw receipts under operator control;
publish only approved aliases, provenance, omissions and sanitized decisions.

## Compatibility decisions

Freeze the intended difference and workload first. Retain **both** old and
new pins, dates, evidence and affected strata; append, never replace.

| Input | Decision and repair |
|---|---|
| Moved tag, newer supported release or changed source | Hold all four challenges. Record tag object, peeled SHA and artifact digest separately. Recheck support and use #30 for new isolated CLI evidence; take fresh matched samples for performance. |
| Same version, unknown patch, changed install or tool | Hold all dependent rows. Establish exact bytes and policy first; repeat #30 if the executable boundary changed. Never substitute the clean wheel for B1. |
| Cold vs warm, unknown warmth, changed retention or pressure | Split CPU, memory and scheduling samples, plus GitHub reads if cache or retained state affects them. Recreate matched initial state and collect fresh controlled samples. |
| Changed queue, sync, quota or slots | Separate idle, wait and ready cohorts. Re-freeze affected request, scheduling and resource rows; do not normalize by slot count. |
| Same controls and independently attested pair | Eligible for controlled evaluation only, not automatic credit. B1 cannot enter by assumption. |

**Synthetic check (not measurements).** A and B both report `0.7.95` at R.
Suppose each has 24/24 receipts. Only retention changes: A inherits 168 h,
B overrides to 24 h. Outside pressure a 48-hour closed scene is below A's
age threshold but above B's. Record the host override (04) and effective
retention (06). **Split** CPU, memory and scheduling rows even at equal
completeness, plus any GitHub reads affected by retained state. Reset the
scenes and match retention before resampling.
Now remove B's cache receipt: **23/24**, `HOLD B: 16 cache state unknown`.
Restore the original evidence or start a new controlled pair; a warm rerun
cannot repair the old observation.

## Proposed independent assertions, not passes

Apply the [OBCS charter](../obcs/README.md) separately to each arm. An
independent observer controls fixtures, expected effects, traces and verdicts.
No suite execution is required to record a gap.

| Obligations | What the observer must check |
|---|---|
| #46 A2 · #48 B3/B4 · #71 L5 | Identify bytes without dispatch; trace policy precedence and declared verification commands; distinguish idle, blocked and active with redacted reasons. |
| C1 · C3 · D1 · D2 · D3 | Select enabled ready work only from complete discovery; flag lost pages. Skip open blockers, verify non-reverted implementation or accepted non-code evidence, and reject foreign identity or authority gaps. |
| J1 · J3 · J4 | Count reads and writes by quota across timers, honor cooldown; require owner, review and nonempty required checks on the exact head; verify remote membership, merge and closure separately from cleanup. |
| O1 · O2 | Withhold judgment on any missing required read; reject a cache hit with changed prompt, evidence, model or rule. |
| E1 · E2 · E3 | Check resume before fresh priority order, atomic capacity reservation and bounded waits; fence stale lease generations at each effect. |
| K2 · L4 | Contend writers on disposable storage, interrupt and check integrity; isolate pressure to the affected resource and preserve cancellation and cleanup. |

## Replay and limits

In a read-only public ORBI snapshot, compare `git rev-parse v0.7.95 v0.7.95^{}`
with the tag object and R above. Use the full recorded SHAs for R and U:
`git rev-list --count R..U` must give 2, `git diff --name-only R U` only the
six documentation paths, and `git rev-parse R:src/orbi U:src/orbi` the same
tree twice. Check the cited lines and #30 receipts. Recompute the synthetic
split with `24 < 48 < 168` and `24 − 1 = 23`.

For a negative control set `R` to the full release SHA and remove the release
source link in a private copy only. Running
`grep -F "https://github.com/orbi-build/orbi/tree/$R"` on the file must
change from exit 0 to 1. Hold R until the exact source is restored.

If identity, authority, evidence, quota or clock is missing or the boundary
is unsupported, stop. Retain a bounded sanitized diagnostic naming affected
fields and rows and withhold dependent credit. Keep every failed attempt;
never retry a denied effect.

Follow the [construction ledger](construction.md): bind generation, issue,
attempt, pins, UTC, configuration, commands, outcomes, skips and recovery to
protected raw and sanitized references. For this document join the run marker
to the Runner PR, actual tested head, independent checks and review, integrated
tree and cleanup disposition; revalidate changes. Preserve the [capacity reserve](storage.md).

No performance ratio here. Require a frozen comparable pair, independently
replayed evidence, complete applicable OBCS, unchanged security, acceptance,
freshness, verification, review, recovery and cleanup, and a predeclared interval
supporting the threshold. Any failed guard or zero denominator rules out a ratio.
Report smaller gains, losses and tradeoffs; missing cost is unknown. Preserve
#197 and Gates 1–14; retain ODO sustainability (15) and performance evidence
(16) separately. No score transfers authority.
