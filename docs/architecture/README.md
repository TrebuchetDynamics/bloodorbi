# Native ownership and trust boundaries

**Decision 1 · Generation Zero · existing ORBI only.** Build one native Blood
application. Its scheduler coordinates one delivery; it does not run the
engine, the code under test or the qualification oracle in its address space.
Existing ORBI alone dispatches and delivers live changes. A candidate gets an
isolated rehearsal with fixtures, never the stable controller's checkout,
state, credentials, sockets or dispatch rights.

## Where to put a change

**Available at `415f81293a18ebd71ca0e5e069a8a4b289626c17`:** the standalone
[package](../../bloodorbi/package.blood) has entry `bloodorbi.main`, Env and
Stdio only, and [no dependencies](../../bloodorbi/package.lock).
[main.blood](../../bloodorbi/main.blood) handles usage, version and errors;
[main_tests.blood](../../bloodorbi/main_tests.blood) tests them. The separate
[process](../../compat/process/package.blood) and [data](../../compat/data/package.blood)
probes grant nothing to this package.

**Planned:** each application owner below names a `bloodorbi/<owner>.blood`
file in namespace `bloodorbi`, not another package or service. Keep the CLI
in `main`. Add files only with behavior. Blood 0.0.28 groups files by package;
these are review boundaries, not access controls. Calls are directed from the
first column to the second, including requests across process boundaries.
Returns carry data, not callbacks or grants. `none` means no dependency on
another row. Even `main` → `scheduling` is future work.

| Owner | May call | Inbound data → owned result |
| --- | --- | --- |
| main | scheduling | CLI arguments → typed request; render a receipt or diagnostic and exit status. |
| scheduling | domain policy workspace persistence verification github opencode blooddive succession | Approved issue, base, attempt and cancellation events → reserve a slot, order effects and decide the terminal delivery result. |
| domain | none | IDs, prior state and event → validated transition or invariant error; no I/O. |
| policy | domain | Authenticated operator rules, actor, action, target, revision and current grants → scoped allow or deny with reason. |
| workspace | domain | Authorized base and attempt → disposable worktree and owned process scope; return head, diff, teardown and residuals. |
| persistence | domain | Expected generation, transition and evidence → atomic local commit or conflict; sole schema and migration owner. |
| verification | domain | Frozen acceptance, exact head, independent test, visual, CI and review receipts → matching evidence or named gaps, not a merge. |
| github | domain | Scoped read or authorized write for pinned repository, PR and head → remote facts, effect receipt or refusal; never choose what to publish. |
| opencode | domain | Bounded role brief and isolated workspace → OpenCode patch proposal, findings or stop reason, never final success. |
| blooddive | domain | Named sandbox, fresh context and separately approved observe/input request → BloodDive frame reference or input receipt, never permission. |
| succession | domain | Candidate digest and external qualification receipt → check identity and report readiness or hold; cannot promote. |
| obcs | none | Frozen fixtures, candidate executable and independently observed effects → external qualification record. |

**Exception: `obcs` is outside the application.** The sibling
[package](../../obcs/package.blood) has its own entry `bloodorbi.obcs.main`,
Env, Fs and Stdio only, and [no dependencies](../../obcs/package.lock).
[main.blood](../../obcs/main.blood) reads [v1 scenarios](../obcs/scenarios.md);
[main_tests.blood](../../obcs/main_tests.blood) checks the wire contract.
[registry.blood](../../obcs/registry.blood) indexes the [local inventory](../obcs/inventory.md);
[registry_tests.blood](../../obcs/registry_tests.blood) checks coverage and history.
[results.blood](../../obcs/results.blood) records independent synthetic
[attempt outcomes](../obcs/results.md); [results_tests.blood](../../obcs/results_tests.blood)
exercises the ledger without an adapter. [manifest.blood](../../obcs/manifest.blood)
validates [BEQP identities](../obcs/manifest.md); [manifest_tests.blood](../../obcs/manifest_tests.blood)
uses synthetic custody only. The suite must build without `bloodorbi/`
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
- The workspace owner creates disposable scopes for OpenCode roles,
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

## Two graphical deliveries on paper

These are **design cases**, not commands or observed runs. The scheduler
receives an approved form-fix request through `main`. The calls below show
major steps in order, omitting repeated policy checks, domain validation and
transactional recording around each effect. The GitHub peer is simulated.

| Path | Calls from scheduling | Observable result |
| --- | --- | --- |
| Delivered | policy persistence workspace opencode policy blooddive workspace policy github verification policy github persistence | Confirmed merge of the tested head, clean scope and durable delivery receipt. |
| Cancelled | policy persistence workspace opencode policy blooddive persistence blooddive workspace persistence | Cancellation recorded, input released, scope empty, no publication or success. |

1. **Shared start.** Check scope, reserve the attempt, isolate the base and
   obtain a patch. Pin head H. With separate capture and input approval,
   reproduce the bug on the base and exercise Save on H in fresh sandboxes.
2. **Delivered.** Observe one Save event, a settled frame and the expected
   stored value independently. Close the scopes and prove cleanup. Authorize
   opening the PR; collect independent replay, review and green CI for H. Verification
   rejects missing or stale evidence. With fresh policy approval, request
   merge conditional on H, confirm landing, then commit and report success.
