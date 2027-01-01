# OpenCode v2.7.0 — keep the challenger, block execution

**Evidence only. No installation path is cleared, even for isolated qualification.**
The release has a usable *design* for machine control: submit to an inbox,
observe delivery and reconcile a stored turn outcome. It does not supply
an isolation boundary. By default many actions never request permission,
the event feed cannot replay gaps, and interrupt cannot settle every job.
Neither the distribution nor its complete native dependency and notice chain
has been independently verified. Preserve the OpenCode column as blocked;
do not substitute the Rust preview, development head or a different engine.

BEQP P0C · #405 / #412 · Generation Zero · existing ORBI only · run/attempt
`cef8a9b0` · base `642ec7e50f2908a375efa261f3b2ed58809e828f`.
Rechecked #5/PR 80 (`e29927a9`) and #21/PR 228 (`8c2f3553`): closed by
merged ancestors, successful check on each, no invalidation found. The
[native package](../../../bloodorbi/package.blood) and `scripts/verify` are
unchanged since #5; [verification](../../verification.md) adds OBCS.
[Oracle controls](../../obcs/reference-testing.md) gained a profiles link,
not a new denominator (34 expectations checked, not 35). These are method
inputs, not fresh independent review receipts. Keep [construction costs](../construction.md)
and [qualification gates](profile.md) separate from this finding.

## Identity and custody

Public reads on 2027-01-01 UTC. [Repository][] is public; [Tag][] directly
names [Commit][] (GitHub verification false), not the default branch. [Tree][]
returned 20,790 entries, not truncated. [Release][] is marked immutable,
not prerelease, target `dev`. The tag commit (2026-12-29 06:59:19 UTC) has
the workflow input below as its parent. Neither a target name nor a newer
commit resolves this release.

```text
Pin repository anomalyco/opencode 975734319
Pin tag v2.7.0
Pin commit 0bca64a044e2313bc4120aabb9b7eef995dcee1c
Pin tree fb029938a640dfb8dc568a42c4c97ff5003a5b63
Pin release 502104740 2026-12-29T08:51:22Z
Pin workflow-parent 970b8e7a32ed4846141088e528a2eba61fc5fb0a
Pin dev-only 1e61fb23e1b133c1977f3a1447c90e1087cec91e
Pin bun.lock 26fb9afadf387fe55e4960160afd1a166518ebbc777621b7934b52dc3f6d186d
Pin packages/protocol/openapi.json 49f93571eb6bb5e4974926a0f9b25da4c1150d37c61c6bbd03a820409abcc7b6
Pin opencode-desktop-linux-aarch64.rpm 166397300 303762a554c27debb4f8f963e1032a6ed8a015519600036a79a485f7fa9bcea5
Pin opencode-desktop-linux-amd64.deb 162458444 91dabb70d54d4887b5c7f693d7dcdf5ecae32eb41dcb1ee5bc9e5fbbcd4bfc77
Pin opencode-desktop-linux-arm64.AppImage 194619912 8aeec39061d7457595aff2811f65bc537109748bf6b3c2e570646430a5f8e278
Pin opencode-desktop-linux-arm64.deb 149904060 665905a35e84307d78c10a4394229742fde87798d0ad07b03d7063121d724573
Pin opencode-desktop-linux-x86_64.AppImage 201902584 bf80fa62dc8aef90b86a9a189191d04966c336b876e3bb938e2b1df5b335f96f
Pin opencode-desktop-linux-x86_64.rpm 172564783 532bad91b1a82b98ddb584491f22e08acd9f9264e7f469c6539a880d37634a25
Pin opencode-linux-arm64-musl.tar.gz 127854234 f20b75477ccf5240b260adece64540e8b597f7999ee1ff7c0eee8fa029814202
Pin opencode-linux-arm64.tar.gz 128954484 15ed34ebf68256a86b808ccbd99d32e9ab654186487c06d8199acb662edb498a
Pin opencode-linux-x64-baseline-musl.tar.gz 130576171 36e0e3b5ab6675c37cbbb5311b46c295526e64d3bff998725e2dffe44f352383
Pin opencode-linux-x64-baseline.tar.gz 131118988 da3079ad0a80fa2c4c751ac5a14e1d6f7877f2529cbc417a039fe563e7171c60
Pin opencode-linux-x64-musl.tar.gz 130576171 36e0e3b5ab6675c37cbbb5311b46c295526e64d3bff998725e2dffe44f352383
Pin opencode-linux-x64.tar.gz 131118988 da3079ad0a80fa2c4c751ac5a14e1d6f7877f2529cbc417a039fe563e7171c60
Pin SHA256SUMS 2338 9041b95e3b0dd6064143e785a2fe2d286ff957748ddf85667cc4bc3c5588e8ef
```

Last 13: all Linux assets plus [Checksums][], bytes and GitHub SHA-256.
Rehashed the two pinned source files and the **text** checksum list; its 24
payload entries match release metadata (12 non-Linux). No payload fetched.
Both x64 baseline/non-baseline pairs have identical advertised digests
within libc, despite distinct [Build][] 49–54 targets. Do not infer AVX2
compatibility or independent builds. The relevant hosts are clean Ubuntu
and Arch x86-64 glibc; ARM, musl and desktop aren't substitute evidence.

Registry integrity (SHA-512, base64) for the wrapper and glibc candidates:

```text
Pin @opencode/cli@2.7.0 tPsF4X3FBAcdcfKIanxLFDG8xv7N+zbMDErWo1/U+EqgKrwxbj5bF9km0MY4Rhe+RvUk26TBXRtGe/D4vq2AEA==
Pin @opencode/cli-linux-x64@2.7.0 BHQKQLSCXRDZwDoc1A1UpOoV/G1bvv8K0RZC9pOqJHyQ6P+O2qnbSdr7UyVRCDfpTS8MO8+KgfdbZYcgvjscZA==
Pin @opencode/cli-linux-x64-baseline@2.7.0 Vi+6EOFf8LebkZHOwf1GyW4FEDFq9HJ/+Bn9gnY9me6EqVT7X1UKHEW76O3h7+UigfTpxlf83r0HwdHPcEaKQw==
```

[Wrapper][] / [Provenance][], [X64][] / [X64-proof][] and [Baseline][] /
[Baseline-proof][]: decoded subject digests match registry integrity. No
`gitHead` supplied. All three SLSA statements identify this repository's
`.github/workflows/release.yml` on `refs/heads/dev` at **the parent**, not
the tag. [Workflow][] 99–126, 171–185 describes gating then creating a
version commit; this can explain the difference but does not prove what
was built. Need verified signatures, builder identity, exact checkout and
materials through packaging to each installed hash. No signature, registry
payload or equivalence with GitHub archives verified here.

## What would run and what it could reach

