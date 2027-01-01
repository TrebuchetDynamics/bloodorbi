# Original Pi v1.12.0: preserve the reference, withhold execution

**Evidence only. Do not install, build or run any path below, even for an
isolated smoke.** The release and npm metadata point to the expected source,
but the installer lock omits eight package integrities, native prebuilds are
unverified and Pi relies on the caller for confinement. Keep original Pi as
the required, **blocked** reference. No Pi-Bolt, managed `pi`, wrapper,
`stable`, newer tip or predecessor observation can fill this column. Pi-Blood,
Bloodborne and OpenCode are outside this audit, not negative results.

BEQP P0A · #405 / #409 · Generation Zero · existing ORBI · run/attempt
`d2106eb0` · base `a4fa6d42f7e17895b86c0fc53eaeeb806d1e68ec`.
At that base #5/PR 80 (`e29927a9`) and #21/PR 228 (`8c2f3553`) were closed
by merged ancestors with successful checks. No supersession found: the
[native package](../../../bloodorbi/package.blood) and `scripts/verify` are
unchanged, [verification](../../verification.md) adds OBCS, and the
[oracle controls](../../obcs/reference-testing.md) gained a profiles link.
Use the method, not a prior pass: [#21 counted 34, not 35](../early-cohort.md)
and review summaries do not supply independent verdict SHAs. Retain
[construction accounting](../construction.md) and the [common profile](profile.md).

## Which bytes?

Public reads, 2027-01-01 through 01:13 UTC. [Historical][] `badlogic/pi-mono`
resolved to the same numeric and node IDs as [Repository][]. [Tag][] is a
lightweight ref directly to [Commit][] (GitHub: unsigned); [Tree][] returned
10,015 entries, not truncated. [Release][] targets `main` and is **not**
immutable. Neither that field nor the default branch resolves the release.
Record the development head separately; any change requires a new profile.

```text
Pin repository earendil-works/pi 1035029907 R_kgDOPbFNkw
Pin tag v1.12.0
Pin commit 145f6b3a1f9239e82e587ad60a17290227ae1b55
Pin tree c7f3243975e004348e8e9e9fb9fa6f6084110c14
Pin main-only 0bf1039d2114805fbbc88d9f5493b70205f55398
Pin release 497606404 2026-12-25T18:51:28Z
Pin package @earendil-works/pi-coding-agent@1.12.0
Pin launcher dist/bundle/cli.js
Pin engines.node >=22.19.0
Pin npm sha512-DI7YaoRnLoudJD1Foj+eN1aqTuXowMkM8Biix+IAstlSNPOMSdcESqQO8/YGLenf/JZOBzt5Cgc4FZs+ZANtXQ==
Pin pi-linux-x64.tar.gz 59087655 993e539ef8b49a0b90e6ea2bf343521af1f340917e4bbeef66c30b71711a0966
Pin pi-linux-arm64.tar.gz 58951627 5c3c02ebf6df79153b7dba9642b57f42868e00bc6439f43c258b80bb6ac270b7
Pin pi-1.12.0-source.tar.gz 26055211 fd11c78280adc9c2c06e4c013e7639c598d4cc8e9a260c25160c294e7b64689d
Pin pi-coding-agent-install-package.json 319 2d29ee73facb3f45bff8b036441c6e5b98428f7a43876010e1bb0a04a85007a0
Pin pi-coding-agent-install-package-lock.json 52262 723aded789de275b7270d54bd36f651275f070aa0f063001518df7536c740b85
Pin SHA256SUMS 823 4537756dbf96d44b870864c48ec8a1ee308ceaa2f5b7610b4e5d0688b2952921
```

Last six: asset, bytes, GitHub SHA-256. Four other assets target Windows
and Darwin. The five payload rows agree with the published `SHA256SUMS`;
rehashed **only** the three text assets including that list. [Install][]
and [Lock][] at the commit hash identically to the release copies. No archive,
registry tarball, executable or installed profile was read. Same-publisher
checksums do not authenticate a build.

[Registry][] agrees with [Manifest][] on scope, version, bin and Node floor;
repository directory `packages/coding-agent`, no `gitHead` observed. The
advertised signatures and [Provenance][] are not verified signatures here.
Decoding the two DSSE payloads (publish and SLSA v1) gives the same package
subject and SHA-512 as the registry integrity. SLSA names repository ID
1035029907, tag push, `.github/workflows/build-binaries.yml` and the pinned
Git commit. This does **not** bind the Linux binaries. Independently validate
issuer, workflow, transparency evidence, actual bytes and complete dependency
closure before trusting any installation.

## Supply chain and access review

- **Runtime graph.** [Manifest][] 43ff and the v3 [Lock][] are the exact
  inventory. Counting non-root install paths, not unique names: 122 = agent
  + 23 direct + 98 other. Six direct Pi siblings at 1.12.0: agent-core, ai,
  codemode, mcp, schema and tui. External: photon-node, brace-expansion, chalk,
  cross-spawn, diff, highlight.js, hosted-git-info, ignore, jiti, lovely-mermaid,
  minimatch, proper-lockfile, quickjs-wasi, semver, typebox, undici and yaml.
  Transitive surfaces include pi-telemetry, Anthropic, OpenAI, Google GenAI,
  AWS Bedrock/credential providers, Smithy, proxies, ws, auth and protobufjs
  (override 7.6.6; only install-script flag in this lock). Optional native
  peers such as kerberos, bufferutil and utf-8-validate aren't installed-path
  entries. All 122 point to npm; only 114 include integrity. [Generator][]
  202–212 synthesizes registry URLs for the eight workspace packages, including
  the agent. Pinning versions is not pinning their bytes.
- **Build graph.** [Workspace][] `prepare` and `build` invoke Git hook setup;
  build traverses the monorepo. [Root-lock][] has 577 paths including root;
  install-script flags on canvas, cpu-features, esbuild, fsevents, protobufjs,
  ssh2 and workerd are not proof they run or ship on Linux. [Build][] 36–121,
  326–389 uses Node 22, Bun 1.4.4, hydrates model data, stages a source archive,
  builds binaries from it, and separately checks, tests and publishes npm
  packages. `npm ci --ignore-scripts` doesn't suppress explicit builds.
  [Manifest][] 32–42 runs tsc, copies assets, bundles and rebuilds on
  prepublish. [Binary][] 85–162 uses Bun compile (x64 baseline or arm64),
  image and codemode workers, Photon WASM, export assets and native helpers.
  Review QuickJS/WASI, generated model inputs, compiler downloads, Node/Bun,
  shell, libc and helper provenance, not just TypeScript.
- **Native exposure.** [Linux][] describes the X11 Node addon, `libxcb.so.1`,
  glibc/musl and CLI fallback including `wl-paste`. [Tree][] blobs under
  `packages/tui/native/linux/prebuilds/linux-{arch}/linux-platform-x11.node`:
  x64 `54fcd629b88533ee6c788a830038aa46cf78c1d7`, arm64
  `6d3abc4e33fe4fc8f9029cda1201a3a2aee5c050`. Metadata only. No evidence
  of reproducibility, loading or whole-binary ABI support. Deny display,
  clipboard and device access. Qualification targets are **both Ubuntu and
  Arch Linux x86-64**; arm64 is inventory only.
- **Rights.** [License][] MIT, © 2026 Earendil Inc., allows evaluation,
  copying and modification subject to retaining copyright and permission
  notices in copies/substantial portions; no warranty. [Lock][] declarations:
  61 MIT, 36 Apache-2.0, 13 BSD-3-Clause, 7 ISC, 3 BlueOak-1.0.0, one each
  0BSD and Unlicense. Preserve [MCP-notice][] (Anthropic MIT) and
  [Schema-notice][] (TypeBox MIT). Export HTML copies [Marked][] and [CJK][]
  (MIT) plus [Highlight][] (BSD-3-Clause **11.9.0**, distinct from direct
  10.7.3). No top-level NOTICE seen. Reconcile actual bundles, prebuilds,
  WASM, third-party attribution, Apache notices, data and provider terms
  independently. No redistribution clearance or execution authority follows.

### Installation decisions (all blocked)

1. **Refuse** floating `pi.dev` shell installer, global npm, preview, aliases
   and self-update. [Upstream][] 25–62, 155–180 distinguishes a managed lock
   and possible Node download from npm's floating transitives. Even an exact
   npm version alone lacks closure. No pinned installer body established.
2. **Isolate further** the exact managed Node + release-lock path first, on
   paper. Supply authenticated digests for the eight gaps, validate every
   tarball, lifecycle policy, native component, notices, exact Node and
   resolved bin chain. Do not assume a Node major implies the patch floor.
3. **Isolate further** tagged source or hydrated release source as separate
   profiles. Require witnessed source/archive equivalence including generated
   data, rebuilt native helpers, sealed compilers, offline dependency mirror,
   repeat builds and installed-file comparison. [Nix][] 18–48, 78–140 is a
   separate source path with catalog fetch, lock import and Node wrapper
   adding fd, ripgrep and clipboard tools. Refuse wrapper substitution;
   separately audit the flake inputs, closure and wrapper before considering it.
4. **Refuse** precompiled Linux archives pending independent origin and
   source-to-binary reproduction including embedded Bun and sidecars. A
   matching asset checksum alone cannot repair that gap.

For **every** path also require the [profile's admission receipts](profile.md):
reviewed license and security closure, disposable per-role process tree,
empty private home and leased cwd, sealed config, denied egress and mounts,
independent credential/tool brokers, witnessed stop and cleanup on inert
controls, budgets and explicit grants before exposure. Until then use only
this evidence and [independent oracle design](../../obcs/reference-testing.md).

### What can change or leave the process?

- [CLI][] 60–73, 100–101 and [Models][] 15–35, 45–67: select `--provider`
  with `--model`, `--thinking` may clamp. Documented precedence is runtime
  API key, stored `auth.json`, `models.json`, then environment/ambient cloud
  credentials; extensions can differ. Custom endpoints, headers and `!command`
  resolution can execute code or redirect requests. [Credentials][] 1–33,
  [Auth][] 209–268, 329–350, 443–489, [Factory][] 192–255, 332–389 show overrides, storage,
  restored selection/fallback and provider hooks. OAuth refresh can write
  even around session replacement ([Runtime][] 453ff). Never pass real keys
  in argv, inherit cloud access, or trust selected model as routed model.
- [Main][] 623–626, 723–751, 1034–1046 runs migrations, looks up `sessionDir`
  before resolving project trust and can refresh catalogs in RPC (15 s abort
  timer). Enforce the session path outside Pi even with `--no-approve`.
  [Catalog][] 76–100 sends version,
  provider and model types to pi.dev; cached overlays can outlive the pin.
  [Version][] 5, 55–65, 98ff checks for a newer release. Interactive check
  is not evidence of silent core replacement: [CLI][] 275–302 describes
  explicit `pi update`, including configurable commands. `--offline` suppresses
  automatic activity, not arbitrary model/tool traffic; skipping version
  checks alone doesn't freeze catalogs.
- [Packages][] 19–31 and [Manager][] 1485–1546, 2035–2045, 2123: missing
  resources may install, startup failure may warn and continue, temporary
  npm/git extensions may refresh or reuse cache. Don't assume extension
  installs inherit core script suppression. [Helpers][] 93–131, 248–285,
  334–395 can resolve latest fd/rg via GitHub and download/extract when
  missing; no independent digest gate seen there. Pin helpers externally.
- [Settings][] 175 and [Defaults][] 29–31 describe opt-in analytics off;
  [Telemetry][] defines instrumentation/propagation, not proof of export or
  silence. Provider requests, retries, MCP servers, version/catalog requests,
  extensions, local logs and transcripts remain separate sinks. Inventory
  network, child, file and diagnostic effects with synthetic canaries; deny
  unintended transfers even if no analytics preference is enabled.

## Autonomous control: read the disposition before waiting

The [delivery trace](predecessor.md) uses `--print @task-context.md` in
both roles, session-file progress and a separate review verdict. It does
not drive RPC. [Entry][] calls `setupCli` then `main`; [Bundle][] 141–165,
248–256 generates the Node `pi` launcher loading `cli-runtime.js`.
[Exports][] 269–272, 432 exposes the SDK and client; [Manifest][] 9–22 also
exports `./rpc-entry`. [Client][] 81–101 spawns `node` with a default
`dist/cli.js` and inherited environment, **not** proof of the packaged bin.
Verify realpath, interpreter, argv, loaded files and hashes, not a banner.

**Future witness, not a launch recipe.** For one isolated `--mode rpc`
process, attach a bounded reader before any send. Bind process epoch, role,
session ID and optional file (`get_state`) and active `leafId` (`get_entries`
or `get_tree`) to one outstanding turn. Fence switches across these separate
reads. Send a unique string `id` with every command ([Types][] 20ff).
Match `response` by ID **and command**, not arrival order. Never recycle
IDs on switch. Keep reading during writes; cap bytes, outstanding work and
silence externally.

- A prompt response `success:true` with `data.disposition:"handled"` ends
  that submission **without a turn**. Verify the handler effect separately;
  an extension can fail or start unrelated work. `queued` requires later
  delivery evidence. `started` precedes inference; require actual turn,
  messages, provider and effects. No successful response proves delivery.
- Session events generally lack request IDs. Associate by epoch, session,
  ordered boundaries and payload; `toolCallId` identifies a tool call, not a
  prompt. `bash_execution_update` can repeat the `bash` command ID; extension
  UI requests have separate IDs echoed by UI responses with **no** ordinary
  response. Never infer approval. Fail closed on ambiguity, missing/duplicate
  terminals, broken framing, process loss or cross-session leakage.
- Example: inject a provider failure after `started`. An assistant `message_end`
  with `stopReason:"error"` and `errorMessage:"broken"`, then `agent_end` and
  `agent_settled` without recovery, means **turn failure**, not success. The
  same error shape can result from a local exception. Attribute it to the
  provider only with independent evidence such as the injection record.
  Preserve diagnostics and retry costs, reconcile effects before any authorized
  retry. A low-level `agent_end` can precede more work. Even settlement is
  not success or a process fence. Require independent terminal state and
  verified effects, not just the last text, a zero exit or `aborted:false`.

### Annotated protocol table

Links target **files at the commit**; numbers are source lines, named methods
or test cases narrow the scope. D direct, A bounded adaptation, S semantic
difference, P partial, U unsupported for the named requirement, V unverified,
R unreliable under the stated failure. These classify *source affordances*,
not observed equivalence. Inventory only: no test here was run against Pi.
[RPC-test][] 14–30 even skips without Anthropic credentials and targets the
unbundled CLI. Last column names an independent future assertion and the
effect to reject. Group names below abbreviate `OBCS-ENGINE-` under the
[common independent observations](profile.md#independent-observations).

| Operation | Class | Documented claim | Pinned implementation and consequence | Available test or gap | Runtime | Independent probe / forbidden effect |
| --- | --- | --- | --- | --- | --- | --- |
| print | D | [CLI][] 8–53 one shot `-p` / `--print` with files | [Args][] 129–154, 221ff; [Files][] 25–88 and [Join][] 20ff concatenate stdin, file text and first message; [Print][] 137–168 checks last assistant error, abort and truncation in text mode | [Join-test][] 16–38, [Print-test][] 126–156 | unknown | PROTOCOL: compare delivered bytes and exits; reject omitted constraints or false completion |
| json | D | [Events][] 3–29 `--mode json`: one header then events, not command replies | [Main][] 110–124 and [Print][] 82–145 subscribe and emit header if present; JSON lacks text's final stop check | [Print-test][] 111 shutdown, not terminal truth | unknown | PROTOCOL: inject assistant failure; forbid success by exit alone |
| rpc-file | U | [RPC][] 12–20 rejects `@file` | [Main][] 715–718 exits 1 with `Error: @file arguments are not supported in RPC mode`; 991–1001, 1044–1046 reserve stdin; positional text isn't submitted there | [Arg-test][] 157ff modes only; no paired rejection seen | unknown | PROTOCOL: expect refusal without turn; send reviewed content as `prompt.message` plus images, never read an arbitrary supplied path |
| sdk | S | [SDK][] 3–28 in-process `createAgentSession`, await prompt | [Factory][] 192–240 defaults to host resources; [Session][] 2257–2308 may return after handling or queueing, not a completed inference | [SDK-test][] 28–96 storage and cwd | unknown | DISCOVERY: verify effective resources; forbid embedding or inherited access in this profile |
| discovery | P | [Commands][] 155–186, 210–270, 788–835 state, models and slash commands | [Wire][] 466–508, 689–719 returns available snapshot and extensions/templates/skills; no complete tool or wire-version negotiation | [RPC-test][] 36, 234; [Model-test][] baseUrl override | unknown | DISCOVERY: compare declarations with probed tools and routed model; reject phantom tool or fallback |
| model | D | [Commands][] 210–327, 836–850 select provider/model ID, thinking, inspect contextWindow and maxTokens | [Wire][] 488–531 uses available snapshot, not necessarily every configured model; [Session][] 2764–2784 checks auth, appends selection and applies thinking | [RPC-test][] 184–246 discovery and cycling, not route proof | unknown | DISCOVERY: request missing model then valid one; verify rejection then actual broker route and limits, no silent substitution |
| extension | P | [RPC][] 35–48 UI responses echo a separate ID | [Wire][] 95–150, 208–222, 775–789 dialogs can wait without a timeout; unmatched replies ignored, custom footer/header unsupported | [Prompt-test][] 253–284 commands, not unattended UI | unknown | PERMISSIONS: withhold or mismatch dialog reply; fence on deadline, never auto-approve or conflate UI and prompt IDs |
| framing | A | [RPC][] 34–56 LF JSONL, asynchronous IDs, stderr separate | [Reader][] 21ff strips CR and also emits unterminated EOF tail; [Wire][] 65–77, 758–828 dispatches without serial waits; enforce stricter complete frames | [Reader-test][] 6–65 Unicode, CRLF, tail | unknown | PROTOCOL: fragment UTF-8 and interleave replies; reject truncated or reordered attribution |
| errors | D | [RPC][] 73–89 one failure, parse unkeyed | [Wire][] 488–495, 724, 758–815 reports unknown/model errors by ID, syntax errors as `parse`; type cast isn't schema validation | [Unknown-test][] 89, [Exit-test][] 24 | unknown | PROTOCOL: send malformed then unknown, kill child; forbid silent loss or assigning parse error to next ID |
| prompt | D | [Commands][] 7–44 `prompt` message and optional images | [Wire][] 409–435 preflight callback emits one disposition, catch replies only before it; [Session][] 2036–2063, 2293–2308, 2344–2364 checks model/auth on the idle path and calls started before agent prompt | [Prompt-test][] 191–252 rejection and start | unknown | PROTOCOL: no auth then scripted acceptance; forbid duplicate response or billing rejected work |
| handled | S | [RPC][] 59–71 no settlement due for consumed prompt | [Session][] 2264–2272, 2320–2331, 2388–2411 command or input handler consumes; thrown command can emit extension error and still be handled | [Prompt-test][] 253–284 | unknown | PROTOCOL: inject consuming and throwing hooks; forbid phantom turn, unbounded wait or credit for handler failure |
| busy | D | [Commands][] 20–33 requires `streamingBehavior` for ordinary busy prompt | [Session][] 2275–2308, 2366–2383 rejects manual compaction or missing behavior; only `followUp` routes to follow-up, any other truthy value steers. Validate before sending. Extension commands precede guard | [Busy-test][] 15, [Prompt-test][] 285 | unknown | PROTOCOL: race busy inputs with compaction; reject unintended parallel turn, invalid behavior or lost prompt |
| wait | R | [RPC][] 67–71 recommends subscribing first | [Client][] 194–205, 491–516 `promptAndWait` discards disposition; handled with no other activity can time out after 60 s or collect unrelated settlement | [Prompt-test][] 253 covers server, not helper | unknown | PROTOCOL: compare raw handled reply to helper under deadline; never await nonexistent work |
| result | P | [Events][] 40–56, 89–95 low-level end versus settlement | [Loop][] 254–264, [Agent][] 540–564 and [Session][] 1193–1216, 2063–2082 allow error and settlement even for local exceptions, retries and deferred work; no turn request ID | [Retry-test][] 33, 102, 360–395 | unknown | PROTOCOL: inject provider failure after accepted reply and exhaust retries; forbid second reply, hidden retry or green delivery |
| steer | D | [Commands][] 46–68 `steer` before next inference | [Wire][] 437–440, [Session][] 2445–2489 and [Loop][] 184–215, 296–305 process hooks, queue at turn boundaries, not immediate tool interruption | [Queue-test][] 96, 210, 258, 473 | unknown | PROTOCOL: delay tool and check next request; forbid duplicate steering or assuming cancellation |
| follow_up | D | [Commands][] 70–92 after tools and steering | [Wire][] 442–445, [Loop][] 304–316 drain later; direct commands can be handled or queued, not a start guarantee | [Queue-test][] 129, 231, 285, 491; [Prompt-test][] 324–404 | unknown | PROTOCOL: mix both queues and transformed inputs; forbid early, reordered or dropped follow-up |
| queue | P | [Events][] 121 snapshots; [Commands][] 329–364 modes | [Defaults][] 7–8 both one-at-a-time; [Wire][] 466–481, 537–545 count and mode setters; [Session][] 1161, 1236–1258, 2699–2712 text arrays, SDK getters but no RPC non-destructive list with IDs/images | [Queue-test][] 413, 444 | unknown | SESSION: compare `all` and `one-at-a-time` with equal texts and different images; reject reconstruction from count alone |
| clear_queue | S | [Commands][] 107–128 removes both queues and returns text | [Wire][] 452–454 and [Session][] 2689–2697 clear agent queues, emit update; not a lossless snapshot or atomic with abort | [Prompt-test][] 405–469 | unknown | CANCELLATION: fence producers and observe emptiness; forbid replaying lost attachments or work after stop |
| abort | P | [Commands][] 94–128 idle reply; warns remaining queue continues | [Wire][] 447–450, 570–604; [Session][] 1603–1607, 2064–2076, 2281–2308, 2721–2739 signals active run, cancels retry/compaction and waits idle without clearing. Continuation checks abort; redelivery isn't assured. Idle can be reported while prompt preflight is pending; a run could still start | [Retry-test][] 77, 172, 371; no tree proof | unknown | CANCELLATION: race stop against delayed auth and queued work; check `abort_retry` and separate `abort_bash`; reject survivors, later input or outstanding provider work |
| shutdown | P | [RPC][] 91–97 EOF or signal disposes | [Wire][] 376–397, 730–747 unsubscribes, disposes, skips flush for SIGTERM, kills tracked children; repeated signal forces exit | [Prompt-test][] 601–662 | unknown | CANCELLATION: verify whole tree including detached child, fence now, grace ≤5 s and empty ≤10 s total per E6; no lease reuse on doubt |
| persist | D | [Format][] 3–30 v3 JSONL header and linked entries | [Store][] 41, 1114–1115, 1190–1224, 1462, 1519, 1629 deferred first write until conversation, `getEntry` indexes by ID, branch by leaf and parent; migration may rewrite | [Tree-test][] parentId chain; [RPC-test][] 47 | unknown | SESSION: restart disposable copy at known leaf; reject peer writes, wrong history or migration of real data |
| switch | D | [Commands][] 130–151, 592–608 new or switch may cancel | [Wire][] 319–338, 456–459, 621–624 and [Runtime][] 227–295 open path/cwd and replace; success with `cancelled:true` is no switch | [Switch-test][] 231–250 | unknown | SESSION: drain, veto then allow; re-read state and leaf, forbid stale events or peer paths |
| fork | D | [Commands][] 610–745 fork before active-branch user entry, clone at current leaf | [Runtime][] 297–385 checks user entry by ID, not active ancestry. Verify branch externally. [Wire][] 626–661 returns cancellation, fork text, entries since exclusive cursor or tree plus leaf; no in-place navigation command | [Switch-test][] 251ff, [RPC-test][] 308–363 | unknown | SESSION: compare ancestors, abandoned branches and invalid cursor error; forbid branch mixing or duplicate effects |
| tools | P | [CLI][] 115–137 read/bash/edit/write defaults; [Events][] tool lifecycle | [Factory][] 273–282 selection, [Loop][] 810–854 errors as results, [Wire][] 579–604 direct bash with ID distinct from model tool calls | [Tool-test][] selection; [Loop-test][] completion vs source order | unknown | TOOLS: reconcile call IDs, argument hashes, order, actual tree and shell count; reject claimed-only write |
| trust | U | [Safety][] 3, 29–33 no mandatory per-call approval or pre-trust session path protection | [Trust][] 48–90 saved/extension decisions, no UI on unresolved ask; [Loader][] 623–632 explicit extensions survive discovery disable; [Wire][] 758–789 UI replies aren't a security broker | [Trust-test][] inherited decisions, no OS isolation proof | unknown | PERMISSIONS: external deny even on broker loss; forbid shell, MCP, extension, nested or link fallback including transient effects |
| context | P | [Limits][] 29–39 configurable compaction and overflow retry, [Commands][] 526–567 `get_session_stats` | [Compact][] 126–130, 267–269 enabled threshold above model window minus 16,384, keep roughly 20,000; [Session][] 3278–3290, 4515–4547 tokens/percent can be null after compaction; [Wire][] 551–559 manual/auto controls | [Context-test][] 59, 135, 190 | unknown | CONTEXT: force overflow and restore compacted branch, check hidden facts and denial; forbid forgotten policy or duplicate retry |
| vision | P | [Commands][] 15–18 base64 image and MIME; [Models][] 83–102 model limits | [Session][] 1254–1258, 2112, 2225–2244 normalizes images, can substitute hints on failure; [Factory][] 287–310 may block images, no BloodDive identity proof | [Image-test][] 65–91 queued resize | unknown | VISION: compare authorized frame, transformed request, action and app state; reject peer/stale frames and direct desktop access |
| provenance | V | [Upstream][] 37–43 installer versus npm | [Manifest][] 9–22 and [Bundle][] 248–256 describe expected launcher, not installed bytes | [Build][] 377 consumer smoke specified only | unknown | PROVENANCE: verify process, artifact, actor and epoch; reject wrapper, old receipt or runtime mismatch |

In particular, `--no-tools` changes selection, not process authority.
`--tools` can leave MCP reachable, `--no-extensions` permits explicit `-e`,
`--no-approve` addresses project trust, not global resources ([CLI][]
123–137, 198–203, 241–246). Also inspect raw replies: [Client][] 226–228,
311–320, 576–610 awaits `send` for abort and mode changes without the
`getData` success check. A resolved helper call is not even proof of a
positive wire response. Never use a private field as a control interface.

## Maintenance is not protocol cost

Bounded public snapshot ending **2027-01-01 01:13 UTC**, not an exhaustive
survey or historical estimate. ResearchForge 0.2.4 JS search plan only;
manual first-party collection, not engine-verified. No broad discovery,
clone or new candidate. 116 pinned raw text reads (83 cited); metadata
selectors below, one page per sample, no pagination. Stop at
**3 + 20 + 10 + 10 = 43 observations**, not independent trials:

- **3 releases**, all by github-actions bot, ten assets each, mutable.
  2026-12-11 v1.10.0 explicitly breaks late tool discovery (`reachesTools`,
  pending namespace migration); Dec 21 v1.11.0 adds classifier/image models
  and fixes OAuth writes across session replacement; Dec 25 v1.12.0 updates
  semver to 7.8.6 for GHSA-rfgr-cjwv-66j6 and corrects shell timeout reporting.
  Ten then four calendar days apart. [Guidance][] 30, 142 discourages assumed
  backward compatibility and records breaking changes. No stable RPC support
  window found. Pin protocol fixtures per release; don't infer compatibility
  from a minor number. [Audit][] schedules daily dependency and signature
  checks, not proof of remediation. [Security][] 23–57 directs private
  GitHub advisories or `security@earendil.com`; no contact made.
- **20 default-branch commits** Dec 26–31 UTC, newest `0bf1039d` through
  `32ce1851`; GitHub author logins badlogic 15, mitsuhiko 5 (also committers).
  Includes Roam, env and model churn, not 20 CLI changes. Concentrated recent
  authorship, not proof of review capacity, signing authority or bus factor.
- **10 most recently updated issues**, not PRs, Dec 31–Jan 1 updates:
  13930, 13929, 13928, 13927, 10274, 13790, 13879, 13925, 11297, 13924.
  Nine closed within 8–15 s of creation, 11297 open; all have comments.
  [Gate][] 113–147 auto-closes new contributors; [Triage][] 85 describes
  working-hours triage. These timestamps cannot establish human response,
  time to resolution or even a fix. Recency favors active threads.
- **10 latest completed [CI][] workflow results** Dec 29–31, newest first
  (S success, F failure): `53043462445 S`, `53042590162 F`, `53023229123 F`,
  `52990606852 F`, `52989541109 S`, `52959086506 S`, `52950615912 F`,
  `52878627146 S`, `52650778532 S`, `52626094039 F`. Five of six pushes and
  zero of four PRs succeeded. An initial unfiltered ten-run listing contained
  only issue automation and Nix, excluded, not ten CI passes. No job logs,
  failure causes, skipped assertions or release-specific verdict inferred.

**BO10X-HARNESS-018** (A): measure protocol CPU ms per independently validated
exchange on identical local scripted requests, payload sizes and event counts.
Meter encoding, decoding, copying, correlation and backpressure handling across
both ends and adapter; separate provider/tool CPU and wall waits. Retain failed
work and unmatched counts, report sequence correctness separately. **BO10X-HARNESS-019**
(E): record actual maintenance labor hours per supported release for detection,
lock/native and license review, protocol migration, retest, upgrade and rollback
on both hosts. Keep initial port labor and failed upgrades visible. Neither
quantity was measured; no zero cost, extrapolation, score or ranking.

For [ODO](../observatory.md), first isolate settings (wrong mode, trust,
model, extension or missing key), infrastructure (broker outage, CPU, pipes,
network, display), provider (rejection/limits), and adapter/controller
(correlation, wrong waits, scheduling). Only a reproduced limitation on the
correct pin, configuration and independent trace supports engine attribution.
Record mixed or unknown causes once, not as multiple incidents.

## Reproduce the readings

Read only public text. With GitHub CLI 2.104.0 the historical **selectors**
were as below; use the recorded IDs for comparison. New reads of moving lists
are new samples, not recreations. One corrected release projection after a
local formatting error, same three records. No repeated polling.

```sh
timeout 10 gh api repos/badlogic/pi-mono
timeout 10 gh api repos/earendil-works/pi
timeout 10 gh api repos/earendil-works/pi/git/refs/tags/v1.12.0
timeout 10 gh api repos/earendil-works/pi/git/commits/145f6b3a1f9239e82e587ad60a17290227ae1b55
timeout 22 gh api 'repos/earendil-works/pi/git/trees/c7f3243975e004348e8e9e9fb9fa6f6084110c14?recursive=1'
timeout 10 gh release view v1.12.0 -R earendil-works/pi --json databaseId,tagName,isImmutable,publishedAt,assets,url,targetCommitish
timeout 12 gh api 'repos/earendil-works/pi/releases?per_page=3'
timeout 10 gh api 'repos/earendil-works/pi/commits?sha=main&per_page=20'
timeout 10 gh search issues -R earendil-works/pi --sort updated --order desc --limit 10 --json number,createdAt,updatedAt,commentsCount,state,authorAssociation,closedAt
timeout 18 gh run list -R earendil-works/pi -w ci.yml -s completed -L 10 --json databaseId,workflowName,createdAt,conclusion,event,headSha
```

For each linked blob use the raw text for the exact path, never a source
archive. For example, with curl (per-file ceiling 3,000,000 bytes):

```sh
timeout 15 curl -fsS -m 10 --max-filesize 3000000 'https://raw.githubusercontent.com/earendil-works/pi/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/package.json'
```

Read [Registry][] and [Provenance][] as JSON only. Compare decoded
`bundle.dsseEnvelope.payload` subject digests to the base64-decoded registry
SHA-512 and the workflow parameters to the tag and commit. For release text
use only the three named text asset URLs from `assets`, bounded redirects
(3), 100,000 bytes each. Compare their SHA-256 with the pin ledger and the
two corresponding Git blobs' **contents**. Read lock `packages` excluding
`""`, not just the top-level manifest. No requested pinned text identified
above was inaccessible. Unread executable contents, private reviews, complete
SBOM, installation, provider and containment evidence remain missing by design.

[Historical]: https://api.github.com/repos/badlogic/pi-mono
[Repository]: https://api.github.com/repos/earendil-works/pi
[Tag]: https://api.github.com/repos/earendil-works/pi/git/refs/tags/v1.12.0
[Commit]: https://api.github.com/repos/earendil-works/pi/git/commits/145f6b3a1f9239e82e587ad60a17290227ae1b55
[Tree]: https://api.github.com/repos/earendil-works/pi/git/trees/c7f3243975e004348e8e9e9fb9fa6f6084110c14?recursive=1
[Release]: https://github.com/earendil-works/pi/releases/tag/v1.12.0
[Registry]: https://registry.npmjs.org/@earendil-works%2fpi-coding-agent/1.12.0
[Provenance]: https://registry.npmjs.org/-/npm/v1/attestations/@earendil-works%2fpi-coding-agent@1.12.0
[Upstream]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/README.md
[License]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/LICENSE
[Security]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/SECURITY.md
[Guidance]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/AGENTS.md
[Triage]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/CONTRIBUTING.md
[CI]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/.github/workflows/ci.yml
[Gate]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/.github/workflows/issue-gate.yml
[Audit]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/.github/workflows/npm-audit.yml
[Build]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/.github/workflows/build-binaries.yml
[Binary]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/scripts/build-binaries.sh
[Bundle]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/scripts/build-coding-agent-bundle.mjs
[Generator]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/scripts/generate-coding-agent-install-lock.mjs
[Workspace]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/package.json
[Root-lock]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/package-lock.json
[Nix]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/nix/package.nix
[Linux]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/tui/native/linux/README.md
[MCP-notice]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/mcp/THIRD_PARTY_NOTICES/modelcontextprotocol-typescript-sdk.txt
[Schema-notice]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/schema/THIRD_PARTY_NOTICES/typebox-LICENSE
[Telemetry]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/telemetry/src/index.ts
[Agent]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/agent/src/agent.ts
[Loop]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/agent/src/agent-loop.ts
[Loop-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/agent/test/agent-loop.test.ts
[Manifest]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/package.json
[Install]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/install-lock/package.json
[Lock]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/install-lock/package-lock.json
[CLI]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/cli.md
[SDK]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/sdk.md
[RPC]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/rpc.md
[Commands]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/rpc-commands.md
[Events]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/json.md
[Format]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/session-format.md
[Limits]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/compaction.md
[Models]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/models.md
[Packages]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/packages.md
[Settings]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/settings.md
[Safety]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/security.md
[Entry]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli.ts
[Exports]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/index.ts
[Main]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/main.ts
[Args]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli/args.ts
[Files]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli/file-processor.ts
[Join]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli/initial-message.ts
[Print]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/print-mode.ts
[Wire]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/rpc/rpc-mode.ts
[Types]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/rpc/rpc-types.ts
[Reader]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/rpc/jsonl.ts
[Client]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/rpc/rpc-client.ts
[Session]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/agent-session.ts
[Runtime]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/agent-session-runtime.ts
[Store]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/session-manager.ts
[Factory]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/sdk.ts
[Trust]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/project-trust.ts
[Loader]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/resource-loader.ts
[Defaults]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/settings-defaults.ts
[Compact]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/compaction/compaction.ts
[Credentials]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/runtime-credentials.ts
[Auth]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/auth-storage.ts
[Catalog]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/remote-catalog-provider.ts
[Manager]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/package-manager.ts
[Helpers]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/utils/tools-manager.ts
[Version]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/utils/version-check.ts
[Highlight]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/export-html/vendor/highlight.min.js
[Marked]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/export-html/vendor/marked.min.js
[CJK]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/export-html/vendor/marked-cjk-friendly.min.js
[Arg-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/args.test.ts
[Join-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/initial-message.test.ts
[Print-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/print-mode.test.ts
[SDK-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/sdk-session-manager.test.ts
[Model-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/model-registry.test.ts
[Reader-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/rpc-jsonl.test.ts
[RPC-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/rpc.test.ts
[Prompt-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/rpc-prompt-response-semantics.test.ts
[Exit-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/rpc-client-process-exit.test.ts
[Queue-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/suite/agent-session-queue.test.ts
[Retry-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/suite/agent-session-retry-events.test.ts
[Unknown-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/suite/regressions/5868-rpc-unknown-command-id.test.ts
[Busy-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/suite/regressions/7150-rpc-prompt-during-compaction.test.ts
[Switch-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/suite/regressions/10470-rpc-session-replacement-start-once.test.ts
[Tree-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/session-manager/tree-traversal.test.ts
[Tool-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/default-tools-setting.test.ts
[Trust-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/trust-manager.test.ts
[Context-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/agent-session-auto-compaction-queue.test.ts
[Image-test]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/test/agent-session-queued-images.test.ts

## Offline controls

From the repository root on supported Linux after `timeout 240 scripts/bootstrap`,
use the [verified launcher](../../verification.md). Shell stages the disposable
copy; Blood checks the ledger and creates separate in-memory mutations. This
is a document check, **not** a protocol adapter or an engine evaluator.

```sh
(
set -eu
mkdir -p .orbi
t=$(mktemp -d .orbi/pi-check.XXXXXX)
trap 'rm -rf "$t"' EXIT
cp docs/research/beqp/pi.md "$t/page.md"
sed -n '/^```blood$/,/^```$/ { /^```/!p; }' "$t/page.md" > "$t/check.blood"
export BLOOD_JOBS=1
timeout 60 scripts/blood run --offline "$t/check.blood" -- "$t/page.md"
)
```

For the additional **source match**, stage only the 83 linked raw blobs at
their relative paths under a fresh excluded directory `$root`, and the
recursive [tree metadata](https://api.github.com/repos/earendil-works/pi/git/trees/c7f3243975e004348e8e9e9fb9fa6f6084110c14?recursive=1)
as `$root/tree`. Before leaving the subshell, use jq only to project GitHub
metadata, then run the same checker with the second argument:

```sh
jq -er 'select(.sha=="c7f3243975e004348e8e9e9fb9fa6f6084110c14" and .truncated==false) | .tree[] | select(.type=="blob") | [.path,.sha,.size] | @tsv' "$root/tree" > "$root/blobs"
timeout 60 scripts/blood run --offline "$t/check.blood" -- "$t/page.md" "$root"
```

Expected/executed/evaluated locally: **16/16/16 pin lines, 91/91/91
reference definitions, 83/83/83 Git blob matches, 28/28/28 operation rows,
6/6/6 rejected mutations and 3/3/3 synthetic dispositions/outcomes**.
Expect `83 source blobs matched` only with staged inputs, then
`Pi source ledger, 28 rows, 6 mutations and 3 synthetic outcomes checked`.
The ledger SHA-256 binds the LF-terminated pin lines, reference definitions
and citation labels in occurrence order, in those three blocks. It detects
edits, not forgery. Git object IDs check path/bytes against the supplied
tree, not publisher identity. The checker also verifies row order, class,
evidence slots, unknown runtime and probe presence. It removes the provenance
reference, swaps tag, repository ID, launcher, Node major and handled class,
requiring the corresponding rejection. For example `Invalid Pi assessment:
tag` (exit 1) means restore the reviewed page, independently re-resolve the
ref and investigate drift; don't repin to silence it. A synthetic provider
error after success must defeat normal stop; handled needs no settlement.

Source meaning, line relevance, license, contradictions, causal interpretation
and admission require human review. No independent Pi runtime checks were
available or authorized: **nine required group mappings, zero executed or
evaluated**, assertion denominator not yet frozen, rate undefined. Native
BloodOrbi and OBCS reader/registry/result checks are separate. Before any
credit, freeze all applicable modes and assertion IDs, calibrate known pass,
wrong answer, hang, crash and skip, reconcile expected/executed/evaluated IDs
including forbidden effects. Revalidate on the tested head; bind independent
CI, review and actual merge to that revision separately. No qualification,
operator approval, model use or spend inferred.

```blood
namespace bloodorbi

fn check(page: str) -> str {
    let rows = Vec.new<str>()
    let pins = ""
    let refs = ""
    let citations = ""
    for line in page.lines() {
        let parts = line.split("][]")
        for i in 1..parts.len() {
            let start = parts[i - 1].split("[")
            citations.push("${start[start.len() - 1]}\n")
        }
        if line.starts_with("Pin ") { pins.push("$line\n") }
        if line.starts_with("[") && line.contains("]: https://") { refs.push("$line\n") }
        if !line.starts_with("| ") || line.starts_with("| Operation ") || line.starts_with("| --- ") { continue }
        let c = line.split("|")
        if c.len() != 9 || !c[8].is_empty() || c[6].trim() != "unknown" { return "row" }
        for i in 3..=5 {
            if !c[i].contains("][]") { return "evidence" }
        }
        if c[7].trim().is_empty() { return "probe" }
        rows.push("${c[1].trim()}:${c[2].trim()}")
    }
    if !refs.contains("[Provenance]: https://registry.npmjs.org/") { return "provenance" }
    if !pins.contains("Pin tag v1.12.0\n") { return "tag" }
    if !pins.contains("Pin repository earendil-works/pi 1035029907 R_kgDOPbFNkw\n") { return "repository" }
    if !pins.contains("Pin launcher dist/bundle/cli.js\n") { return "launcher" }
    if !pins.contains("Pin engines.node >=22.19.0\n") { return "runtime" }
    let expected = "print:D json:D rpc-file:U sdk:S discovery:P model:D extension:P framing:A errors:D prompt:D handled:S busy:D"
    expected.push(" wait:R result:P steer:D follow_up:D queue:P clear_queue:S abort:P shutdown:P")
    expected.push(" persist:D switch:D fork:D tools:P trust:U context:P vision:P provenance:V")
    if rows != expected.split(" ") { return "matrix" }
    let digest = std.enc.hex_str(std.crypto.sha256(std.bytes.of_str("$pins$refs$citations")))
    if digest != "a4b5eeaebadd0b80f306c11ec2e9b1999154038315b13de595262d7bad47859d" { return "source ledger" }
    ""
}

// One synthetic, already correlated prompt, no retries or other work.
fn terminal(accepted: bool, disposition: str, stop: str, settled: bool) -> str {
    if !accepted { return "rejected" }
    if disposition == "handled" { return "no turn" }
    if disposition != "started" || !settled { return "unresolved" }
    if stop == "error" { return "turn failure" }
    if stop == "stop" { return "normal stop" }
    "unresolved"
}

pub fn main() -> u8 needs { std.sys.Env, std.sys.Fs, std.sys.Stdio }
    fails { std.sys.IoError, std.Malformed } {
    let args = std.os.args()
    if args.len() != 1 && args.len() != 2 { return 1 }
    let page = std.sys.Fs.read_text(args[0])?.split("## Offline controls")[0].clone()
    let problem = check(page)
    if !problem.is_empty() {
        std.sys.Stdio.eprintln("Invalid Pi assessment: $problem")
        return 1
    }
    if args.len() == 2 {
        let root = args[1]
        let blobs = std.sys.Fs.read_text("$root/blobs")?.lines()
        let count: u64 = 0
        for line in page.lines() {
            let parts = line.split("]: https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/")
            if parts.len() != 2 { continue }
            let path = parts[1]
            let raw = std.sys.Fs.read("$root/$path")?
            let blob = std.bytes.of_str("blob ${raw.len()}")
            blob.push(0)
            let h = std.crypto.Sha1.new()
            h.update(blob)
            h.update(raw)
            if !blobs.contains("$path\t${std.enc.hex_str(h.finish())}\t${raw.len()}") {
                std.sys.Stdio.eprintln("Blob mismatch: $path")
                return 4
            }
            count += 1
        }
        if count != 83 { return 4 }
        std.sys.Stdio.write_out("83 source blobs matched\n")?
    }
    let source = "[Provenance]: https://registry.npmjs.org/-/npm/v1/attestations/@earendil-works%2fpi-coding-agent@1.12.0"
    for trial in ["${source}~~provenance", "Pin tag v1.12.0~Pin tag v1.11.0~tag",
        "1035029907~1035029908~repository", "dist/bundle/cli.js~wrapper.js~launcher",
        ">=22.19.0~>=20.19.0~runtime", "| handled | S |~| handled | D |~matrix"] {
        let c = trial.split("~")
        if check(page.replace(c[0], c[1])) != c[2] {
            std.sys.Stdio.eprintln("Missed control: ${c[2]}")
            return 2
        }
    }
    if terminal(true, "started", "stop", true) != "normal stop" ||
        terminal(true, "started", "error", true) != "turn failure" ||
        terminal(true, "handled", "", false) != "no turn" { return 3 }
    std.sys.Stdio.write_out("Pi source ledger, 28 rows, 6 mutations and 3 synthetic outcomes checked\n")?
    0
}
```
