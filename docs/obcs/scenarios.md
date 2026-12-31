# Author a frozen OBCS v1 manifest

Generation Zero · existing ORBI only · [#31](https://github.com/TrebuchetDynamics/bloodorbi/issues/31)
· P2 / O4 proposed **EXTENDED**. This independent [Blood reader](../../obcs/main.blood)
checks specifications, not implementations. The [charter and decision register](README.md)
control meaning and approval. No execution, comparator of observations, credit,
parity, promotion or new approved differences.

## Freeze and check

After [bootstrap](../verification.md#clean-run), run `timeout 300 sh scripts/verify-obcs`
from the root. It copies just the suite into a private build workspace, runs
frozen offline checks and native tests without an application package, builds
`build/obcs` and exercises this example. Expect `OBCS reader smoke passed`.
The POSIX driver only stages files, drives the tools and checks process output.

In a private, stable 0700 directory with `umask 077`, freeze the exact authored
bytes as **authored-v1.json** independently of the generated manifest. Use
regular files, no links or concurrent writers. Keep originals, the approved
profile and the prior manifest outside adapter and candidate writes. The reader
uses fixed leaves and bounded no-follow reads. It rejects files with multiple
hard links: editing one name could silently change the other. It does not
establish custody, verify approvals, publish files or protect a hostile parent
directory. Follow the [local evidence decision](../decisions/evidence.md)
for storage. Redirect only to a **new scratch file**, never an input or an
authoritative snapshot.

Synthetic example (one line, **no final newline**). `decision-1` and `trace-7`
are fixture labels, not actual receipts. Here `select` is a synthetic selection
request; the observer records a hold and no claim.

```json
{"schema":"obcs-v1","cases":[{"id":"007","capability":"P2","revision":"1","title":"Hold λ😀","requirement":"No claim without verification","source":"policy-v1","environment":"offline","capabilities":"read only","initial":"closed dependency without delivery","fixture":"hold-v1","study_id":"9007199254740993","actions":["select"],"timeout_ns":"100","evidence":"complete request trace","cleanup":"discard snapshot","classification":"EXTENDED","severity":"critical","escape_velocity":true,"reference":{"outcome":"held","evidence":"trace-7","wall_ns":"-1","reason":"candidate not available"},"profile":"linux","exclusions":[{"mode":"live","decision":"decision-1"}],"modes":[{"id":"cold","allowed":["log"],"assertions":[{"id":"gate","after":"select","effect":"hold","predicate":"once"},{"id":"deny","after":"select","effect":"claim","predicate":"never"}]}]}]}
```

- First registration only: `timeout 5 /path/to/build/obcs register >new.json`.
  Exit 0 prints `First registration; no historical comparison; reference only`
  on stderr. `cmp authored-v1.json new.json` must succeed. Have the evaluator
  retain the validated manifest separately. Never substitute registration for
  a blocked change check.
- Changes: supply the independently frozen last accepted **prior-v1.json** in
  the same format. Run `timeout 5 /path/to/build/obcs compare >checked.json`.
  Both files must validate. Exit 0 reports `Revision check complete; reference only`
  and emits the exact new manifest, not a verdict. Added cases have no history.
  Retain every prior case, capability and study binding. At equal revision the
  entire encoded case must be identical, including order, modes, predicates,
  reference and exclusions. Increase the revision for any edit; never roll back.
  A previously listed mode must remain required or explicitly excluded.
- Rejection: exit 2, no manifest. `Rejected prior-v1.json case=unknown field=unknown`
  means restore the independent input, not reconstruct it from the proposal.
  `Rejected authored-v1.json case=007 field=revision` after changing the
  requirement means restore the original or obtain separate review and advance
  the revision. For a linked file, restore separate single-link snapshots from
  trusted storage. Missing, unreadable, oversized, partial or undecodable input
  cannot identify a case reliably. Diagnostics use only fixed sources, safe IDs
  and field names, never the invalid body. Discard scratch output on any failure.

## Wire contract

The v1 writer is pinned Blood 0.0.28 `std.json.encode` over the declared
[structs in field order](../../obcs/main.blood). Both inputs use that spelling.
One UTF-8 object, **1–16,384 bytes total per file**, including all syntax and
escapes. The read cap precedes decoding. Check fields before encoding and the
encoded length and exact bytes afterward. No normalization, defaults, extra or
duplicate keys, alternate escapes, surrogate repair, whitespace changes, second
value or trailing bytes. Literal U+FFFD is data. Change schema version for a
writer or layout change. Every member shown above is required at every level.

- `schema` is `obcs-v1`. `cases` is nonempty. All arrays preserve order and
  are bounded by the enclosing file limit, with no separate count limit.
- **Tokens:** 1–64 ASCII bytes `[A-Za-z0-9_-]`, case-sensitive and opaque.
  Case `id` is unique across the manifest (`007` is not `7`). `capability`
  can span cases. `fixture` names a pinned synthetic fixture; `profile` names
  the evaluator's frozen selection. None of these identities depend on an
  engine, worker, delivery or run. Action, mode, decision, assertion and effect
  names are also tokens, not expressions or paths.
- **Text:** 1–512 decoded UTF-8 bytes each, nonblank (at most 3,074 encoded
  bytes including quotes with six-byte escapes). Supply `title`, `requirement`,
  pinned `source`, `environment`, granted `capabilities`, synthetic `initial`
  state, required `evidence` including completeness, and `cleanup`. The
  separate `reference` records observed `outcome`, supporting `evidence` and
  `reason` for reference-only collection as text, plus `wall_ns`. No value
  here sets the expected outcome. Never treat a reference defect as the oracle.
- **Decimal strings only:** ASCII base ten, at most 20 bytes excluding quotes.
  Zero is `0`; no leading zeros, plus, negative zero, fraction, exponent or
  floating-point conversion. `study_id` is a unique unitless u64, 0 through
  18446744073709551615. `revision` (unitless case counter) and `timeout_ns`
  (elapsed monotonic nanoseconds for each mode) are u64, 1 through that maximum.
  `wall_ns` is signed i64 UTC epoch nanoseconds, −9223372036854775808 through
  9223372036854775807, minus only for negatives. Wall time is not a deadline.
- `classification` is exactly one of `PRESERVED`, `CORRECTED`, `EXTENDED`,
  `INTENTIONALLY INCOMPATIBLE`, `DEFERRED`, `UNSUPPORTED`, `UNRESOLVED`.
  `severity` is `critical`, `major` or `minor`; `escape_velocity` is a JSON
  boolean marking a mandatory case when true. None is an execution result.
  No satisfaction field exists. Unsupported, deferred, unresolved or unobserved
  mandatory work blocks qualification; no partial critical cases.

## Make effects measurable

Freeze a nonempty ordered `actions` list of unique fixture action keys. Bind
these keys and the external effect vocabulary in the pinned fixture to precise
inputs and observable trace records (actor, operation, target and payload).
Keep distinct causal occurrences distinguishable. Author the expected effects
independently of the reference. The reader validates bindings within the
manifest, not the external evidence or the meaning of a fixture.

Each case's profile partitions named modes into nonempty required `modes`
and `exclusions` (possibly empty). Mode IDs cannot repeat across either list.
Every exclusion names a mode and an independent register `decision` ID.
Verify the receipt separately **before execution**; a token is not approval.
Retain superseded records. No running adapter may select a subset.

Each required mode has an explicit `allowed` list of incidental effect keys
(possibly empty) and nonempty `assertions`. The frozen key is case ID,
revision, mode ID and assertion ID. Reusing an assertion name in a different
mode is valid. Every assertion names an `after` action and a literal `effect`.
`once` requires exactly one matching effect in the complete trace, causally
after that action. `never` forbids the effect throughout the trace, including
before its named trigger or if later undone. Require both predicates per mode.
Allow at most one occurrence of each declared incidental key; no undeclared
effects. Each effect can appear only once across those lists in a mode.
An incomplete trace cannot prove absence. No candidate expressions or code
are evaluated. Oracle edits still require the charter's independent decision.

## Delivery gate

Run/attempt `db827324`, frozen base `3bb223e84fa2865b4b54d9c5818bc23563cffda9`,
model/cost unknown. Verified prerequisite merges at this base (matching head
and merge trees, no later reversal of either contract):

- #23 [PR #353](https://github.com/TrebuchetDynamics/bloodorbi/pull/353),
  [green check](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52995668493)
  on `1c47fde5`, [review summary](https://github.com/TrebuchetDynamics/bloodorbi/issues/23#issuecomment-8259112790), merged `415f8129`.
- #29 [PR #404](https://github.com/TrebuchetDynamics/bloodorbi/pull/404),
  [green check](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53004712703)
  on `e81110b8`, [review summary](https://github.com/TrebuchetDynamics/bloodorbi/issues/29#issuecomment-8260613694), merged `e919eb90`.

Hold dependents. Join the marked Runner PR and final tested SHA to the
[native checks](../verification.md), [inventory](../architecture/README.md#check-this-decision),
focused results, negative controls and cleanup. Require green independent
[PR-head CI](../../.github/workflows/toolchain.yml), independent review of that
same head, confirmed merge, no reversal and explicit owner admission. Repeat
on head changes. Neither closure nor a local result releases work.
