# Can existing ORBI verify a graphical fix with BloodDive?

**Decision v1 · Generation Zero · 2026-12-31 09:03 UTC · [BloodOrbi #10](https://github.com/TrebuchetDynamics/bloodorbi/issues/10) · run/attempt `a406d5fd`**

**No-go for independent visual verification.** Keep the no-extension profile.
For a separately authorized trial, use a named, disposable **Sway** sandbox
and the CLI for launch and observation. Only if real input is needed, give
one approved stdio MCP client control of that sandbox. This is a candidate
for component testing, not a demonstrated ORBI client or a substitute for
review. No option examined satisfies N4. Hold dependent visual implementation
until respecified and independently reviewed. No host fallback.

## What the sources establish

- **ORBI** at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`:
  [run_pi and run_review](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_session.py#L744-L875)
  both use `tools=True, extensions=True`. The reviewer gets a new process,
  prompt and session log against frozen base/head, **not** a new worktree,
  artifact store or desktop. Review can fix in-session. The
  [review test ladder](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/prompts/prompt_review.md#L255-L287)
  says no local tests after green current-head CI. Do not infer permission
  to rerun the form; resolve replay authority separately before qualification.
- **No extension:** [argv construction](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_command.py#L49-L188)
  leaves Pi's default tools on, filters skills by role and passes
  `--no-extensions`. A permitted shell can invoke an installed CLI; neither
  shell nor issue image attachments register desktop tools. BloodDive cannot
  restrict the surrounding shell, file access or network.
- **Opt-in:** the same flags plus `--extension SOURCE` per enabled
  [deployment entry](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L686-L746)
  in `[[pi_extensions]]` (enabled by default if present; existing local path,
  pinned npm version or git ref). Not a repository switch:
  [repo_config_read](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config_read.py#L74-L181)
  raises `.github/orbi.toml: host-only key(s) are not allowed: pi_extensions`.
  Remove it there; only the operator may consider a reviewed deployment change.
- **Model gate:** check the [effective catalog](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/model_catalog.py#L67-L102)
  for each role, including review overrides/fallback and model overrides.
  Missing selection, unknown entry or no `image` in `input` means no declared
  support. A declaration allows image routing, not proof of tool-image delivery
  or interpretation. Actual selections and vision here: **unknown**, not tested.

**BloodDive:** [#26](https://github.com/TrebuchetDynamics/blooddive/pull/26)
merged as [bc18434ad3091c1be10e46e4ff4730b16dc6c46b](https://github.com/TrebuchetDynamics/blooddive/tree/bc18434ad3091c1be10e46e4ff4730b16dc6c46b).
The observed `main` was its direct successor
[1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f](https://github.com/TrebuchetDynamics/blooddive/tree/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f),
merge of [#37](https://github.com/TrebuchetDynamics/blooddive/pull/37) (OpenCode 2 CI).
`app`, `core` and `desk` tree IDs match. Both [original](https://github.com/TrebuchetDynamics/blooddive/blob/bc18434ad3091c1be10e46e4ff4730b16dc6c46b/docs/STATUS.md)
and [updated status](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/docs/STATUS.md)
report a scripted OpenCode model, not real vision. The merged tip lacks
`integrations/`, `tests/pi.py`, `tests/form.py` and `docs/ORBI.md`.

All four BloodDive issues were **OPEN**, without closing PRs at inspection:

- [#32 bridge](https://github.com/TrebuchetDynamics/blooddive/issues/32) proposes
  `integrations/pi/blooddive.ts`: per-session random Sway sandbox, read-only
  working directory, input-enabled MCP, direct `pi.registerTool` wrapping
  `tools/list`, forwarding images, errors and cancellation. Launch stays in
  the shell; `blooddive connect` lists no Pi profile. The issue reports
  Pi 1.10.0's `registerMcpServer` failed under
  `--no-extensions` ("no loaded extension connects MCP servers"); not retested.
  Even error stubs could advertise four names. Automatic input and exposing
  the whole checkout, including private run files, exceed the minimum grant.
- [#33 activation](https://github.com/TrebuchetDynamics/blooddive/issues/33)
  requires owner setup, service start and model account. No activation receipt.
- [#34 form](https://github.com/TrebuchetDynamics/blooddive/issues/34) asks for
  two desktop trials; [#35 proof](https://github.com/TrebuchetDynamics/blooddive/issues/35)
  asks to reconcile both session logs, comments and teardown. Neither supplied.

## Capability table

`source` = interface in merged code; `reported` = upstream sandbox test evidence
only; `unconfirmed` = required end-to-end result missing; `planned` = proposal
only. **None is a verified ORBI visual operation.** Routes are conditional,
not commands authorized by this record. `N` denotes a fresh, role-specific
sandbox name; `DIR` is an absolute, sanitized fixture directory.

| Operation | Route and limit | Required grant | Evidence |
| --- | --- | --- | --- |
| Launch | `blooddive sandbox start --name N --wm sway --size 1280x720 --share DIR`, then `blooddive sandbox run --name N -- PROGRAM`. No MCP launcher. | Restricted shell, approved binary and program, namespaces, read-only fixture | reported |
| Reproduce | Start the same fixture and settings on frozen base then candidate with empty state. No merged form to run. | Pinned builds and disposable state per run | unconfirmed |
| Observe | `blooddive screenshot FILE.png --sandbox N` or `blooddive mcp --sandbox N` then `desktop_observe`. Check `session_status`, target, dimensions and fresh observation ID. | Sandbox capture; separate file or model disclosure consent | reported |
| Input | Start `blooddive mcp --sandbox N --allow-input` instead; `desktop_act` takes observation ID, request ID and steps. No standalone CLI click. | Explicit input, one controller, approved client | reported |
| Compare | Match before/after views to application events and saved state. `change.pixels` and `dispatched` alone prove neither validity nor readability. | Both views, read-only oracle and qualified observer | unconfirmed |
| Retain | Capture permitted frames and receipts privately before shutdown. MCP keeps no durable action archive. | Restricted artifact write, retention period and deletion owner | source |
| Replay | Fresh reviewer session, separate sandbox and state, same head; repeat from instructions, not implementation artifacts. | Explicit review authority plus all trial grants independently | unconfirmed |
| Cleanup | `session_stop`, close client/server, `blooddive sandbox stop --name N`, check absence via `blooddive sandbox status` and verify files/processes gone. | Own session and sandbox only; no global stop | reported |
| Bridge | #32 would expose the four tools to Pi and manage lifetime, not add comparison, persistence or proof. | Reviewed deployment opt-in plus sandbox and input consent | planned |

Sources: [CLI](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/args.blood),
[setup](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/docs/SETUP.md),
[server](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/server.blood),
[tool schemas](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/tools.blood),
[authority and first_demo](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/tests/e2e.py),
[safety limits](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/docs/SAFETY.md).

## Consent and future OBCS N cases (EXTENDED, not a pass)

**N1 — fail closed before capture.** Require all applicable approvals:

- [ ] Owner approves roles, revisions, time/resource bounds, shell confinement,
  trusted fixture and teardown. Sway, bubblewrap and usable namespaces required;
  no network, writable host share, GPU or secrets. Namespaces still share the
  kernel and expose system files. Treat screen content as untrusted.
- [ ] Confirm the named sandbox and observation permission. Bare MCP has no
  desktop; bare CLI capture can target the user's display. Require `--sandbox N`
  for capture and MCP. Forbid `--desktop` (host observation only, unmasked)
  and host input tools even if discovery fails.
- [ ] Grant input separately. Expect `permission_denied` and zero events in
  observe-only mode; `--allow-input` without a sandbox refuses startup. Stop
  and request the correct scoped grant, never escalate. On `stale_context`,
  reobserve; on uncertain dispatch inspect receipt and app state, never retry
  blindly. A repeated request ID can return a cached receipt without new input.
- [ ] Approve image destinations, model use and cost for **both** roles,
  retention and public summary separately. Require a successful fresh image
  challenge per role, not just catalog flags. If considering #32, first prove
  simultaneous isolation, cancellation/key release, server loss without replay
  and cleanup within five seconds on normal exit and forced Pi death.

**N4 — smallest discriminating form trial (future only).** Use one quantity
field, Save, inline error and a disposable store. Pin fonts, locale and
1280×720 scale 1. For each role, first capture the defect on the base, then
run the same sequence on the exact proposed head. Require a pre-action view,
real focus/type/click events and a fresh settled view after every Save,
including the last. Compare to an independent application-side event count
and store readback, not the driver's printed result.

1. With input disabled, a Save click must fail and neither counter nor store
   change. A canned success image must fail this check.
2. With authorized input, replace the field with `abc`, `0`, `1000`, then
   `5`, clicking Save once each. Require four matching field values at Save
   and four handler invocations. For the first three, zero writes, focus back
   on quantity and **Enter a whole number from 1 to 999** beside the field,
   fully visible. Valid input clears the error; exactly one stored value, `5`.
3. Require each observer to read a fresh visual-only fixture marker and judge
   clipping from the actual frames: event counts cannot establish legibility.
   Compare both private `.pi-session/` logs against the claims, including distinct
   sandboxes, counts and order of observations/actions per value, final looks, time, tokens
   and cleanup on success or failure. Missing evidence, stale head, identical
   sandbox, unexplained mismatch or inability to replay means no approval.

## Attribution and release

Follow the [worker comment rules](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/prompts/prompt.md#L25-L46)
and [review boundary](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/prompts/prompt_review.md#L164-L189).
For the future trial the implementer comments on the issue before finishing;
the reviewer comments on the PR before verdict. Include `<!-- orbi:run=ID -->`
and visible `run_id=ID` using that delivery's single ID. Never rewrite the
Runner's PR body or title. Publish only approved summaries: issue/PR, role,
round, generation, base and tested SHA, non-sensitive sandbox name, per-value
observations, oracle results, failures, cleanup and immutable sanitized evidence
references (digest and access-controlled record locator). Keep approved run
artifacts under excluded `.orbi/`; an inaccessible local path is not a public
receipt. Keep raw captures, prompts, logs, host paths and credentials out of
Git and public comments. Audit
privately before worktree expiry; delete artifacts on schedule.

**Prerequisite verified:** [#3 review receipt](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248912953)
(run `016ca7a9`) and [Ubuntu smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52931632259/job/163875677932)
cover `55899fe15c615f20e94efc42c15b1e10cff0f286`.
[PR #6](https://github.com/TrebuchetDynamics/bloodorbi/pull/6) merged as
`a081f0bd7a6ee3c7a1dbae92e186ca9f9da5a7e4`, ancestor of frozen
`e29927a9f406f00952830ddcc90210de0c01b4cd`. Pin, bootstrap, launcher and
smoke unchanged; [Ubuntu PR job](../../.github/workflows/toolchain.yml) extended.

**This decision:** use the Runner's [#10 delivery thread](https://github.com/TrebuchetDynamics/bloodorbi/issues/10)
to join `a406d5fd` to the marked PR, final tested head, independent Actions
run, review verdict on that same SHA and confirmed merge. Pending at authorship.
Check ancestry and later reverts before relying on it; repeat on a changed head.
Closure, this text or a superseded pass releases nothing. Even accepted research
is not activation. Changing the oracle requires a separate reviewed decision.

## Reproduce the inspection

From the worktree root, Bash 5.2, Git 2.43, `gh` 2.104 (public read), jq 1.7.
One pass, no ambiguous observation requiring a repeat. The checks below
use GitHub's Git trees and blobs, not a branch checkout. Bound each response
file to 2 MiB. Expect matching runtime trees, absent proposed paths (`true`),
two default-tool launches, extension flags, four tool definitions and both
scripted-model caveats. Read the linked context for authority and meaning;
string matches cannot establish runtime behavior. Issue state is live, not
pinned: record drift separately and inspect any new merges before revising.

```bash
set -eu
O=d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66
B=bc18434ad3091c1be10e46e4ff4730b16dc6c46b
T=1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f
D=TrebuchetDynamics/blooddive
R=orbi-build/orbi
mkdir -p .orbi
w=$(mktemp -d .orbi/inspect.XXXXXX)
trap 'rm -rf "$w"' EXIT
get() { (ulimit -f 2048; timeout 20 gh api "repos/$1/git/$2/$3" > "$w/$4"); }
item() { jq -er --arg p "$2" '.tree[]|select(.path==$p)|.sha' "$w/$1"; }
tree() {
  get "$1" trees "$2" "$3"
  jq -e '.truncated == false' "$w/$3" >/dev/null
}
show() {
  sha=$(item "$2" "$3")
  get "$1" blobs "$sha" blob
  jq -jer '.content|gsub("\n";"")|@base64d' "$w/blob" > "$w/$3"
  test "$(git hash-object "$w/$3")" = "$sha"
  grep -nE -- "$4" "$w/$3"
}
tree "$R" "$O" orbi
tree "$R" "$(item orbi src)" src
tree "$R" "$(item src orbi)" code
tree "$R" "$(item orbi prompts)" prompts
show "$R" code pi_session.py 'ROLE_(IMPLEMENT|REVIEW), .*EXCLUDED|tools=True, extensions=True|new process'
test "$(grep -c 'tools=True, extensions=True' "$w/pi_session.py")" = 2
show "$R" code pi_command.py 'args = .*--no-extensions|args.extend.*--extension|elif tools:'
show "$R" code config.py 'local source does not exist|enabled = item.get'
show "$R" code repo_config_read.py 'pi_extensions|host-only key'
show "$R" code model_catalog.py 'review_pi_model|"image" in|declared is not None'
show "$R" prompts prompt.md 'as a PR comment'
show "$R" prompts prompt_review.md 'run no local tests|Never edit the delivery'
tree "$D" "$B" base
tree "$D" "$T" tip
for p in app core desk; do
  before=$(item base "$p"); after=$(item tip "$p"); test "$before" = "$after"
done
tree "$D" "$(item tip app)" app
tree "$D" "$(item tip tests)" tests
tree "$D" "$(item tip docs)" docs
jq -se 'all(.[].tree[]; .path != "integrations" and .path != "pi.py" and
  .path != "form.py" and .path != "ORBI.md")' "$w/tip" "$w/tests" "$w/docs"
