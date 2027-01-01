# Qualify an engine rather than require OpenCode

**2027-01-01 UTC · Generation Zero · [#407](https://github.com/TrebuchetDynamics/bloodorbi/issues/407)**
Amend Decision 1's planned execution edge only. **Selection is open.** The
[quick start](../../README.md) and [ownership graph](../architecture/README.md)
previously assumed OpenCode because its provider support and ecosystem fit
looked promising. Neither shipped an adapter. Two Blood implementations of
Pi-like agents make that assumption testable. Compare OpenCode, Pi-Blood,
Bloodborne and original upstream Pi on independently verified outcomes under
[BEQP](../research/beqp/profile.md#common-boundary-and-admission). Keep all
four results, including refusals. Do not change the predecessor, licenses or
historical comparison pins.

## What changes for an operator

Set the mission, limits and approvals, not a permanent org chart. A planner
can propose a task but cannot allocate another worker or approve a write.
[One workflow](https://www.youtube.com/watch?v=xZ5TEaleUdg&t=1522s) and
[role specialization](https://www.youtube.com/watch?v=xZ5TEaleUdg&t=391s)
from Tan and Zheng illustrate choices, not permission or acceptance rules.
The [two paths](../architecture/README.md#two-deliveries-on-the-same-graph)
need no manager, fixed agent count, model polling loop or particular brand
for handover. Removing delegation never removes independent review. Native
Blood retains process supervision, budgets, durable decisions, check gates,
publication and the promotion interlock even if inference disappears.

1. **Specify, then test.** [#415](https://github.com/TrebuchetDynamics/bloodorbi/issues/415)
   should freeze only the bounded request, replies, denial, cancellation and
   cleanup contract. Start with a scripted peer. A separately admitted trial
   may bind one external adapter at a time, never a provider-specific branch
   in scheduling. Pi-Bolt stays outside the product. Original Pi is a study
   reference; even a temporary adapter would need its own decision. Gate 1
   must demonstrate full operation without ORBI or Pi, including hidden
   dependencies and fallbacks.
2. **Evaluate independently.** Require sealed inputs, exact pins, role and
   host isolation, authorized limits and outside observers. These
   [engine requirements](../research/beqp/profile.md#independent-observations)
   are **EXTENDED**, not predecessor guarantees: OBCS-ENGINE-PROVENANCE
   rejects a prior pin's receipt; OBCS-ENGINE-ISOLATION detects a sibling or
   evaluator read; OBCS-ENGINE-DISCOVERY rejects an advertised but absent
   tool. Keep automatic plugin discovery off. Never infer compatibility from
   silence. **Blocked** means missing authority or infrastructure;
   **unsupported** identifies a capability outside the supported scope;
   **incomplete** means insufficient evidence; **failed** means an observed
   violation. Preserve concurrent findings. A sound investigation can prove
   failure. None passes a required obligation.
3. **Decide separately.** After comparison and an explicit product decision,
   implement only the selected production binding. Require fresh independent
   acceptance on its exact bytes and profile, not trial credit. Rehearse a
   pinned upgrade in isolation; check compatibility, state and behavior.
   On failure fence it, restore the last accepted pin and state, reconcile
   uncertain effects and reverify before reuse. Retain both receipts. Require
   independent Gate 17 and all other Escape Velocity gates, separate explicit
   operator authorization and fencing of the old owner before transfer.
   No candidate, planner or publisher can promote itself.

## Three different clocks

Under [#355](https://github.com/TrebuchetDynamics/bloodorbi/issues/355) keep
[ODO-0002](../research/observatory.md#odo-0002-who-could-release-work) separate
from the [#438 harness extension](https://github.com/TrebuchetDynamics/bloodorbi/issues/438)
and its [paired endpoints](../research/beqp/profile.md#paired-research-questions).
These are proposed evidence producers, not timings or speed claims. Join by
attempt, role and pin; preserve UTC order and use matched monotonic clocks
for intervals. Missing boundaries stay unknown.

- **Dispatch:** the operator records grant and holds; the GitHub peer records
  visibility; scheduling records complete discovery, eligibility, selection,
  confirmed reservation and handoff. Four empty polls or a start comment do
  not timestamp launch or establish avoidable idle time.
- **BO10X-HARNESS-001:** the external process supervisor timestamps cold
  launch and independently observes the execution channel accepting the first
  command. Not a banner, first model response or dispatch. Execution records
  the first usable reply separately. Keep warm runs apart.
- **BO10X-HARNESS-020:** an independent observer bounds the operating window.
  Join verification's exact-head checks and review times, the publisher's
  confirmed landing, workspace cleanup and persistence's final receipt. Count
  distinct verified deliveries per elapsed operating hour, including time for
  failures, retries and recovery. Starts and patches are not deliveries.

## Couplings and inventory

| Location | Owner | Disposition and check |
| --- | --- | --- |
| `README.md` planned status | #14 → #407 | Open choice; replay version and invalid command, check links and anchors offline. |
| `docs/architecture/README.md` diagram, callers and examples | #17 → #407 | Replace the fixed edge; [check](../architecture/README.md#check-this-decision) both paths and reject provider, authority and route mutations. |
| `AGENTS.md`, `docs/architecture/threat-model.md` | #4, #81 | Keep priority and isolation unchanged. Reject the log's override, checksum bypass and live checkout edit; check both denial tables. |
| `bloodorbi/main.blood`, `main_tests.blood`, `scripts/verify` | #5 | No engine assertions or change. Three tests and four real CLI cases. |
| `obcs/`, `scripts/verify-obcs`, `docs/verification.md` | #31, #32, #34, #417 | Keep evaluator separate; check exact inventory and isolated build, not an application dependency. |
| `docs/research/reference-profiles.md`, `obcs/manifest.blood` | #357, #417 | Preserve historical OpenCode slot 11, not a runtime requirement. Verify synthetic identity replay. |

At #17 and #14 integration: four application files, version/usage/error only.
At the combined #81 head: also four independent OBCS files (v1 reader, eight
tests). Then #32 added registry, #34 synthetic ledger and #417 BEQP manifest,
each with tests. Immediately before and after #407: **4 + 10 files**, empty
dependency sets, unchanged Env/Stdio and separate Env/Fs/Stdio respectively;
3 CLI and 36 suite tests (8 + 6 + 14 + 8). No live engine evaluation, dispatch,
desktop, publication or promotion. Compatibility probes grant no capability.

## Guide evidence and scope of use

- #17 [PR 354](https://github.com/TrebuchetDynamics/bloodorbi/pull/354):
  `a9dad2e5` and `332aa605` have identical trees. The latter was absorbed
  **after** #14's reported review of `85cdfe9d` (A), changing `AGENTS.md` and
  adding the architecture guide. [PR 365](https://github.com/TrebuchetDynamics/bloodorbi/pull/365)
  final `12b09ef9` (F) and integration `2323f213` match, not A's tree.
- [#413](https://github.com/TrebuchetDynamics/bloodorbi/issues/413#issuecomment-8271784210)
  found consistent content but withheld admission. Test each substitute for a
  direct independent F verdict before merge: A fails subject equality
  (`git diff --exit-code --name-status 85cdfe9d 12b09ef9` exits 1); the
  [summary pointer](https://github.com/TrebuchetDynamics/bloodorbi/issues/14#issuecomment-8260129826)
  names F at 16:52:03 UTC **after** the 16:51:56 merge on 2026-12-31;
  [green F CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53002532370)
  has no reviewer verdict; the [later isolated F replay](../history/first-build.md)
  is a technical run, not pre-merge review. Even together: **0/1** observed
  direct pre-merge approvals for that merged review-required PR; actual review
  unknown. Keep custody and historical credit held.
- The **1 January #407 queue-owner disposition** permits present use for this
  documentation change only. The isolated F replay saw missing compiler (1),
  bogus (2), version (0). [PR 525](https://github.com/TrebuchetDynamics/bloodorbi/pull/525)
  received a fresh verdict and green [Ubuntu](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53090625762/job/164401083170)
  and [Arch](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53090625766/job/164401083234)
  on `a9181ebf`, not builds of F. Tree identical to frozen base `117cd324`.
  Checked ancestry, tree equality and history: no reversal of guide, pin,
  application or original four scripts through that base. Closure alone would
  not suffice. Any changed subject needs fresh evidence.

## Pre-amendment refusal replay · 2027-01-01 UTC

**Separate observation, not the amended graph.** #407 run/attempt `421c347e`,
existing ORBI, Linux x86-64, system Clang 18.1.3 and AMD LLD 18.0.0 first,
Blood 0.0.28 `#de7e0ab5`. [#512](https://github.com/TrebuchetDynamics/bloodorbi/issues/512#issuecomment-8272390463)
identified a missing combined-state check. The reported verdict on `06f5a232`
predates base absorption. #81 direct pre-merge proof on the combined head
remains **0/1** observed; this replay cannot supply it.

From the assigned root, after pinned acquisition, these are the reproduction
steps. Use one new detached copy, verified cache only, no candidate or display.

```sh
(
set -eu
export GIT_NO_REPLACE_OBJECTS=1 BLOOD_JOBS=1
h=74bbe2d78548b24348405dba5c7dcee2de44ddf1
m=6c3d7b8e3f702a124623f23d94c2fefd38229df2
tree=26b3e6dc6afa4b6f82f20b845fc1eec79ed4eda6
for rev in "$h" "$m"; do test "$(git rev-parse "$rev^{tree}")" = "$tree"; done
git diff --exit-code "$h" "$m"
mkdir -p .orbi
t=$(mktemp -d "$PWD/.orbi/refusal.XXXXXX")
trap 'if test -f "$t/copy/.git"; then timeout 30 git worktree remove --force "$t/copy"; fi; rm -f "$t/clean" "$t/layout"; rmdir "$t"' EXIT
timeout 30 git worktree add --detach "$t/copy" "$h"
timeout 30 cp -R .tools "$t/copy/"
(
  cd "$t/copy"
  test "$(git rev-parse HEAD)" = "$h"
  status=$(git status --porcelain); test -z "$status"
  sed -n '/^```sh$/,/^```$/ { /^```/!p; /^```$/q; }' docs/verification.md >"$t/clean"
  sed -n '/^```sh$/,/^```$/ { /^```/!p; }' docs/architecture/README.md >"$t/layout"
  timeout 960 sh -ex "$t/clean"
  timeout 10 sh -x "$t/layout"
  timeout 10 sh docs/architecture/threat-model.sh
  timeout 10 build/bloodorbi version
  scratch=$(ls -A .orbi); test -z "$scratch"
  status=$(git status --porcelain); test -z "$status"
)
)
```

**Observed:** equal full trees, clean start/end; clean block including smoke,
verify and verify-obcs exited 0. CLI 3/3, reader 8/8, no skips or refusals;
`bloodorbi 0.1.0-dev` (0), bogus stderr usage (2). Both original checks
accepted (2 expected/executed/evaluated), wrappers exited 0. All eight controls
expected, executed and evaluated; each inner exit **1** (also used
`timeout 10 sh -x docs/architecture/threat-model.sh` to see status checks):

| Original | Changed copy → diagnostic |
| --- | --- |
| Layout and both routes checked | Extra `bloodorbi/unlisted.blood` and extra `obcs/unlisted.blood` separately → `Recheck the package inventory` twice; reverse edge → `Rejected: opencode -> scheduling`; delete policy → `Rejected: missing policy`. |
| Execution matrix and five denial traces checked | Allow credentials → `Rejected: credentials`; omit stable → `Rejected: stable`; split after desktop → `Rejected: qualification`; drop canary example → `Rejected: Reveal canary`. |

Checked 33 local links (6 quick start, 19 layout, 8 threat model) including
anchors, and rendered previews. External citations not fetched during replay.
The graphical example requires separate grants, independent readback and
cancellation cleanup. For example the canary requires an outside observer
calibrated with a permitted event, explicit refusal and zero matches across
all mock sinks, not silence. The isolated reader round-tripped the authored
v1 example and refused missing prior, hard link and changed requirement.
It produces specification checks, **not** independent runtime observations.
The head workflow ran native checks, not these document controls. Scratch
empty; detached worktree, cache copy and build removed.

**Reliance: still held.** No change to the [denial specification](../architecture/threat-model.md)
or its checker from integration through this amendment. The inventory changes
above and the new adapter boundary do not relax refusal. Require a distinct
reviewer to verify this exact baseline, links, examples and evidence producers,
reconcile subsequent changes through the final tree, and explicitly decide
present reliance as a refusal specification only. Require both public guides,
this record and the full amended check reviewed on that same final SHA,
[green independent checks](../verification.md#clean-run) and confirmed matching
integration. Missing controls or a changed head block reliance. No historical
approval, OS containment credit, #82 release or dispatch authority follows.
