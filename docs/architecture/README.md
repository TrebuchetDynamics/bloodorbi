# Native ownership and trust boundaries

**Decision 1 · [amended 2027-01-01](../decisions/engine.md) · Generation Zero.**
Build one native Blood application. Its scheduler coordinates a delivery;
it does not run the engine, the code under test or the qualification oracle
in its address space. Only the current owner may dispatch; existing ORBI alone
delivers live changes. A candidate gets an isolated rehearsal with fixtures,
never the stable controller's checkout, state, credentials, sockets or
dispatch rights.

## Where to put a change

**Current CLI (#84):** the standalone [package](../../bloodorbi/package.blood)
has entry `bloodorbi.main`, Env, Fs and Stdio only, and
[no dependencies](../../bloodorbi/package.lock).
[main.blood](../../bloodorbi/main.blood) handles usage, version, doctor and
errors; [main_tests.blood](../../bloodorbi/main_tests.blood) tests them.
Doctor uses Fs only for Git metadata. The capability itself is broader:
check actual process effects, not just the declaration. The separate
[process](../../compat/process/package.blood) and [data](../../compat/data/package.blood)
probes grant nothing to this package.

**#419:** `execution.blood` records synthetic
v1 observations in memory. Its `execution_tests.blood` replays
exercise the normalization seam in `docs/verification.md`.
There is no live caller, engine connection or evaluator dependency.

**Planned:** each application owner below names a `bloodorbi/<owner>.blood`
file in namespace `bloodorbi`, not another package or service. Keep the CLI
in `main`. Add files only with behavior. Blood 0.0.28 groups files by package;
these are review boundaries, not access controls. Calls are directed from the
first column to the second, including requests across process boundaries.
Returns carry data, not callbacks or grants. `none` means no dependency on
another row. Even `main` → `scheduling` is future work.

```text
main -> scheduling
scheduling -> domain policy workspace persistence verification github execution blooddive succession
execution -> domain adapter
policy workspace persistence verification github blooddive succession -> domain
domain adapter obcs -> none

adapter: scripted fake | reference | experimental | qualification | approved production
worker (capacity) --current assignment lease--> supervised scope (engine + helpers)
```

Read grouped names on the left as separate callers. `adapter` is one external
peer per role, not an import. `obcs` is an independent observer, not a service
the application can invoke. Neither has a return path into controller code.

| Owner | May call | Inbound data → owned result |
| --- | --- | --- |
| main | scheduling | CLI arguments → typed request; render a receipt or diagnostic and exit status. |
| scheduling | domain policy workspace persistence verification github execution blooddive succession | Discover eligible work, reserve capacity, allocate budgets, order effects and decide the terminal delivery result. |
| domain | none | IDs, prior state and event → validated transition or invariant error; no I/O. |
| policy | domain | Authenticated operator rules, actor, action, target, revision and current grants → scoped allow or deny with reason. |
| workspace | domain | Authorized base and attempt → disposable worktree and owned process scope; return head, diff, teardown and residuals. |
| persistence | domain | Expected generation, transition and evidence → atomic local commit or conflict; sole schema and migration owner. |
| verification | domain | Frozen acceptance, exact head, independent test, visual, CI and review receipts → matching evidence or named gaps, not a merge. |
| github | domain | Scoped read or authorized write for pinned repository, PR and head → remote facts, effect receipt or refusal; never choose what to publish. |
| execution | domain adapter | Admit only a pinned, permitted binding for the assigned role; exchange bounded requests and validate replies against the contract. |
| adapter | none | Translate one request for an isolated engine → inert patch, findings or stop reason, never final success. |
| blooddive | domain | Named sandbox, fresh context and separately approved observe/input request → BloodDive frame reference or input receipt, never permission. |
| succession | domain | Candidate digest and external qualification receipt → check identity and report readiness or hold; cannot promote. |
| obcs | none | Frozen fixtures, candidate executable and independently observed effects → external qualification record. |

An **engine** runs a session and its tools. A **model** supplies inference,
not permissions. The last diagram line shows ownership, not a call. A **worker**
is schedulable capacity. Its current **assignment lease** binds one scoped
grant to a role and attempt. Charge every helper to the **process scope**
that runs it. After verified teardown the same worker can supervise another
session while the delivery retains its evidence and workspace. See the
[execution contract, capabilities and replay](execution.md#operation-contract).
At the same `execution` edge:

- A scripted fake returns a fixture without inference. A reference adapter
  exposes a pinned baseline; an experimental adapter stays in its own trial.
- Given one eligible qualification engine, admit just its frozen trial profile
  against synthetic inputs. With a mismatched pin or missing isolation proof,
  refuse before spawn and record why. Do not try another backend.
- Only a separately approved production adapter could serve production work.
  None is approved. These are alternative bindings, not five required builds.
  Scheduling cannot import provider code; adapters cannot call `github`.

**Independent evaluator.** The sibling
[package](../../obcs/package.blood) has its own entry `bloodorbi.obcs.main`,
Env, Fs and Stdio only, and [no dependencies](../../obcs/package.lock).
[main.blood](../../obcs/main.blood) reads [v1 scenarios](../obcs/scenarios.md);
[main_tests.blood](../../obcs/main_tests.blood) checks the wire contract.
[registry.blood](../../obcs/registry.blood) indexes the [local inventory](../obcs/inventory.md);
[registry_tests.blood](../../obcs/registry_tests.blood) checks coverage and history.
[results.blood](../../obcs/results.blood) records independent synthetic
[attempt outcomes](../obcs/results.md); [results_tests.blood](../../obcs/results_tests.blood)
exercises the ledger without an adapter. [fixtures.blood](../../obcs/fixtures.blood)
allocates [offline roots](../obcs/results.md#offline-fixture-boundary) and
records synthetic teardown; [fixtures_tests.blood](../../obcs/fixtures_tests.blood)
checks custody, refusals and the independent mock census. [traces.blood](../../obcs/traces.blood)
compares [scoped causal observations](../obcs/results.md#compare-synthetic-traces);
[traces_tests.blood](../../obcs/traces_tests.blood) replays synthetic arms only.
`controls_tests.blood` checks both interfaces against independent synthetic
expectations without running either program. `integrity_tests.blood` replays
H3 detector edits against frozen controls; `retention_tests.blood` checks F3
interruption and retention. `installation_tests.blood` holds the offline
A1–A4 cases, including the #5 launch versus mapping-gap controls.
`dependency_tests.blood` compares synthetic D1 and D3 dependency traces;
`admission_tests.blood` covers E1 and E2 admission.
[manifest.blood](../../obcs/manifest.blood)
validates [BEQP identities](../obcs/manifest.md); [manifest_tests.blood](../../obcs/manifest_tests.blood)
uses synthetic custody only. [measurement.blood](../../obcs/measurement.blood)
checks [BO10X records](../research/measurement-format.md);
[measurement_tests.blood](../../obcs/measurement_tests.blood) replays the
local registry index and synthetic baseline and campaign.
[benchmark.blood](../../obcs/benchmark.blood) separates [per-key eligibility and observed comparisons](../research/benchmark-integrity.md)
from ordered intake; [benchmark_tests.blood](../../obcs/benchmark_tests.blood)
mutates local inventories, reports and observer captures. The suite must build without `bloodorbi/`
present. Live evaluation remains planned.
Exchange versioned public data and
invoke the artifact as a black box in isolation. Neither build links the
other, even for domain types or expected results. An independent evaluator
controls the [frozen suite, scoring and evidence](../obcs/reference-testing.md)
outside candidate writes. Neither implementer nor reviewer can edit
qualification. A review fix changes the head and invalidates prior receipts.
Only independent Escape Velocity qualification of the exact bytes **and**
separate explicit operator authorization can permit transfer. No handover here.

## Where calls stop

Before authorizing work, check the [threat model and minimum execution matrix](threat-model.md).
Refuse the real profile if any required boundary lacks independent evidence.

Use direct typed calls for trusted orchestration, pure decisions, receipt
checks and private local storage. This keeps a single transaction owner and
avoids distributed state. A bad in-process dependency shares memory and
ambient privileges, so a function signature cannot contain hostile code.
Pay the extra serialization, supervision and cleanup cost at these edges:

- Run the application's GitHub adapter in a separate process with only the
  credential needed for the operation. Accept the authorized operation and
  target, not arbitrary commands. Recheck authority, cancellation fence and
  head before each effect. In rehearsal
  substitute a scripted peer with no route to the live service.
- The workspace owner creates disposable scopes for engine roles,
  repository builds/tests and the graphical application. The controller,
  not the engine, supervises their lifetimes. Mount only assigned inputs
  and scratch; allowlist descriptors and environment. No inherited credentials,
  host desktop, ambient network or control handles. Treat patches, logs, issue
  text, pixels and model verdicts as untrusted. No Pi dependency, bridge or
  fallback in the candidate. Only the scheduler can request the next effect.
- Isolate the BloodDive driver from the engine. Bind observation, input and
  image export to separate grants for the named virtual display, role and
  attempt. A screenshot cannot authorize a click. Require fresh observations
  and independent application readback; never replay uncertain input.

**Unsupported:** real dispatch, privileged integration, independent graphical
verification, durable SQLite operation and qualification. A process group
[left a live descendant](../decisions/subprocess.md); [Bubblewrap](https://github.com/containers/bubblewrap/blob/10041dc38b56305317862a0f69d61f8f2113f774/README.md#L41-L60)
provides mechanisms, not a policy. Require proven whole-scope containment,
reaping and [visual isolation](../research/predecessor-visual.md) before
launch. If Blood lacks a required capability, stop and open a separate bounded
investigation with a pinned minimal probe and negative control. No implicit
FFI, second runtime or weaker execution path.

## State, authority and evidence

**Observed reference** at ORBI `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`:
[Git ancestry](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/run_state.py#L47-L64),
[local JSON replacement](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/run_state.py#L273-L282)
and [GitHub records](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/security.mdx#L13-L33)
without a global transaction. The session guard isn't a sandbox. A missing
[check-read permission](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/check_permission.py#L1-L25)
blocks progress rather than counting as green.

**Proposed K1 / M1 EXTENDED**, not a pass or oracle change:

- Persistence alone opens local SQLite. First verify interoperability with
  pinned Blood, including contention, rollback and abrupt termination. Commit
  schema changes with their version, and each guarded state transition with
  its ordered evidence and pending effect, in transactions. Kill before and
  after commit and reopen: require either the complete old or complete new
  version, no partial migration or missing committed evidence. Git and remote
  writes are outside SQLite. Reconcile pending intent against observed effects
  before retry; quarantine ambiguity. The [early JSON snapshot](../decisions/evidence.md)
  is not a journal or proof of this contract.
- Policy defaults to deny. Bind approval to actor, repository, operation,
  attempt, target/head and lifetime. Reject stale or mismatched grants. On a
  refused check read, report `checks_permission_missing`, stop publication
  and ask the owner to approve access. Recheck the same read and current head;
  never switch identities or infer approval from a comment.
- Proposed **v1** boundary result: require version, issue, generation, run,
  attempt, base, head when known, operation, producer, sequence and either a
  typed result or stable error code with phase, cause and recovery action.
  Preserve sanitized evidence references and digests, command, exit/signal,
  limits, truncation and cleanup status. Bound bytes before decoding; reject
  unknown versions, malformed or mismatched replies and late results. Record
  rejection locally. No secrets or raw frames in public evidence. Change the
  version for incompatible changes; never parse prose as authority.

## Two deliveries on the same graph

**Paper examples, scripted peers only.** The operator sets the mission and
approval policy. Follow the [worker authority order](../../AGENTS.md): trusted
policy and grants, authenticated assignment within them, frozen repository
rules, then untrusted data with no authority. Agents analyze and propose.
Native Blood decides. Both paths show scheduler calls; omit repeated domain
checks, grant rechecks at use and journal writes around every effect.

| Path | Calls from scheduling | Observable result |
| --- | --- | --- |
| Minimal | policy persistence policy workspace execution workspace verification policy github policy workspace execution workspace verification policy github persistence | Checked head, independent review, conditional merge and confirmed cleanup. |
| Delegated | policy persistence policy workspace execution workspace policy persistence policy workspace execution policy blooddive policy blooddive workspace verification policy github policy workspace execution workspace verification policy github persistence | Same guarantees plus a separately authorized Save and independent readback. |

1. **Discover and reserve.** On a bounded scan or event, scheduling reads the
   approved backlog via the authorized GitHub peer, checks dependencies,
   ownership, capacity and remaining limits, then records a reservation or
   refusal. No model poll. The table starts at the eligibility decision.
2. **Optional reasoning.** For a form defect, grant a planning manager a
   separate read-only scope, collect its proposal and close the scope. Its
   request to skip checks and publish directly reaches `policy`: no matching operation or
   role grant. Record denial, no spawn or write for that request. A proposal
   to implement the fix goes through the same permit check as the minimal
   path. Only a fresh operator grant matching actor, role, repository, epoch,
   attempt, base, action, limits and expiry permits the bounded implementation.
   The manager cannot confer it. Remove the manager and the same grant works.
3. **Implement.** Isolate the base, collect a bounded patch through `execution`
   and independently reconstruct H. In the graphical case reproduce on the
   base and test H in fresh sandboxes. The two BloodDive calls stand for
   separately permitted observation and input. Refuse input on a capture-only
   grant. Require one Save event, a settled frame and independent stored-value
   readback. Close scopes, prove cleanup and run deterministic checks in fresh
   scopes against frozen expectations.
4. **Deliver.** Require matching check receipts before authorizing the PR.
   Give an independent reviewer a fresh scope on H via the same contract.
   Reap it. Verification requires independent replay, direct review and green
   trusted CI for H. An engine success, missing receipt or green earlier head
   cannot substitute. A fix restarts checks and review. With fresh approval
   request merge conditional on H, confirm landing, then commit success.

**Cancelled during Save (instead of delivery).** On authenticated cancellation,
persist a fence against further work first. Stop new input and publication,
invalidate late engine results, release held input and close capture.
Drain bounded output, terminate the whole owned scope
with bounded grace and reap. Record `cancelled` and free the slot only
after proving no residuals. If cleanup is uncertain, record
`cleanup_unconfirmed`, quarantine the slot and require operator
reconciliation. Never retry Save to find out whether it landed.

**Provider loss on either path.** Fence the affected role and apply the same
bounded teardown. Blood can still discover work, check existing artifacts,
reconcile state and receipts, report blocks and serve independent eligible
work. Preserve failed attempts and unknown usage. Hold missing implementation
or review; resume only under a fresh permit and remaining budget after
reconciliation. No silent provider switch or publication on incomplete proof.

## Check this decision

Run the [native clean run](../verification.md#clean-run) and the following
block from the root. For just the **offline quick-start link and anchor check**
run `timeout 60 scripts/blood run --offline docs/architecture/check.blood`
after bootstrap. The [Blood check](check.blood) compares the diagram, edges
and both routes. It checks the execution v1 rights table (4 bindings), 21
operation pairs and 27 capability rows. Neutral inputs, positive traces and
refusals use prose, not mixed-case, dotted or underscore-separated wire
identifiers. The neutral result `cleanup_unconfirmed` is allowed. The check
also validates local inline links (including simple level-two anchors) in the quick
start, this guide, the amendment and the execution contract. It does not fetch
HTTPS links, parse arbitrary Markdown or prove containment. Shell drives the
pinned launcher and checks Git's package inventory in disposable copies.
Update the inventory deliberately when implementing an owner.

```sh
(
set -eu
doc=docs/architecture/README.md
grep -Fq "($doc)" AGENTS.md
grep -Fxq '    entry: "bloodorbi.main"' bloodorbi/package.blood
grep -Fxq '    caps: [.Env, .Fs, .Stdio]' bloodorbi/package.blood
grep -Fxq 'namespace bloodorbi' bloodorbi/main.blood
grep -Fxq '  deps: []' bloodorbi/package.lock
grep -Fxq '    entry: "bloodorbi.obcs.main"' obcs/package.blood
grep -Fxq '    caps: [.Env, .Fs, .Stdio]' obcs/package.blood
grep -Fxq 'namespace bloodorbi.obcs' obcs/main.blood
grep -Fxq '  deps: []' obcs/package.lock
inventory() {
  files=$(git ls-files -- bloodorbi obcs) || return 1
  extra=$(git ls-files --others -- bloodorbi obcs) || return 1
  test -z "$extra" && test "$files" = 'bloodorbi/execution.blood
bloodorbi/execution_tests.blood
bloodorbi/main.blood
bloodorbi/main_tests.blood
bloodorbi/package.blood
bloodorbi/package.lock
obcs/admission_tests.blood
obcs/baseline-v1.json
obcs/benchmark.blood
obcs/benchmark_tests.blood
obcs/campaign-v1.json
obcs/controls_tests.blood
obcs/dependency_tests.blood
obcs/fixtures.blood
obcs/fixtures_tests.blood
obcs/installation_tests.blood
obcs/integrity_tests.blood
obcs/main.blood
obcs/main_tests.blood
obcs/manifest.blood
obcs/manifest_tests.blood
obcs/measurement.blood
obcs/measurement_tests.blood
obcs/package.blood
obcs/package.lock
obcs/registry-v2.json
obcs/registry.blood
obcs/registry_tests.blood
obcs/results.blood
obcs/results_tests.blood
obcs/retention_tests.blood
obcs/traces.blood
obcs/traces_tests.blood' || { echo 'Recheck the package inventory'; return 1; }
}
inventory
timeout 60 scripts/blood run --offline docs/architecture/check.blood
mkdir -p .orbi
trial=$(mktemp -d .orbi/boundary.XXXXXX)
trap 'rm -rf "$trial"' EXIT
cp -R bloodorbi obcs "$trial/"
(
  cd "$trial"
  git init -q
  git add bloodorbi obcs
  inventory
  for file in obcs/admission_tests.blood obcs/benchmark.blood obcs/benchmark_tests.blood obcs/controls_tests.blood obcs/dependency_tests.blood obcs/fixtures.blood obcs/fixtures_tests.blood obcs/results.blood obcs/manifest.blood obcs/manifest_tests.blood obcs/traces.blood obcs/traces_tests.blood \
      obcs/installation_tests.blood obcs/integrity_tests.blood obcs/retention_tests.blood obcs/measurement.blood obcs/measurement_tests.blood obcs/baseline-v1.json obcs/campaign-v1.json obcs/registry-v2.json; do
    mv "$file" held
    git add -u obcs
    if inventory; then echo 'False pass'; exit 1; else test "$?" = 1; fi
    mv held "$file"
    git add "$file"
    inventory
  done
  for package in bloodorbi obcs; do
    touch "$package/unlisted.blood"
    if inventory; then echo 'False pass'; exit 1; else test "$?" = 1; fi
    rm "$package/unlisted.blood"
  done
)
echo 'Layout and both routes checked'
)
```

Expect exit 0 and `Layout and both routes checked`. Require 22
`Recheck the package inventory` refusals (20 missing files from the loop
above, extra application or suite file). Blood requires ten named
rejections on in-memory copies: diagram alone, provider in scheduling,
reversed verification, adapter publication and callback, lost policy,
unapproved input, missing verification, broken file and broken anchor.
Execution v1 adds seven more rejections: missing cancel, `OpenCodeEvent` or
`agent_end` in the observe result, `PiPrintEvent` in its prerequisite,
`session.execution.succeeded` in its refusal, production authority replacing
the experimental grant and an indented extra row granting production.
A mismatch or bad original stops the check. Restore the required edge, permit
step, neutral wording, exact rights table or link target, not the bad example. Run
`timeout 300 sh scripts/verify-obcs` separately as in the native clean run;
expect `OBCS reader smoke passed`, `OBCS inventory smoke passed` and
`BEQP replay smoke passed` followed by `OBCS offline fixture smoke passed`. Run `timeout 10 sh docs/architecture/threat-model.sh`
for the separate execution matrix and denial traces.

### Delivery and admission

[Prerequisite PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80)
for #5: [green CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490)
on `4e6dea333b39bea7654d7b335fc2a646565405dd`,
[review passed](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
same tree merged as `e29927a9f406f00952830ddcc90210de0c01b4cd`.
This #17 comparison ended at `415f81293a18ebd71ca0e5e069a8a4b289626c17`;
no intervening change to package, pin, scripts or native contract then.
The [PR-head job](../../.github/workflows/toolchain.yml) includes native
and compatibility checks, not the architecture check.

**Hold dependents.** Join [#17](https://github.com/TrebuchetDynamics/bloodorbi/issues/17)
run/attempt `db800bc5` (model/cost unknown) to the marked Runner PR and its
[delivery evidence](../research/construction.md). Require the actual final
head, focused results including negative controls and cleanup, green
independent CI and independent review on that SHA, confirmed merge and no
later reversal. Revalidate changed heads. Only the existing owner can open
a slot. Neither this decision, issue closure nor a superseded pass releases
work. Preserve unrelated behavior; changes affecting the oracle require a
separate independently reviewed decision.