show "$D" app args.blood 'default: "sway"|instead of the desktop|SandboxCommand'
show "$D" app server.blood 'allow-input needs|another agent already controls'
show "$D" app tools.blood 'mcp.Tool.new|pub struct ChangeWire'
test "$(grep -c 'mcp.Tool.new(' "$w/tools.blood")" = 4
show "$D" tests e2e.py 'def (first_demo|authority)|app.count\(\) == 1|permission_denied'
show "$D" docs STATUS.md 'model was a script|real vision model'
tree "$D" "$(item base docs)" olddocs
show "$D" olddocs STATUS.md 'model was a script|real vision model'
for n in 32 33 34 35; do
  (ulimit -f 2048; timeout 15 gh issue view "$n" -R "$D" --json number,state,updatedAt,closedByPullRequestsReferences,body,comments > "$w/$n")
  jq 'del(.body,.comments)' "$w/$n"
done
```

Check merge metadata and local continuity (expect the SHAs above, `success`,
no launcher diff). Use the [native verification procedure](../verification.md)
for the PR, not as a desktop test.

```bash
set -eu
for n in 26 37; do
  timeout 15 gh pr view "$n" -R TrebuchetDynamics/blooddive --json state,baseRefOid,headRefOid,mergeCommit
done
timeout 15 gh pr view 6 -R TrebuchetDynamics/bloodorbi --json state,headRefOid,mergeCommit
timeout 15 gh run view 52931632259 -R TrebuchetDynamics/bloodorbi --json headSha,conclusion,event
merge=a081f0bd7a6ee3c7a1dbae92e186ca9f9da5a7e4
base=e29927a9f406f00952830ddcc90210de0c01b4cd
git merge-base --is-ancestor "$merge" "$base"
git diff --exit-code "$merge" "$base" -- blood.pin scripts/bootstrap scripts/blood scripts/smoke
git diff "$merge" "$base" -- .github/workflows/toolchain.yml
```

Offline documentation guard (shell/awk checks Markdown, not OBCS). Run the
block from the root. Expect exit 0 including `Rejected capability: Bridge proven`
(exit 1 on the modified copy). Restore `planned` if promoted without evidence.

```sh
set -eu
doc=docs/research/predecessor-visual.md
mkdir -p .orbi
check() {
  awk -F ' *[|] *' '
    BEGIN { split("Launch Reproduce Observe Input Compare Retain Replay Cleanup Bridge", op, " ") }
    /^\| / && $2 != "Operation" && $2 !~ /^-/ {
      if (NF != 6 || $2 != op[++n] || !$3 || !$4 ||
          ($2 == "Bridge" ? $5 != "planned" : $5 !~ /^(source|reported|unconfirmed)$/)) {
        print "Rejected capability:", $2, $5; exit 1
      }
    }
    END { if (n != 9) exit 1 }
  ' "$1"
}
check "$doc"
bad=$(mktemp .orbi/table.XXXXXX)
trap 'rm -f "$bad"' EXIT
sed '/^| Bridge /s/ planned / proven /' "$doc" > "$bad"
if check "$bad"; then echo 'False pass'; exit 1; else test "$?" = 1; fi
echo 'Table valid; planned-only promotion rejected'
```

**Attempt result:** GitHub reads, pinned comparisons and table check exited 0;
negative control exited 1 as expected. Temporary check copies removed. No
`blooddive` on this runner's `PATH` (`command -v blooddive` exited 1): missing
local infrastructure, not a product failure. No install, desktop, MCP session,
Pi bridge, provider request, form interaction, visual judgment, independent
replay or runtime cleanup was attempted. No sandbox to remove. Model and cost
unknown. Source absence and permission boundaries above are reproducible;
deployment behavior remains unconfirmed.