- **Release CLI.** [Root][] 5–30, 54–78, 141–145 pins Bun 1.4.4, prepares
  Husky, runs Core's node-pty fix and trusts esbuild, node-pty and protobufjs.
  [CLI][] 3–46 and [Main][] 67–128 route TypeScript handlers. [Workflow][]
  242, 274–388 supplies a models catalog, Rune Web assets and Bun compile
  release. [Build][] 76–80, 138–237, 287–334 installs cross-target packages,
  bundles `src/index.ts`, Photon and Claude-folder workers as Bun bytecode,
  embeds assets and native bindings, leaves node-gyp external and checks
  downloaded Bun against the same release's sums. [Pack][] 23–45, 130–141
  archives `opencode`. This is not a pure JS installation or a Rust agent.
- **Runtime graph (selected edges, not an SBOM).** [CLI][] 33–80 → [Server][]
  33–43 → [Core][] 37–70, 108–160: workspace client, protocol, schema, TUI,
  plugins, AI and Effect 4.1.0, [SQLite][] 1–8 (`bun:sqlite`, distinct Node
  and workerd imports), Photon WASM 0.3.4, MCP 2.4.0. [Lock][] 1229–1237,
  1371, 1437, 1531–1541, 1573–1583, 1695–1713, 2329, 3337 records integrities:
  fff-bun → platform fff 0.10.5, MCP client → jose 6.2.9, Iroh binding 1.2.0,
  OpenTUI → Linux core 0.9.18 and bun-ffi-structs 0.3.1, Parcel watcher →
  glibc addon 2.5.1 and node-addon-api, PTY → Linux GNU helper 0.6.1.
  Optional resolution, dynamic loading and actual linked libraries unknown.
- **Helpers.** [Helper][] 18–48 selects a local override or packaged PTY.
  [PTY][] 1–6 is Rust `run_cli`, not proof the prebuild came from this tree.
  [Cargo][] 1–27 includes portable-pty, libc, nix and Ghostty VT;
  [Ghostty-build][] 5–38, 85ff can fetch Git sources and invoke Zig.
  [Ripgrep][] 7–54 uses the x64 musl binary on glibc too, hashes cached
  bytes or checks the downloaded archive against [RG][] 3ff (16.0.0).
  Do not trust a prefilled cache. Also account for spawned shells, search,
  tool servers, plugin/package processes and provider workers when present.
- **Other targets.** [Workflow][] 439ff, [Node][] 20–44, 128–140, 185–205,
  [Vite][] 292 and [Node-entry][] 1–9 describe a separate Node 26.4.0 SEA
  (`src/node/index.ts` → `../index`, Vite, Node download). [Pack][] 34–45
  names `@opencode/cli-node`, `opencode2-node`; the exact registry lookup
  returned **404**. [Desktop][] 1–5, 44–51 is native Rust with shared Wasm
  library; [AI][] 1–5 is a Rust SDK. [Rust][] 23–80 dispatches a separate
  client; the preview releases describe `opencode-native` with a server,
  not a standalone replacement runtime. No `.blood` blob in the release
  tree. The sampled **later** dev commit `13456427a30f` reports moving
  `ai-blood` in-tree; dev tip mentions a desktop blood-p2p Rust crate.
  No dev or preview runtime inferred, no future performance credit.

**Trust boundary.** [Security][] 9–34 explicitly disclaims sandboxing.
[Permissions][] 215–245, 272–296 documents a broad base allow including
outside-directory access, some `.env` asks, agent overrides and durable
project approvals; a custom child's rules need not be a subset of its
parent's. An automatic rejection only covers asks that reach the client.
[Boot][] 204ff also runs automations from standalone servers. No real HOME,
service registration, inherited credentials, existing database, trusted
project config or live checkout, even for startup.

[Security][] 21–24 warns of unauthenticated servers without a password;
[Web][] 7 instead says password-protected. [Serve][] 6–16, [Process][]
70–112, 218–242 default to loopback, load service environment, generate a
password when needed, can start a configured tunnel and can **print** a
foreground password. [Env][] 7ff honors `OPENCODE_PASSWORD` and the legacy
name; [Auth][] 30–50 also accepts paired credentials. Do not assume either
anonymous access or safe auth. [Credential][] 12, 92–108, 189–202 handles
stored SQL credentials and token renewal; [Resolver][] 121–122, 206–252
also allows environment/identity routes. [Commands][] 18–30 CI secret and
212–213 auth export examples are not grants. Deny ambient reads, pairing,
exports, browser callbacks and non-broker egress. Treat logs, local state,
attachments, config, transcripts and tool output as sensitive.

**Two different environment transfers.** A private child inherits the CLI
process environment; [Process][] 86–97 removes the two password variables
in stdio mode, not other credentials. A discovered managed service need not
be a child at all: [Run][] 98–109 passes [Env][] 15–22 (all defined entries
except `OPENCODE_PASSWORD` and `OPENCODE_SERVER_PASSWORD`) to [Target][]
77–82 even on resume. Before prompt admission it sends `variables` via
`PUT /api/session/{sessionID}/environment` to replace the local shell
environment ([OpenAPI][] 5387–5455; [Session][] 253–260, HTTP 204). Explicit
`--server` lacks that managed-service handle ([Connect][] 34–60). Start
with an empty environment and allowlist only necessary nonsecret values;
reject discovery before session selection, not just at the first tool ask.
[Process][] 118–155 also enables model fetching, project config and file
watching by default. A bundled catalog is not proof of offline operation.

[Config][] 176–185 and [Updater][] 135–141, 211, 326–329, 543, 611–619,
700 distinguish default notify, disable and auto installation (Brew or
OpenCode update service; installer download possible). [Update-test][]
180–184 covers explicit upgrades, not offline safety. [Plugin-update][]
10, 39–71 has a separate daily check cycle. [Main][] 180–188 and
[Telemetry][] 22–47 take OTLP endpoint and headers; local logging without
endpoint, export of logs/traces possible with one. No claim of telemetry
absence or that every command checks for updates. Require sealed local
inputs, disabled updates, empty export settings and independent network,
file and process observation including providers, MCP and remote plugins.

**Rights and path decisions.** [License][] is MIT (2025 opencode), permitting
inspection and copying subject to notice retention, without warranty.
[Desktop-license][], [Recorder-license][], [PTY-license][] and [Ghostty][]
carry separate MIT notices; retain [Allocator][], [Mimalloc2][] and
[Mimalloc3][] too. [Figma][] explicitly excludes third-party skills from
root relicensing. A ripgrep license comment is not bundled notice evidence.
Review all embedded assets, prebuilds, Bun/Node, SDK, vendored and transitive
licenses, source obligations and service terms separately. Evaluation rights
are not clearance to redistribute, submit data or execute.

- **Isolate further, no execution:** immutable Linux CLI archive is the
  narrowest future path. Resolve baseline identity, independently verify
  publisher, payload, extraction inventory, notices and reproducibility on
  both hosts. Source build separately needs a closed, reviewed offline
  dependency graph, compiler, script and all helper/catalog/web input pins.
