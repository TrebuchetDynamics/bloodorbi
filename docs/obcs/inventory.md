# Which A–P requirements still need cases?

Generation Zero · existing ORBI only · [#32](https://github.com/TrebuchetDynamics/bloodorbi/issues/32)
· P2 / O4 proposed **EXTENDED**. The independent [registry](../../obcs/registry.blood)
indexes specifications, not results. `indexed` means at least one current case,
not complete behavior, execution, candidate parity or qualification. A requirement
with only historical links is a **gap**.

## Read a local inventory

After [bootstrap and isolated verification](../verification.md#clean-run), run
`timeout 5 /path/to/build/obcs list N SHA256` in the frozen input directory.
Use `gaps` instead of `list` for uncovered requirements only. Append `--json`
to either command for one `coverage-v1` object with `generation`, `view` and
`rows`. Supply the inventory generation N and the independently recorded
SHA-256 of `inventory-N.json`, **not** a digest discovered from the staging
area. Retain both alongside the report and the exact registry build revision.

Try this synthetic example from the repository root. It adds the existing
[v1 example](scenarios.md) to an explicitly empty inventory. The two pins
below are for these exact fixture bytes only.

```sh
(
set -eu
umask 077
reader=$PWD/build/obcs
example=$(sed -n '/^{"schema":"obcs-v1"/p' docs/obcs/scenarios.md)
trial=$(mktemp -d "$PWD/.orbi/inventory.XXXXXX")
trap 'rm -rf "$trial"' EXIT
cd "$trial"
mkdir packs-1 packs-2
printf '%s' '{"schema":"inventory-v1","generation":1,"prior":"","members":[],"retired":[],"traces":[]}' >inventory-1.json
timeout 5 "$reader" gaps 1 f1a5be20311ac2a2319595d080183bc69c2ce446135be637a0c5e1c35fb160b9
printf '%s' "$example" >packs-2/gate.json
printf '%s' '{"schema":"inventory-v1","generation":2,"prior":"f1a5be20311ac2a2319595d080183bc69c2ce446135be637a0c5e1c35fb160b9","members":[{"name":"gate","generation":2,"bytes":857,"sha256":"79c4853c1311f0fe0104efc65b9c9f3a5b2306e962364b2a436c6953f193b4f0"}],"retired":[],"traces":[{"case_id":"007","trace":"demo"}]}' >inventory-2.json
timeout 5 "$reader" list 2 4ec9f25a753bed5630a744f47f3067913162d35307231381f5a1d34f5e5bf560 --json
)
```

Expect exit 0, first 69 gaps, then 69 rows with one current P2 binding
(`007` revision `1`, study `9007199254740993`, trace `demo`) and 68 gaps.
Read in catalog order, then generation and ASCII case ID within each link
list. `C` is critical, `M` additional mandatory (both Escape Velocity relevant),
`F` future. `intent` is proposed, not approved.
Unsettled mandatory intent stays `UNRESOLVED`; future work starts `DEFERRED`.
Neither priority nor intent overwrites the v1 case's own fields.

**Failure:** a missing `gate.json` gives exit 2, no rows and
`Rejected inventory case=unknown field=missing`. `digest` means bytes do
not match the external pin or a declared digest. `unexpected` means extra
entries; `links` means the link count is not one. Restore the complete set
from independent storage in a fresh directory. Never recalculate a pin to
accept bad data. For `orphan` restore the registered capability; for `revision`
restore the original case or submit the change for independent approval and
advance its revision. Discard scratch output on failure. There is no fallback;
label any separately retained older report **historical**, never current.

## Who owns a gap?

`owner` points to one planning issue, not an assignee, approval or test result.
Use the dedicated pack’s stated output in [#20](https://github.com/TrebuchetDynamics/bloodorbi/issues/20)
(#46–#79), not incidental coverage in another pack. For example, D2 points
to [#52](https://github.com/TrebuchetDynamics/bloodorbi/issues/52).
#35 owns A2 and the first explanation cases with their D1 contrast;
#51 owns the broader D1 graph pack and #71 the L5 visibility pack. O4 and P2
keep their #32 registry links even though #77 and #78 own their respective
characterization cases.

Reserve `unknown` for genuinely unassigned future requirements and resolve
ownership before admission. On reassignment, update the registry and its
[independent check](../../obcs/registry_tests.blood) for future builds only.
Replay a historical report with its recorded registry revision and frozen
inputs; never rewrite its owners.

## Add a characterization pack

1. Choose a stable capability and accountable issue. Add new IDs prospectively
   in a reviewed catalog revision and extend the [independent baseline](../../obcs/registry_tests.blood).
   Preserve every old ID, meaning, build, snapshot and report. Never renumber
   or repurpose a retired ID. The [charter](README.md) requires a separate
   independently reviewed #29 decision for an oracle change, including a
   changed approved meaning. No corrections or exclusions are approved here.
2. Pin the [public source or release profile](profiles.md) separately. Operator
   settings and corrected expectations are unavailable, not empty defaults.
   Derive reference observations independently. Follow the [exact #31 wire
   contract](scenarios.md): stable case, capability, study and revision, synthetic
   state, fixture and actions, causal assertions per mode, permitted variation,
   forbidden effects, deadlines, cleanup, evidence, severity and EV gate. State
   the reference outcome, evidence and reason for reference-only collection
   separately from the expected effects. The A2 controls are synthetic;
   [#35](https://github.com/TrebuchetDynamics/bloodorbi/issues/35) owns observation.
3. Freeze a **complete** new set in `packs-N/`, with `inventory-N.json` beside
   it. Use a stable private 0700 working directory, single-link regular files,
   no symlinks, writers or candidate access. Copy unchanged bytes into new
   independent files. Keep every prior generation intact. The evaluator must
   authorize the new pin against the last accepted pin, outside candidate
   writes. The reader checks a chain, not freshness, approval, protected
   custody, hostile directory races or multi-file atomicity.
4. Validate and retain both views, exact pins and rejection controls before
   submitting for independent review. Keep the original snapshots to reproduce
   past coverage; never infer historical coverage for a new category.

### Inventory v1 bounds and history

Use the field order and canonical Blood JSON spelling above (UTF-8, no extra
whitespace, keys or newline). All arrays are required. SHA-256 values are
lowercase hex over the exact bytes. Counts and generation numbers are unsigned
JSON integers; the *scenario* decimals remain strings. The validated chain runs
from 1 through N, **at most 16 generations**. `prior` is empty only at 1,
otherwise the SHA-256 of the immediately preceding descriptor. Each descriptor
is at most 16,384 bytes. Before reading any manifests, check all declarations:

- **0–16 members per generation, 1–16,384 bytes each, ≤65,536 bytes total**
  (at most 256 members and 1,048,576 manifest bytes across the chain).
  At a limit, stop for a separately reviewed format change; never prune,
  concatenate or truncate. A zero-member set still requires an empty directory.
- Every member declares a unique [v1 token](scenarios.md#wire-contract) `name`,
  matching `generation`, exact `bytes` and `sha256`. The only allowed entries
  in `packs-N/` are those exact `name.json` leaves. Extra entries, even names
  that are not UTF-8, reject the set. Stage only the private input directory:
  Blood lists all directory entries in memory to check membership. Each file
  is independently bounded, checked and read as a nonempty v1 manifest. A
  single error rejects the set.
- Bind each case ID once per generation across **all** packs. No other case
  may inherit its study. Check the #31 comparison rules by case even on file
  moves: same capability and study, no rollback or silent edits, retain mode
  obligations. To stop covering a case, omit it from the new set and list its
  previously active ID once in `retired` (for example `["007"]`). No other
  omission or resurrection is allowed. Its last link is marked `retired` in
  `historical`; retiring the last link restores the gap.
- `traces` links a current `case_id` to a `trace` token, for example an ODO or
  BO10X identifier from [#425](https://github.com/TrebuchetDynamics/bloodorbi/issues/425).
  Duplicate links collapse and sort; they never add cases. Dangling links fail.

### G6 is product independence

Keep **G6 direct Pi runtime** critical. The predecessor's normal Pi path is
reference behavior to characterize, not a product requirement. Under
[#57](https://github.com/TrebuchetDynamics/bloodorbi/issues/57) and
[#405](https://github.com/TrebuchetDynamics/bloodorbi/issues/405), a mandatory,
hidden or fallback Pi path fails independence. Segregated Pi reference or
trial work cannot qualify the product. No engine is selected.

For indexing G6 reserve profile `product-independent`, severity `critical`,
`escape_velocity:true`, classification `INTENTIONALLY INCOMPATIBLE` and `never`
assertions for **both** `pi_runtime` and `orbi_runtime` in every required mode.
Bind those keys to any such invocation, including indirect and fallback use.
These are structural checks, not detection of runtime calls, validation of
fixture meaning, a new approved difference or evidence of a passing candidate.

## Delivery evidence

Run/attempt `e5c0ddf1`, model/cost unknown, frozen base
`6c3d7b8e3f702a124623f23d94c2fefd38229df2`. Matching head and merge trees,
no later change to either prerequisite contract at this base:

- #30 [PR #414](https://github.com/TrebuchetDynamics/bloodorbi/pull/414),
  [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53006918024)
  on `cb2a978e`, [review summary](https://github.com/TrebuchetDynamics/bloodorbi/issues/30#issuecomment-8260830940), merged `3c8afceb`.
- #31 [PR #510](https://github.com/TrebuchetDynamics/bloodorbi/pull/510),
  [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53021001113)
  on `f014d572`, [review](https://github.com/TrebuchetDynamics/bloodorbi/issues/31#issuecomment-8262967079), merged `3d5bd70f`.

Hold dependents. Join the marked Runner PR to the exact tested head,
[native checks](../verification.md), [layout controls](../architecture/README.md#check-this-decision),
negative results and cleanup. Require green independent CI and independent
review on that final SHA, confirmed merge without later reversal and explicit
Generation Zero owner admission. Revalidate changed heads. Closure, a stale
pass or this guide cannot release work.
