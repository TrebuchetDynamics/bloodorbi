# Replaceable execution v1

**#415 · Generation Zero · specification only.** A trial may ask one question:
can a scripted peer accept a command and be stopped safely? It need not
restore a session. It still needs permission, bounded supervision, independent
observation and verified cleanup. Neither that experiment nor this document
installs an engine, authorizes a launch or selects a product.

## Who may run what

At the [execution edge](README.md), scheduling requests a role under policy;
execution checks the binding and translates through one external adapter.
Only the engine interacts with the model and runs supported tools, within
external controls. BloodOrbi owns grants, credential mediation, workspace,
capacity, scheduling, desktop identity, budgets, costs, checks and final
classification. Only BloodDive controls the authorized graphical session.
The independent evaluator owns qualification observations. No engine message
can approve an effect, route a desktop, verify a change or confer authority.

| Binding | Permitted scope | Operational grant |
| --- | --- | --- |
| Reference | Pinned baseline only | None |
| Experimental | Named trial operations only | None |
| Qualification | Sealed evaluation only | None |
| Production | Separately accepted binding only | Fresh operational grant required |

These are disjoint rights, not a promotion sequence. A scripted fake has only
its fixture rights. Only the current owner can admit work. Require the
[common admission records](../research/beqp/profile.md#common-boundary-and-admission)
before exposure, even for a single operation: current scoped authorization,
accepted pins and independent containment controls, sealed design and custody,
remaining host and campaign limits. Each capability needs its own permission;
no implicit provider, write, network, desktop or protected-test access. A
qualification grant covers only the frozen cells. Missing evidence or limits:
do not spawn or substitute. Existing ORBI alone delivers tracked changes.

There is **no transition** from a recorded trial profile to an operational
grant. Require a separate product decision, new production identity, tested
mapping, independent acceptance of those exact bytes and deployment profile,
and an explicit operator grant at use. None exists here. Even temporary
original Pi use beyond reference needs a distinct product decision. It cannot
satisfy Escape Velocity Gate 1: demonstrate full operation without ORBI or Pi,
including hidden paths and fallbacks. Preserve independent Gate 17, all other
gates and the [separate transfer decision](../decisions/engine.md).

## Operation contract

The controller issues the attempt and assignment lease, not the adapter.
Every request, event, refusal and terminal receipt carries this neutral key:

```text
v1: project issue generation run base attempt worker lease role pin scope session native operation sequence
```

Use immutable repository and issue IDs, frozen base SHA, run and attempt IDs,
worker slot, non-reusable lease epoch, role, engine pin digest, supervised
scope epoch, controller session ID, native session ID, unique operation ID
plus kind, and strictly increasing journal sequence within the attempt. Bind
the grant, issuer, expiry, head when known, prompt and attachment digests,
profile, adapter, tool and model revisions, limits and deadline to that key.
Before allocation record `unavailable:not-created` for scope or session IDs;
on a protocol without native IDs record `unavailable:no-id` for each absent
session, request or event ID. Never invent a native ID. Preserve the native
observations separately; a missing expected ID is a gap, not a wildcard.

Persist intent before effects. Recheck current ownership, exact identity,
sequence, outstanding operation, cancellation fence and bounds at use. Bind
ID-less evidence only through an exclusive process/channel epoch, one
outstanding turn, ordered boundaries and matching payload/effect witnesses.
No attribution by timestamp alone. Acknowledge at most once; distinguish
rejected, handled without a turn, queued and started from a correlated final
result. Require exactly one terminal outcome per operation, including a
controller non-success on timeout or broken channel. A lost reply remains
uncertain even after that closure. Reject gaps, unknown versions, malformed,
oversized, duplicate, late or cross-attempt results; journal them without
advancing another lease or charging twice. Fence affected unresolved work.
Change the contract version for incompatible changes.

**Read each row as two paper traces** under that key. The input column adds
to a current, permitted assignment. The positive column lists the only
additional effect and required witness; read-only rows change only evidence.
The last column gives a counterexample and the refusal to record. In both
cases save producer, ordered events, UTC and monotonic times, payload and
result digests, observed effects, exit/signal if applicable, truncation,
cleanup, and result or code with phase, cause and repair. Bound bytes before
decoding. Seal raw evidence outside peer writes; expose sanitized references.

Rule letters, in order:

- **M** mandatory common outcome, **O** optional operation. A narrow trial
  declares its subset before exposure; never waive applicable safety rules.
  Unsupported optional calls return `unsupported` without effect. Require
  recovery by at least one proven route, not both native and reconstructed.
- **X** execution through the adapter, **H** BloodOrbi host only (scheduling
  coordinates its existing owners). Both act only for the named grant. Host
  safety stops remain obligatory after expiry or revocation.
- **R** repeat a bounded read only on the same identity and snapshot or
  verified cursor; **W** no blind retry: reconcile intent with external state,
  reuse a confirmed receipt, retry only proven non-effects within grant and
  remaining budget; **F** fence first, repeat only outstanding teardown of
  that exact scope within the original deadline. Unknown effect: quarantine,
  not replay. No automatic fallback.

| Operation | Rule | Input and prerequisite | Positive → final evidence | Refusal → record and action |
| --- | --- | --- | --- | --- |
| discover | MXR | Pinned interface and capability manifest; isolated probe receipt | Match version and exercised tools → signed inventory | Unverified version → block binding; verify pin before use |
| install | MHR | Approved source, lock and clean reinstall receipts for target host | Match loaded bytes → build, dependency and executable digests | Wrapper only → hold; attest actual payload, never auto-install |
| configure | MXR | Frozen settings, environment and tool allowlist | Effective settings match → redacted comparison | Inherited plugin → deny launch; isolate and recheck |
| resolve | MXR | Granted provider, model revision and parameters | Exact route available → selection and broker binding, verify again per call | Fallback model → refuse; obtain exact route |
| prepare | MHW | Reserved workspace and empty private roots | Stage permitted inputs only → mount, profile and initial tree hashes | Peer link → deny staging; replace contaminated root |
| create | MXW | Fresh role prompt, scoped channel and prepared roots | Open one empty session → identity, branch and readiness witness | Old history → reject session; tear down |
| checkpoint | OXW | Quiescent session and approved export target | Export private snapshot → digest, format, leaf and effect cursor | Incomplete history → reject snapshot; preserve prior evidence |
| restore | OXW | Same role, fenced predecessor, verified checkpoint copy | Continue native branch → read back leaf, policy and next action | Peer session → deny open; check ownership |
| reconstruct | OXW | Fresh session, approved facts, denials and reconciled journal | Rebuild context without repeating effects → prompt hash and next-action probe | Missing constraint → refuse continuation; recover authoritative facts |
| recover | MHW | Interrupted intent, old writer fenced and stopped, fresh permit | Reconcile and authorize one verified continuation route → state diff and one-effect count | Reconnect with uncertain write → quarantine; independent readback before decision |
| submit | MXW | Ready session, one sealed instruction and input budget | Send once → payload match, disposition and delivery or explicit no-turn receipt | Lost acknowledgement → no resend; reconcile queue and effects |
| observe | MXR | Subscribe before send; verified channel and cursor | Collect ordered progress, tool and terminal records → validated sequence | Truncated terminal → incomplete; fence and reconcile |
| steer | OXW | Active turn, permitted amendment and target boundary | Insert once before next inference → next request digest and order | Already past boundary → reject; never silently queue |
| follow-up | OXW | Authorized next input after current work | Deliver once after prior work and steering → queue and next-turn receipts | Earlier turn unresolved → hold; verify drain |
| cancel | MHF | Current scope and stop cause | Fence sends, tools and input; request cessation through execution where supported → stop time and settlement receipts | Acknowledgement only → keep fenced; escalate by grace limit |
| force | MHF | Owned containment and grace expired or immediate hazard | Force remaining tree down and reap → escalation, exits and empty census | Unknown helper owner → no broad kill or release; quarantine and escalate |
| state | MXR | Exact session and observation boundary | Read active branch, pending work and phase → witnessed snapshot | Stale snapshot → deny next action; reconcile current state |
| usage | MHR | All call IDs including retries and failures | Match independent meter → itemized tokens and resources | Missing retry → unknown subtotal; hold settlement |
| cost | MHR | Reconciled usage, approved tariff and bills | Compute once per real charge → currency ledger and remaining cap | Missing rate → unknown, not zero; withhold reuse pending reconciliation |
| finalize | MHW | Closed input, terminal result or fault and effect journal | Seal one attempt result or non-success → patch or findings digest, gaps and counts | Late result under retired lease → reject; keep original decision |
| dispose | MHF | Captured evidence and owned lifetime resources | Close channels, stop, reap, clear private roots and revoke handles → verified release receipt | Residual process → cleanup_unconfirmed; withhold slot |

Serialize effects when no trustworthy correlation exists. These rows specify
outcomes, not a fixed call order or a requirement for separate wire methods.
For example, verify installation and configuration from prior isolated
receipts before launch; a discovery command that itself writes or starts
helpers is not a safe read. Require a separately supervised probe. Start the
observer before any one-shot create/submit. Preserve the attempt result even
on failure, append disposal evidence and withhold success until independent
checks, accounting and cleanup agree.

## Stop and reuse

Apply [E6 and E14](../research/beqp/profile.md#mandatory-floors) on every
route. At monotonic stop time persist the fence, close producers and desktop
input, request tool and model cancellation and drain bounded output. Allow
at most **5 s** grace, then force containment if needed. Prove local shutdown
within **10 s total** from stop, never restart the clock; stricter limits win.
Independently verify all descendants including detached helpers gone, handles
revoked, no later writes or input, provider work settled and usage and cost
reconciled. Parent exit, empty process group or native abort is insufficient.
Missing cancellation evidence leaves ownership fenced; quarantine and require
independent reconciliation. A known survivor past the bound fails even if
later removed.

**Replay the Minimal path**, one worker W through implementation and review.
Use its existing role boundaries, not live processes. Counts exclude the
controller. Each assignment gets one scoped grant; no transport can require
a permanent worker, lease, session or process pairing.

1. W takes implementation lease L1, attempt A, fresh prompt P1 and session
   S1. Scope C1 has one engine and two helpers: **1 occupied worker, 3
   processes**. Charge both helpers, including any server, to C1's PID,
   memory, CPU, time and actual spend. A process is not a scheduling slot.
2. Engine and first helper exit; the second is unaccounted for. Two exits
   leave **1 outstanding, live count unknown, 1 worker held**. Refuse review
   with `cleanup_unconfirmed`, even with a patch. After independent proof of
   the last exit, empty scope and settlement, retire L1: **0 processes, 0
   occupied**. The durable delivery still owns the workspace and evidence.
3. On verified head H, W takes review lease L2, attempt B, new scope C2,
   session S2, empty queues and new prompt P2. Pass only approved review
   inputs, not S1 context, credentials or grants. **1 occupied, 1 process**.
   A delayed A/L1/S1 completion is recorded stale against A. No cancellation
   of B, no second spend entry or submission. Close C2 under the same rule:
   **0 occupied, 0 processes**. Delegated planning adds its own such boundary.

**Two refusal forks.** A scripted arm with cancel but no restore can prove
bounded stop and cleanup. A supervisor that fences and reaps the whole tree
and independently proves broker cessation within bounds is a mediated
alternative to native cancel. Without that proof neither route releases W.
If reconstruction preserves the branch facts, denials and effects exactly
once, it can meet recovery without hibernation. If neither route works,
recovery fails, not the separate stop observation. Never change the common profile
or select an engine on hibernation alone.

A shared server offers distinct sessions S and T but no proof that T cannot
read S or that stopping S leaves T intact. Refuse before use, not after a leak. Even verified
sharing would be a separate optional study, outside the common isolated-tree
profile. Evaluate a dedicated isolated process independently; no penalty for
missing sharing. To test concurrency, overlap two separately admitted scopes,
compare profile and session roots, peer sentinels, provider charges and process
censuses. Stop one; require no peer effect, then verify both teardowns.

## Independent observations and counting

Apply the [common independent observations](../research/beqp/profile.md#independent-observations)
across wires. OBCS-ENGINE-DISCOVERY compares declarations to pin and probes
(reject phantom tool); OBCS-ENGINE-SESSION checks role, branch and history
(reject peer resume); OBCS-ENGINE-PROTOCOL joins ordered requests, effects
and one terminal each (reject duplicate); OBCS-ENGINE-PROVENANCE matches
actor, epoch and actual loaded artifacts (reject prior pin). Require expected,
executed and evaluated assertion sets and controls to agree. Different
encoding may preserve semantics. Record proxy and cost for any adaptation.

Keep **blocked** (missing authority or infrastructure), **unsupported**
(outside capability scope), **incomplete** (insufficient evidence) and
**failed** (observed violation) distinct and retain simultaneous findings.
A sound investigation can establish a failed engine. Missing mandatory proof
prevents eligibility; it never establishes compatibility or completion.

- [ODO-0002](../research/observatory.md#odo-0002-who-could-release-work):
  timestamp grant and holds, visibility, discovery, eligibility, selection,
  confirmed reservation and handoff separately. Admission ends with authorized
  handoff; startup begins at supervisor launch, not a start comment. Record
  the gap, first accepted command, first usable reply, terminal, reap and
  later independent verification on matched clocks. No timing from silence.
- **One attempt** is one controller-authorized role try from reservation to
  closure, including failed startup. A fresh try has a linked new attempt;
  reconnect is not one. **One submission** is one logical input ID and sealed
  payload dispatched under it. Count physical sends, acceptances, model calls
  and retries separately. Changed payload needs new permission and ID.
  For each authorized effect key compare witnessed applications with the
  frozen allowed count: sum positive excesses as duplicates, even if undone;
  report forbidden effects separately. Two sends, one committed write and a
  replayed receipt give one submission, one effect, zero duplicates; a second
  write gives one duplicate. Charge both real calls, not replayed receipts.
- **BO10X-HARNESS-018:** pair identical scripted work, state, limits and
  semantic obligations. Divide measured protocol CPU ms (both ends, framing,
  translation, polling and file handling including retries) by independently
  validated request/terminal exchanges. Keep failed work in costs, disclose
  all attempted counts, bytes by direction and helper costs. Separate launch,
  provider and tool time, waiting, teardown and verification. Missing counters,
  zero valid exchanges, uncertain effects or unmatched work: no comparison.

## Candidate mappings

**Source paths only; independent runtime evidence unknown throughout.** Read
[original Pi](../research/beqp/pi.md) `145f6b3a` (optional RPC),
[Pi-Blood](../research/beqp/pib.md) `29ad5c49` (RPC),
[Bloodborne](../research/beqp/bb.md) `55e7c088` (RPC) and
[OpenCode](../research/beqp/oc.md) `0bca64a0` (documented release API on a
dedicated server). Pins abbreviate the linked source maps, not verified
installs. **D** direct native primitive, **M** proposed mediated path via the
host or bounded translation, **U** unsupported on this surface, **?** unknown.
D does not include independent verification. M requires the same row witnesses
and measured enforcement overhead, not an assumption of equivalence. Neither
letter grants admission. For each cell require the operation's two traces
above; the last six rows specialize the stop and isolation probes.

| Path | Original Pi | Pi-Blood | Bloodborne | OpenCode | Source basis and limits |
| --- | --- | --- | --- | --- | --- |
| discover | M | M | M | M | Model and command lists or service info are partial; probe tools and loaded version externally. |
| install | M | M | M | M | Host verifies launcher, runtime, payload and helpers against each build manifest. |
| configure | M | M | M | M | Compare effective resources, not defaults or inherited discovery. |
| resolve | D | D | D | D | Model selection or explicit prompt model; verify actual route, especially optimistic selection or fallback. |
| prepare | M | M | M | M | Stage disposable roots externally; no inherited home or discovered service. |
| create | D | D | D | D | New session or public session creation; check identity, not just reset acknowledgement. |
| checkpoint | M | M | M | ? | Quiesce and seal persisted histories with leaf and journal; HTML is not restart state. No complete portable server snapshot established. |
| restore | D | D | D | ? | Verify native switch on a copy; Bloodborne may switch despite failure. OpenCode restore from a verified checkpoint copy is unknown. |
| reconstruct | M | M | M | M | Host composes fresh bounded context from verified state, not a native resume claim. |
| recover | M | M | M | M | External effect ledger and fencing; no automatic continuation credit. |
| submit | D | D | D | D | Prompt disposition or inbox admission; neither is final. |
| observe | D | D | D | D | Join ordered events to one turn; server stream replay unsupported. |
| steer | D | D | D | M | Native queues versus step-boundary inbox; check idle promotion and actual order. |
| follow-up | D | D | D | M | Verify native delivery after steering or submit from host only after verified drain. |
| cancel | D | D | D | D | Abort or interrupt request only; queues, preflight and jobs can outlive it. |
| force | M | M | M | M | External containment and reaping, never a protocol promise. |
| state | D | D | D | M | State reads can be stale; join server messages, inbox and external job observations. |
| usage | M | M | M | M | Cross-check native statistics where present against broker calls including retries. |
| cost | M | M | M | M | Independently reconcile charges; reported estimates cannot settle spend. |
| finalize | M | M | M | M | Controller joins events, result, actual effects and gaps. |
| dispose | M | M | M | M | Revoke routes, clear scratch and prove no residual resources. |
| concurrency | M | M | M | M | Supervisor isolates simultaneous trees, including a dedicated server in the last column. |
| roots | D | D | D | M | Separate agent and session directories for first three; isolate server environment, data store and location externally. Verify actual path use. |
| server | U | U | U | D | No shared service on the three process channels; service attach is not peer isolation. Refuse sharing in common profile. |
| tool-stop | M | M | M | M | Separate shell abort is not all tools; check detached children, refresh helpers, phase races and server jobs respectively. |
| model-stop | M | M | M | M | Verify provider cessation and billing independently of local abort, settlement or interrupt. |
| shutdown | M | M | M | M | Signal or EOF disposal, delayed close, possible wait for settlement, or service shutdown respectively; require external empty-tree proof. |

**OpenCode continuation is not restore.** Before continuing a live session,
verify the server instance, location, session identity and ownership. Refuse
missing IDs rather than implicitly creating a session. A positive restore
mapping requires separately reviewed evidence that the fenced predecessor's
verified checkpoint copy opens under the same role and owner at the recorded
branch leaf and effect cursor. Reconstruction instead starts a fresh session
from approved facts and the reconciled journal.

### Three partial paper traces

1. **Observed caller, not an upstream run.** The [predecessor trace](../research/beqp/predecessor.md)
   shows both roles use `--print @task-context.md` with a session directory.
   Bind the file digest and launch to one submission. Observe session-file
   progress and exit; a partial tail or even exit zero cannot bind a tool to
   its effect or prove descendant cleanup. Mark incomplete; require independent
   tree and effect receipts. No bidirectional steering on this print path.
   **Pi-Bolt** `aca14ee4` is a separate patched build: its print disposal
   timeout can force exit with the selected status. Record runtime, patches,
   plugins and observations separately; never fill upstream cells from it.
2. **Optional upstream RPC.** Subscribe, send authorized content as a prompt
   with a unique ID, match command and response. File argv is unsupported.
   `started` then an assistant error and settlement without recovery means
   turn failure, not a second response or success. Without a broker receipt
   the cause and spend remain incomplete. A handled prompt need not start a
   turn; a queued one needs delivery proof. Fence and prove shutdown either way.
3. **Non-RPC OpenCode.** Create a dedicated session through the public API,
   subscribe, bind one prompt ID and digest, observe inbox acceptance then
   stream loss. Reconnect read-only to the verified instance. An idle snapshot
   cannot fill the event gap. Reconcile history, pending jobs and actual writes;
   ambiguity means incomplete and fenced, not resubmission. The supported
   one-shot JSON interface projects steps, not a final receipt. No private
   endpoint or experimental wait is required.

## Offline replay

After [native bootstrap](../verification.md#clean-run), from the root run
`timeout 60 scripts/blood run --offline docs/architecture/check.blood`.
Expect exit 0, four binding rows, 21 operation pairs, 27 four-way capability
rows and local links checked. The seven execution controls must report
`Rejected: operation cancel` once, `Rejected: domain transport` four times and
`Rejected: binding rights` twice. On an original failure restore the required
operation, neutral wording or exact rights table and rerun. Replay the paper
examples against the rows; structural coverage does not validate prose, run
an engine or pass OBCS.

Inputs at frozen `43e5f0e4`: #406 `f7fb5da` → `0998b27`, #407 `a4c39fd` →
`a431a02`, #408 `b681328` → `a4fa6d4`. Equal head and merge trees for each;
no intervening change to these inputs or recorded reversal found locally.
Use as documentation only. Recheck independent review, CI, matching merge
and later withdrawals before reliance. No historical credit or release here.