- **Refuse npm and shell installer.** [Readme][] 46–59 and [Install][]
  70–183, 200–260, 384–411, 469ff select CPU/libc, registry and version,
  unpack and move a binary and can change shell files. The download branch
  can first invoke an existing CLI from PATH for `--version` ([Install][]
  285–296, 449–454). No independent payload check found there. [CLI][]
  7–10 source CJS bins differ from the published `.exe` wrapper placeholder
  ([Pack][] 89–115); [Postinstall][] 17–40, 111–165, 202–210 selects
  optional binaries, links/copies, can run npm again and executes a
  version probe. Disabling scripts is not an
  equivalent install. Need verified wrapper, every selected payload, script
  and no fallback download or invocation during verification.
- **Refuse** floating Brew, Arch/AUR, mise, Nix and container routes
  ([Readme][] 53–59, [CLI][] 22), Node, desktop, preview and dev. No matching
  audited recipe/image closure and host proof. New profile per alternative.
  No shared service or embedded SDK in the common deployment.

All paths also need independent license clearance, verified external
confinement, denied-effect controls, whole-tree stop and cleanup, resource
and authority grants under [the profile](profile.md). Until then stop at
this page. Only a later authorized #27 may probe execution.

## Control trace for a future isolated probe

Read these as source claims, **not commands to run**. Prefer the documented
HTTP client against one dedicated release server per role if cleared later.
Freeze `GET /openapi.json` from that server against the pinned [OpenAPI][]
and compare observed responses, not just operation names. [API][] 1–12
assembles protocol routes and location middleware. The [Client][] 6–9
link to `opencode.ai/docs/build/api` is a moving reference, not a pin;
no live page substituted. Even the shipped schema calls itself experimental
`0.0.1`. Public here means documented on a stable release, **not** a
stability guarantee. Keep [Legacy][] 150–176 (v1 synchronous message,
`prompt_async`, abort) out of the v2 contract. `--stdio` is private server
bootstrap, not an agent protocol. ACP is another wire, not `run` JSON.
[CLI-doc][] 6–10 bare invocation opens a TUI. [Agent][] 13 defaults to
`build`; do not treat the [Readme][] 89–95 `plan` description as a policy.
[Timing][] 19–27 managed service discovery budgets are not private startup
or supervisor deadlines.

Wire crosswalk ([OpenAPI][] 1056, 2365, 3129, 4737, 5535, 10582): create
with `POST /api/session`; under `/api/session/{sessionID}` use POST `prompt`,
GET `message`, POST `permission/{requestID}/reply` (decision and optional
message, 204) and POST `interrupt` (200). Wait is a separate experimental
`POST /api/experimental/session/{sessionID}/wait`. Consume live events before
submission. Distinguish HTTP errors (e.g. 401 auth, 404 session, 409 conflict,
502 skill load) from an accepted turn's later failure.

**Readiness is not a body flag.** [Boot][] 130–151, 190–216, 282–321,
336–366 binds before installing routes. Authenticated `GET /api/info` can
already return identity fields with 503 while starting or stopping, or 500
on failed boot. Neither status appears in that operation's [OpenAPI][] 9–48.
The private URL line follows boot ([Boot][] 244; [Process][] 215–242), but
neither that line nor a 200 info response proves a usable command channel.
A managed restart also schedules recovery of sessions with unreleased
execution claims ([Boot][] 201–203, 368–379); this is not event replay or
a guarantee of exactly-once effects. Do not restart against prior state.

For `opencode run --standalone --format json` with explicit model and text,
the client selects a server and session **before** subscribing. It consumes
the first stream item, creates a message ID, submits, then watches promotion,
turns and jobs. The CLI does **not** forward that whole stream: [Loop][]
182–186, 329–334, 396–435, 474–520 projects text, optional reasoning,
`tool_use`, `step_start`, `step_finish`, `background_wait`, `retry` and
`error`, not a prompt receipt or distinct final success record. The
supervisor would need to preserve server instance, location, session
lineage, prompt ID and content hash, attempt and ordered observations.
One writer and one in-flight prompt per fresh root; never infer
ownership from time alone. Distinguish queued → delivered → executing →
terminal turn → reconciled tree → independently verified task. These are
observer distinctions, not extra native acknowledgements. A queue receipt,
`server.connected`, `step_finish`, idle wait or exit 0 alone proves none of
the later states. On `Event stream disconnected during prompt execution`,
fence effects, record an unresolved attempt, re-establish identity and read
inbox, transcript, jobs and actual effects before any retry. If history is
ambiguous, quarantine rather than resubmit.

**Key:** D direct, A bounded adaptation, S semantic difference, P partial,
U unsupported on this surface, V unverified, R unreliable under the stated
failure. Numbers are lines at the linked commit. Tests are upstream inventory
only, including adjacent tests where direct coverage was not found. Runtime
means independent observation. Final column uses [profile oracles](profile.md)
with prefix `OBCS-ENGINE-`; it specifies the next observation and forbidden
effect, not a pass.

