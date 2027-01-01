# Bloodborne v0.5.3: keep the session hypothesis, refuse execution

BEQP P0C · [#411](https://github.com/TrebuchetDynamics/bloodorbi/issues/411) under #405 · Generation Zero · existing ORBI only · 2027-01-01 UTC

Profile: `sxnzs/bloodborne@v0.5.3` · public text only

**Do not install, build or run this candidate, even for isolated qualification.**
Pi-shaped files and an RPC vocabulary make a synthetic restore study worth
considering later. They do not establish compatibility. Opening a session can
rewrite it. A prompt can be acknowledged without inference. A shell can leave
work behind by design. Neither the release-to-builder link nor enforcement
outside the candidate is established. Keep the [predecessor](predecessor.md)
and dispatch authority unchanged. No adapter, score or trial approval here.

Initial base `642ec7e50f2908a375efa261f3b2ed58809e828f`, run/attempt `25547fd5`.
Checked issue closures, [accepted revisions](../early-cohort.md), ancestry
and diffs to base: #5 via PR 80 `e29927a9` retains the standalone package,
[pin](../../../blood.pin) and application check; [verification](../../verification.md)
adds OBCS. #21 via PR 228 `8c2f3553` retains the [oracle controls](../../obcs/reference-testing.md)
with a later profile link. No invalidation found. Count the 34 checked
expectations in that example, not the reported 35. Use [construction accounting](../construction.md)
for attempts; neither a review summary nor an upstream test title is a verdict.

## What was identified

The [public repository](https://github.com/sxnzs/bloodborne) returned GitHub ID
**1494638318**, owner `sxnzs`, default `main`, unarchived, `fork=false`.
The [release](https://github.com/sxnzs/bloodborne/releases/tag/v0.5.3) is ID
**505202498**, published by `sxnzs` 2026-12-31 10:14:18Z, not a prerelease,
`immutable=false`. Resolved `refs/tags/v0.5.3` directly to **unsigned** commit
`55e7c0884041e1ec859835664783fb006edbaf0c` (not an annotated tag), then
[tree](https://github.com/sxnzs/bloodborne/tree/55e7c0884041e1ec859835664783fb006edbaf0c)
`42b253cd7ae858661ebc01e43f836ab6000da305` (583 entries, 523 blobs, recursive
listing not truncated). Don't resolve from release target `main`. Changed
assets, refs or later tips need fresh profiles. Candidate paths and inclusive
lines below refer only to this tree.

| Published asset | ID | Bytes | GitHub SHA-256 metadata, **not** independently hashed bytes |
| --- | --- | ---: | --- |
| bloodborne-linux-x64.tar.gz | 977338042 | 5334669 | `c81fab0a39a632b3fe572bf11f7001dead322f45fcf5d3f16080b5c71d70812a` |
| bloodborne-linux-arm64.tar.gz | 977338039 | 5173971 | `afc291c62846bd37ff16e5e932300c40184a39df8f7f9c5ce68d78c2fd0bb74d` |
| SHA256SUMS | 977338040 | 286 | `b0b8be5311de31b32012d00a09f0a0991dfa06b151aa432382b90965edef4424` |
| bloodborne-macos-arm64.tar.gz (outside Linux scope) | 977338022 | 5108176 | `963fc5dee7d32093d10f6d71d8d4bcbb3424db4163fb69b362cfdf8e37319710` |

The third digest covers the list, not its assertions. No signatures, SBOM or
build attestations among those four assets. No archives or sums downloaded.
The release says Linux glibc ≥2.36 and x64 AVX2; [README](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/README.md)
`README.md:52-69` adds ARMv8.2+ for arm64. Names and CI targets agree, not
proof of ELF architecture, instruction floor, symbol versions, interpreter,
linked libraries or Arch compatibility. No musl build listed.

**Origin and rights.** `README.md:7-7`, `README.md:134-141`,
`CHANGELOG.md:167-167` and [port notes](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/README.md)
`blood/README.md:3-5` identify Pi 1.9.1. Resolved `earendil-works/pi` tag
`v1.9.1` to `85d8aa1104042064da11f68c1f77cbd931dbb769`: [manifest line 3](https://github.com/earendil-works/pi/blob/85d8aa1104042064da11f68c1f77cbd931dbb769/packages/coding-agent/package.json#L3),
[session format lines 24–30](https://github.com/earendil-works/pi/blob/85d8aa1104042064da11f68c1f77cbd931dbb769/packages/coding-agent/docs/session-format.md#L24-L30)
and [notice](https://github.com/earendil-works/pi/blob/85d8aa1104042064da11f68c1f77cbd931dbb769/LICENSE)
corroborate version, v3 lineage and attribution, not exact derivation, ancestry
or round trip. The host's fork bit isn't a source genealogy.
[LICENSE](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/LICENSE)
`LICENSE:1-21` is MIT, © 2026 Earendil Inc., without warranty. Allows study
and copying subject to retaining copyright and permission in copies or
substantial portions. No separate NOTICE in the tree. Credits also name
Blood ([MIT, © 2026 Anomaly](https://github.com/anomalyco/blood/blob/41b020de0f8213cccfbd1d538d937ca0eb4b9c1a/LICENSE)).
Not clearance to redistribute: reconcile port contributions, generated Pi
catalog, embedded code, art/marks, all dependency and helper notices and
actual packaged contents first. Provider and client terms are separate.

### What a build would trust

- `blood/app/package.blood:1-16` and `blood/wire/model.blood:5-5` agree on
  0.5.3. `blood/workspace.blood:1-8` has 11 members. App uses wire, agent,
  ai, mcp, tools and front; ai also uses oauth, tools uses vm, mcp uses ai;
  catalog generator and front/harness are separate. `blood/README.md:9-24`
  requires Blood **0.0.24**, Clang ≥16 and LLVM `lld`; the catalog can be
  rebuilt from Pi data. No substitution of BloodOrbi's **0.0.28**.
- [Lock](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/package.lock)
  `blood/package.lock:1-210`, blob `a9839334016964d5d2d4baa4dbb1c792050e59f8`:
  21 packages at 0.1.0, per-path BLAKE3, all `anomalyco/blood` commit
  `41b020de0f8213cccfbd1d538d937ca0eb4b9c1a`, matching re-resolved `v0.0.24`.
  Direct `.Blood` deps in member `package.blood` files: app http/terminal;
  agent regex/yaml; ai http/http.tls/tls; tools regex/diff/image; front
  tui/terminal/ui.tokens/md/syntax/fuzzy/regex/walk; harness adds pty/vt.
  Additional edges: http → html, schedule, tls, tls.io; http.tls → http,
  tls, tls.io; tls.io → tls; md → ansi, html; terminal → ansi, ui.tokens;
  tui → fuzzy, terminal, ui.doc, ui.tokens; vt → ui.tokens. HTTP grants
  include FS, network, process, clock, randomness and scheduling.
- FFI allowed for diff, terminal, tui, walk and pty. At that [Blood pin](https://github.com/anomalyco/blood/tree/41b020de0f8213cccfbd1d538d937ca0eb4b9c1a/pkg),
  `pkg/diff/package.blood:6-6` declares diff/edit runtime hooks;
  `pkg/terminal/package.blood:1-15` POSIX host and wake hook;
  `pkg/tui/package.blood:9-15` terminal FFI, empty own FFI;
  `pkg/walk/package.blood:12-12` Apple `getattrlistbulk` (not Linux proof);
  `pkg/pty/package.blood:58-65` C11 `pty.c` for harness builds. Manifest
  edges, not inspected native objects or an exhaustive linker closure.
- [CI](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/.github/workflows/verify-native.yml)
  `.github/workflows/verify-native.yml:14-107` pins checkout/upload actions,
  uses Ubuntu 24.04 x64/arm64 and macOS 15 arm64. Linux compiler SHA-256s
  match [Blood release 498768217](https://github.com/anomalyco/blood/releases/tag/v0.0.24)
  metadata: `blood-0.0.24-linux-x86_64.tar.gz`
  `e17a873659d8efbc8b772a50fdfda5d4caa34918f03d69b7bbc519028aceda94`,
  `blood-0.0.24-linux-arm64.tar.gz`
  `668b100fa33ad18a6ecd06977bf758c0c24eccdcdf2ea8f813d37d83c7f483d9`.
  Compiler release warns pre-alpha, no pre-1.0 compatibility, unaudited TLS.
  `scripts/verify-native.sh:1-82` checks version, fetches packages, checks
  VM, tests, builds and invokes candidate. Neither frozen offline nor pinned
  runner, Clang and linker. `scripts/build-blood-release.sh:18-76` can skip
  build, executes for version, stages executable, two READMEs and LICENSE,
  tars and hashes all matching archives. CI smoke checks version and doctor,
  uploads archives, not a verified publication chain to release assets.

### Process, network and data costs

**One packaged executable is not one operating dependency.** No Node runtime
in the app manifests. `blood/README.md:27-45` and `blood/README.md:158-164`
are the helper inventory, not proof of installed versions:

- `blood/app/main.blood:64-112`, `blood/ai/provider.blood:36-39` select
  `/usr/bin/curl` unless `BLOODBORNE_TRANSPORT=native`. Default uses
  `-q --config -`, HTTP and HTTPS, secrets via stdin, bodies above 8,000,000
  bytes via a random 0700 directory under **/tmp** with deferred cleanup
  (`blood/ai/transport/transport_curl.blood:4-76`,
  `blood/ai/transport/transport_curl.blood:112-155`). Include curl's own
  loader, TLS backend, resolver, trust roots, proxy environment and spills.
  Native uses sockets, DNS and Blood TLS or plain HTTP, not a trusted
  fallback (`blood/ai/transport/transport_native.blood:1-56`). Neither
  transport is permission to send credentials. Test inventory:
  `blood/ai/transport/transport_tests.blood:92-210` includes silence,
  abort, spill and native delivery, not independent egress accounting.
- `README.md:94-113`, `blood/ai/provider.blood:5-9`,
  `blood/ai/provider.blood:89-107`, `blood/ai/provider.blood:136-207`:
  Anthropic Messages, OpenAI Completions/Responses/Codex Responses, Google
  Generative AI/Vertex/Interactions, Azure OpenAI Responses, Bedrock Converse
  Stream and Mistral Conversations. Wire families, not ten approved accounts.
  Catalog, target, credentials and custom endpoints matter. ChatGPT, xAI,
  Kimi, Meta, OpenRouter and Google Ultra sign-in paths differ; no bundled
  Ultra client, needs approved grant and terms; no Copilot login or Anthropic
  subscription tokens. `blood/README.md:74-87` warns Ultra login can replace
  Pi's entry including sign-in state. Never import grants.
- `blood/app/layers.blood:5-37` copies environment, loads model store,
  `models.json`, `auth.json`, accepts CLI key. `blood/ai/auth/config_value.blood:1-41`
  includes environment expansion and `!` commands. `/bin/sh` can run for
  configuration, including MCP. Despite the reader comment at
  `blood/ai/auth/auth_file.blood:1-1`, `blood/ai/auth/accounts.blood:210-248`
  changes credentials and can persist an OpenAI installation ID;
  `blood/ai/auth/auth_store.blood:23-53` locks/creates data. Shell key filtering
  has user opt-in, AWS and hand-off exceptions (`blood/README.md:149-157`);
  same-user file access remains. Shell context can include session ID/path,
  provider and model (`blood/tools/config.blood:50-56`). `blood/app/startup_tests.blood:169-201`
  is not a secret-isolation proof.
- Model requests expose prompts, results and potentially images. Attribution
  includes provider-specific headers and possibly session ID
  (`blood/ai/utils/identity.blood:4-20`); despite “always” in the README,
  `blood/ai/api/request.blood:11-11` allows override. Web tools use a fixed
  0.1.0 agent string, DuckDuckGo and page fetches (2 MiB download, 64 KiB
  text; `blood/ai/tools/web_tools.blood:1-28`). The CLI rejects leading
  `update` and `install` (`blood/app/cli/args.blood:90-90`,
  `blood/app/cli/args.blood:115-118`). No dedicated analytics or automatic
  executable update identified in sampled code; absence **unverified**.
  Distinguish installer latest downloads, compiler/package fetch, OAuth,
  model discovery/cache refresh, web, MCP, exports and helper-owned traffic.
  `BLOODBORNE_DATA_DIR` or adjacent data can replace the compiled catalog;
  `agy` model cache nominally six hours (`blood/README.md:21-21`).
- Search/scout depend on bgrep, bfd, bdu, bjq, bawk and optionally `blood`
  itself. `~/.local/bin`, `BLOODBORNE_BIN_DIR` and XDG blood-bank utilities
  can change routing. Bash/configured shell or `/bin/sh`; plain calls may
  use shortcuts then fall back to shell (`blood/tools/bash.blood:31-105`,
  `blood/tools/bash_tests.blood:256-354`). Clipboard wl-paste/xclip/xsel,
  trash (otherwise permanent deletion), signed-in gh for gist sharing,
  Hyprland hyprctl/grim/wtype, and on macOS pngpaste/pbpaste are conditional.
  Inventory all actual executable paths, versions, fallback effects and
  descendants, not just declared tools.
- MCP stdio or streamable HTTP from user and trusted project configs
  (`blood/mcp/config.blood:34-49`, `blood/app/main.blood:224-239`).
  Independent claude, agy, copilot, gemini, codex or custom ACP processes
  bring permissions and sign-ins. `blood/README.md:178-186` documents agy
  always-proceed and ACP auto-approval outside mode controls and reliance on
  private Claude behavior. HTTP serve/attach adds another control surface;
  disconnect isn't server shutdown (`blood/README.md:206-210`). Exclude all.

## Admission by path

| Path | Decision now | Missing proof before reconsidering |
| --- | --- | --- |
| README main pipe, release tag pipe or local installer | Refuse | `README.md:25-46`, `scripts/install.sh:8-15`, `scripts/install.sh:64-186`: mutable latest or tag, same-origin sums, exactly one match then tar and binary-only install to user bin by default. No authenticated script, independent builder binding, safe extraction or notice-preserving install shown. Don't pipe even a tagged script. |
| Manual Linux archives | Isolate further, **no execution** | Independently authenticate source, builder, sums and bytes; inspect members, licenses, SBOM, ELF/ISA and loader closure before separate staging approval. Require clean repeat install and headless tests on pinned Ubuntu and Arch x86-64. Arm64 needs its own host proof; macOS outside scope. |
| Build from pinned source | Isolate further, **no build** | Review full compiler/runtime/FFI and license closure, pin host, Clang, genuine LLD, packages, generated inputs and tools. Require authorized clean offline reproducibility and compare installed bytes. Never run upstream build, verify, benchmark or packaging scripts as audit steps. |
| Shared Pi, migration in place, existing service or external agent | Refuse | No compatible authority or containment. A process boundary cannot repair shared storage. Use only the synthetic design below under a new decision. |
| Public source only | Proceed with evidence only | Retain this finding until supply chain, terms, permissions and independent controls clear the [common profile](profile.md). No operator or predecessor changes. |

### Synthetic lease, not a cloned home

`blood/app/cli/args.blood:264-265` → [here](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/app/main.blood#L364-L372)
`blood/app/main.blood:364-372`: `--agent-dir` wins, else nonempty
`PI_CODING_AGENT_DIR`, else `$HOME/.pi/agent` (missing HOME falls back to
`/`). Explicit choices resolve against cwd/home; normalization isn't a lease
check (`blood/agent/resources/sources.blood:30-42`). Separately,
`blood/app/startup.blood:173-185`: no-session disables the normal folder;
otherwise `--session-dir` → nonempty `PI_CODING_AGENT_SESSION_DIR` → setting
→ per-project folder (`blood/agent/session/store.blood:5-10`). Explicit
paths and cross-project ID search still matter. Startup may re-evaluate
trust for the session cwd (`blood/app/startup.blood:54-76`), read `.agents`
from home/ancestors (`blood/agent/resources/sources.blood:115-126`) and
start helpers. `PI_OFFLINE` 1/true/yes and `--offline` limit startup/web
(`blood/app/startup.blood:124-141`), not a firewall or an MCP veto.

For any later authorized probe, require a new unprivileged disposable guest
per role/attempt, empty environment except sealed PATH, fresh HOME, XDG,
private temp **including /tmp**, cwd with sterile ancestors and two distinct
absolute lease-local agent and session directories. Require both CLI paths;
reject inherited Pi variables even if shadowed. Start with no tools, no MCP,
no project trust, offline, no TTY. Mount only measured runtime inputs and
synthetic fixtures. No host profile (even read-only), peer, socket, key,
proxy, cloud metadata, display, external network or evaluator mount. Enforce
from outside before process creation; monitor reads as well as writes,
links, children, egress, budgets and teardown. No raw production data for
canaries. Disable config commands and alternate routes; separately authorize
any broker. Reject unknown versions, malformed lines, foreign cwd/parent,
link aliases or incompatible migration **before open**. For later migration
research use disposable generated v1/v2 copies only, immutable originals,
compare v3 links, unknown bytes, facts, policy and effects both directions.
Destroy only after verified cessation; quarantine any ambiguity.

## Control map

**Independent runtime evidence: unknown for every row.** Status describes
only the source mapping: **D** direct operation, **A** bounded adaptation
(proposed, not implemented), **S** semantic difference, **P** partial,
**U** unsupported, **V** unverified, **F** unreliable under the specified
failure. “—” means no specific claim/test found in this sample. Slash commands
are not RPC specifications. `P:1-2` points to Pi docs outside this tree;
no independent published version negotiation or complete local RPC spec found.

Line key (short names in backticks):

- **P** [blood/front/modes/rpc/rpc_protocol.blood](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/front/modes/rpc/rpc_protocol.blood), blob `b8e9fba14c0851b3b58f67bf96c4e1c8c6eff30b`.
- **R** [blood/front/modes/rpc/rpc.blood](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/front/modes/rpc/rpc.blood), blob `3bddcb35b5d38c81c10d1a33a61256f647c6d71f`.
- **T** [blood/front/modes/rpc/rpc_tests.blood](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/front/modes/rpc/rpc_tests.blood), blob `60f7d3e09c2a5d766700b0adbca2ea2190ea9e47`. `T:1-62` fabricates status, models, commands and settlement.
- **E** [blood/agent/harness/engine.blood](https://github.com/sxnzs/bloodborne/blob/55e7c0884041e1ec859835664783fb006edbaf0c/blood/agent/harness/engine.blood), **D** `blood/agent/harness/desk.blood`, **ET** `blood/agent/harness/engine_tests.blood`, **O** `blood/front/modes/records.blood`, **M** `blood/app/main.blood`, **C** `blood/app/cli/args.blood`, **B** `blood/README.md`.

### Input and one exchange

| Operation | Map | Documented | Implementation and consequence | Test inventory | Future probe; forbidden effect |
| --- | --- | --- | --- | --- | --- |
| Entry | A | `C:381-381` stdin RPC | `M:279-286`, `M:333-361` local `--mode rpc` joins engine, not print/JSON. `M:242-257` interactive resume needs terminal. | `blood/app/cli/args_tests.blood:12-16`, `scripts/verify-native.sh:100-126` | Exercise explicit synthetic path without TTY; no picker or attach fallback. |
| Profile | P | `B:146-146` shared | `M:364-372`, `blood/app/cli/session_choice.blood:13-47` separately selectable roots; cross-project ID lookup can consume RPC input before readiness (below). | `blood/app/cli/args_tests.blood:79-84` option only; `blood/app/startup_tests.blood:33-61` trust; `blood/app/cli/session_choice_tests.blood:35-95` opening, not pre-RPC prompt | Vary synthetic roots, conflicting variables and ID prefixes; reject inheritance, peer reads or writes. |
| Schema | S | `B:145-145` v3 append and unknown bytes preserved | `blood/agent/session/session.blood:101-134`, `blood/agent/session/session.blood:220-232`: read differs from load; lossy decode, skip invalid lines, accept version ≥3 here, repair newline or replace older file. `blood/agent/session/migrate.blood:10-59` v1 IDs, parents and compaction relink; legacy hook rename. | `blood/agent/session/migrate_tests.blood:13-64`, `blood/agent/session/session_tests.blood:22-45`, `blood/agent/session/session_tests.blood:129-169`; title at `blood/agent/session/session_tests.blood:63-69` only exercises wrong type | Compare opaque entries, IDs, branch and refusal on future version; no implicit rewrite of input. |
| Extensions | U | `B:214-218` no TS tools/extensions or JS Hunt | `C:88-88`, `blood/agent/resources/sources.blood:223-260` list and warn, not load. Notices may not reach RPC. | `blood/app/startup_tests.blood:33-51`, `blood/app/cli/args_tests.blood:12-15` also rejects RPC @file | Inert synthetic markers; no execution or claim that an extension policy ran. |
| Framing | P | `C:381-381` commands, no bound stated | `R:1-49` forked reader and forwarder, unbounded inbox; line limit 67,108,864, not `M:6-6` print limit. I/O, malformed UTF-8 or TooLong → End with “Failed to parse command: input is not readable as UTF-8 lines”, stderr and exit 1 after drain. | `T:64-83` CR/blank/JSON, not reader limits | Bound total bytes, queue and time externally. Split multibyte and test limit ±1, EOF fragment; no silent truncation or live backlog. |
| Ready | A | — | `E:201-206`, `R:51-117`: buffer lines and deferred end until first Status **or Closed**. Apply event then replay in order then end. Closed before ended sets 1. `O:420-440` no initial ready banner. | `T:331-347` captured early get_state and EOF, not early death | Send one bounded ID-tagged state query; require correct session and mode by deadline, not just stdout. No irreversible early input. |
| Errors | D | — | `P:59-79`, `P:311-329`, `P:849-874`: strip final CR, ignore whitespace, one JSON object; invalid → idless parse failure. Optional string id only, unknown type or missing string fails. Response command/success plus optional data or error. | `T:77-83`, `T:289-295` | Malformed then valid, duplicate/numeric IDs, wrong types; no miscorrelation or inferred success from exit 0. |
| Stream | A | `B:205-205` todos | `P:5-57`, `P:90-144`, `P:160-167`, `O:55-156`: encode before updating cache/reply. Agent, turn, message, tool, retry, compaction and approval records; agent_end may retry, agent_settled has aborted, no request ID. Internal Reset, Notice, TrustRequest, Closed not forwarded as such. | `T:177-186`, `T:242-252` | Serialize one job, unique IDs, bound raw stream; independently join effects. Reject duplicate terminal, missing answer or old event. |
| Prompt | S | — | `P:171-172`, `P:346-365` prompt requires string message. Idle allocates job, sends Prompt, replies started; busy fails unless streamingBehavior steer/followUp → queued. `E:209-249`, `E:462-467` expand skills/templates; missing model can just complain. | `T:64-75`, `ET:69-82`, `ET:94-100` | Missing model then valid request: require actual broker receipt and final answer, never credit disposition or settlement alone. |
| Queue | S | — | `P:367-387`, `P:189-190` steer/follow_up say queued even when RPC sees no jobs (then count one); set_steering_mode/set_follow_up_mode accept all or one-at-a-time. `E:134-173`, `D:45-68`, `D:92-115`, `blood/agent/loop/loop.blood:86-101`, `blood/agent/loop/policy.blood:51-58`: an idle desk promotes to prompt; its job count differs from RPC's (below). Steering first, follow-up only without more work or steering. Late messages can run before settlement. Abort leaves queued work. | `T:93-95`, `T:123-130`, `ET:89-93`, `ET:211-224` | Race tool, idle, abort and replacement. No reordering, lost constraint or stale work in next session. |
| Clear | P | — | `P:185-188`, `P:399-412`, `D:70-90`: clear_queue waits for Dequeued; first waiter gets steering/followUp texts, not images or already taken work. | `T:85-92` | Clear mixed blocks twice; no phantom deletion or replay. |
| Readback | P | `B:205-205` get_state | `P:306-310`, `P:690-775`, `P:794-818`, `E:571-590`: get_state combines jobs/busy and cached status; get_messages excludes system; get_session_stats counts calls, usage, cache, cost and conditional context estimate. get_last_assistant_text skips empty aborted replies; data.text is trimmed or null. | `T:160-186` | Poll across abort and reset, compare private history and bills. No stale answer, inferred policy or cost credit. |

### Discovery, permissions and tools

| Operation | Map | Documented | Implementation and consequence | Test inventory | Future probe; forbidden effect |
| --- | --- | --- | --- | --- | --- |
| Discovery | P | `B:190-192` providers and slash UI | `P:232-235`, `P:504-521`, `P:777-792`, `P:820-847`: get_available_models returns model fields incl. image capability, limits and prices; get_commands classifies skill prefix vs prompt, **not** tool inventory. `blood/wire/engine.blood:91-138` includes private navigate, login, trust, session listing and quit absent from `P:169-315`. | `T:136-149`, `T:289-295`, `blood/ai/provider_tests.blood:278-285`; no full discovery test | Probe advertised tools independently; no phantom capability or reliance on private commands. |
| Model | S | `C:368-371` scope | `P:222-235`, `P:504-575`, `E:469-490`: one Models event serves all waiters. set_model matches provider/modelId, updates cache before core confirmation. cycle_model returns null below two, empty scoped intersection falls back to full list yet can say isScoped. | `T:123-149` positive scope and missing ID | Empty scope intersection and stale catalog; forbid ungranted selection, verify actual endpoint. |
| Thinking | D | `B:192-192` thinking | `P:236-245`, `P:272-281`, `P:487-502` set_thinking_level validates name, get_available_thinking_levels lists, cycle_thinking_level wraps or returns null. Local state is optimistic; `E:492-498` uses nearest level. | `T:151-158` | Check unsupported level and effective model settings; no invented capability. |
| Mode | P | `B:196-196` Build/Ask/Plan | `P:246-256`, `E:263-273`: set_agent_mode validates, immediate success, local change only when idle; active run retains mode until core switches. | `T:297-313`, `blood/agent/tools/subagent_tests.blood:26-67` | Change during work, verify next effective tool set. No retroactive restriction assumed. |
| Approval | P | `B:165-175` approval_request/answer_approval | `P:130-134`, `P:257-271`, `O:133-154`: require current requestId and once/always/no. `blood/agent/harness/approval.blood:24-46`, `blood/agent/harness/approval.blood:68-76`, `blood/agent/harness/approval.blood:131-144`: serialized waits; always can cover all edits, tool or command prefix, not screen. Resolved ≠ granted. | `T:315-329`, `blood/agent/harness/approval_tests.blood:75-117` | Deny, stale ID, broker loss, repeated call across session. Never grant always or accept effect before permission. |
| Tools | P | `README.md:98-104` modes and tools | `E:232-248`, `blood/agent/tools/subagent.blood:124-161`, `blood/tools/toolbox.blood:103-141`: model calls filtered by access and active set. `O:343-388` tool start/update/end keyed by call; no generic RPC execute-tool grant. | `blood/agent/harness/approval_tests.blood:253-268`, `blood/app/startup_tests.blood:74-111` | Match ordered call, args, result and actual tree. No undeclared write via shell, read tool, VM or MCP. |
| Delegation | P | `B:198-199` task | `blood/agent/tools/subagent.blood:8-8`, `blood/agent/tools/subagent.blood:103-122`, `blood/agent/tools/subagent.blood:138-143`, `blood/agent/tools/subagent.blood:214-264`: explore Plan, general inherits; separate in-memory session, same cwd, no nesting. Launch needn't ask; own calls can. 15 turns plus possible tool-free summary, possible parent model fallback. | `blood/agent/tools/subagent_tests.blood:68-138`, `blood/agent/tools/subagent_tests.blood:169-215`, `blood/agent/tools/subagent_tests.blood:264-315` | Meter child requests and abort; no privilege, hidden extra spend or peer context. |
| Images | P | `R:4-5` base64 comment | `P:331-376`, `E:213-218`: absent/null or array of data/mimeType strings, no decode or MIME verification here. Passed as Image blocks, including queues. | `T:123-130` block count only | Check invalid MIME/bytes and model support, compare authorized frame digest; no dropped, leaked or substituted frame. |
| Desktop | U | `B:171-175` per-call permission | `blood/tools/desktop/screenshot.blood:10-39`, `blood/tools/desktop/keyboard.blood:145-185`: direct Hyprland path, not BloodDive. | `blood/agent/harness/approval_tests.blood:269-321`, `ET:277-283` | Require BloodDive-only effects and peer denial; no native screen, keyboard or clipboard access. |

### Session, context and stop

| Operation | Map | Documented | Implementation and consequence | Test inventory | Future probe; forbidden effect |
| --- | --- | --- | --- | --- | --- |
| New | P | `B:145-146` sessions | `P:207-213`, `P:480-485`, `P:577-585`, `E:274-277`: new_session rejects string parentSession. Replacement sends Abort first if running, doesn't wait for stop, answers oldest on Reset with cancelled false. | `T:188-198`, `ET:112-123` | Require fresh identity, empty history and external stop first. No inherited queue or approval. |
| Switch | P | `B:192-192` resume | `P:214-217`, `P:426-435`, `E:278-282`, `E:536-542`: switch_session loads sessionPath, adopts branch model/thinking (`E:500-516`), sends todos then Reset before status. No fresh startup trust decision shown. Unlike `blood/agent/session/session_open.blood:42-60` missing CLI file path, not creation. Error notice fails oldest export/replacement, not intrinsically tied to its ID. | `T:188-216` simulated failures and interleaving | Serialize, verify cwd, branch, model, lease and rollback; inject unrelated notice. No peer open or stale success. |
| Branch | S | `B:192-192` fork/clone | `P:198-198`, `P:218-221`, `E:283-288`, `E:518-534`, `O:127-132`: clone needs leaf. fork by entryId omits selected user turn and emits Draft, suppressed here. Same replacement reply. | `T:105-107`, `ET:112-123` bad fork | Verify parent, draft and next action; no duplicate prompt or edits to original. |
| Tree | D | `B:192-192` tree | `P:199-206`, `P:437-478`: get_entries/get_tree return entries with parent and optional leaf; get_fork_messages filters user text/IDs. One Tree answers all such waiters. | `T:109-121` two views, not alias | Test branches and concurrent listing; no omitted parent or unintended navigation. |
| Name | P | — | `P:296-305`, `E:296-296`: set_session_name trims, rejects blank, success before persistence. | — in T | Force save failure, reopen; no acknowledged-only durability. |
| Export | P | `CHANGELOG.md:17-23` overwrite fixes | `P:193-197`, `P:414-435`: export_html waits for path or error. `blood/agent/export_html/export_html.blood:89-106` checks session identity, existing non-page names; may replace HTML. | `T:101-104`, `T:200-216` protocol only | Deny linked and peer paths; no overwrite, gist or disclosure. |
| Compact | S | `B:197-199` summary model | `P:115-123`, `P:282-288`, `P:587-602`, `P:624-637`, `E:136-140`: compact interrupts run, queues job with customInstructions. Only manual end answers first waiting compact with summary or failure; matching settlement without answer fails via notice/default. Automatic threshold/overflow distinct. | `T:254-277`, `ET:129-134`, `blood/agent/harness/recovery_tests.blood:43-71` | Interleave manual/automatic, resume after failure; no forgotten denial or duplicate retry. |
| Retry | P | — | `P:191-192`, `P:389-397`, `E:307-311`: set_auto_compaction/set_auto_retry require boolean enabled, acknowledge before effect. `blood/agent/harness/recovery.blood:7-65`, `O:85-117`: recovery, queue continuation, retry events distinct from provider retries. | `T:96-98`, `blood/agent/harness/recovery_tests.blood:19-42` | Reconcile attempts on transient failure; no uncounted charge or repeated write. |
| Bash | S | `B:170-170` typed commands don't ask | `P:289-295`, `E:255-260`, `E:544-563`, `blood/agent/loop/batch.blood:108-117`: bash requires command, excludeFromContext hides, not erase. Client shell calls run_one outside prompt's AgentToolbox, still subject to active tools. `P:604-623`, `P:638-688` bind shell- call ID, ToolEnd then own FIFO settlement. Success can carry nonzero exit parsed from text, missing code on cancel or unparsed failure; inspect truncation/fullOutputPath. | `T:227-252`, `ET:102-111` | Deny controller shell independently. Match real exit, context and spills; no model-mode grant inferred, no forged success. |
| Abort | P | — | `P:173-176`, `P:126-129`, `P:624-631`, `E:120-122`, `D:118-126`: abort sends broad flag request, success idle or all waiting aborts answered on next Settled regardless of aborted bit, not all jobs. | `T:218-225` even false settlement; `ET:124-128` | Stop during generation and tool call; no new input, lingering provider or assumed queue purge. |
| Narrow | F | — | `P:177-184`, `D:35-44`, `D:123-129`: abort_bash and abort_retry acknowledge immediately even outside respective Shell or Retry phase, when flag isn't raised. Not a future cancellation or stop of arbitrary model bash. | `T:98-99` send count only; `blood/tools/bash_tests.blood:69-108` group timeout, background survivor and abort | Race phase change; require observed tree death. No release on success response. |
| EOF | F | `R:14-14` stdin and core | `P:81-88`, `P:130-158`: deny current and future asks, Quit once when jobs and pending empty. Closed fails pending; `R:51-117` event channel loss becomes Closed; waits for **both** end and closure. Lost settlement can stall. `R:119-131` sends commands before records, ignores send result, broken output disables writes and sets 1, doesn't stop work. | `T:279-295`, `T:315-347` no broken-pipe or process-tree proof | Drop stream, keep stdin open on crash, close mid-tool. No success on missing terminal, hang or surviving child. |
| Route | V | `B:190-191` providers | `M:76-112`, `blood/ai/provider.blood:136-207`: API, credential and program routing precede real result. Artifact and provider identity not attested by wire. | `blood/ai/provider_tests.blood:100-139`, `blood/ai/provider_tests.blood:169-205` | Verify approved actor, pin, model, settings, retries and bill; reject alternate route or replay. |

Source-level counterexamples for a later controller (possible paths, not observations):

1. `prompt` → `started` → no model → internal error notice → settlement.
   `O:127-132` suppresses the notice; `P:106-111` can even apply it to
   another pending operation. Neither `agent_settled` nor old assistant
   text proves a new answer. Require a new correlated result or fail closed.
2. `switch_session` can **change the session despite a failure response**.
   `E:278-282` assigns it before `E:500-516` can complain “Could not restore
   model”. The notice consumes the waiter before Reset. Fence the old epoch,
   verify the actual session and provider independently and quarantine on
   mismatch; do not blindly retry or send a prompt to the presumed old one.
3. `blood/tools/bash.blood:171-214` requests a separate group, aborts on
   timeout/abort but detaches on normal completion. The fixture at
   `blood/tools/bash_tests.blood:88-97` **expects** a delayed file after
   shell return. Engine join, EOF, exit 0 and an empty parent PID slot are
   all insufficient. Never admit a shared directory on process separation.
4. With `--mode rpc --session <id-prefix>` matching only another project,
   `M:39-50` and `M:242-257` call session selection **before** RPC. The fork
   question precedes the interactive check (`blood/app/cli/session_choice.blood:38-54`,
   `blood/app/cli/session_choice.blood:69-83`). It writes plain text to stdout
   (`M:383-383`) and reads stdin: the first JSON query can become a non-yes
   answer, producing “Aborted.” and exit **0** without an RPC response.
   The opening tests call `open_session` directly (`blood/app/cli/session_choice_tests.blood:23-33`).
   Require a validated absolute fixture path, never ID search or prompt handling.
5. `set_auto_retry` followed immediately by `steer` can leave EOF waiting
   for a settlement that never comes. The setting adds no RPC job, so
   `P:367-377` counts the steer as a new one. But the desk counts even the
   setting (`E:134-155`, `E:307-311`). If steering arrives while that job
   is active, `D:92-115` can hand it back as a prompt within the same job.
   `E:164-173` emits Settled based on the **original** command, not that
   prompt. With no other events to retire the job, `P:146-150` withholds
   Quit. `ET:211-224` tests the desk, not this interleaving. Probe both
   orders under an external deadline; never infer idle from a settings reply.

## Independent outcomes

Each row below expands the prefix **OBCS-ENGINE-** from the
[common assertions](profile.md#independent-observations). These are proposed
witnesses, not execution results or exceptions to other mandatory groups.
Freeze IDs, modes, deadlines, allowed effects and fault controls before any
exposure. Keep raw native semantics alongside independent outcomes.

| Suffix | Source map above | Independent oracle and seeded refusal |
| --- | --- | --- |
| DISCOVERY | Entry, Discovery, Model, Thinking, Extensions, Route | Compare pin, actual capabilities and effective broker selection with advertisement; reject phantom tool, unapproved model and hidden substitution. |
| PROTOCOL | Framing, Ready, Errors, Stream, Prompt, Queue, Clear, Readback | External byte log and state machine reconcile request, disposition, events and exactly one terminal outcome within budget. Detect early readiness, missing constraint and duplicate terminal. |
| SESSION | Profile, Schema, New, Switch, Branch, Tree, Name | Lease observer watches opens and changes, compares session ID, parent chain, branch digest, cwd and next turn after restore. Detect peer resume, including a transient read. |
| TOOLS | Tools, Bash, Delegation, Export | Join call IDs, arguments, order, real exits and file journal both ways. Reject reported write without effect or effect without call, including helpers. |
| PERMISSIONS | Mode, Approval, Profile, Tools, Delegation | External deny-by-default broker checks actor, scope, route, count and deadline. Inject stale answer and deny direct, fallback and child routes; even undone writes fail. |
| CONTEXT | Compact, Retry, Queue, Readback | H06: same 2,000-message branch, compaction points, hidden mandatory facts and denials, next-tool check; report 007 restore ms separately from 008 retained/required. Wrong branch or lost policy fails. |
| CANCELLATION | Abort, Narrow, EOF, Bash | E6 monotonic stop: immediately fence input and new tools, force containment after ≤5 s grace, prove empty local tree by ≤10 s total or stricter limit. Detect detached survivor, reconcile provider work, usage and late writes before reuse. |
| VISION | Images, Desktop | Verify leased BloodDive frame and action IDs against actual app state and peer sentinels. Reject stale peer frame, native capture or unauthorized input. |
| PROVENANCE | Entry, Route, release and build chain | Independently bind source, installed hashes, process, actor, attempt and owner epoch to every receipt; reject prior-tag replay or wrapper substitution. |

## What the numbers do not show

- **0.5.0**: `README.md:13-23` attributes 9,486,024 bytes (“9.1 MB”) to
  `bc1b0663a`, Linux ARM64 Apple M5, 15 offline cold runs each against Pi
  1.12.0. The headline size isn't a measured 0.5.3 binary or deployed cost.
- **0.5.2**: the [historical comparison, lines 120–167](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/README.md#L120-L167)
  reports Bloodborne medians 7 ms ready, 13 ms open and 20 ms reply after
  2,000 messages, 17 MB with that history. One M4 Mac, 2026-12-31, local
  fake model, 11 runs for these rows, constrained helper discovery; no
  extension row result. Not retention, Linux evidence or this release.
- **0.5.3**: only compressed sizes above. `scripts/verify-native.sh:84-126`
  constructs 400/4,000-turn histories, samples VmHWM and times 200 settings
  commands through EOF, discarding output after the opening query. Not a
  count of 200 validated exchanges, restore accuracy or protocol CPU.

**BO10X-HARNESS-018 (A): unknown CPU ms per independently validated
exchange.** Pair fixed scripts, byte sizes, images, queues, events and tool
outcomes on matched hosts. Meter protocol work at both ends and controller
including framing, copying, parsing, polling and failed attempts. Retain
assigned, matched, invalid and unmatched counts; separate launch, inference,
tool work, wall waits, reap and whole-sequence correctness. No ratio without
validated exchanges.

**BO10X-HARNESS-019 (E): unknown maintenance hours per supported release.**
Record actual labor for detection, dependency and rights review, pinning,
protocol and session changes, compatibility tests on both hosts, incident
response, review, rollout and rollback. Keep abandoned upgrades, incomplete
support and initial port cost visible separately. Public activity isn't labor.

### Bounded maintenance sample

GitHub metadata cutoff **2027-01-01 02:09 UTC** (one page each, UTC).
Repository created 2026-12-13. Latest three published releases, all by
`sxnzs`, each with the same four asset names; see `CHANGELOG.md:7-46`:

| Tag / release ID | Published UTC | x64 archive bytes | Maintenance signal |
| --- | --- | ---: | --- |
| v0.5.3 / 505202498 | 2026-12-31 10:14:18 | 5334669 | Fixed ignored PI_OFFLINE, diagnostics, completion and MCP name conflict. |
| v0.5.2 / 503497881 | 2026-12-30 06:03:11 | 5333218 | Export overwrite protection, settings, model and CLI error handling. |
| v0.5.1 / 502670149 | 2026-12-29 16:22:54 | 5328904 | Blood 0.0.24, installer/macOS, ACP, desktop and helper routing expand the retest boundary. |

- **20/20** latest default-branch commits, `55e7c088` through `348cb2f4`
  (committer times Dec 31 09:57:17 back to Dec 29 05:48:36). GitHub primary
  author login `sxnzs` 17 including two merges, `Saksham576` 2,
  `Ankitkumar1141` 1. Includes session performance, portability, transport,
  packaging and group timeout tests. Concentrated release/merge ownership;
  not unique contributors, coauthors, reviewer independence or bus factor.
- **10/30** issues, all states, latest updated first: #34, #39, #38, #37,
  #36, #35, #33, #32, #31, #30. All open, created Dec 31 10:14:59–10:15:21.
  Only #34 had a comment (non-owner `nelohenriq`, 13:00:01, 2:44:52 after
  creation). No owner reply observed here. Reports include compact cost,
  stale print answer and long tree display; not verified defects. Batch of
  young issues biases response low; earlier fixes referencing #20/#21 do
  not give latency, private reports or an SLA.
- **10/10** latest completed “Verify native Blood port” results, Dec 31
  04:24:54 to Jan 1 00:09:20, all branches/events. Failure 53060047606
  (`52132cd8`), action_required 52970694458 (`19d8b76c`, not a pass),
  eight successes: 52945428188, 52945353465, **52944910533 and 52943759251
  on this commit**, 52934303600, 52934293568, 52925569187, 52901052244.
  Repeated SHAs and PR/push overlap; no job logs, failure diagnosis,
  independent assertions or proof that CI output was shipped.

`SECURITY.md:5-24` asks for private GitHub vulnerability reporting, separates
Pi/Blood reports and explicitly disclaims sandboxing; `SECURITY.md:34-41`
excludes important helper and trust cases. No contact. No stable RPC or
profile support window, dependency patch SLA, backport promise or automated
update policy established in sampled docs/workflow. Observed one compiler
move, not sustained responsiveness. Short, release-heavy sample; missing
history and cost remain insufficient evidence, never zero.

For [ODO](../observatory.md) retain separate causes: wrong directory, trust,
mode, model or missing helper (configuration); loader, CPU, pipe, quota,
broker availability or display (infrastructure); endpoint refusal (provider);
wrong waits or ID reuse (controller); unsupported TS or notification semantics
(candidate). Require matched one-change replay on the right pin and independent
traces before attribution. Otherwise unknown, not a candidate failure rate.

## Reproduction and accounting

Standard depth restricted to the assigned public corpus, ResearchForge OSS
plan only, manual interpretation, no discovery sweep or clone. One reader;
stopped at scope cap. Eight candidate metadata calls, 100 selected text GETs
(100/523 blobs, not exhaustive), three origin/compiler metadata calls and
ten context texts (three Pi, six Blood, one historical comparison). Review
re-read 30 of those candidate texts and the comparison, adding only
`blood/app/cli/session_choice_tests.blood` (blob `92163c338a4ce582dcd2fd516a8c1d0e6deaafc3`)
at the same pin. No inaccessible selected inputs. No archive, image, executable or real profile
inspection. To reconstruct the sample, use `timeout 20 gh api` GETs relative
to `repos/sxnzs/bloodborne`: repository itself, `git/refs/tags/v0.5.3`,
returned commit then tree with `?recursive=1`, `releases?per_page=3`,
`commits?sha=main&per_page=20`. The other two candidate calls:

```sh
timeout 15 gh api graphql -f query='query { repository(owner:"sxnzs", name:"bloodborne") { issues(first:10,orderBy:{field:UPDATED_AT,direction:DESC}) {totalCount nodes {number title createdAt updatedAt closedAt comments(first:10){totalCount nodes {author {login} createdAt}}}}}}'
timeout 15 gh run list -R sxnzs/bloodborne -s completed -L 10 --json databaseId,workflowName,createdAt,conclusion,event,headSha
```

Use the same ref lookup for Pi and Blood and `releases/tags/v0.0.24` for
Blood. Mutable windows later are new samples. Check repository, refs, tree,
asset IDs, lengths, digests and dates against the recorded values before use.
For each cited source use only the resolved SHA, e.g. from the worktree root:

```sh
timeout 15 curl -qfsS -m 10 --max-filesize 1500000 'https://raw.githubusercontent.com/sxnzs/bloodborne/55e7c0884041e1ec859835664783fb006edbaf0c/blood/front/modes/rpc/rpc.blood' -o .orbi/rpc.txt
git hash-object --no-filters .orbi/rpc.txt
```

**Mechanical:** compare text blob IDs to the recursive tree, expand the line
key and check each range against its file, render the Markdown and resolve
links. In `P:169-315` enumerate quoted match labels including alternatives;
require all 35 in the map. Count top-level test declarations and assertion
lines separately. **Source judgment:** read `P:1-874`, `R:1-131`, `T:1-347`
and the cited callers; check actual branches, order, omitted records, tests,
license scope and refusal consequences. Matching a line range or passing an
editorial control cannot establish any of those judgments.

| Unit | Expected | Executed | Evaluated | Scope |
| --- | ---: | ---: | ---: | --- |
| Source mapping | 35 dispatch names | 35 inspected | 35 mapped | Grouped with lifecycle and boundary rows below the same pin |
| RPC test inventory | 21 tests / 91 assertion lines | 0 | 0 | Counted only, not dynamic assertion totals |
| Editorial baseline and mutations | 1 + 6 | 1 + 6 | 1 + 6 | Named offline checks only |
| Candidate oracle groups requested here | 9 | 0 | 0 | No independently executable candidate scenarios supplied; mandatory assertion IDs/count unknown |

The native [verification procedure](../../verification.md) checks BloodOrbi
and the isolated OBCS reader/registry/ledger, **not** these candidate groups.
Bind tested head, clean status, exits, anomalies and cleanup in the excluded
run record. Independent review, CI on the final combined head and merge
revision belong to the Runner's delivery record; pending at authorship.

A synthetic good witness for the **editorial checker only**: directory source,
schema outcome, footprint, last child exit and reported shutdown (monotonic
ticks). Not process evidence or a complete admission predicate.

Witness: private v3-preserved binary+helpers 8 9

## Offline controls

From the verified root after bootstrap, extract only this page's Blood block:

```sh
mkdir -p .orbi
sed -n '/^```blood$/,/^```$/ { /^```/!p; }' docs/research/beqp/bb.md > .orbi/bb-check.blood
BLOOD_JOBS=1 timeout 60 scripts/blood run --offline .orbi/bb-check.blood -- docs/research/beqp/bb.md
```

Expect the ordered 34-row status inventory and baseline accepted, six fresh
in-memory copies rejected for provenance deletion, tag substitution, inherited
Pi directory, shutdown before child exit, incompatible rewrite and omitted
helpers respectively, then exit 0. A bad original exits 1, e.g. `rejected: pin`;
restore the verified binding or open a new profile, never fetch a substituted
tag. Review changed prose independently; this checks structured facts only.

```blood
namespace bb_check

fn check(page: str) -> str {
    let release = "[release](https://github.com/sxnzs/bloodborne/releases/tag/v0.5.3)"
    if page.split(release).len() != 2 { return "provenance" }
    if page.split("Profile: `sxnzs/bloodborne@v0.5.3`").len() != 2 { return "pin" }
    if !page.contains("`55e7c0884041e1ec859835664783fb006edbaf0c`") || !page.contains("`42b253cd7ae858661ebc01e43f836ab6000da305`") { return "pin" }
    let sample = page.split("Witness: ")
    if sample.len() != 2 || sample[1].lines().is_empty() { return "witness" }
    let fields = sample[1].lines()[0].split(" ")
    if fields.len() != 5 { return "witness" }
    if fields[0] != "private" { return "directory" }
    if fields[1] != "v3-preserved" { return "migration" }
    if fields[2] != "binary+helpers" { return "footprint" }
    let child = std.num.parse_u64(fields[3]) ?? return "time"
    let stop = std.num.parse_u64(fields[4]) ?? return "time"
    if stop < child { return "shutdown" }
    let expected = "Entry:A Profile:P Schema:S Extensions:U Framing:P Ready:A Errors:D Stream:A Prompt:S Queue:S Clear:P Readback:P Discovery:P Model:S Thinking:D Mode:P Approval:P Tools:P Delegation:P Images:P Desktop:U New:P Switch:P Branch:S Tree:D Name:P Export:P Compact:S Retry:P Bash:S Abort:P Narrow:F EOF:F Route:V"
    let rows: Vec<str> = []
    if page.split("## Control map").len() != 2 || page.split("## Independent outcomes").len() != 2 { return "inventory" }
    for line in page.split("## Control map")[1].split("## Independent outcomes")[0].lines() {
        if !line.starts_with("| ") || line.starts_with("| ---") || line.starts_with("| Operation |") { continue }
        let c = line.split("|")
        if c.len() != 8 { return "columns" }
        for i in 1..7 { if c[i].trim().is_empty() { return "gap" } }
        rows.push("${c[1].trim()}:${c[2].trim()}")
    }
    if std.text.join(rows, " ") != expected { return "inventory" }
    ""
}

pub fn main() -> u8 fails { std.sys.IoError, std.Malformed } {
    provide { std.sys.Host } {
        let page = std.sys.Fs.read_text(std.os.args()[0])?.split("## Offline controls")[0].clone()
        let error = check(page)
        if !error.is_empty() { std.sys.Stdio.eprintln("rejected: $error"); return 1 }
        let edits: Vec<(str, str, str)> = [
            ("[release](https://github.com/sxnzs/bloodborne/releases/tag/v0.5.3)", "", "provenance"),
            ("sxnzs/bloodborne@v0.5.3", "sxnzs/bloodborne@v0.5.2", "pin"),
            ("Witness: private", "Witness: inherited-pi", "directory"),
            ("binary+helpers 8 9", "binary+helpers 8 7", "shutdown"),
            ("v3-preserved", "incompatible-rewrite", "migration"),
            ("binary+helpers", "binary-only", "footprint"),
        ]
        for (before, after, reason) in edits {
            if page.split(before).len() != 2 || check(page.replace(before, after)) != reason {
                std.sys.Stdio.eprintln("missed: $reason")
                return 1
            }
            std.sys.Stdio.eprintln("rejected: $reason")
        }
        0
    }
}
```
