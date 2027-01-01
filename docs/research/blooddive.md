# BloodDive acquisition v1 — source verified, executable blocked

**No-go for replay.** Existing ORBI, Generation Zero · [#123](https://github.com/TrebuchetDynamics/bloodorbi/issues/123)
· run/attempt `9d7231a7` · initial base `5c2b721fa21f8b6e8e569640df582dbc75078bb5`.
Two clean reads matched. Neither yielded an independently verified executable.
No controlled builder with an approved image, native dependency inventory and
[external guard](../decisions/isolation.md) was supplied. This is missing
infrastructure, **not** a compile failure or evidence of reproducible builds.
No binary path, SHA-256, version output or build differences observed. Hold
visual trials until respecified; even a qualified binary grants no desktop.

## Pin proposal and observations

- **Distribution:** no published [releases](https://github.com/TrebuchetDynamics/blooddive/releases)
  or [tags](https://github.com/TrebuchetDynamics/blooddive/tags) returned. Recheck
  live metadata separately; never follow a new tag or substitute a CI cache.
- **Source:** [#37](https://github.com/TrebuchetDynamics/blooddive/pull/37) merged as
  [1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f](https://github.com/TrebuchetDynamics/blooddive/tree/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f),
  tree `fb7c38c71847ca87660ea78a6fe655fb9aa6b46e`. First parent
  `bc18434ad3091c1be10e46e4ff4730b16dc6c46b` is comparison only.
  [Push CI](https://github.com/TrebuchetDynamics/blooddive/actions/runs/52927375607)
  passed Linux and Arch, but its [workflow](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/.github/workflows/ci.yml)
  permits cached tools, package installs and host policy changes, not an
  attested binary. Do not run it, `scripts/check` (desktop tests), or the
  [upstream bootstrap](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/scripts/bootstrap)
  (accepts existing `-x`, unbounded download, writes `.toolchain`, executes compiler).
- **Linux x86-64-v3:** use [blood.pin](../../blood.pin) and the [verified launcher](../toolchain.md).
  Blood `v0.0.28` at `c3b7430d145ebedb7248e0b92a86780d14c8c211`;
  the upstream workspace and bootstrap agree on version and archive SHA-256.
  [package.lock](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/package.lock)
  blob `2d1590144e4974f554e024ae9c58e561070b9ef2` declares these Blood packages
  at that commit (BLAKE3; source assertions, not independently fetched packages):

```text
image     8aaa27cadfc5679d94e1f2318e46d7585da73fc8a3e0a0219c65487ca7d1b53b
jsonrpc   cb9229022785377d66051cea96c768061b726522b2edb8c54377a18d655b85aa
mcp       d6171105c9f840e65074680398f3bc3c23e3b128de9a33ffdaa9d7c4ae728242
mcp.stdio e8bb142ae1190217950bfa05260a4bb37b18569e59ee50c481d3e04c21ce43da
verify    11a28cbf2cb3c2915410378eaa02fb52e521b58189988a679ef5468294e0ca1f
```

## Repeat from the worktree root

Run this [source-only check](blooddive.sh) in each fresh private environment
on **Ubuntu 24.04 x86-64** (preflight: `/usr/lib/x86_64-linux-gnu/libc.so.6`).
Use Bash 5.2 for `pipefail` on streamed checks, Git 2.43, GNU tar, gzip,
coreutils, diffutils, sed, curl 8.5 and jq 1.7. Allow anonymous HTTPS to
`api.github.com` and `codeload.github.com` only. No `gh`, credentials,
display or compiler needed. No upstream files extracted.

```bash
(
    set -eu
    PATH=/usr/bin:/bin
    mkdir -p .orbi
    bad=$(mktemp -d "$PWD/.orbi/path.XXXXXX")
    trap 'rm -rf "$bad"' EXIT
    mkdir "$bad/home"
    for name in blood blooddive curl git sha256sum; do ln -s /bin/false "$bad/$name"; done
    env -i HOME="$bad/home" PATH="$bad" /usr/bin/timeout 90 /bin/bash docs/research/blooddive.sh
)
```

Expected exit **0** ends `BloodDive source verified; executable BLOCKED`.
One Git tree and two fresh archive reads, each ≤1,048,576 bytes / 15 s
(20 s watchdog). Both 91,062-byte archives had SHA-256
`a02bbfa4eb506980f764394e3dd17c3ba4b1dad39d70e445344388e38baaf784`.
All 68 paths, executable bits and recomputed Git blob IDs matched the separately
pinned recursive Git inventory, including the lock and CLI. This checks two
GitHub representations, not independent publisher signatures. Regeneration
can change compressed bytes: **stop**, investigate and review any new pin.
The check resets PATH and rejected `missing blood.pin`, `changed blood.pin`
(substituted compiler digest), `missing libc.so.6` and `source SHA-256 mismatch`
(empty stream), each exit 1. Restore reviewed inputs in a fresh environment;
never install a workaround. The libc check uses an absent path against the
[declared FFI](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/desk/package.blood),
not a loader test or approval of the printed host hash. Scratch removed;
no install, desktop, MCP session, service, provider or account operation.

## Historical metadata inspection (not a replay step)

One pass on public records, exit 0. `gh` 2.104 may require authentication;
its result limits were **not** byte caps. Do not run these queries in the
builder or provide credentials to reproduce them. A future metadata refresh
requires separate anonymous, time- and byte-bounded reads.

```text
set -eu -o pipefail
D=TrebuchetDynamics/blooddive
T=1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f
timeout 15 gh release list -R "$D" --limit 50 --exclude-drafts --json tagName,isImmutable,publishedAt
timeout 20 env -i PATH=/usr/bin:/bin curl -qfsS --proto '=https' --max-time 15 --max-filesize 1048576 "https://api.github.com/repos/$D/tags" | jq 'map(.name)'
timeout 15 gh pr view 37 -R "$D" --json state,headRefOid,mergeCommit
timeout 15 gh run list -R "$D" --commit "$T" --limit 5 --json event,headSha,conclusion,url
```

## Conditions for a later executable receipt (not run)

1. Require two independently provisioned disposable builders, fresh private
   roots, no credentials, inherited sockets, display mounts/devices or host
   home. Verify the builder, Clang ≥16, genuine LLVM LLD, loader and libraries
   by independently approved hashes. Admit only the checked source (verify
   again before extraction), pinned Blood release (149,681,457 bytes, 180 s
   transfer, `timeout 240 scripts/bootstrap` from BloodOrbi) and locked packages.
   Use a metered public-only fetch stage (Blood Git only, proposed 256 MiB
   aggregate, `timeout 120 "$B" --frozen pkg fetch`); verify every lock hash,
   then disconnect. `$B` is the absolute BloodOrbi `scripts/blood` in that builder.
2. From the clean [workspace](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/README.md),
   set `EXE="$PRIVATE/blooddive"` in a new absolute private output directory.
   Run `timeout 180 "$B" --frozen build --offline --release app -o "$EXE"`.
   Record absolute canonical regular file, size, SHA-256 and ELF dependencies
   privately. Reject links, mutable inputs, missing provenance, unknown setup
   effects or **any** discrepancy; report both hashes and differing sections,
   never normalize away differences. Require byte agreement and independent
   review before probing the sealed output. Never reuse another run's path.
3. In the same isolation with sockets denied and traced, require
   `timeout 5 env -i "$EXE" --version` (exit 0, only BloodDive 0.1.0 on
   stdout, identical bytes twice, no display access). [main](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/main.blood)
   handles usage before dispatch; verify with
   `(cd bloodorbi && timeout 15 ../scripts/blood show cli.try_parse_env_as cli.report)`.
   Require matching `--help` for `sandbox start`, `sandbox run`, `sandbox stop`
   and `mcp` under the same guard. Destroy both builders and witness cleanup.

**N1/A4 EXTENDED proposal, source only.** Manual reading of [args](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/args.blood)
and [server](https://github.com/TrebuchetDynamics/blooddive/blob/1f5db8d4cce0e6437ddc9c4ba92831795f73ac4f/app/server.blood)
confirms `sandbox start --name N --wm sway` and stdio `mcp --sandbox N`;
`--allow-input` needs a sandbox and separate consent. One controller, no MCP
launcher, Pi bridge, personal display fallback or implicit capture. Missing
scope blocks use. Hash equality preserves these declarations, not runtime
permissions or visual correctness. Keep the [#10 capability table](predecessor-visual.md#capability-table)
and N4 hold; oracle changes need a separate reviewed decision.

## Chain of evidence

Verified [#5 review](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631)
and [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
at `4e6dea333b39bea7654d7b335fc2a646565405dd`, merge `e29927a9f406f00952830ddcc90210de0c01b4cd`;
[#10 review](https://github.com/TrebuchetDynamics/bloodorbi/issues/10#issuecomment-8249890532)
and [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52937211378/job/163894223886)
at `1606cd5a371ea5a6a85301e50213f0f1b1893eec`, merge `cb654ee0d56eb681e1f16d9d4821c2e7c1a37621`.
Both ancestors; no revert or change to the version entry/tests, pin, launcher,
bootstrap, CLI check or visual decision through review base
`af83abb3166a72afbcf8a48d0f816275d3448cd5`.

**ODO-0009 · [PR #547](https://github.com/TrebuchetDynamics/bloodorbi/pull/547), 1 January 2027 UTC.**
The 10:20:21 pass covers only `c64f85294536d7211cf9207e3b83f155bd2a9fe9`.
At 10:27:14 [#546](https://github.com/TrebuchetDynamics/bloodorbi/pull/546)
joined it in `d4594451c068c8b4842176f6b08b62806f63d148` without changing
`docs/research` (tree `8a5929524b6b9c3aa1a7a0c868a659c52c5a7fc8`).

- **Source:** the [anonymous replay](#repeat-from-the-worktree-root) on the
  earlier head exited 0 with two matches and four expected refusals.
- **Combined CI:** [Arch native](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53125566459/job/164510314815)
  and [Ubuntu smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53125566477/job/164510314704)
  both passed on `d4594451`: 44 application and 59 OBCS tests each, none skipped
  or refused; both version forms printed `bloodorbi 0.1.0-dev` (exit 0).
  Neither job runs the BloodDive replay.
- **Executable: blocked.** No guarded build or probe. [#125](https://github.com/TrebuchetDynamics/bloodorbi/issues/125#issuecomment-8278758650)
  still requires a separate positive executable receipt.

For every changed head, join this attempt via the Runner to the exact tested
SHA, fresh source transcript, [both green jobs](../verification.md#clean-run),
direct independent verdict and confirmed merge. Check for reverts. Neither a
prior pass nor closure releases dependents. Model/cost unknown.
