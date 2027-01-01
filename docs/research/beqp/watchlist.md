# BEQP watchlist — three holds for a later cycle

Generation Zero · existing ORBI only · #416 under #405 · screened 2027-01-01 UTC

**Keep all three outside the initial campaign.** Its [Pi-Blood arm](pib.md) is
`arhen/pi-blood@29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8`, not the first row.
Neither selection nor a production gate depends on this report. On the proposed
review date, look for the specified change at a new immutable pin. If absent,
keep the hold. If present, reconsider the source only. Adding an arm requires a new
approved campaign and separate [admission under #408](profile.md).

**E** = evidenced in source, **M** = missing from the inspected material,
**C** = contradicted by a specific path or declaration, **U** = unknown.
These labels describe the named prerequisite, not runtime results. The links
in the first column open the corresponding pinned CLI documentation.

| Project and commit | Headless input → output | License | Cancellation | Reconsider on (UTC) if… | Runtime |
| --- | --- | --- | --- | --- | --- |
| [pau-aran/pi-blood](https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/README.md) `99f621e0162f529ee70d09bff15f8ee5bb47a758` | E: JSONL commands → responses and events | E: MIT | E: RPC `abort`; separate `abort_bash` | 2027-04-01: a process-level RPC test links one prompt ID to one settled result and checks the resulting file bytes | Hold · UNVERIFIED |
| [mr-jones123/blood-pi](https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/README.md) `0f457d1681a150a68537285b6070812caee54d1c` | E: prompt flag → JSONL events; M: command stream | M: no grant located | M: active run stop | 2027-04-01: a repository license explicitly covers the agent source | Hold · UNVERIFIED |
| [TumasDevelopment/artery-pi](https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/README.md) `9ef7d2f312229e2248a8de19923a6f55a8e32998` | E: prompt or pipe → text; C: headless tools | E: MIT | E: terminal only; M: headless stop | 2027-04-01: a non-TTY test with a fake service asserts one authorized edit on disk without keystrokes | Hold · UNVERIFIED |

## pau-aran/pi-blood · independent Pi port

- **E — origin and build.** The author describes an independent implementation
  of Earendil Pi's documented behavior, not a wrapper. Linux, Clang 16+,
  [Blood 0.0.22][pw], [workspace agent, MCP, HTTP, TUI and walk/FFI][pm],
  [lock][pl]; [Ubuntu 24.04 CI][pc] declares tests and a `pi_blood` build.
  [MIT][plic] with a separate [Apache-2.0 Mermaid notice][pmer].
- **E — command path.** `-p` prints; `--mode json` emits events. Only
  [the RPC branch][pcli] enters `run_rpc` → `rpc_server.run`. The
  [stdin reader][pread] decodes `prompt`; [state handling][pstate] can
  return `started` before the server enqueues work. The [worker][pwork] calls `do_request`
  → `run_until_idle` → `run_agent` → `Conversation.run_inputs`. `started`
  acknowledges acceptance, not completion. [Settlement][pend] carries
  `aborted`, not the prompt ID. **U:** exactly one terminal outcome per
  request across queues, retries and EOF.
- **E — effects and control.** `models.json` accepts a [local provider and
  model][pmodel]. `switch_session` [resumes a path][presume]; see [switch
  and fork cases][psess]. The [tool dispatcher][ptool]
  routes `write` to [run_write][pwrite] → [save][psave], which follows
  symlinks. [File tests][pft] cover overwrite and links. During work,
  [abort][pabort] requests execution and [accept][paccept] cancels `work`;
  `abort_bash` cancels a different source. [Stubbed RPC tests][ptest] check
  tool events, surviving PIDs and deliberately absent settlement on EOF.
  **U:** lease isolation, cancellation of all helpers and provider settlement.
- **Maintenance:** [main pin][ptree], 2026-12-26; ten commits Dec 25–26
  include a [change to `--no-extensions`][ph]. No public releases returned. Pi RPC
  docs are a moving reference; no synchronized upstream revision established.

## mr-jones123/blood-pi · lineage unresolved

- **E — native agent, not evidence of a Pi fork.** Its own Blood loop,
  Pi 1.11.0 read comparison and stated reuse of oh-my-pi OAuth rules do not
  establish whole-project ancestry. [Blood 0.0.21, HTTP/TLS, regex, image,
  TUI and C exports][bm], [lock][bl]. [Release workflow][bci] targets GNU
  Linux x86-64 and arm64 with Clang/LLD. Budget for `bgrep`, Bash and, in
  REPL mode, Python 3. **M:** no license file in the [pinned tree][btree]
  or grant in the README. Do not infer reuse rights from binaries.
- **E — one-shot control.** [`bpi run -p`][bcli] selects provider/model and
  supports a local `--base-url`. `run_once` loads `--session` JSONL, appends
  text, runs the agent and attempts to save. A save error can still precede
  exit 0. [Tool calls][bagent] reach [write/edit on disk][btools].
  [Scripted loop, event and resume tests][bat] use doubles; [write/read
  tests][btt] use MemFs. Neither `tui --demo` nor stdout `tool_call`,
  `tool_result` and `done` records establish a JSON command reader or a
  witnessed write. **U:** recovery and request correlation.
- **M — stop.** `run_cmd` provides a transport token but no trigger before
  close. The README explicitly disclaims SIGINT cancellation. A [supervisor
  stop test][bst] is not that connection. **C — Linux shell confinement:**
  the [sandbox description][bs] specifies direct execution without macOS
  Seatbelt. Require external containment.
- **Maintenance:** master pin 2026-12-27; ten commits that day include
  [provider][bh] and TUI changes. Dec 26–27 releases v0.1.0, v0.2.1 and
  [v0.3.0][br] list Linux archives and checksum files. The latest publication
  (12:15 UTC) predates the pin's version bump (12:42); artifact identity **U**.

## TumasDevelopment/artery-pi · independent implementation

- **E — origin and build.** The author names `opencode mini` as UI inspiration
  and disclaims Pi affiliation. [MIT][alic]; [Blood 0.0.27, HTTP/TLS,
  terminal, diff and walk/FFI][am], [lock][al], Clang. Linux x86-64;
  `secret-tool` for keyring use, with a passphrase alternative. The README
  permits a local OpenAI-compatible `base_url` and model in `ARTERY_PI_CONFIG`.
- **C — autonomous headless editing.** [`artery-pi`][acli] requires both
  streams to be terminals for chat. Otherwise `--prompt` and piped text
  feed [one request with an empty tool list][areply]. The [fake-service
  test][apt] expects exit 1 and `The model asked for a tool that was not
  offered.` Config JSON and provider tool calls are not controller RPC.
- **E — interactive only.** [Confirmation][aagent] precedes [edit/write
  application][atools]; the shell is not isolated. [Terminal tests][aat]
  inspect bytes before and after approval and check child shutdown on stop.
  [Double Escape][achat] requests stop; no equivalent command located for
  pipes. `/new` resets the conversation; **C:** durable resume (README says
  conversations are not saved). **U:** unattended permissions and recovery.
- **Maintenance:** [source pin][atree] 2026-12-31, after Dec 30 releases
  v0.1.0 and [v0.1.1][ar]. Both describe chat only, despite the pin's
  interactive tools and same 0.1.1 package version. **C:** the pinned README's
  glibc 2.34 minimum for downloads conflicts with v0.1.1's 2.36. Ten recent
  main commits (Dec 31–Jan 1) include a [glibc correction][ag] and later
  [tool work][ah]; do not backport those claims to the pin.

## Reproduce the screen, not an engine run

At BloodOrbi base `0118b478eaad5c82ae254fe91b595d60c2133f4c`, #408 / PR 518
merged as `a4fa6d42f7e17895b86c0fc53eaeeb806d1e68ec`; no intervening
profile change or withdrawal found. Standard-depth, fixed-list GitHub read:
for each key use `timeout 15 gh api repos/OWNER/REPO` (repository IDs in row
order: 1509937354, 1512949870, 1518036362). Repeat with `/git/commits/SHA`,
`/git/trees/TREE_SHA?recursive=1`, `/commits?sha=DEFAULT_BRANCH&per_page=10`
and `/releases?per_page=10` (one page each). Read selected pinned files,
at most 40 per project. **69/69 reads returned**
(15 metadata, 22/19/13 files in row order; 15 s per request, raw files capped
at 1.5 MB). Three complete trees, 30 commit records and 0/3/2 releases;
stopped at the planned screen, no inaccessible requests. Release metadata is
mutable, not a source pin. All three reported non-fork; that alone cannot
resolve lineage. **M for all:** no SECURITY.md in those trees or private
reporting route in the READMEs; inherited policies **U**. No demonstrated
upstream sync cadence. For ODO / BO10X-HARNESS-019 retain pin, release and
upstream deltas separately; maintenance hours per supported release are
unknown, not zero.

Check each linked path against its commit tree and follow the handler into
its tests. Reject a swapped owner as an identity mismatch; restore the full
key. Remove the license and rights remain unresolved. Substitute output-only
JSON and command intake remains missing. Remove the cancel path and a token
or supervisor alone gives no stop credit. Restore evidence, never infer a pass.

**Runtime UNVERIFIED throughout.** No candidate installed, built or invoked.
OBCS-ENGINE-DISCOVERY and PROTOCOL still need independent probes on Ubuntu
and Arch x86-64: reject phantom tools, correlate every request to exactly one
terminal result and detect duplicates. Separately witness provider routing,
authorized file deltas, denial, session isolation and bounded whole-tree stop.
No source, demo, release or test inventory supplies those receipts.

[ph]: https://github.com/pau-aran/pi-blood/commit/cf3dbe00014dd76930ec0cc010fdbe5e0a752ee6
[presume]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc_sessions.blood#L111-L116
[pw]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/workspace.blood
[pm]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/package.blood
[pl]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/package.lock
[pc]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/.github/workflows/ci.yml
[plic]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/LICENSE
[pmer]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/tui/src/mermaid/LICENSE
[pcli]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/cli/main.blood#L228-L361
[pread]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc_server.blood#L220-L253
[pstate]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc.blood#L537-L555
[pwork]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc_server.blood#L585-L646
[pend]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc.blood#L965
[pmodel]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/test/registry_models_tests.blood#L19-L22
[psess]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/test/rpc_sessions_tests.blood#L52-L88
[ptool]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/core/conversation.blood#L968-L992
[pwrite]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/core/tools/write.blood
[psave]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/core/tools/file_tools.blood#L33-L43
[pft]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/test/file_tools_tests.blood#L126-L154
[pabort]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc.blood#L504-L508
[paccept]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/src/modes/rpc/rpc_server.blood#L265-L301
[ptest]: https://github.com/pau-aran/pi-blood/blob/99f621e0162f529ee70d09bff15f8ee5bb47a758/packages/coding-agent/test/rpc_server_tests.blood#L73-L191
[ptree]: https://github.com/pau-aran/pi-blood/tree/99f621e0162f529ee70d09bff15f8ee5bb47a758
[bh]: https://github.com/mr-jones123/blood-pi/commit/b55891c2205619814c1b5217c9a050e4304df576
[bm]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/package.blood
[bl]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/package.lock
[bci]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/.github/workflows/release.yml
[btree]: https://github.com/mr-jones123/blood-pi/tree/0f457d1681a150a68537285b6070812caee54d1c
[bcli]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/main.blood#L415-L491
[bagent]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/agent.blood#L39-L74
[btools]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/tools.blood#L252-L280
[bat]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/agent_tests.blood#L39-L141
[btt]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/tools_tests.blood#L7-L40
[bst]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/src/supervisor_tests.blood#L57
[bs]: https://github.com/mr-jones123/blood-pi/blob/0f457d1681a150a68537285b6070812caee54d1c/docs/sandbox-and-audits.md#L21
[br]: https://github.com/mr-jones123/blood-pi/releases/tag/v0.3.0
[ag]: https://github.com/TumasDevelopment/artery-pi/commit/297f9be6bbc83e2d39327d7205af57d5b521f874
[ah]: https://github.com/TumasDevelopment/artery-pi/commit/d0c0b81cada979a7adec789d245849b7ce5e4808
[alic]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/LICENSE
[am]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/package.blood
[al]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/package.lock
[acli]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/src/main.blood#L157-L177
[areply]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/src/main.blood#L60-L102
[apt]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/tests/test_prompt.py#L105-L117
[aagent]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/src/agent.blood#L117-L135
[atools]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/src/tools.blood#L157-L204
[aat]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/tests/test_agent.py#L63-L173
[achat]: https://github.com/TumasDevelopment/artery-pi/blob/9ef7d2f312229e2248a8de19923a6f55a8e32998/src/chat.blood#L1065-L1068
[atree]: https://github.com/TumasDevelopment/artery-pi/tree/9ef7d2f312229e2248a8de19923a6f55a8e32998
[ar]: https://github.com/TumasDevelopment/artery-pi/releases/tag/v0.1.1