| Operation | Fit | Documented claim | Implementation and consequence | Test inventory | Runtime | Independent oracle: probe and reject |
| --- | --- | --- | --- | --- | --- | --- |
| run | D | [Commands][] 8–56 one shot, NDJSON | [Flags][] 420–470, [Dispatch][] 6–36, [Run][] 51–85, 150–154, [Loop][] 396–435: argv plus pipe (1 s readiness grace with argv); without argv read stdin; blank fails `You must provide a message`. JSON lines carry type, timestamp and session ID, not bidirectional commands | [Process-test][] 87, 153, 196 | unknown | PROTOCOL: compare scripted argv and delayed pipe; reject lost constraints, mixed diagnostics or phantom prompts |
| private | A | [Commands][] 6–30 private server | [Private][] 19–71, [Self][] 5–10 spawn self `serve --stdio --port 0`, inherited env plus random Basic secret, stdin lease, 60 s URL-line timeout. [Process][] 236–242 ends lease on EOF | [Private-test][] 8, 39 owner death and startup stall | unknown | STARTUP: Require first accepted command within budget on authenticated pinned child; reject banner-only readiness and survivors |
| attach | R | [Commands][] 6 specific URL or standalone; [OpenAPI][] 5387–5455 session environment | [Dispatch][] 9–14, [Connect][] 27–60: ordinary run reuses discovered service without version check and forwards environment as above, else private; explicit server checks info for 5 s but only warns on version mismatch. Flags together fail `--server and --standalone cannot be combined` | [Connect-test][] 16, 67, 81; [Target-test][] 83–102 mocked environment | unknown | DISCOVERY: present wrong version and inert environment marker; refuse attachment, no marker transfer or peer mutation |
| discovery | P | [OpenAPI][] 9–48, 5675, 6872 info/readiness, model and provider lists | [Info][] 24–35 returns version, PID, paths, URLs and PTY capability, no explicit ready flag. [Providers][] 12–25, [Provider][] 349–392 report availability, not actual inference | [Info-test][] 4–13 addresses; [Provider-test][] 13–27 registry | unknown | DISCOVERY: compare GET `/api/info`, `/api/provider`, `/api/model` with probed capability and broker; no phantom tools |
| api | D | [Commands][] 505–534 request to running server by method/path or operation ID; [Client][] 154–156 ensure can start service | [Request][] 19–53, 75–97 fetches server spec for operation lookup, streams bytes; unlike run, can start a managed service ignoring version ([Connect][] 55–65, 89–91). [OpenAPI][] 5535, 10582 uses `session.message.list`, `session.permission.reply`, not necessarily client property names | [Request-test][] 8–34; [Connect-test][] 16–65 adjacent | unknown | PROTOCOL: verify method, schema, status and error body per operation; reject implicit startup, wrong revision or unbounded stream waits |
| sdk | S | [SDK][] 3–44 in-memory host; [Client][] 3–33 network client | [SDK-index][] 1–6, [Host][] 28–41 create SDK with aliases and deprecated singular session; host shares application process, no external lease boundary | [Create-test][] 10–42 server only, not SDK isolation | unknown | SESSION: inspect host identity; forbid embedding or borrowing host authority |
| acp | S | [ACP-doc][] 3–8 editor agent | [ACP][] 23–56 starts private server, connects NDJSON stdin/stdout and exits directly; [ACP-agent][] 77–118 dispatches session methods including cancel | [ACP-test][] 30, 106 selections | unknown | PROTOCOL: separately pin and correlate requests and cancellation; never parse as CLI events or assume lease cleanup |
| model | P | [Models][] 33–57 explicit choice, newest supported fallback | [Run][] 87–113, [Loop][] 239–242 switch model/agent. [Selection][] 108–149 explicit unavailable errors, else agent then previous then fallback; same-provider hook may redirect. [Catalog][] 386–408 and [Resolver][] 714–721 allow prior cross-project history, default or first supported text model | [Target-test][] 31, [Model-test][] 109–131 catalog, not billing | unknown | DISCOVERY: missing and valid provider/model#variant; verify broker endpoint, settings, retries, no substitution or inherited identity |
| session | S | [Commands][] 41–68 continue or specify session | [Target][] 45–88, 106–130 adopts explicit location or latest for location; missing explicit ID can create under that ID, not fail closed. [Session][] 148–158 creates | [Target-test][] 31–57 | unknown | SESSION: precheck missing and peer IDs; forbid accidental fresh session, peer resume or location drift |
| fork | D | [OpenAPI][] 1783 fork; [Commands][] 76–80 archive | [Run][] 59–63, 120–129 fresh worktree incompatible with resume; title/archive apply to new branch before admission. [Session][] 263–268 fork | [Archive-test][] 6, 83; [Target-test][] 57 | unknown | SESSION: compare parent, branch history and directory after fork; reject parent edits or treating archive as cleanup |
| events | D | [Client][] 59–82 shared lazy subscription | [Event][] 10–35 GET `/api/event` SSE, `server.connected` with stream ID and 15 s heartbeat comments. [Feed][] 8, 43–45, 66–90 JSON data frames, 4,096 default queue; [Shared][] 52–83 filters include connection | [Feed-test][] 42–72, 104–133 | unknown | PROTOCOL: split frames, interleave locations and stall consumer; reject heartbeats as results and cross-talk |
| replay | U | [OpenAPI][] 11740ff volatile; [Client][] 75–80 no auto reconnect | [Feed][] 66–69 fails overflowing subscriber; [Loop][] 70–75, 148–157, 245, 270–282 checks the first item only for EOF; later disconnect rejects the event wait, not necessarily pending HTTP calls ([Run][] 81–86 selects `noTimeoutFetch`). New subscription cannot fill gaps | [Feed-test][] 176; [Prompt-test][] 940 durable session events distinct | unknown | PROTOCOL: sever before and after promotion; require fresh subscription and reconciliation, no assumed replay or duplicate execution |
| admission | D | [OpenAPI][] 2365ff `POST /api/session/{sessionID}/prompt` returns 200 `data` inbox user, not final answer | [Session][] 387–417 forwards id/text/files/delivery/resume. [Admission][] 173–211 admits and normally pokes; `resume:false` suppresses wake. [Loop][] 182–186, 246–253 uses `steer`, matches `session.inbox.delivered` inboxID to generated ID | [Prompt-test][] 993–1045; [Loop-test][] 800 | unknown | PROTOCOL: park then wake; distinguish queue, promotion and start; reject premature terminal or extra charge |
| retry | S | [OpenAPI][] 2365ff includes 409 | [Inbox][] 166–195 reuses matching session/type by ID before preparing new data; changed text need not conflict. [Session][] 405–412 maps durable conflict. [Admission][] 208 can poke again | [Prompt-test][] 1045–1137 changed payload, delivery, concurrent duplicates | unknown | PROTOCOL: lose reply, compare original bytes and effects before retry; reject changed payload under same ID or double write |
| busy | S | [OpenAPI][] 4021–4152 inbox list/cancel/update | [Inbox][] 55–65, 281–311 steers at step boundaries vs queued input; [Session][] 219–223 active only in this process. Multiple prompts can share a turn | [Queue-test][] 26–41 | unknown | SESSION: overlap queue, steer and compact; reject lost order, second writer or interpreting idle as empty inbox |
| finish | A | [OpenAPI][] 3129ff experimental POST wait returns 204 when idle | [Session][] 540–543, [Loop][] 267–283, 342–386 wait then page messages backward (200) to prompt. First stored idle normally decides, live outcomes fallback; after waiting on jobs later failures count too | [Wait-test][] 30; [Loop-test][] 430, 771–784 | unknown | PROTOCOL: delay projection and drop last event; require exactly one attributable terminal and independent effect proof, not wait alone |
| error | D | [Client][] 59–82 event channel; [Commands][] 47–50 JSON, no delivery guarantee | [Loop][] 329–370, 490–520 maps `session.execution.succeeded`, `.failed`, `.interrupted` to outcomes; missing prompt/outcome or final error emits error and exit 1. Retry need not be terminal. [Run][] 226–239 setup error can carry empty session ID | [Loop-test][] 513, 534, 725, 771 | unknown | PROTOCOL: inject provider failure after admission, then retry success separately; reject false green or double terminal |
| tools | P | [Commands][] 47–50 JSON, no effect receipt | [Loop][] 469–474, 584–643 joins input/progress and success/failure by message and tool, projects `tool_use`; [Code-tool][] 246–274, [Code-api][] 28–49, 89–120 also expose curated internal API routes | [Loop-test][] 404, 616; [Code-test][] 24–70 server credential | unknown | TOOLS: reconcile names, payload, order and filesystem before/after; forbid credited no-op or alternate Code Mode route |
| policy | P | [Permissions][] 53–57, 215–245 ordered rules and broad defaults | [Rules][] 81–94, 121ff last match and ask fallback, special explicit actions; [Policy][] 349–389, 411, 461 denies can precede asks, required metadata, allow can skip client | [Policy-test][] 154, 310, 350 | unknown | PERMISSIONS: deny sentinel across shell, API, MCP, child and retry. Forbid ambient grants, saved exceptions and transient effects |
| answer | R | [Commands][] 71–74 auto except denies; [Permissions][] 278–296 reject all session asks | [Flags][] 49–58, [Dispatch][] 34–35 map hidden aliases to auto. [Loop][] 102–118, 254–264 normally reject, auto once unless required, suppress reply/list errors. [Reply][] 21–28, 91–96 checks owner; [Policy][] 490–533 reject batch limited to same session **and source message**, always can save | [Loop-test][] 1091; [Duplicate-test][] 10 | unknown | PERMISSIONS: drop reply with parallel asks from two messages; verify pending set and bounded stop, never auto-enable or assume rejection delivered |
| forms | S | [MCP-doc][] 3–23 server interaction, no headless answer guarantee | [Loop][] 120–145, 159–165 cancels questions with feedback to continue, other owned input marks failure; global MCP forms only standalone matching directory | [Loop-test][] 554 | unknown | PERMISSIONS: vary question, other form and peer global; reject invented approval, hang or peer cancellation |
| child | P | [Agents][] 11–31 subagent; [Permissions][] 272 independent rules | [Child][] 93–123, 163 checks depth, permission and parent. [Loop][] 89–100, 159–165 recursively caches parent ownership for asks; lookup failure means not owned | [Create-test][] 10, 42; [Loop-test][] 664–684 | unknown | SESSION: inject peer and unresolvable child; forbid answering peers, orphaned work or child privilege expansion |
| jobs | P | [OpenAPI][] 15816ff experimental job list | [Loop][] 56, 190–236 filters descendants by admission time, checks jobs → inbox → active, 2 s grace; unsupported content type treated as no jobs, persistent shells excluded and cleanup best effort | [Loop-test][] 846, 907–948, 982–1030 | unknown | CANCELLATION: stale server, delayed wake and persistent shell; quarantine missing census, no release while owned work remains |
| mcp | P | [MCP-doc][] 3–40 local and remote, OAuth, `mcp.servers` | [Stdio][] 31–53, 84–110 spawns with extended execution environment; [MCP][] 1022–1032, 1205–1214 remote credential selection and client attachment; [MCP-tool][] 26–30 namespaced tools; [MCP-connection][] 38–50 expiry distinct from event SSE | [Stdio-test][] 19–50; [Client-MCP-test][] 122, 157 | unknown | TOOLS: compare advertised tools to scoped inert service; forbid unapproved spawn, credential inheritance, reconnect effects or outbound calls |
| plugins | P | [Plugins][] 115–136 npm/Git, reload and updates | [Plugin][] 73–108, 176–188 loads generations and may restore fallback; [Plugin-update][] 48–71 checks and updates separately | [Plugin-test][] 76–113 | unknown | TOOLS: change config and break load; reject implicit installs, stale hook substitution or policy rewrite |
| files | D | [Commands][] 52–56 repeated file; [Attachments][] 15–28 desktop limit distinct | [Flags][] 456–460 up to 100; [Run][] 51, 136–137, 165–195 regular files ≤10 MiB each, text in file tags, other bytes as data URI. [Prompt][] 194–229 also resolves file URIs including directory listings | [Process-test][] 87; [Prompt-test][] 917 | unknown | CONTEXT: verify exact prompt and MIME, oversized and linked inputs; reject outside reads, truncation or treating content as authority |
| images | P | [Attachments][] 18–28 requires image-capable provider | [Prompt][] 23, 151–178 normalizes supported formats before staging, may retain original if resizer unavailable. [Image][] 85–100, 126–166 defaults auto, 2000×2000 and 5 MiB base64 limit | [Resize-test][] 34–73; [Asset-test][] 39 | unknown | VISION: compare approved frame through transform to provider bytes; reject silent omission, wrong MIME or peer frame |
| vision | U | [Attachments][] 6–22 file input only, not desktop control | [Run][] 132–145 transmits content, no BloodDive lease, action or state witness on this path | [Asset-test][] 39, 289 media index only | unknown | VISION: require isolated BloodDive frame/action IDs and independent app state; forbid direct display access or screenshot-only credit |
| compact | P | [Compaction][] 23–45 automatic or requested | [Session][] 519–524 and [Admission][] 295–305 enqueue steer by default. [Compactor][] 43–88, 930–988 supports summaries with kept text, native replacement and background usage, not guaranteed fact retention | [Compact-test][] 125, 158, 1982–1999; [Admit-test][] 22 | unknown | CONTEXT: force threshold around denial and active child; compare next inference, bill background, reject lost policy or resurrected job |
| signal | P | [Commands][] 8–18 one shot; no tree-stop SLA | [Main][] 134–137, 203–210 SIGINT 130, SIGTERM 143 on normal interruption; [Dispatch][] 15–43 aborts and awaits cleanup. [Deadline][] 5–57, [Service][] 38–41 terminal-only HUP forwarding, 10 s plus 1.5 s flush can exceed E6; repeat signal can exit 1. [Private][] 32–33 child TERM then force after 3 s | [Process-test][] 153, 196; [Loop-test][] 1056–1076 | unknown | CANCELLATION: signal during stdin, admission and tools; independently fence input now, force by 5 s and prove empty by 10 s total, no deadline reset |
| interrupt | P | [OpenAPI][] 4737ff POST interrupt returns `interrupted`, process-local; resume can continue pending work | [Session][] 746–750, [Loop][] 171–174, 286–328 wait for admission, cancel unpromoted inbox item, interrupt root and child, remove shells, cancel Code Mode and re-interrupt wakes; errors can be ignored | [Prompt-test][] 300–330; [Loop-test][] 1056–1076 | unknown | CANCELLATION: race promotion, response loss and late wake; reject treating false, parent exit or transport loss as cessation |
| media | U | [OpenAPI][] 15935 generic experimental job cancel is not all-job coverage | [Loop][] 296–314 explicitly skips cancelling image/video jobs and can return with only those pending | [Loop-test][] 1056 background control, no provider settlement proof | unknown | CANCELLATION: deny media capability until external stop and billing reconciliation proven; forbid late input or continued spend |
| provenance | V | [Release][] and [Wrapper][] declare distribution | [Build][] 202–237 and [Pack][] 89–100, 130–141 distinguish launcher from payload; [Provenance][] names parent | [Workflow][] 366 catalog smoke specified only | unknown | PROVENANCE: compare actual executable, helpers, actor and epoch against sealed receipt; reject prior pin or wrapper-only identity |

