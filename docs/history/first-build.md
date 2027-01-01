# Demonstration 1 · First files and native execution

**The build is reproducible. Historical attribution is blocked.** The first
public native CLI success I could verify is [job 163886393301](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
on `4e6dea333b39bea7654d7b335fc2a646565405dd` (H), not the root, the
compiler smoke test or the subsequent guide. The earliest private execution
and who produced the changes remain unknown. No delivery credit or release.

[Assignment #16](https://github.com/TrebuchetDynamics/bloodorbi/issues/16#issuecomment-8272546650)
(`I_kwDOWoyXw88AAAABuW9gxw`) · Generation Zero, existing ORBI · run/attempt
`984325d2` · 2027-01-01 UTC · `TrebuchetDynamics/bloodorbi` (`R_kgDOWoyXww`),
main initially frozen at `ba5a5149176336049a5be7a1e2f4aab62901a5dc`. Retrospective,
pre-suite window [2026-12-31T07:58:51Z, 2026-12-31T08:57:35Z); later
reports are follow-up. The comparison below uses the updated #525 base.

## What landed on 2026-12-31 (UTC)

**Administration only.** [Root](https://github.com/TrebuchetDynamics/bloodorbi/commit/1f6b1fb8c31daa46afedbb353d9c252851753255)
`1f6b1fb8c31daa46afedbb353d9c252851753255` at 07:58:51 is parentless,
unsigned, tree `4b825dc642cb6eb9a060e54bf8d69288fbee4904`. Local object
inspection below and `timeout 20 gh api repos/TrebuchetDynamics/bloodorbi/git/commits/1f6b1fb8c31daa46afedbb353d9c252851753255`
confirm the [independent contents audit](https://github.com/TrebuchetDynamics/bloodorbi/issues/2#issuecomment-8248534653):
zero bytes, entries and root changes. That audit left the exception pending.
The [operator's conditional classification in #16](https://github.com/TrebuchetDynamics/bloodorbi/issues/16)
therefore applies: one approved empty administrative event, **origin unknown**.
Audit `834696c0` at 08:12:04–08:12:46 was a later read-only operation,
not the creator or a construction attempt.

Each start links the frozen base and branch `orbi/TrebuchetDynamics-bloodorbi-issue-N`
for issue N. PR bodies and Runner reports carry the corresponding `orbi:run`
marker. Run IDs identify attempts here; no separate public attempt key observed.
Each merge has parents **previous main tip, final PR head**, and the full tree
of that head. The [Blood check](first_build.blood) pins the full IDs, branches,
markers, check identities and per-PR paths, blob IDs and statuses.

| Start → PR · run | Source SHA → successful Actions smoke | Runner review report → integration at UTC · tree |
| --- | --- | --- |
| [#3](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248596344) → [#6](https://github.com/TrebuchetDynamics/bloodorbi/pull/6) · `016ca7a9` | [9ddec7e72b81c40d630283d06cce2e16d8dba05e](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52930855265/job/163873032728) then [55899fe15c615f20e94efc42c15b1e10cff0f286](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52931632259/job/163875677932) | [pass recorded on 55899fe](https://github.com/TrebuchetDynamics/bloodorbi/issues/3#issuecomment-8248912953) → `a081f0bd7a6ee3c7a1dbae92e186ca9f9da5a7e4` 08:31:50 · `4231c55913a4397ad5aa534db0fb907d14c52921` |
| [#4](https://github.com/TrebuchetDynamics/bloodorbi/issues/4#issuecomment-8249012414) → [#45](https://github.com/TrebuchetDynamics/bloodorbi/pull/45) · `5788d152` | [aa831a55ae1798d7e804d79897070217c9384b97](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52933092717/job/163880471684) | [pass, no findings](https://github.com/TrebuchetDynamics/bloodorbi/issues/4#issuecomment-8249132080) → `c4f4f3bc98d83dc2ad9751e5f6e447c628c254f7` 08:42:27 · `9e9793673c0f77c4b1336af098f69270e3dad0db` |
| [#5](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249218459) → [#80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) · `4332fe41` | [4e6dea333b39bea7654d7b335fc2a646565405dd](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301) | [pass, no findings](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631) → `e29927a9f406f00952830ddcc90210de0c01b4cd` 08:57:34 · `a0cecc788489a9ccc3f8f11adb0da2e712a2e546` |

- First nonempty source `9ddec7e` has tree `2773659fd9b071516795666018ef45a26a7227dc`:
  workflow, `.gitignore`, pin, toolchain guide, launcher, bootstrap and smoke.
  Its child changed the workflow, guide, bootstrap and smoke to bound probes
  and isolate cache overrides. Hence the second CI subject, not reuse of the
  first green job. Neither ran an application. #45 added `AGENTS.md`.
- #80 added the four `bloodorbi/` files, verification guide and `scripts/verify`;
  it modified the workflow and worker guide. The [workflow at H](https://github.com/TrebuchetDynamics/bloodorbi/blob/4e6dea333b39bea7654d7b335fc2a646565405dd/.github/workflows/toolchain.yml)
  checks out the PR head. `timeout 30 gh run view --log --job 163886393301`
  (inspect only sanitized fields) showed H, the compiler identity below,
  3/3 native tests at 08:53:53 and `bloodorbi version (exit 0)` at
  08:53:54.7400468, then `bloodorbi 0.1.0-dev`, the other three cases and
  `Native CLI smoke passed`. Run `52934865490`, attempt 1, completed green.
  No historical application digest inferred from today's binary.
- Four file-bearing source commits (7, 4, 1, 8 changed paths), three
  integrations (7, 1, 8), 14 final files, **zero credited deliveries**.
  These are different units. The two single-commit review subjects are
  inferred from PR membership, not stated in the summaries. All three PR
  review lists were empty; none of the summaries proves the raw verdict.

**Protocol, outside these counts.** [#11](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8249965002)
`5e39b250`, [#142](https://github.com/TrebuchetDynamics/bloodorbi/pull/142), base
`cb654ee0d56eb681e1f16d9d4821c2e7c1a37621`: [initial green](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52939813868/job/163902940502)
`eefd5c0d5814e7de93cbfb826e596debc40260ba` superseded by unknown-count
and example checks, [green](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52940546335/job/163905384599)
`94d1bbcbb4773adb61fc1c11c10f770550b42f0e`, [reported pass](https://github.com/TrebuchetDynamics/bloodorbi/issues/11#issuecomment-8250288137),
same tree merged as `42fac03d2016ad46561e0917d6721feb6dcb9b29` at 09:36:53.
[Construction v1](../research/construction.md) thus postdates #5. No subsequent
first-parent changes to that protocol, the package, pin or four native scripts
through the updated base. Verification docs and CI gained checks, not a revert.

## Reconcile the public evidence

From a full checkout after [pinned setup](../toolchain.md), use POSIX shell,
Git and read-only GitHub CLI access. Shell collects public metadata and drives
the process controls; the standalone, standard-library-only Blood script
compares the two directions against the frozen projection, not against the
candidate. Do not pass private receipts on the command line. A read failure
blocks the comparison. The first window fits one page per query.

```sh
(
set -eu
export GIT_NO_REPLACE_OBJECTS=1 GIT_PAGER=cat
root=1f6b1fb8c31daa46afedbb353d9c252851753255
end=e29927a9f406f00952830ddcc90210de0c01b4cd
base=e3bbd16097de8d98329c6144f823ec038f616900
R=repos/TrebuchetDynamics/bloodorbi
mkdir -p .orbi
t=$(mktemp -d .orbi/proof.XXXXXX)
trap 'rm -rf "$t"' EXIT
test "$(git show -s --format='%P:%T:%G?' "$root")" = ':4b825dc642cb6eb9a060e54bf8d69288fbee4904:N'
test "$(git cat-file -s "$root^{tree}")" = 0
git ls-tree -r "$root" >"$t/root"
git diff-tree --root -r "$root" >>"$t/root"
test ! -s "$t/root"
timeout 10 git log --reverse --topo-order --format='%H %T %P' "$root..$end"
sources=$(git rev-list --reverse --topo-order --no-merges "$root..$end")
for h in $sources; do
  git diff-tree -r --no-commit-id "$h" >"$t/$h"
  test -s "$t/$h"
  echo "source $h"
  timeout 20 gh api "$R/commits/$h/check-runs?filter=all&per_page=100" --jq '.check_runs[]|["check",.head_sha,.id,.app.slug,.name,.status,.conclusion]|join(" ")'
done >"$t/public"
for pair in 6:a081f0bd7a6ee3c7a1dbae92e186ca9f9da5a7e4 45:c4f4f3bc98d83dc2ad9751e5f6e447c628c254f7 80:$end; do
  n=${pair%:*}; m=${pair#*:}
  git merge-base --is-ancestor "$m" "$base"
  git diff --exit-code "$m^2" "$m"
  timeout 20 gh api "$R/pulls/$n" --jq '["pr",.number,.head.ref,(.body|split("\n")[0]),.head.sha,.merge_commit_sha,(.merged|tostring)]|join(" ")' >>"$t/public"
  timeout 20 gh api "$R/pulls/$n/files?per_page=100" --jq ".[]|[\"file\",\"$n\",.filename,.sha,.status]|join(\" \")" >"$t/files"
  git diff --no-renames --raw --no-abbrev "$m^1" "$m" >"$t/raw"
  awk -v n="$n" '$5!~/^[AM]$/ {exit 1} {print "file",n,$6,$4,($5=="A"?"added":"modified")}' "$t/raw" >"$t/local"
  cmp "$t/local" "$t/files"
  cat "$t/files" >>"$t/public"
done
for id in 8248912953 8249132080 8249444631; do
  timeout 20 gh api "$R/issues/comments/$id" --jq '["summary",.id,(.body|split("\n")[]|select(startswith("- review: ") or startswith("- merge_commit=") or startswith("- run_id=")))]|join(" ")' >>"$t/public"
done
sha256sum "$t/public"
check() { timeout 60 scripts/blood run --offline docs/history/first_build.blood -- "$(cat "$1")"; }
check "$t/public"
reject() {
  sed "$1" "$t/public" >"$t/fixture"
  rc=0; check "$t/fixture" >"$t/log" 2>&1 || rc=$?
  test "$rc" = 1 && grep -F "gap: sources=4 evidence=$2 exceptions=$3" "$t/log" || { cat "$t/log"; exit 1; }
}
reject '/^check 4e6dea3/d' 25 1
reject '/^summary 8248912953/d' 25 1
reject '$a file 80 extra 77dc4f5c01252704c951464f7d3ed7c32b83c2ee added' 27 1
reject '/^check /s/4e6dea333b39bea7654d7b335fc2a646565405dd/12b09ef9ffc6dfbc55575589859d8d8a50449589/' 26 2
reject '/^file 80 bloodorbi\/main.blood /s/77dc/77dd/' 26 2
reject '/^check 9ddec7e/p' 27 1
check "$t/public"
)
```

Observed public projection SHA-256 `0deab11c36c75a5cd1cca50a4c153f31f5856c7d778751822ed3a87cb76a5127`
(including final LF; **not** a custodian digest). Before and after: exit 0,
`sources=4 evidence=26 exceptions=0` (4 jobs, 3 PRs, 16 files, 3 summaries).
Synthetic controls all exit 1: omitted job or summary, extra file or duplicate
job each gives one exception; later check head or altered blob gives two
(unexpected plus missing). Restore the original evidence and rerun; do not
change pins to fit a discrepancy. Zero public mismatches does not clear custody.

## Separate guide subject · historical credit held

[#14](https://github.com/TrebuchetDynamics/bloodorbi/issues/14#issuecomment-8259834373)
`31386bf5` → [#365](https://github.com/TrebuchetDynamics/bloodorbi/pull/365).
From `415f81293a18ebd71ca0e5e069a8a4b289626c17`, [green A](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53001915420/job/164109968340)
`85cdfe9d7d571bed8d84c2ba3980d361ab237659` absorbed main
`332aa60573cbe79194e85cef94605f35d44f93df` (worker guide and architecture).
README stayed blob `1e305a0850a6a138b3acd598564dfda4b566dac2` but the tree
changed, requiring fresh checks **and review**. [Final guide F](https://github.com/TrebuchetDynamics/bloodorbi/blob/12b09ef9ffc6dfbc55575589859d8d8a50449589/README.md)
passed [new CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53002532370/job/164112037543);
integration M had no separate check. The [summary](https://github.com/TrebuchetDynamics/bloodorbi/issues/14#issuecomment-8260129826)
names F, but [independent assessment #413, run 4174597a](https://github.com/TrebuchetDynamics/bloodorbi/issues/413#issuecomment-8271784210)
found the content technically consistent and **0/1 direct final-head approvals
observed**. The reported pass concerned A before base absorption. Preserve that
hold: a current replay neither backdates review nor approves #14.

## Native replay · 2027-01-01 UTC · #16 only

Use the [Linux prerequisites](../verification.md) including working child
tracing. No installation or host change here. Initial H trial: even with LLD
first, local Clang found an adjacent GNU ld 2.42 alias (`--threads=1`
unrecognized); `scripts/verify` exited 2, all three tests refused. Discarded
that checkout. Selected the installed LLVM LLD 23.1.5 directory followed by
`/usr/bin:/bin` on process PATH (system Clang); no alias, pin or script edits.

[Pin](../../blood.pin) blob `5754c241ab8c83d9ccce141b8482fc01fba21e31`:
Blood v0.0.28 at `c3b7430d145ebedb7248e0b92a86780d14c8c211`, 149681457-byte
archive SHA-256 `6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b`.
Each bootstrap checked archive and installed tree; observed
`blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)` and compiler SHA-256
`988ce52183d0709b86602a9cc49d8a83282b25a636c196c384806868568cba10`.

Run from the assigned checkout, with no other changes in the disposable copies.
F and M both resolved to full tree `5cf839d34aa17be4286a48b2c9575841e9527377`;
only F was built for the guide. All commands exit 0 unless noted.

```sh
(
set -eu
export GIT_NO_REPLACE_OBJECTS=1 GIT_PAGER=cat
H=4e6dea333b39bea7654d7b335fc2a646565405dd
F=12b09ef9ffc6dfbc55575589859d8d8a50449589
M=2323f213fe211b9f8789c1fa7ac4b519120f0147
timeout 10 git show "$F:README.md"
test "$(git rev-parse "$F^{tree}")" = "$(git rev-parse "$M^{tree}")"
git diff --exit-code "$F" "$M"
mkdir -p .orbi
t=$(mktemp -d .orbi/history.XXXXXX)
trap 'if test -f "$t/copy/.git"; then timeout 30 git worktree remove --force "$t/copy"; fi; rm -f "$t/err" "$t/out"; rmdir "$t"' EXIT
for trial in first repeat guide; do
  rev=$H; if test "$trial" = guide; then rev=$F; fi
  timeout 30 git worktree add --detach "$t/copy" "$rev"
  (
    cd "$t/copy"
    git rev-parse HEAD HEAD^{tree}
    test "$(git rev-parse HEAD)" = "$rev"
    status=$(git status --porcelain); test -z "$status"; test ! -e .tools; test ! -e build
    sh -n scripts/bootstrap; sh -n scripts/blood; sh -n scripts/verify
    if test "$trial" = guide; then
      rc=0; timeout 300 scripts/verify 2>../err || rc=$?; test "$rc" = 1
      grep -Fx 'Blood: Run scripts/bootstrap first' ../err; rm ../err; rmdir build
    fi
    timeout 240 scripts/bootstrap
    timeout 15 scripts/blood --version
    timeout 15 scripts/blood --help >/dev/null
    timeout 15 scripts/blood --help-all >/dev/null
    timeout 180 scripts/smoke
    timeout 300 scripts/verify
    sha256sum build/bloodorbi
    if test "$trial" = guide; then
      rc=0; timeout 10 build/bloodorbi bogus >../out 2>../err || rc=$?
      test "$rc" = 2; test ! -s ../out
      grep -Fx 'Unknown command. Usage: bloodorbi version | --version' ../err; rm ../err ../out
    fi
    timeout 10 build/bloodorbi version
    git diff --check; status=$(git status --porcelain); test -z "$status"
    if test "$trial" = first; then
      rm build/bloodorbi
      sed -i 's/assert main()? == 2/assert main()? == 0/' bloodorbi/main_tests.blood
      rc=0; timeout 300 scripts/verify || rc=$?; test "$rc" = 1; test ! -e build/bloodorbi
    fi
  )
  timeout 30 git worktree remove --force "$t/copy"; test ! -e "$t/copy"
done
)
```

| Subject and interval | Observed effects per clean copy | Control and recovery |
| --- | --- | --- |
| H 04:00:34–04:00:58 | 3/3 tests, 1 ELF x86-64, 4 CLI cases | After success, deleted output and inverted one assertion: `2 != 0`, 2 passed, 1 failed, exit 1, 0 new executables. |
| H 04:00:58–04:01:21 | 3/3, 1 ELF, 4 cases | New checkout, same counts and digest. |
| F 04:01:21–04:01:44 | 3/3, 1 ELF, 4 cases | No cache → `Blood: Run scripts/bootstrap first` (1); pinned bootstrap repaired it. Separate `bogus` → usage error on stderr only (2); `version` → `bloodorbi 0.1.0-dev` (0). |

All three: zero lint findings, no skips/refusals, offline smoke passed,
`version`/`--version` identical (0), no argument usage (0), `bogus` (2),
empty homes, zero traced network calls. Separate version example succeeded
each time. Local executable SHA-256 `f31430798da40a988cd5f41642ac33be89a65b9fccc2d739a062fc7897ac0155`.
Clean Git status before and after the successful paths; all disposable
worktrees, caches, outputs and control fixtures removed. Historical cleanup,
failed or abandoned attempts outside public coverage and their costs unknown.

## What still blocks credit

[Custody request](https://github.com/TrebuchetDynamics/bloodorbi/issues/16#issuecomment-8272559042)
sent 2027-01-01T03:57:54Z to the operator and [independent custodian](https://github.com/TrebuchetDynamics/bloodorbi/issues/9).
No read-only sanitized manifest, issuer, digest, capture/expiry or retention
deadline supplied at observation; timely preservation cannot be confirmed.
Reconcile dispatch, attempts including failures, changes, execution, original
review subjects, CI, integration and cleanup both ways before attribution.
Human scope and the conditional administrative decision are operator inputs;
who prepared the host, initialized the repository or intervened in deliveries,
intervention totals and unassisted status are unknown. No manual implementation
inferred. Pi starts are reported, not independently witnessed. Model, prompt revision,
cost and running controller digest unknown.

Real GitHub reads and local native execution only. Synthetic manifest faults,
assertion and bootstrap fixtures are not historical failures. No provider,
model trial, graphics or end-to-end controller observation. At ORBI `d8b711fc`,
[P1](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_scene.py#L77-L103)
classifies gathered facts and [A4](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pilot_setup.py#L312-L328)
checks prerequisites. Requiring independent history and pinned compiler bytes
is **proposed EXTENDED**, not an oracle change or conformance verdict.

## Delivery evidence · #16 only · 2027-01-01 UTC

[PR #525](https://github.com/TrebuchetDynamics/bloodorbi/pull/525) · `984325d2`.
The [initial smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53086402655/job/164387680823)
covered `c06c9172ba0f61c9ea3891c1535fe3fc9e19bfa0`. **ODO-0009:** the
04:34:29 review pass and [subsequent smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53089131371/job/164396339836)
belong only to `b1d03e45fac214a1f14ba33952b9b36f95acf023`. At 04:42:14,
absorbing [#526](https://github.com/TrebuchetDynamics/bloodorbi/pull/526) at
`e3bbd16097de8d98329c6144f823ec038f616900` added an Arch workflow, launcher
and verification instructions. The combined head was
`d3a647ec3e94c70fcb6a7a70ed7bce71ceeffab1` (tree `8abdf8e92b471efd8f833392a11bf1bbcfeaec66`).

On that combined head, [Arch Linux / native](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53089910936/job/164398819313)
and [Blood toolchain / smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53089910947/job/164398819437)
both passed. `time timeout 900 sh scripts/verify-arch` took 50.339 s
(`ID=arch`, UID 1000, Clang and LLD 23.1.7). Both logs show Blood 0.0.28,
3/3 CLI and 36/36 OBCS tests. The package, pin and four native scripts
match F. Both jobs reproduced F’s `version` and `--version` output
(`bloodorbi 0.1.0-dev`, exit 0) and `bogus` stderr and exit 2. Their offline
smoke rejected a missing installation and damaged cache (exit 1). That is
not F’s pre-bootstrap `scripts/verify` control: only the isolated replay
above tested that guide path. Neither job ran the historical comparison
or built F, which predates the Arch check.

For **each new head**, attach the focused results, links to both [required checks](../verification.md)
and a direct independent verdict on that exact SHA to #525. Record the
merge, tree equality and any reversal. No earlier pass, summary or issue
closure releases dependents; only the current owner can open a slot after
reconciliation.
