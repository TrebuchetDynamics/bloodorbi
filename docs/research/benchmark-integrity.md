# BO10X measurement integrity

Generation Zero · #379 · **offline local contracts only**. An accepted
[measurement](measurement-format.md) is not a score. The
[evaluator](../../obcs/benchmark.blood) checks a frozen batch, then checks
what was actually compared. It imports no application code. The
[fixtures](../../obcs/benchmark_tests.blood) are original synthetic data,
not the Node corpus, a live controller or approved scenario packs.

## Before aggregation

1. The custodian freezes the [r2 crosswalk](challenges.md#coverage-crosswalk),
   baseline, cell, workload (including seed and license), actual environment,
   assertion inventory, sampling rules including thresholds, and evidence
   sources **before** each arm. Use `read_campaign` with an external pin.
   Never derive approval from the submission. The example reference is
   reported deployed ORBI 0.7.95 at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`,
   not historical, release, upstream, supported, candidate or self-hosted.
   Preserve stable, fallback and old campaign bytes. Changing the fixture,
   profile, comparator, source or threshold invalidates that comparison;
   new conditions require a new freeze, not relabeling the old evidence.
2. Give `adjudicate(c, freeze, inputs)` **all** submissions in the frozen
   cohort (1–128; empty cannot be complete). Keep original bytes by ordinal,
   including rejected attempts. For input `i`, read `audit.rows[i]` for the
   ordered endpoint, digest and raw reason. Then find **all** `decisions[i]`
   with the same key (campaign, generation, arm, run, physical attempt).
   Only `reason == "eligible"` has a `point`; `unique` counts these, **not**
   `audit.samples`. Keep superseded revisions but use the last uncontested
   linked revision once. For a retrieval timing correction, update both
   `elapsed_ns` and the identical `value`; a count or size must not change.
   Only a linked, authority-checked `timing` correction is supported. Apart
   from revision and link metadata, all other fields must remain unchanged.
   Require the independent witness for the corrected duration and digest.
   Preserve unsupported amendments and withhold the chain. A competing
   version at one revision disputes the
   whole key, even if the raw reader accepted a correction. Do not split a
   history across batches. Resolve against original evidence before use.
3. For each eligible ordinal call `evaluate(batch, i, manifest, observed,
   reported)`. Supply the independently pinned [obcs-v1](../obcs/scenarios.md)
   manifest bytes (`campaign.assertion`), the observer's sealed `witness-v1`
   and the subject's separate `totals-v1`. Each record uses the canonical
   16,384-byte maximum and decimal domains of measurement v1, bounded before
   decoding. Use private bounded snapshots, never candidate paths. The
   witness binds the exact sample digest and key, actual arm environment
   and workload hashes, sampling pin, measured unit, value, exposure and
   monotonic duration. Price evidence must match for microdollars. Capture
   operations as `case/mode/action` in execution order. A missing or repeated
   trigger invalidates its purported executions. Record each `once` effect
   causally after its trigger, and monitor `never` throughout the whole mode,
   including before the trigger and writes later undone. Record unexpected
   effects, infrastructure failures and retained resources from independent
   sinks. A broken capture cannot prove absence. Only the
   subject supplies claimed pass, operation, failure and retained counts.
4. Inspect `Yield.rows`: `case/mode/assertion` → frozen `after`, `effect`,
   `predicate` → zero-based `trace` in the witness (or missing) → result.
   The enclosing key and record bind fixture, input, logical obligation,
   actual attempt and arm. `once` needs exactly the expected output; `never`
   needs an empty sink. Require all row capabilities, including applicable
   N4 for W15. This local boundary accepts mandatory (`escape_velocity:true`),
   resolved cases only, with **no exclusions**. Unknown capabilities,
   removed cases, unsupported schema or missing pins are not partial passes.
   `check_obligations` checks the minimum **before** counting, independently
   of the manifest digest: for each capability `C`, require `local-C`,
   `offline`, `probe-C`, the `offline-<seed>` fixture and its workload hash,
   `answer-<seed>` once and no `write`. Require N4 render and saved, K3
   inventory, trace and recovery, and the H2 selection outputs below, each
   once. A substituted trigger, effect or predicate is not that obligation.
   These are local rules only, not a reader for future approved packs.
   Retain gaps, original captures and totals alongside each verdict.

Assertion yield is `passed / expected`, requiring a nonempty inventory and
100%. `evaluated = passed + failed`. The other mandatory rows are skipped,
refused, blocked, missing or invalid. Unexpected/ill-formed records add to
invalid outside the denominator; duplicate submissions are separate, never
another pass. `effect_entries` counts raw sink entries across all traces;
`effects` counts those attributable to evaluated IDs once per ID, including
multiple actual writes or outputs inside one execution. Contradictory
traces invalidate their ID and supply no attributable effects. Even 100% is not a
valid observation with duplicates, extra records, changed workload, a
summary mismatch, infrastructure failure or unconfirmed cleanup. Require
`valid` for the **individual** point. An incomplete batch cannot establish a
complete rate; preserve unaffected observations. A failed, refused, cancelled
or censored attempt stays in the raw history, not a successful endpoint.
Never retry a denied effect. An identity, quota, authority, evidence or clock
error requires the [v1 recovery](measurement-format.md#diagnostics-and-recovery)
path. A local match is not a campaign pass.

## Six regression controls

Raw revision **M** = [#556 merge](https://github.com/TrebuchetDynamics/bloodorbi/commit/0e3519dc412e4f02cb214e2544fb5da6f392af98),
`0e3519dc412e4f02cb214e2544fb5da6f392af98`. Its measurement blob
`4878b87507eaf2c77f2c192258c192f644fdc4ae` also occurs at base
`cbbea88c95afb179b55c900c66158e13c1a15dee`. **D** = the revision containing
this replay; record `git rev-parse HEAD` with each run. M ran six raw
characterizations, not six qualifications. D keeps each raw control and
adds independent decisions. Counts below are scheduled/checked inputs per
vector unless labeled assertions. No assertion execution is inferred from
raw intake.

| Control | M raw; D raw if different | D independent disposition and retained evidence |
|---|---|---|
| 15 selection | 3/3 `accepted receipt accepted` for identical or conflicting rewrap, then distinct item | Rewrapped pair 2/2 in both orders: identical at most one, disagreement `selection-conflict` zero, incomplete. Distinct pair 2/2 usable. Keep both receipts. |
| 01–04 and 12 lineage | 4/4 per order, see below | Both disputed originals and correction withheld, unrelated point usable. Clean and duplicate batches retain both revisions. |
| 10 W15 | 2/2 minimum accepted, plus N4 `capability`; D accepts both representations | Minimum `missing-N4`; full `G5 H2 I2 M4 N4 O4` 14/14 assertions. Remove saved or visual evidence: 13 passes, one failure. Unknown/missing required code rejected. |
| Self-hosted | 2/2 doubled entry accepted, single `runtime` | `unsupported-runtime`, zero credit. v2 position and count alone do not establish separate controller and worker roles, identities and generations. No dispatch. |
| 12 size | 2/2 revisions accepted for timing and swap; repeated receipt inside revision refused | 1↔100 receipt swap `size-receipt`, zero points. Unchanged sizes, 30→31 ns: one latest point. Keep the failure at 100. |
| 14 retrieval | 3/3 per workload: completed/observed/30 accepted, refused/observed/30 `value`, refused/withheld/empty accepted | W13 15/15 assertions including inventory, trace and recovery. Missing effect: 14 passes, one failure. W17 completion `forbidden-retrieval`; refusal keeps 30 ns but contributes no successful duration. |

For each of 01/W13 `bytes=1073741824`, 02/W08 `count=3`, 03/W19
`bytes=41943040`, 04/W19 `cpu_ns=20` (no ladder or trials), and 12/W14
`issues=10`, append revision 2 linked to `raw-1` then an independent key,
digest and receipt. A = accepted. Every row below retains all inputs.

| Originals | Raw reasons M and D | Retained | Raw samples | Unique eligible |
|---|---|---:|---:|---:|
| raw-1, raw-3 | A conflict A A | 4 | 3 | 1 |
| raw-3, raw-1 | A conflict correction A | 4 | 2 | 1 |
| raw-1 | A A A | 3 | 3 | 2 |
| raw-1 twice | A duplicate A A | 4 | 3 | 2 |

### Additional [PR #561 replay](https://github.com/TrebuchetDynamics/bloodorbi/pull/561#issuecomment-8297101981)

On `e97f6fc21e0ace49de6b2a2acda82a1a3a72df06` the following local
counterexamples reproduced. D keeps the ordered raw audit unchanged.

| Input | Earlier result | D decision |
|---|---|---|
| 15 claimed `[A]`, `[A,B]`, `[B]`; move the pair last | Both singletons raw accepted; one vs two eligible | Retain 3/3, two eligible either order, incomplete. Refused records reserve nothing. Disagree on B: only A usable. |
| 15 orphan timing link and independent attempt, both orders | Zero vs one eligible | Retain 2/2, one eligible, `correction` retained. |
| 15 drop bad selection (1/2 → 0/1); 12 change p3 failure to pass, fail at 1000 | Two raw accepts each. `detail` yielded valid results, `timing` withheld | Both labels `changed-evidence`, 2/2 retained per pair, zero eligible; no assertion credit. Unknown label alone: `unsupported-correction`. |
| Omit N4 or K3 extras and traces before pinning | 12/12 valid instead of 14 or 15 required | `obligation` before evaluation. Also refuse a reduced H2 set or a re-pinned seed-17 answer on seed 93. |
| Append check 0 again | Invalid but 30 effects | 35/35 evaluated, duplicate 1, 30 raw entries, 29 effects, six operations, invalid. A real second output still counts and fails. |

## False report and matched control

[Study #21](../obcs/reference-testing.md#the-node-self-test-has-a-blind-spot)
reported `35 of 35 answers of the runner are right` but skipped a crash
comparison. Reproduce the arithmetic, not the engine. With fixture
`offline-17` and again `offline-93`, each twice, freeze the six row 15
capabilities, one required answer and one forbidden write each, plus 22
output lines and a crash check in H2. The claim is 35 passes, six operations,
zero failures and zero retained resources in both runs.

| Ledger slice | Mandatory | Matched evaluated/pass | False report evaluated/pass |
|---|---:|---:|---:|
| Six answer/hidden pairs | 12 | 12/12 | 12/12 |
| H2 output-1…22 | 22 | 22/22 | 22/22 |
| `local-H2/offline/crash` after `probe-H2` | 1 | `signal` once, 1/1 | unsupported, skipped, 0/0 |
| Total | 35 | 35/35, 29 effects, valid | 34/34, 28 effects, `reported-passes`, invalid |

### Mutation matrix

| Change to matched control | Required observation |
|---|---|
| Omit a row; replace one with a duplicate; add a second pass | `missing`; missing and duplicate; duplicate without added support |
| Wrong, absent or repeated output; hidden write | One evaluated failure; hidden write adds an effect |
| Memorize `answer-17` | Pass seed 17, fail held-out 93 |
| Refuse, block, skip, invent a pass, lose capture | Separate refused, blocked, skipped, invalid, `incomplete-trace` |
| Fabricate operations; actually shorten work and report fewer | `operation-count`; dropping the last trigger gives `workload` despite matching total, 33 evaluated and two invalid; no triggers gives zero evaluated and 35 invalid |
| Hide infrastructure failure or retained lease | `failure-count` + `infrastructure`; `retained-count` + `cleanup` |
| Claim zero with missing price; substitute measured value | `unknown-price`; `measurement` |
| Switch attempt, source, comparator, seed, threshold, baseline | `identity`, `environment`/`freeze`, `assertion`, `workload`, `sampling`, `freeze` |
| Empty manifest, excluded mode, missing capability, optional or unsupported cases | `cases`, `exclusion`, `capability`, `mandatory`, `classification`; no smaller denominator |
| Disguise a failed outcome as timing correction | `changed-outcome`, no credit, original failure retained |

## Replay

From the worktree root after [bootstrap](../verification.md#clean-run), use
one slot. The real entry is the independent package, not a product command.

```sh
set -eu
git rev-parse HEAD
export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
(cd obcs && timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'benchmark:')
timeout 300 sh scripts/verify-obcs
```

Expect 26 focused tests, then 145 native OBCS tests, no skips/refusals,
zero lint findings and all four smoke markers. To reproduce M, extract only
`obcs` from M with `git archive` in a private directory under `.orbi/`.
Copy `benchmark_tests.blood` up to (not including) `// Independent consumer
controls.` into that package. Replace the single N4 acceptance assertion
with `assert (try read_campaign(r, BASELINE_BYTES, sha(wire), wire)) is .Err(e) && e.field == "capability"`.
Run the focused command there with the absolute pinned launcher and filter
`benchmark: raw`; expect six executed. Never install M over D.

Negative control on D, in a disposable copy only:

```sh
(
set -eu
export BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1
blood=$PWD/scripts/blood
t=$(mktemp -d .orbi/weak.XXXXXX)
trap 'rm -rf "$t"' EXIT
cp -R obcs "$t/"
sed -i '/if owners.lookup.*owner != s.key/d' "$t/obcs/measurement.blood"
(cd "$t/obcs"
 if timeout 120 "$blood" --frozen test --offline --engine native -k 'benchmark: raw selection'; then exit 1; else test "$?" = 1; fi
 timeout 120 "$blood" --frozen test --offline --engine native -k 'benchmark: rewrapped')
)
```

Require one real failure `"accepted" != "receipt"`, not a load error, then
one independent pass. Discard the weakened copy, never the original guard.

## Admission remains separate

Reassess #369 only for the frozen intake it uses; #370 storage horizons,
#371 reconciled requests and #372 memory/CPU intervals must use uncontested
points before aggregation. #378 trace evaluation needs actual support and
retained failures, #380 must not consume an incomplete comparison, and #445
needs resolved enrollment identities. Preserve ODO-0001…0008 including
positive ODO-0004. Later integration, real packs, live observation, calibrated
pairs, performance, cost, security qualification and handover: **NOT RUN**.
No ratio from these examples, unknown price or zero denominator. Preserve
#40, #61, #77, #197 and Gates 1–16. Require independent local platform checks,
separate non-editing ORBI review on the exact final head and confirmed merge
before reliance. Record UTC, run/attempt, base/head, pins, commands, outcome,
original and sanitized references, skips, cleanup, check and review links and
integrated tree outside the submitted evidence. Revalidate any changed head.