## Maintenance and cost, not a score

History cutoff 2027-01-01 02:23:18 UTC, one latest page per selector,
**43 records** observed (3 + 20 + 10 + 10, not independent samples).
GitHub order as returned, newest first. Mixed channels and unequal windows,
no repository-wide rates. No stars, extrapolation or implied zero labor.

- Releases: `cli-rs-v0.1.0-preview.11` (504516727, Dec 30 21:05 UTC,
  9 assets), `v2.7.0` (Dec 29 08:51, 25), `cli-rs-v0.1.0-preview.10`
  (498373303, Dec 26 12:11), all 2026. Both 9-asset prereleases describe
  the Rust terminal client plus server. The sole stable entry highlights
  the Code Mode `opencode_api` permission. This is **not** three stable
  migrations. [OpenAPI][] 3129ff, 15816ff disclaims compatibility for
  experimental wait/jobs; [Host][] 29 anticipates alias removal next minor.
  [Client][] 173–181 permits a compatibility predicate, not a guarantee.
  No general support window established. Re-pin and retest every release.
- `dev` commits, 2026-12-31 21:34:05 to 2027-01-01 02:11:48 UTC.
  Author logins: rekram1-node 10, thdxr 4, Hona and MrMushrooooom 2 each,
  Brendonovich and hearnadam 1 each. Ten of twenty from one author is
  concentration in a short burst, not merge authority or bus factor.
  `fd15be10` reports a Rune dependency bump, `b0e42cdb` generated deprecation
  annotations, `02aa145a` interrupted subagent output. Together with [Root][]
  overrides and [Workflow][] 127ff Nix hash refresh this shows update work,
  not a security patch SLA. [Security][] 5–7, 38–42 requests private GitHub
  advisories and rejects AI-generated reports. No contact or vulnerability
  testing. Commit prefixes in selection order:

