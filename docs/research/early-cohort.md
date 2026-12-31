# B0: what survives of the first ten BloodOrbi outcomes?

**One read-only result and seven merged PRs, then two more merged PRs.**
All nine integrations match their final PR trees. Three PRs have successful
checks on **two different heads**. None of this establishes nine independently
accepted deliveries, nine first tries or an absence of human help. Starting
with surviving outcomes selects against lost and failed work.

Generation Zero · existing ORBI · [#358](https://github.com/TrebuchetDynamics/bloodorbi/issues/358)
· reconstruction run/attempt `fd76d784` · `TrebuchetDynamics/bloodorbi`
(`R_kgDOWoyXww`), `main` · inspected 2026-12-31 18:02–18:07 UTC at
`d6a9fc440392e0c2789fc206a312ed296fc6cb0b`. This is a retrospective public
record, not a new trial. [#11](construction.md) governs counting;
[#16](https://github.com/TrebuchetDynamics/bloodorbi/issues/16) owns the
first-build demonstration and [#210](https://github.com/TrebuchetDynamics/bloodorbi/issues/210)
the protected audit.

## Freeze the two cuts

All clock readings below are **2026-12-31 UTC**, to the displayed second.
These half-open windows include the public closeout messages, not just the
Git commits. Assign each event by occurrence, not by when it was collected.

| Outcome cohort | Window and target range | New source + integration commits | Cumulative non-root commits / tracked files |
|---|---|---:|---:|
| A · first eight | [07:58:51, 10:19:00) · root through [8c2f3553](https://github.com/TrebuchetDynamics/bloodorbi/tree/8c2f355343246600bce9140b94d50246bd97e80d) | 10 + 7 | 17 / 19 |
| B · next two only | [10:19:00, 16:08:00) · after A through [415f8129](https://github.com/TrebuchetDynamics/bloodorbi/tree/415f81293a18ebd71ca0e5e069a8a4b289626c17) | 4 + 2 | 23 / 29 |

- **Root:** parentless, unsigned `1f6b1fb8c31daa46afedbb353d9c252851753255`,
  empty tree `4b825dc642cb6eb9a060e54bf8d69288fbee4904`, both Git dates
  07:58:51. One administrative event; no implementation or originating
  delivery credit. The [#2 inspection](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248534653)
  ran 08:12:04–08:12:46 (42 s, not runner duration). The exception was
  pending then. [#8](https://github.com/TrebuchetDynamics/bloodorbi/issues/8)
  was opened at 08:26:37; the owner decision recorded at 15:18:42 in B
  excepted **only** that empty initialization. Origin remains **unverified**.
- **Protocol boundary:** #2, #3, #4, #5, #10 and the work producing #11
  predate v1. It takes effect at the reviewed merge `42fac03d2016ad46561e0917d6721feb6dcb9b29`,
  GitHub `mergedAt` **09:36:53** (Git committer clock 09:36:52). The merge
  is the boundary, not a retrospective qualification of #11. #102 and #21
  entered progress after it, as did #22 and #23. The latter two issues were
  **born in A**: carry their specifications into B, not two ongoing attempts
  or two extra issue births. No cross-cut running attempt is established.
- These are the [specified outcomes](https://github.com/TrebuchetDynamics/bloodorbi/issues/355),
  not a complete claim-start population. Group by public run for this inventory
  only. A true #11 start cohort needs matched starts; neither unobserved starts
  nor disappearances can be counted from the gaps between rows.

## Attempt register

Each issue links the specification; each run links its start notice and frozen
base. **P** = public `Orbi started Pi`, normal priority, `runner=d8b711fc`,
pre-suite. Use the run as the public attempt key, not proof of a unique
process. The issue, notice, PR and result account is `XelHaku`; no inference
about the person, writer or reviewer behind it. The [reference register](reference-profiles.md)
keeps reported B1 (ORBI 0.7.95 at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`,
one slot at 16:08:47) separate. P is consistent with that prefix, **not** an
installation receipt. Never substitute B1, a historical incident, release,
then-current upstream, later supported version, candidate or self-hosted run.

Revision = first 12 hex of SHA-256 of GitHub's UTF-8 issue `body` without an
added newline. All are creation versions except **#102**: keep the pre-protocol
09:08:10 original `039cf51a3969` and the post-boundary 09:38:24 edit
`UCE_lAHOWoyXw88AAAABuXjeiM8AAAABbZrh6A`
(compiler versus linker PATH, 1,536 MiB fixture cap and reserve checks),
before ready. No other body edit or title change surfaced for these ten;
no PR body edits surfaced. This identifies public text, not what a worker read.

Size = changed paths and text +/− against the first parent, not effort.
`W` = `.github/workflows/toolchain.yml`, `S` = `scripts/`, `R` =
`docs/research/`, `D` = `docs/decisions/`. Both probe sets `C(name)` mean
`compat/name.sh` and `compat/name/{main.blood,package.blood,package.lock}`.
**U** in every row means recovery, retirement and evidence survival unknown;
**Δ** identifies visible post-publication rework, not a recovered attempt.

| Cohort · specification / revision | P run | Task · size | Changed paths | Required checks including focused cases | Public outcome · exclusions / recovery |
|---|---|---|---|---|---|
| A [#2](https://github.com/TrebuchetDynamics/bloodorbi/issues/2) `52976d4c4f72` | [834696c0](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248491358) | Ops audit · 0 | None | Git/API root, ancestry, wrong tree | Contents pass; no construction, PR or CI · U |
| A [#3](https://github.com/TrebuchetDynamics/bloodorbi/issues/3) `4ac24c7dbe1e` | [016ca7a9](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248596344) | Shell bootstrap · 7 +269/−0 | W, `.gitignore`, `blood.pin`, `docs/toolchain.md`, S `blood`, `bootstrap`, `smoke` | T; digest, partial, cache and PATH negatives | #6 merged; not an application build · Δ U |
| A [#4](https://github.com/TrebuchetDynamics/bloodorbi/issues/4) `2595392d6065` | [5788d152](https://github.com/TrebuchetDynamics/bloodorbi/issues/4#issuecomment-8249012414) | Worker guide · 1 +86/−0 | `AGENTS.md` | T; names, links, deleted rule, conflicting instruction | #45 merged; prose not enforcement · U |
| A [#5](https://github.com/TrebuchetDynamics/bloodorbi/issues/5) `25f98772b24f` | [4332fe41](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249218459) | Blood CLI · 8 +230/−20 | W, `AGENTS.md`, `bloodorbi/{main.blood,main_tests.blood,package.blood,package.lock}`, `docs/verification.md`, S `verify` | V; isolated version/help/error, network denial | #80 merged; version only · U |
| A [#10](https://github.com/TrebuchetDynamics/bloodorbi/issues/10) `5fde6e420f5f` | [a406d5fd](https://github.com/TrebuchetDynamics/bloodorbi/issues/10#issuecomment-8249531688) | Visual research · 1 +294/−0 | R `predecessor-visual.md` | V; pinned sources, reject planned-as-proven | #116 merged; no verified vision · U |
| A [#11](https://github.com/TrebuchetDynamics/bloodorbi/issues/11) `7febd4e8bf41` | [5e39b250](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8249965002) | Counting protocol · 1 +267/−0 | R `construction.md` | V; root, retry, orphan, squash, intervention | #142 merged; no automatic attribution · Δ U |
| A [#102](https://github.com/TrebuchetDynamics/bloodorbi/issues/102) `aaa571a14179` | [20689810](https://github.com/TrebuchetDynamics/bloodorbi/issues/102#issuecomment-8250388795) | Shell/storage study · 3 +454/−0 | R `storage.md`, `storage.sh`, `docs/toolchain.md` | V; cold/warm, second checkout, damage and capacity | #176 merged; keep per-checkout, no sharing · Δ U |
| A [#21](https://github.com/TrebuchetDynamics/bloodorbi/issues/21) `a1cddeae9fa3` | [d11c171a](https://github.com/TrebuchetDynamics/bloodorbi/issues/21#issuecomment-8250926819) | OBCS method · 1 +230/−0 | `docs/obcs/reference-testing.md` | V; ledger, bounded Node self-test, omissions | #228 merged; 34 expectations checked, not 35; no suite pass · U |
| B [#22](https://github.com/TrebuchetDynamics/bloodorbi/issues/22) `fc874b1bb13c` | [8f9e7db2](https://github.com/TrebuchetDynamics/bloodorbi/issues/22#issuecomment-8258233594) | Blood process probe · 5 +442/−0 | C(process), D `subprocess.md` | V; upstream process tests, deadlines, descendants, namespace denial | #352 merged; [no-go for containment](../decisions/subprocess.md), escaped descendant · U |
| B [#23](https://github.com/TrebuchetDynamics/bloodorbi/issues/23) `d27ad8cfae65` | [8ba1ee92](https://github.com/TrebuchetDynamics/bloodorbi/issues/23#issuecomment-8258739102) | Blood data probe · 6 +416/−0 | W, C(data), D `evidence.md` | V and `compat/data.sh`; codec, two writers, interruption, clock rollback | #353 merged; [decode-only assertion failed (101)](../decisions/evidence.md), exact re-encoding required; no power-loss guarantee · U |

**T** = Ubuntu 24.04 `smoke` on PR head: shell syntax, pinned Blood 0.0.28
bootstrap, version/help, offline smoke and clean status. #6 added timeouts on
its second head. **V** adds verification script syntax, `--help-all`, native
check/lint/test/build and CLI smoke via `scripts/verify`, Git identity/status
and `git diff --check`. #353 also runs `sh compat/data.sh`. Inspect W **at
that head**. A green job is not proof of every issue-specific check (notably the
isolated probe in #22), its unchanged strength or local execution. Complexity
is specified as medium/low/medium for #3/#4/#5; #2 says small. No common
complexity scale, full local command/exit history or branch-rule snapshot.

## Event ledger

Birth = issue creation. Ready and progress are `ai-ready` and `ai-in-progress`
label additions, not selection or durable claim. Start = notice creation,
not workspace acquisition, engine launch or first effect. Publish = PR
creation or #2 evidence post. Close = issue `closedAt`, not finalization.
The progress history links give **revision counts including initial text**
(`userContentEdits`), then first edit showing role `review` by `editedAt`.
Result links give the later ORBI message time, **not** the verdict time.

| Issue | Birth | Ready | Progress | Start | Publish | Progress versions · first review | Merge | Close | Result |
|---|---|---|---|---|---|---|---|---|---|
| #2 | 08:08:09 | 08:08:17 | 08:11:40 | 08:11:41 | 08:13:44 | [9](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248491732) · n/a | n/a | 08:13:49 | [08:13:52](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248537241) |
| #3 | 08:10:50 | 08:14:32 | 08:16:39 | 08:16:41 | 08:23:38 | [42](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248597143) · 08:26:44 | 08:31:50 | 08:31:51 | [08:31:57](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248912953) |
| #4 | 08:10:57 | 08:32:21 | 08:36:42 | 08:36:44 | 08:40:08 | [19](https://github.com/TrebuchetDynamics/bloodorbi/issues/4#issuecomment-8249013268) · 08:41:47 | 08:42:27 | 08:42:28 | [08:42:33](https://github.com/TrebuchetDynamics/bloodorbi/issues/4#issuecomment-8249132080) |
| #5 | 08:11:05 | 08:43:08 | 08:46:43 | 08:46:45 | 08:53:19 | [34](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249219213) · 08:56:46 | 08:57:34 | 08:57:35 | [08:57:40](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631) |
| #10 | 08:26:57 | 08:57:58 | 09:01:49 | 09:01:50 | 09:10:23 | [39](https://github.com/TrebuchetDynamics/bloodorbi/issues/10#issuecomment-8249532433) · 09:16:46 | 09:18:07 | 09:18:08 | [09:18:13](https://github.com/TrebuchetDynamics/bloodorbi/issues/10#issuecomment-8249890532) |
| #11 | 08:27:07 | 09:18:26 | 09:21:45 | 09:21:46 | 09:28:50 | [40](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8249965727) · 09:31:47 | 09:36:53 | 09:36:54 | [09:36:59](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8250288137) |
| #102 | 09:08:10 | 09:38:35 | 09:41:45 | 09:41:46 | 09:53:33 | [58](https://github.com/TrebuchetDynamics/bloodorbi/issues/102#issuecomment-8250389545) · 09:56:49 | 10:01:55 | 10:01:56 | [10:02:01](https://github.com/TrebuchetDynamics/bloodorbi/issues/102#issuecomment-8250821037) |
| #21 | 08:28:57 | 10:03:34 | 10:06:47 | 10:06:48 | 10:14:26 | [38](https://github.com/TrebuchetDynamics/bloodorbi/issues/21#issuecomment-8250927726) · 10:16:49 | 10:18:08 | 10:18:09 | [10:18:15](https://github.com/TrebuchetDynamics/bloodorbi/issues/21#issuecomment-8251175799) |
| #22 | 08:29:07 | 15:30:06 | 15:31:49 | 15:31:50 | 15:42:45 | [49](https://github.com/TrebuchetDynamics/bloodorbi/issues/22#issuecomment-8258234671) · 15:46:48 | 15:48:18 | 15:48:19 | [15:48:24](https://github.com/TrebuchetDynamics/bloodorbi/issues/22#issuecomment-8258662361) |
| #23 | 08:29:17 | 15:49:38 | 15:51:47 | 15:51:49 | 16:01:55 | [40](https://github.com/TrebuchetDynamics/bloodorbi/issues/23#issuecomment-8258739941) · 16:06:49 | 16:07:48 | 16:07:49 | [16:07:54](https://github.com/TrebuchetDynamics/bloodorbi/issues/23#issuecomment-8259112790) |

## Reconcile Git and GitHub

**Forward:** start base → PR `Fixes` and run marker → ordered source commits
→ final CI → merge → result reporting review. **Reverse:** walk every target merge
back to its ordered parents (base first, final head second); walk each head
back to base and match its PR, issue and run. Below, `commit:tree` uses
unique prefixes. Each intermediate commit has the base as parent; the final
head follows it or descends directly from base. Each merge has the **same
tree as its final head**. Job links show successful `smoke` completion UTC,
all attempt 1, not repeated construction attempts.

| Issue → PR | Base:tree | Intermediate:tree · earlier CI | Final head:tree · final CI | Merge:tree | ORBI result |
|---|---|---|---|---|---|
| #3 → [#6](https://github.com/TrebuchetDynamics/bloodorbi/pull/6) | 1f6b1fb8:4b825dc6 | 9ddec7e7:2773659f [08:24:04](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52930855265/job/163873032728) | 55899fe1:4231c559 [08:29:53](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52931632259/job/163875677932) | a081f0bd:4231c559 | Named |
| #4 → [#45](https://github.com/TrebuchetDynamics/bloodorbi/pull/45) | a081f0bd:4231c559 | — | aa831a55:9e979367 [08:40:28](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52933092717/job/163880471684) | c4f4f3bc:9e979367 | Summary |
| #5 → [#80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) | c4f4f3bc:9e979367 | — | 4e6dea33:a0cecc78 [08:53:56](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301) | e29927a9:a0cecc78 | Summary |
| #10 → [#116](https://github.com/TrebuchetDynamics/bloodorbi/pull/116) | e29927a9:a0cecc78 | — | 1606cd5a:200ecc89 [09:11:06](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52937211378/job/163894223886) | cb654ee0:200ecc89 | Summary |
| #11 → [#142](https://github.com/TrebuchetDynamics/bloodorbi/pull/142) | cb654ee0:200ecc89 | eefd5c0d:cf0fd9b2 [09:29:47](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52939813868/job/163902940502) | 94d1bbcb:76c1a43d [09:34:39](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52940546335/job/163905384599) | 42fac03d:76c1a43d | Named |
| #102 → [#176](https://github.com/TrebuchetDynamics/bloodorbi/pull/176) | 42fac03d:76c1a43d | 96b2921a:1b35e365 [09:54:10](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52943257600/job/163914452441) | f3ace493:f5a2479d [10:01:38](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52944214255/job/163917669604) | f10e3be9:f5a2479d | Named |
| #21 → [#228](https://github.com/TrebuchetDynamics/bloodorbi/pull/228) | f10e3be9:f5a2479d | — | f235b59d:c3605b29 [10:15:03](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52946175338/job/163924207741) | 8c2f3553:c3605b29 | Summary |
| #22 → [#352](https://github.com/TrebuchetDynamics/bloodorbi/pull/352) | 8c2f3553:c3605b29 | eceef413:9470df87 pre-PR | a568f972:6aba4803 [15:43:30](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52992855662/job/164079581525) | d3a0a79a:6aba4803 | Summary |
| #23 → [#353](https://github.com/TrebuchetDynamics/bloodorbi/pull/353) | d3a0a79a:6aba4803 | 2ab2e24d:5ff5a268 pre-PR | 1c47fde5:c23cff28 [16:02:42](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52995668493/job/164089010910) | 415f8129:c23cff28 | Summary |

All 14 reachable file-bearing source commits map once; no extra target
commits, reversals or unexplained tree deltas through B. Integrations are
not additional implementations. B touched 11 paths but W already existed.
The #2 audit intentionally has no PR. Deleted branches, unpushed work,
failed dispatches and missing receipts cannot be enumerated from this graph.

**ODO-0004.** The progress histories show `review` / `edit` revisions at
08:28:21 and 08:28:37 (#6, timeout/cache changes), 09:32:53 and 09:33:24
(#142, unknown counts and example checks), and 09:59:27 (#176, acquisition
bounds and revision link). These are publication times. The head changed
and CI ran again in each case. In B both source commits already predate PR
creation; no earlier head job surfaced. Two commits alone do not imply a
review edit.

All nine linked results report one review round and zero external commits.
**Named** says “pass recorded on” the final SHA; **Summary** says “pass,
no findings” without naming a reviewed SHA. No GitHub PR reviews surfaced.
Neither message proves who made an edit, what an isolated reviewer actually
saw, or a fresh independent verdict after repair. Do not transfer a pass by
rewriting its SHA. The later [#413 control](https://github.com/TrebuchetDynamics/bloodorbi/issues/413)
concerns a different, post-verdict base advance, not a finding against these rows.

## How much could be reconstructed?

Coverage here counts **sourced event fields / expected applicable fields**
by outcome cohort (higher is better). Count each field once regardless of
messages. This local inventory measures availability, not evidence quality.

- Six public fields on each row: birth, ready, in-progress, start notice,
  publication and close. Count inherited birth metadata for B's records,
  but assign the birth events to A.
- Ten missing on **every** row: selection, authoritative claim, workspace
  acquisition, actual launch, first execution effect, complete independent
  verification, in-session repair history, finalization, resource retirement
  and subsequent defect disposition. A progress phase (even #4's `worktree`
  at 08:37:14), `tests: passed`, a commit date or a close label cannot fill them.
- PRs only: add final-head CI job, GitHub merge and explicit ORBI verdict-head
  reference. First two sourced for nine; third for the three Named rows only.
  For each observed head replacement add one applicable old→new CI linkage,
  sourced in all three. These fields do not apply to read-only #2.

Pool counts, not percentages. **A: 68/152** = `(6 + 3×10 + 4×8) / (16 + 3×20 + 4×19)`
for ops, Named and Summary respectively. **B: 16/38** = `(2×8) / (2×19)`.
New evidence of
another attempt or replacement requires a dated revision, not a silent change
of denominator. The number of missing attempts is itself unknown.

**Time to merge:** `mergedAt − claimedAt` in seconds for the same repository,
attempt and accepted clock boundary only. **0/9 matched claims**, all nine
durations unknown; #2 has no merge. Do not subtract a ready label, progress
edit, Git date or elapsed display. Only observed ongoing exposure at cutoff
is right-censored. Lost contact is missing, not a failure or a censor.

Also unknown: effective controller/binary digest, authority and settings per
attempt, concurrency, prompt, model, session/resume chain, operator effort,
human decisions beyond the recorded exception, usage, prices and paid totals.
[ODO-0001](odo-0001.md) reports eight BloodOrbi removals, not an independent
crosswalk to A. No attribution of cleanup or loss by matching counts. Keep
later defects, reversals and repairs linked by original scope and revision;
a later change is not itself a defect. No complete follow-up horizon here.

## Rejection and replay

Synthetic controls, **not** additional observations:

| Perturbation | Required result |
|---|---|
| Substitute `9ddec7e7` for #6's final `55899fe1`, keeping the earlier green job | **Rejected: stale head**. It is not `a081f0bd^2`; invalidate verification and review. Restore the actual head and require fresh matching receipts. |
| Remove the independent dispatch receipt from an otherwise complete #142-shaped case | Keep the merge and jobs, mark the attempt link missing, withhold attribution. Recover the authorized receipt; neither Git identity nor the marker repairs it. |
| Fail try 1; dispatch try 2, resume it, ingest the same retry and resume twice | Two attempts, one failure, one resume, at most one delivery. Deduplicate identical receipt IDs within project and attempt; quarantine conflicting copies. Do not deduplicate the genuine second dispatch. |
| Matched claim 10:17:00, merge 10:18:08; another claim 10:18:30 observed running to A cutoff | First duration 68 s. Second censored at 30 s; a merge at 10:19:00 belongs to B as linked follow-up, not a new start. Without continued observation leave duration unknown. |

From a full checkout, use `timeout 10 git --no-pager --no-replace-objects log --reverse --format='%H %P %T %cI' 415f8129`
and repeat with `--first-parent`. For each cut use `timeout 10 git rev-list --count 1f6b1fb8..CUT`
and count `timeout 10 git ls-tree -r --name-only CUT` entries. For each merge M compare
`timeout 10 git rev-parse M^1 M^2 M^2^{tree} M^{tree}` and inspect
`timeout 10 git --no-pager diff --numstat --no-renames --diff-algorithm=myers M^1 M`.
For example, `timeout 10 git rev-parse a081f0bd^2 55899fe1` must succeed
and print two identical IDs. Substitute `9ddec7e7` and the IDs differ:
reject the match even though both objects resolve.

Follow the links, or use read-only GitHub queries: `timeout 20 gh issue view 3 --json id,createdAt,closedAt,comments`,
`timeout 20 gh pr view 6 --json id,body,baseRefOid,headRefOid,createdAt,mergedAt,mergeCommit,reviews`
and `timeout 20 gh run view 52931632259 --json attempt,headSha,jobs,conclusion`.
Repeat per row and earlier job. Compare GitHub GraphQL `Issue.body` bytes,
`timelineItems` label and rename events, issue/PR and comment `userContentEdits`
(including original, `editedAt`, deletion state and role/phase), not just the
latest progress text. Check page totals and revision identity. Git objects
are immutable; public messages and jobs can change or expire. A missing page,
clock conflict, ambiguous ID, quota refusal or deleted source blocks the
affected field and dependent judgments. Record source, row, UTC, bounded
reason and missing range; do not retry a denied effect or publish raw logs.

## Controlled handoff, not a qualification

Match the linked issues and PRs by GitHub node ID as well as number before
import. A different ID blocks the join even if the title and run match.

| Issue / PR | Issue `id` | PR `id` |
|---|---|---|
| #2 / none | `I_kwDOWoyXw88AAAABuWrPTQ` | n/a |
| #3 / #6 | `I_kwDOWoyXw88AAAABuWtnmA` | `PR_kwDOWoyXw88AAAABbyVMrw` |
| #4 / #45 | `I_kwDOWoyXw88AAAABuWtusA` | `PR_kwDOWoyXw88AAAABbyhhzw` |
| #5 / #80 | `I_kwDOWoyXw88AAAABuWt2CA` | `PR_kwDOWoyXw88AAAABbysBiQ` |
| #10 / #116 | `I_kwDOWoyXw88AAAABuW8ndQ` | `PR_kwDOWoyXw88AAAABby59Vg` |
| #11 / #142 | `I_kwDOWoyXw88AAAABuW8xhg` | `PR_kwDOWoyXw88AAAABbzIf7g` |
| #102 / #176 | `I_kwDOWoyXw88AAAABuXjeiA` | `PR_kwDOWoyXw88AAAABbzcgnQ` |
| #21 / #228 | `I_kwDOWoyXw88AAAABuW-ZMg` | `PR_kwDOWoyXw88AAAABbzuKiw` |
| #22 / #352 | `I_kwDOWoyXw88AAAABuW-izQ` | `PR_kwDOWoyXw88AAAABb4G4LQ` |
| #23 / #353 | `I_kwDOWoyXw88AAAABuW-rwA` | `PR_kwDOWoyXw88AAAABb4X1zQ` |

Keep this sanitized index and original public locators separate from protected
receipts. Only after [#367 authority](https://github.com/TrebuchetDynamics/bloodorbi/issues/367)
and [#368 identity checks](https://github.com/TrebuchetDynamics/bloodorbi/issues/368),
pass approved, bounded, redacted offline snapshots to [#369](https://github.com/TrebuchetDynamics/bloodorbi/issues/369).
Bind repository and issue/PR node IDs, specification revision, generation,
profile, run/attempt and predecessor attempt, event/issuer, occurrence and
capture UTC, source revision/digest, redaction reference, cutoff and gaps.
Resolve prefixes to full objects. Reconcile both directions on shuffled and
duplicated pages; retain unmatched, conflicting, denied, failed, cancelled,
abandoned, censored and later records. Append corrections without changing
B0 or reviving work. No live access, cleanup or release authority follows.

Following [#21](../obcs/reference-testing.md) and the [OBCS charter](../obcs/README.md),
these are **proposed independent assertions, not run**. Compare observed
effects to frozen rules, not to predecessor agreement.

| Controls | What an independent observer should reject |
|---|---|
| L2 · L3 · L4 · G3 | Restart before ownership reconciliation; unreasoned or unbounded retries; pressure spilling into unrelated work or cleanup reserve; a resumed session counted as a fresh launch or unreaped after cancellation. |
| H1 · H2 [#60](https://github.com/TrebuchetDynamics/bloodorbi/issues/60) · H3 [#61](https://github.com/TrebuchetDynamics/bloodorbi/issues/61) | Missing or out-of-scope diff, a local claim instead of independent required checks, or a green result after dropping a required test. |
| I1 · I2 [#62](https://github.com/TrebuchetDynamics/bloodorbi/issues/62) · I3 [#63](https://github.com/TrebuchetDynamics/bloodorbi/issues/63) | Invalid or stale verdict, writer reviewing its own fix, or repeated repair without new evidence and a bound. Require isolated read-only review of the actual revision. |
| J1 · J3 · O1 | Unaccounted API attempts or ignored cooldown, merge on empty/stale checks or absent owner approval, judgment on a missing page. |
| G5 · M4 | Unpriced usage counted as free, duplicate billing, or a hard stop leaving owned descendants running. |
| O4 · P1 — [#77](https://github.com/TrebuchetDynamics/bloodorbi/issues/77), [#78](https://github.com/TrebuchetDynamics/bloodorbi/issues/78) | Lost failures, changed cohorts or defects inferred from edits; orphan implementation, mismatched integration or attribution by author string. |

**Baseline partial.** No comparison for `BO10X-INTERVENTION-001`,
`BO10X-LAUNCH-001`, `BO10X-COST-001`, `BO10X-THROUGHPUT-001` or
`BO10X-FAILURE-001`: no complete attempt denominator, calibrated exposure or
independent acceptance chain. Zero denominator means undefined. Require a
frozen comparable pair, complete applicable OBCS, unchanged security and
acceptance, fresh checks and independent review, recovery and cleanup,
independent replay and a predeclared interval supporting any threshold.
Report losses and smaller gains too; a failed guard invalidates comparison.
Preserve [#197](https://github.com/TrebuchetDynamics/bloodorbi/issues/197)
Gates 1–14, ODO sustainability (15), performance evidence (16) and the
subsequent engine gate (17). No score authorizes handover.
