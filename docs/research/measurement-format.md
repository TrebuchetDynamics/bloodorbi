# BO10X measurement records

Generation Zero · #368 · **local contract only**. The independent evaluator
checks identity and units, not the truth of a report. The
[Blood boundary](../../obcs/measurement.blood) takes bounded bytes, never
candidate paths or grants. Like the [#34 ledger](../obcs/results.md), it is
package-local, not an application command. [#361 r2](challenges.md) remains
on hold. Approved packs, comparison, calibration, enrollment (#445), custody,
performance and handover: **NOT RUN**. No decision on #197 or Gates 1–16.

For engine comparisons use the separate [BO10X harness annex v1](beqp/harness.md).
Its twenty definitions and Blood task collection do not extend the v2 wire format.

## Public baseline reference

Exact [input](../../obcs/baseline-v1.json), 253 bytes of UTF-8, **no LF**:

```json
{"schema":"baseline-v1","id":"9007199254740993","stage":"B1","profile":"deployed","version":"0.7.95","source":"d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66","locator":"synthetic-1","digest":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}
```

`baseline_ref` first accepts the complete v1 record, then returns
`bo10x-368-v1:84af4fc001c3acacf998aa9f3c471d1fb524ec4e301a391706ed46c7c6f1a74a`.
The suffix is lowercase SHA-256 of those bytes, **not** the `digest` member,
the enclosing campaign, the registry or the historical inventory. Changing
`synthetic-1` to `synthetic-2` is valid but changes the reference. A different
byte boundary needs a new version, retaining this reader. [#417](../obcs/manifest.md)
checks spelling alone; `unavailable:not-published` or a missing target is a
pending gap, never baseline bytes. This synthetic record is not a published
or independently verified deployment.

## Replay the chain

After [bootstrap](../verification.md#clean-run), from the worktree root:

```sh
set -eu
sha256sum docs/research/challenges.md docs/research/reference-profiles.md
sha256sum obcs/registry-v2.json obcs/baseline-v1.json obcs/campaign-v1.json
sample=$(sed -n '/^{"schema":"sample-v1"/p' docs/research/measurement-format.md)
printf '%s' "$sample" | sha256sum
(cd obcs && BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 120 ../scripts/blood --frozen test --offline --engine native -k 'measurement:')
```

Expect 15 executed and passed, none skipped or refused. The [native fixtures](../../obcs/measurement_tests.blood)
replay positives twice. Independently follow these edges, hashing each file
or single JSON line as-is without the Markdown line ending:

1. The [registry index](../../obcs/registry-v2.json) pins the full definitions
   (`b22f4728a7ae3866f91468439b01f7930892e2cc9471aeca6fd337b7bdcbde85`).
   Its 16 rows bind names, input units and the exact W, ODO, OBCS and issue
   crosswalk. In the [campaign](../../obcs/campaign-v1.json), `registry` must
   equal `82c7a2b36641cba4d4a7328f04117f369e93a254c61db826173b779e37b630e1`.
   Row 12 includes W14 and `C3 D1 D2 E1 E2 E3`.
2. Match `baseline` to the reference above. Separately match `reference.history`
   to [#357](reference-profiles.md) at `d6a9fc4`,
   `fcf8342d0cdba1cfdc9501b1abc8c0456e0f2aded7e219a9eef1981b5e414ffe`.
   The sample's `key.campaign` must match the independent freeze
   `55b4982fbbf78ddd3157a94ae1d2913904509a14229c4fa1dcf820dbbce08b23`.
   An altered assertion or source with that pin gives `freeze`. Restore the
   original or freeze a new campaign and collect fresh samples. Never learn
   a replacement pin from the submitted record.
3. Match this sample's SHA-256 to `previous` in the correction below. To
   reconstruct revision 2, change `revision` to `"2"`, `elapsed_ns` to `"31"`
   and `correction` to the one-element array containing that object. Retain
   both revisions; neither supersession nor a retry deletes a failed attempt.

```json
{"schema":"sample-v1","key":{"campaign":"55b4982fbbf78ddd3157a94ae1d2913904509a14229c4fa1dcf820dbbce08b23","generation":"0","arm":"reference","run":"run-1","attempt":"9007199254740993"},"revision":"1","receipt":"r1","locator":"raw-1","digest":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa","sanitized":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb","start_utc_ns":"1700000000000000000","end_utc_ns":"1700000000000000030","elapsed_ns":"30","outcome":"completed","state":"observed","unit":"issues","value":"10","exposure":"","trials":[{"ladder":"r1","size":"1","receipt":"p1","verdict":"pass"},{"ladder":"r1","size":"10","receipt":"p2","verdict":"pass"},{"ladder":"r1","size":"100","receipt":"p3","verdict":"failure"}],"events":[],"correction":[]}
```

```json
{"previous":"6891f33f75994281082f8f1b322a98d24e1e01e632a4b7ba3dbe8cde40743a0b","reason":"timing","actor":"observer","approval":"review-2","utc_ns":"1700000000000000040"}
```

[ODO](observatory.md) is a separate input, not a result. Synthetic example:

```json
{"schema":"odo-v1","id":"ODO-0004","revision":"1","kind":"positive","note":"review �","utc_ns":"-1","locator":"report-4","digest":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa","correction":[]}
```

## Schema and compatibility

Use [#23](../decisions/evidence.md): private stable parent, fixed single-link
regular leaves, bounded no-follow read **before** decoding. Maximum 16,384
bytes per record including nested records. Require exact derived JSON order,
all members, no extra keys, duplicate keys, alternate escapes, normalization,
trailing LF, invalid UTF-8 or surrogate repair. Literal U+FFFD in text is data.
This is not general JSON canonicalization. Locators, role names and opaque IDs
are 1–64 ASCII letters, digits, `-` or `_`, never paths. Pins are lowercase
SHA-256 (source commit: 40 hex). Synthetic repeated digits stand for external
artifacts, not proof of their existence. Use canonical decimal strings, no
floats, sign on unsigned values, leading zeroes or negative zero. Revisions
and baseline IDs are positive u64; generation and seed allow zero. Arm, run
and attempt are exact strings, not floating-point numbers.

| Record / revision | Accepted binding | Refusal / compatibility |
|---|---|---|
| `registry-v2` | `read_challenges`: exact r2 index and definition pin, all 16 rows | No r1 substitution, omitted, reordered or edited rows |
| `odo-v1` | `read_odo` with independent revision pin, ODO-0001–0008, positive 0004 or incident, nonblank note ≤512 bytes, UTC or `unknown`, original locator and digest | Unknown ID, changed bytes or reclassification refused. Supply no prior and `correction:[]` for revision 1, then the checked prior for the same ID and one correction as below |
| `baseline-v1` | B0 reconstruction, B1 report, B2 instrumented, B3 controlled, B4 longitudinal; profile, version, source and original evidence | #357 historical, deployed, release and upstream tuples fixed separately; supported, candidate and self-hosted require their own pins. No promotion by stage |
| `workload-v1` | Nested `workload` in the campaign: W01–W21 where mapped, revision, synthetic or licensed manifest pin, shape, load, seed, ladder | No dangling W, unsupported capabilities or substitution at the same freeze |
| `environment-v1` | Campaign `reference` example: #357 history, slot 11 `unknown`, empty runtime list | Replay only; cannot fill a historical gap or install an engine by relabeling |
| `environment-v2` | Campaign `candidate` example: separate supported, candidate or self-hosted identity. History `not-applicable`; OpenCode slot `unknown`, `not-applicable` or observed digest. Runtime `(engine, owner, generation, digest)`, one or controller then worker for self-hosted. Candidate/controller generation matches campaign; worker generation pinned separately | v1 and v2 can coexist, not be coerced. `pi`, `pi-bolt`, `custom-wrapper`, `pi-blood`, `bloodborne`, `opencode` and new tokens have distinct bytes. Owner or digest swap invalidates the freeze |
| `campaign-v1` | `read_campaign` with checked registry, baseline bytes and external SHA-256. Historical, deployed, release, upstream or supported reference versus candidate or self-hosted arm, previous stable and fallback, cell, generation, authority and positive quota | Missing pins or unknown revision block dependent rows, even with plausible measurements |
| `sample-v1` | `audit_samples` with externally supplied key per input. Revision 1 has `correction:[]`; later revisions need the immediate prior digest for the same key, reason, authority actor, approval reference and UTC | No overwrite, branch at the same revision, orphan link or cross-arm receipt reuse |

Each `campaign-v1` freezes **one paired cell**. The sample's `key.campaign`
therefore binds track A–D, stratum (including class), cache profile, pair ID,
order (`reference-first` or `candidate-first`), role and workload seed. Use
separate pins for each pair or change of conditions. `tier` is `median` or
`p95` for 07, `primary` otherwise, with `exploratory-50x` and `exploratory-100x`
also allowed for 01. These identify strata, not computed statistics. Use
`audit_samples` only with the unchanged result of `read_campaign`. Likewise,
`read_odo` takes the checked registry. ODO correction actor and approval are
opaque IDs covered by the independent revision pin. For both kinds of
correction `previous` hashes the exact accepted preceding bytes.

Unknown schema revisions fail closed. Keep originals and obtain a separately
reviewed reader rather than stripping extensions. The campaign pins suite,
assertion, evaluator, adapters, [#31 scenarios](../obcs/scenarios.md), effect
sources, configuration, clock, sampling and price book separately. The
workload manifest covers fixture, license, task, expected effects and cleanup;
arm inventories cover the actual environment and artifacts. Sampling covers
order, track, strata, analysis and stops. Raw and sanitized evidence pins
cover commands, outcomes, omissions, recovery and resource disposition.
Require external resolution before using any of them. These are not grants.

## Units and missingness

These are raw observations, not computed gains. `value` when observed is u64.

| Rows / field | Wire unit | Meaning |
|---|---|---|
| 01, 03 | `bytes` | allocated bytes or sampled proportional set size |
| 02, 06, 09, 11 | `count` | HTTP attempts, interventions, launches or verified outcomes respectively |
| 04, 08 | `cpu_ns`, `instance_ns` | CPU time or per-class resource exposure |
| 05, 07, 13, 14, 16 | `elapsed_ns` | monotonic duration, not a UTC subtraction |
| 10 | `usd_micros` | millionths of USD against the frozen price schedule only; missing cost is unknown |
| 12 | `issues` | last validated size before first verified failure |
| 15 | `per_100_selections`, `per_100_attempts` | retain numerator `value` and denominator `exposure` separately, scale by 100 only for presentation |
| Every sample | `elapsed_ns`, `start_utc_ns`, `end_utc_ns` | unsigned monotonic interval and separate ordered signed i64 UTC epoch ns; no cross-host clock trust |

For **12**, the campaign freezes shape, load, seed and ordered ladder `r1` =
1, 10, 100, 1000, 10000 (`none` elsewhere). Trial keys add size within
arm/run/attempt. Retain each receipt and `pass`, `failure`, `cap`, `saturated`
or `incomplete` verdict. Only consecutive passes from 1 then a first failure
can give an observed bracket. Failure at 100 vs 1000 leaves 10 vs 100 issues.
A skipped rung or ceiling can be recorded without a point. No extrapolation.

For **15**, `events` contains e.g. `{"decision":"d","item":"1","result":"bad-unclaimed"}`.
Count each decision/item once, including `claimed`, `unclaimed` and
`bad-unclaimed`. Two bad among ten unclaimed in 100 selections means 2/100,
not 2/10. For deliveries the pair denotes run/attempt and only `affected`
or `unaffected` applies. Replays add nothing; conflicting results refuse the
record. Within the frozen cohort a receipt pair belongs to one sample key,
including its corrections. Reuse under another attempt or arm gives `receipt`
even when the outer evidence and receipt differ. Zero exposure is `undefined`, not observed zero. `incomplete` retains
partial events. Outside row 15 require empty `events` and `exposure`; outside
12 require empty `trials`.

`unknown`, `censored`, `withheld`, `not-applicable`, `unsupported`, `invalid`,
`incomplete` and `undefined` have empty `value`, never inferred zero. Keep
independent justification with the evidence. Outcomes `completed` and `failed`
may have measurements; `cancelled`, `truncated` and `refused` cannot provide
an observed point. Missing required evidence is a rejection, not a retry.

## Diagnostics and recovery

One audit covers at most 128 ordered inputs for one frozen cell. Retain input
by ordinal outside this boundary. Each row returns the affected endpoint,
record digest (empty over cap), and `accepted` or a reason. Validation coverage
= (unique accepted + explicitly rejected) / presented; empty is undefined.
The seven-input refusal control accounts for 2 accepted + 5 refused, not seven
usable observations. A duplicate is refused without adding exposure. Keep
both sides of a conflict and withhold the disputed result. A local batch
provides neither persistent uniqueness nor independent custody.

| Exact reasons | Gap / repair |
|---|---|
| `batch`, `size` | Over limit; obtain a bounded independent capture, never trim |
| `json`, `noncanonical`, `schema` | Invalid shape/encoding, writer mismatch or unsupported version; recover original bytes |
| `registry`, `endpoint`, `capability`, `cell`, `workload`, `ladder`, `unit` | Unknown or mismatched definition; restore r2 and its cell |
| `freeze`, `id`, `identity`, `stage`, `source`, `profile`, `history`, `baseline`, `candidate`, `environment`, `runtime`, `pin` | Absent, changed or mismatched identity; verify exact inputs or start a new freeze |
| `odo`, `kind`, `evidence`, `authority`, `quota`, `clock` | Missing or invalid source, rights, limits or time; hold for independent evidence |
| `outcome`, `state`, `value`, `bracket`, `verdict`, `exposure`, `rate` | Invalid observation or denominator; retain the original, record gaps explicitly |
| `receipt`, `duplicate`, `conflict`, `correction` | Reuse, disagreement or broken lineage; reconcile against originals before appending |

Never retry a denied effect. Independent capability checks, including #67,
#77 and #78, remain separate. No local record grants campaign or transfer authority.