```text
1e61fb23 bfe9bf0c 506dbc0d fd15be10 e5dcffd3 626a8958 359b66df b0e42cdb 13456427 6e08d4f1
a9154751 00dd9549 36b2aab1 f1d877b8 2eca2352 5181fa01 02aa145a 1c2a7a43 1829035c 1857b5ba
```

- Issues updated Jan 1 00:57–01:36 UTC (created Dec 13–Jan 1),
  number:comment count, C closed, others open: `77868:2 77875:2C 77859:5
  70743:13 77866:2 77850:2C 77867:2 77869:0C 77865:1 74834:5`.
  34 comments; nine with activity, three closed within two minutes of
  creation, one without comment. Latest updates favor active threads;
  identities of responders, first human response, resolution and quality
  unknown. Automated closure cannot be excluded.
- Latest completed `check.yml` runs Jan 1 01:46–02:22 UTC. [CI][] 1–43 at
  the tag describes lint/type checks, not release qualification; workflow
  versions can differ. S success, A `action_required` (not a pass or test
  failure): `53075264832 S`, `53074765561 A`, `53074451085 A`,
  `53074401880 A`, `53074396747 S`, `53074115840 S`, `53074015580 S`,
  `53073979970 S`, `53073327930 S`, `53071266995 A`. Success on three
  pushes, one dispatch and two of six PRs. No other workflows, logs,
  unpublished failures, skipped jobs or assertion coverage inferred.

**BO10X-HARNESS-018 (A):** protocol CPU ms per independently validated
exchange at equal scripted inputs, frame counts, payload sizes and load.
Charge client, private server and helpers for protocol work including
adapter encoding, SSE parsing, backpressure, pagination and reconciliation.
Separate startup, idle footprint, model/tool computation and wall waits;
retain failed attempts, unmatched counts and sequence correctness separately.
**BO10X-HARNESS-019 (E):** actual maintenance hours per supported release
for drift detection, dependency and notice audit, adapter changes, two-host
validation, failed upgrades and rollback. Log initial port separately. Both
unknown; the sample cannot price either. For [ODO](../observatory.md) isolate
configuration (wrong flag, model, plugin, auth), infrastructure (broker,
network, pressure, display), provider, adapter and controller errors before
attributing a reproduced limit (e.g. absent replay) to this pin. Preserve
mixed/unknown causes once; no double charges.

## Reproduce the source sample

Targeted manual OSS audit, not a broad search or engine-verified provenance.
ResearchForge 0.2.4 OSS search plan only; narrowed to the named publisher
and registry. Through 02:28 UTC, 132 selected raw source reads (≤1,500,000
bytes each), ten GitHub identity/release/history/checksum selections, seven
npm text lookups (one 404 above). Counts are logical reads, not redirect
or CLI transport counts. Stopped at the specified history caps and source
coverage, not saturation. No clone, script execution, upstream tests, builds,
profile, candidate binary, live API or model access. New moving lists are
new samples. Use GitHub CLI 2.104.0, one page each:

```sh
timeout 10 gh api repos/anomalyco/opencode
timeout 10 gh api repos/anomalyco/opencode/git/ref/tags/v2.7.0
timeout 12 gh api repos/anomalyco/opencode/git/commits/0bca64a044e2313bc4120aabb9b7eef995dcee1c
timeout 25 gh api 'repos/anomalyco/opencode/git/trees/fb029938a640dfb8dc568a42c4c97ff5003a5b63?recursive=1'
timeout 15 gh release view v2.7.0 -R anomalyco/opencode --json databaseId,tagName,isImmutable,isPrerelease,publishedAt,assets,url,targetCommitish
timeout 15 gh api 'repos/anomalyco/opencode/releases?per_page=3'
timeout 15 gh api 'repos/anomalyco/opencode/commits?sha=dev&per_page=20'
timeout 15 gh search issues -R anomalyco/opencode --sort updated --order desc --limit 10 --json number,createdAt,updatedAt,commentsCount,state,authorAssociation,closedAt
timeout 18 gh run list -R anomalyco/opencode -w check.yml -s completed -L 10 --json databaseId,workflowName,createdAt,conclusion,event,headSha
```

Compare `assets[].digest` to the checksum text only (`curl -fsSL`, max
three redirects, 100,000 bytes, 10 s). For each npm pair read metadata and
attestations as JSON only (500,000 bytes, 9 s). Decode `dist.integrity`
without `sha512-` to hex and compare to `subject[].digest.sha512` inside
base64-decoded `attestations[].bundle.dsseEnvelope.payload`; inspect
`predicate.buildDefinition` workflow and resolved dependencies. For source
links use raw HTTPS with the exact commit and path, e.g.:

```sh
timeout 15 curl -fsS -m 10 --max-filesize 1500000 https://raw.githubusercontent.com/anomalyco/opencode/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/run/noninteractive.ts
```