3. **Cancelled during Save.** On authenticated cancellation, persist a fence
   against further work first. Stop new input and publication, invalidate
   late engine results, release held input
   and close capture. Drain bounded output, terminate the whole owned scope
   with bounded grace and reap. Record `cancelled` and free the slot only
   after proving no residuals. If cleanup is uncertain, record
   `cleanup_unconfirmed`, quarantine the slot and require operator
   reconciliation. Never retry Save to find out whether it landed.

## Check this decision

Run the [native clean run](../verification.md#clean-run) and the following
block from the root. This offline shell check compares Markdown with the
exact package inventory, allowed call directions and both example routes.
It checks layout, not Blood semantics or containment. Update the inventory
deliberately when implementing an owner. The separate reader check stages
only `obcs/` in a disposable workspace and uses the pinned launcher.

```sh
(
set -eu
doc=docs/architecture/README.md
grep -Fq "($doc)" AGENTS.md
grep -Fxq '    entry: "bloodorbi.main"' bloodorbi/package.blood
grep -Fxq '    caps: [.Env, .Stdio]' bloodorbi/package.blood
grep -Fxq 'namespace bloodorbi' bloodorbi/main.blood
grep -Fxq '  deps: []' bloodorbi/package.lock
grep -Fxq '    entry: "bloodorbi.obcs.main"' obcs/package.blood
grep -Fxq '    caps: [.Env, .Fs, .Stdio]' obcs/package.blood
grep -Fxq 'namespace bloodorbi.obcs' obcs/main.blood
grep -Fxq '  deps: []' obcs/package.lock
inventory() {
  files=$(git ls-files -- bloodorbi obcs) || return 1
  extra=$(git ls-files --others -- bloodorbi obcs) || return 1
  test -z "$extra" && test "$files" = 'bloodorbi/main.blood
bloodorbi/main_tests.blood
bloodorbi/package.blood
bloodorbi/package.lock
obcs/main.blood
obcs/main_tests.blood
obcs/manifest.blood
obcs/manifest_tests.blood
obcs/package.blood
obcs/package.lock
obcs/registry.blood
obcs/registry_tests.blood
obcs/results.blood
obcs/results_tests.blood' || { echo 'Recheck the package inventory'; return 1; }
}
inventory
check() {
  awk -F ' *[|] *' '
    function reject(reason) { print "Rejected:", reason; bad=1; exit 1 }
    BEGIN {
      calls["main"]="scheduling"
      calls["scheduling"]="domain policy workspace persistence verification github opencode blooddive succession"
      n=split(calls["scheduling"], names, " ")
      for (i=1; i<=n; i++) calls[names[i]]="domain"
      calls["domain"]=calls["obcs"]="none"
      start="policy persistence workspace opencode policy blooddive "
      calls["Delivered"]=start "workspace policy github verification policy github persistence"
      calls["Cancelled"]=start "persistence blooddive workspace persistence"
    }
    /^\| / && $2 !~ /^(-|Owner$|Path$)/ {
      if (NF!=5 || !$4 || seen[$2]++) reject($2)
      if (!($2 in calls) || $3!=calls[$2]) reject($2 " -> " $3)
    }
    END {
      if (bad) exit 1
      for (owner in calls) if (!seen[owner]) reject("missing " owner)
    }
  ' "$1"
}
check "$doc"
mkdir -p .orbi
trial=$(mktemp -d .orbi/boundary.XXXXXX)
trap 'rm -rf "$trial"' EXIT
cp -R bloodorbi obcs "$trial/"
(
  cd "$trial"
  git init -q
  git add bloodorbi obcs
  inventory
  for file in obcs/results.blood obcs/manifest.blood obcs/manifest_tests.blood; do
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
bad=$trial/changed
for mutation in 's/^| opencode | domain |/| opencode | scheduling |/' '/^| policy |/d'; do
  sed "$mutation" "$doc" >"$bad"
  if check "$bad"; then echo 'False pass'; exit 1; else test "$?" = 1; fi
done
echo 'Layout and both routes checked'
)
```

Expect exit 0 including five `Recheck the package inventory` messages
(missing ledger, validator or validator tests, extra application file, extra suite file),
`Rejected: opencode -> scheduling` and `Rejected: missing policy` (each
modified copy fails with status 1 and is discarded). Run
`timeout 300 sh scripts/verify-obcs` separately as in the native clean run;
expect `OBCS reader smoke passed`, `OBCS inventory smoke passed` and
`BEQP replay smoke passed`.
For a real rejection, remove the reverse call or restore the missing owner;
do not grant the engine control to make a diagram pass.

### Delivery and admission

[Prerequisite PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80)
for #5: [green CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490)
on `4e6dea333b39bea7654d7b335fc2a646565405dd`,
[review passed](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
same tree merged as `e29927a9f406f00952830ddcc90210de0c01b4cd`.
Verified ancestry through the frozen base above; no intervening change to
package, pin, scripts or native contract. The [PR-head job](../../.github/workflows/toolchain.yml)
added `timeout 240 sh compat/data.sh`, not an architecture check.

**Hold dependents.** Join [#17](https://github.com/TrebuchetDynamics/bloodorbi/issues/17)
run/attempt `db800bc5` (model/cost unknown) to the marked Runner PR and its
[delivery evidence](../research/construction.md). Require the actual final
head, focused results including negative controls and cleanup, green
independent CI and independent review on that SHA, confirmed merge and no
later reversal. Revalidate changed heads. Only the existing owner can open
a slot. Neither this decision, issue closure nor a superseded pass releases
work. Preserve unrelated behavior; changes affecting the oracle require a
separate independently reviewed decision.