[Repository]: https://api.github.com/repos/anomalyco/opencode
[Tag]: https://api.github.com/repos/anomalyco/opencode/git/ref/tags/v2.7.0
[Commit]: https://api.github.com/repos/anomalyco/opencode/git/commits/0bca64a044e2313bc4120aabb9b7eef995dcee1c
[Tree]: https://api.github.com/repos/anomalyco/opencode/git/trees/fb029938a640dfb8dc568a42c4c97ff5003a5b63?recursive=1
[Release]: https://github.com/anomalyco/opencode/releases/tag/v2.7.0
[Checksums]: https://github.com/anomalyco/opencode/releases/download/v2.7.0/SHA256SUMS
[Wrapper]: https://registry.npmjs.org/@opencode%2fcli/2.7.0
[Provenance]: https://registry.npmjs.org/-/npm/v1/attestations/@opencode%2fcli@2.7.0
[X64]: https://registry.npmjs.org/@opencode%2fcli-linux-x64/2.7.0
[X64-proof]: https://registry.npmjs.org/-/npm/v1/attestations/@opencode%2fcli-linux-x64@2.7.0
[Baseline]: https://registry.npmjs.org/@opencode%2fcli-linux-x64-baseline/2.7.0
[Baseline-proof]: https://registry.npmjs.org/-/npm/v1/attestations/@opencode%2fcli-linux-x64-baseline@2.7.0
[Readme]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/README.md
[Security]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/SECURITY.md
[License]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/LICENSE
[Root]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/package.json
[Lock]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/bun.lock
[Install]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/install
[Workflow]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/.github/workflows/release.yml
[CI]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/.github/workflows/check.yml
[CLI]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/package.json
[Build]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/build.ts
[Main]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/index.ts
[Loop]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/run/noninteractive.ts
[Run]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/run/run.ts
[Serve]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/handlers/serve.ts
[Session]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/handlers/session.ts
[Event]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/handlers/event.ts
[Reply]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/handlers/permission.ts
[Feed]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/event-feed.ts
[API]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/api.ts
[SDK]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/build/sdk/index.mdx
[Client]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/build/client/index.mdx
[Permissions]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/permissions.mdx
[SDK-index]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/sdk/src/index.ts
[Loop-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/run/noninteractive.test.ts
[Process-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/run/process.test.ts
[OpenAPI]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/protocol/openapi.json
[Dispatch]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/handlers/run.ts
[Process]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/server-process.ts
[Target]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/session-target.ts
[Ripgrep]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/ripgrep.ts
[Postinstall]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/postinstall.mjs
[Core]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/package.json
[Server]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/package.json
[Policy]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/permission.ts
[Provider]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/provider.ts
[Credential]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/credential.ts
[Plugin]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/plugin.ts
[MCP]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/mcp/index.ts
[Compactor]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/session/compaction.ts
[Image]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/image.ts
[Child]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/tool/plugin/subagent.ts
[Prompt]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/session/prompt.ts
[Compact-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/session-compaction.test.ts
[Policy-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/permission.test.ts
[Plugin-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/plugin.test.ts
[Provider-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/provider.test.ts
[Client-MCP-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/client-mcp.test.ts
[Asset-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/session-asset.test.ts
[Create-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/session-create.test.ts
[Feed-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/event-feed.test.ts
[Rust]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli-rs/crates/cli/src/main.rs
[AI]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/ai-rs/crates/opencode-ai/src/lib.rs
[PTY]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/process-daemon/src/main.rs
[Cargo]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/process-daemon/Cargo.toml
[Compaction]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/compaction.mdx
[Attachments]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/attachments.mdx
[MCP-doc]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/mcp-servers.mdx
[Models]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/models.mdx
[Plugins]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/plugins.mdx
[Legacy]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/v1/content/server.mdx
[Commands]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/cli/commands.mdx
[CLI-doc]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/cli/index.mdx
[Config]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/config.mdx
[Flags]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/commands.ts
[Connect]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/services/server-connection.ts
[Updater]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/services/updater.ts
[Connect-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/server-connection.test.ts
[Target-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/session-target.test.ts
[Boot]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/process.ts
[Auth]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/auth.ts
[Info-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/server-info.test.ts
[Stdio]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/mcp/stdio.ts
[Stdio-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/mcp/stdio.test.ts
[Resize-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/image-resizer.test.ts
[RG]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/ripgrep/release.ts
[Desktop]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/desktop/apps/desktop/src/main.rs
[Host]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/sdk/src/opencode.ts
[Pack]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/pack.ts
[Node]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/build-node.ts
[Shared]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/client/src/shared-events.ts
[Request]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/handlers/api.ts
[Request-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/handlers/api.test.ts
[Ghostty]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/process-daemon/src/ghostty/LICENSE
[Desktop-license]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/desktop/LICENSE
[Recorder-license]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/http-recorder/LICENSE
[PTY-license]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/process-daemon/LICENSE
[Figma]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/plugins/figma/skills/NOTICE.md
[Helper]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/script/opencode-pty.ts
[Admission]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/session/session.ts
[Private]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/services/standalone.ts
[Catalog]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/model.ts
[Providers]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/handlers/provider.ts
[Info]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/src/handlers/server.ts
[Selection]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/session/runner/model.ts
[MCP-tool]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/tool/mcp.ts
[Plugin-update]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/plugin/update.ts
[Env]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/env.ts
[Duplicate-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/permission-duplicate-id.test.ts
[Agents]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/agents.mdx
[Web]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/cli/web.mdx
[Code-tool]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/codemode/tool.ts
[Update-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/updater-install.test.ts
[Private-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/standalone.test.ts
[MCP-connection]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/mcp/connection.ts
[Resolver]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/model-resolver.ts
[Telemetry]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/util/src/observability.ts
[Code-api]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/codemode/api.ts
[Deadline]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/shutdown-deadline.ts
[Archive-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/run/archived.test.ts
[Inbox]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/session/inbox.ts
[Self]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/util/process.ts
[Ghostty-build]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/process-daemon/build.rs
[SQLite]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/database/sqlite.bun.ts
[Vite]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/vite.node.config.ts
[Timing]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/client/src/service-timing.ts
[Rules]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/permission/policy.ts
[Agent]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/src/agent.ts
[Model-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/model-resolver.test.ts
[Prompt-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/session-prompt.test.ts
[Wait-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/session-wait.test.ts
[Code-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/codemode-api.test.ts
[Queue-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/core/test/session-inbox-plan.test.ts
[Admit-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/server/test/session-admit-location.test.ts
[ACP]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/commands/handlers/acp.ts
[ACP-doc]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/services/site/src/docs/content/cli/acp.mdx
[ACP-test]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/test/acp/permission.test.ts
[Service]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/client/src/service.ts
[Node-entry]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/node/index.ts
[Allocator]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/desktop/vendor/libmimalloc-sys/LICENSE.txt
[Mimalloc2]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/desktop/vendor/libmimalloc-sys/c_src/mimalloc/v2/LICENSE
[Mimalloc3]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/desktop/vendor/libmimalloc-sys/c_src/mimalloc/v3/LICENSE
[ACP-agent]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/packages/cli/src/acp/agent.ts

## Check this assessment

From the frozen repository on supported Linux after `timeout 240 scripts/bootstrap`
with LLVM LLD first on PATH. Shell stages an isolated copy; the pinned Blood
launcher runs only the document check. Nothing here invokes OpenCode.

```sh
(
set -eu
mkdir -p .orbi
t=$(mktemp -d .orbi/oc-check.XXXXXX)
trap 'rm -rf "$t"' EXIT
cp docs/research/beqp/oc.md "$t/page.md"
sed -n '/^```blood$/,/^```$/ { /^```/!p; }' "$t/page.md" > "$t/check.blood"
export BLOOD_JOBS=1
timeout 60 scripts/blood run --offline "$t/check.blood" -- "$t/page.md"
)
```

For the source match, stage the 132 linked raw texts by relative path
under a fresh excluded `$root`, tree JSON as `$root/tree`, then add before
closing that subshell (jq projects metadata only):

```sh
jq -er 'select(.sha=="fb029938a640dfb8dc568a42c4c97ff5003a5b63" and .truncated==false) | .tree[] | select(.type=="blob") | [.path,.sha,.size] | @tsv' "$root/tree" > "$root/blobs"
timeout 60 scripts/blood run --offline "$t/check.blood" -- "$t/page.md" "$root"
```

Expected/executed/evaluated locally: 25/25/25 pins, 144/144/144 reference
labels, 132/132/132 Git blob matches, 33/33/33 rows, 6/6/6 mutations
rejected for their named reason. Mechanical: rendered table and links,
metadata and digest comparisons, Git object IDs against supplied tree,
ordered row classes, evidence slots, unknown runtime and probe field.
SHA-256 covers the entire LF text **before** this check section, including
pins and citations. It detects drift, not forgery. Independent in-memory
copies delete provenance, change tag, substitute a v1 route, accept server
start, omit helper costs or widen permissions. Expect `BLOCKED: tag` (exit
1) on a substituted tag: restore reviewed text, independently resolve the
original ref and investigate drift; do not update the digest to hide it.
The controls guard specific text, not arbitrary paraphrases. Line meaning,
contradictions, scope, legal conclusions and admission need human review.

Nine requested group mappings plus STARTUP; zero independent OpenCode
groups executed or evaluated. Assertion IDs/counts not yet frozen, no
coverage rate. Native BloodOrbi tests and OBCS reader, registry and result
checks are separate.
Before credit, freeze all modes and reconcile expected/executed/evaluated
ID sets including forbidden effects; calibrate pass, wrong answer, hang,
crash and skip. Bind verification, independent checks, review and actual
merge to the final tested revision separately. No transfer of authority.

```blood
namespace bloodorbi

fn problem(page: str) -> str {
    if !page.contains("[Provenance]: https://registry.npmjs.org/") { return "provenance" }
    if !page.contains("Pin tag v2.7.0\n") { return "tag" }
    if !page.contains("`POST /api/session/{sessionID}/prompt`") { return "wire" }
    if !page.contains("Require first accepted command") { return "readiness" }
    if !page.contains("Charge client, private server and helpers") { return "cost" }
    if !page.contains("Forbid ambient grants") { return "denial" }
    let rows = Vec.new<str>()
    for line in page.lines() {
        if !line.starts_with("| ") || line.starts_with("| Operation ") || line.starts_with("| --- ") { continue }
        let c = line.split("|")
        if c.len() != 9 || c[6].trim() != "unknown" || !c[7].contains(": ") { return "row" }
        for i in 3..=5 {
            if !c[i].contains("][]") { return "citation" }
        }
        rows.push("${c[1].trim()}:${c[2].trim()}")
    }
    let expected = "run:D private:A attach:R discovery:P api:D sdk:S acp:S model:P session:S fork:D events:D replay:U"
    expected.push(" admission:D retry:S busy:S finish:A error:D tools:P policy:P answer:R forms:S child:P jobs:P")
    expected.push(" mcp:P plugins:P files:D images:P vision:U compact:P signal:P interrupt:P media:U provenance:V")
    if rows != expected.split(" ") { return "matrix" }
    if std.enc.hex_str(std.crypto.sha256(std.bytes.of_str(page))) != "92a77195a89d70c8da42c23d330e2aee6fe2ef206f44638c9e5ddc3852708cea" { return "ledger" }
    ""
}

pub fn main() -> u8 needs { std.sys.Env, std.sys.Fs, std.sys.Stdio } fails { std.sys.IoError, std.Malformed } {
    let args = std.os.args()
    if args.len() != 1 && args.len() != 2 { return 1 }
    let page = std.sys.Fs.read_text(args[0])?.split("## Check this assessment")[0].clone()
    let why = problem(page)
    if !why.is_empty() {
        std.sys.Stdio.eprintln("BLOCKED: $why")
        return 1
    }
    for trial in ["[Provenance]: https://registry.npmjs.org/-/npm/v1/attestations/@opencode%2fcli@2.7.0~~provenance",
        "Pin tag v2.7.0~Pin tag v2.7.1~tag", "POST /api/session/{sessionID}/prompt~POST /session/:id/message~wire",
        "Require first accepted command~Accept server start~readiness",
        "Charge client, private server and helpers~Charge client alone~cost",
        "Forbid ambient grants~Grant ambient access on denial~denial"] {
        let c = trial.split("~")
        if problem(page.replace(c[0], c[1])) != c[2] {
            std.sys.Stdio.eprintln("Missed control: ${c[2]}")
            return 2
        }
    }
    if args.len() == 2 {
        let root = args[1]
        let blobs = std.sys.Fs.read_text("$root/blobs")?.lines()
        let count: u64 = 0
        for line in page.lines() {
            let parts = line.split("]: https://github.com/anomalyco/opencode/blob/0bca64a044e2313bc4120aabb9b7eef995dcee1c/")
            if parts.len() != 2 { continue }
            let path = parts[1]
            let raw = std.sys.Fs.read("$root/$path")?
            let header = std.bytes.of_str("blob ${raw.len()}")
            header.push(0)
            let hash = std.crypto.Sha1.new()
            hash.update(header)
            hash.update(raw)
            if !blobs.contains("$path\t${std.enc.hex_str(hash.finish())}\t${raw.len()}") {
                std.sys.Stdio.eprintln("Blob mismatch: $path")
                return 3
            }
            count += 1
        }
        std.sys.Stdio.write_out("$count source blobs matched\n")?
    }
    std.sys.Stdio.write_out("OpenCode ledger: 33 rows, 6 controls; execution blocked\n")?
    0
}
```
