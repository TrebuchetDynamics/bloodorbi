# Pi-Blood: hold execution, retain the RPC challenger

**BEQP P0C · #410 under #405 · Generation Zero · existing ORBI only**

Profile: `arhen/pi-blood@v0.1.14-alpha` · evidence only · 2027-01-01 UTC

**Do not install, build or start this profile, even in a trial.** The source
has a usable-looking Pi wire vocabulary, not a demonstrated control boundary.
A prompt can start without finishing, a client shell can outlive the turn,
and a writable subagent can fall back to the original directory. Neither a
release checksum nor a tool list establishes who can act. Keep the current
owner and [predecessor](predecessor.md) unchanged. Pursue only the missing
proofs below, then require a separate [admission decision](profile.md).

Initial BloodOrbi base `a4fa6d42f7e17895b86c0fc53eaeeb806d1e68ec`, run/attempt
`8926056d`. Checked closures, ancestry and changes since the [accepted trees](../early-cohort.md):
#5 / PR 80 `e29927a9` retains the standalone package, pin and application
check; [verification](../../verification.md) adds OBCS. #21 / PR 228
`8c2f3553` retains the [independent oracle method](../../obcs/reference-testing.md)
with a later profile link. No invalidation found at base. Review summaries
aren't verdict-SHA receipts. Use [construction accounting](../construction.md),
not agreement with a reference, to separate observations from claims.

## Identity and custody

The public [repository](https://github.com/arhen/pi-blood) returned GitHub
ID **1512233846**, `arhen/pi-blood`, non-fork, unarchived, default `main`.
The [release](https://github.com/arhen/pi-blood/releases/tag/v0.1.14-alpha)
ID **505285548** was published 2026-12-31 11:38:13Z by `arhen` (API
`immutable=false`, `prerelease=false` despite the alpha policy). Resolved
`refs/tags/v0.1.14-alpha` → annotated tag
`97dd0699fb52b2b7933826f036ed190149c8498d` (unsigned) → commit
`29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8` (GitHub verification `valid`)
→ tree `180039ca124ee889a21344c570b4f4111b455a9e` (825 entries recursively,
not truncated). No inference from the mutable release target `main`.
All candidate paths below are relative to **this tree**, numbers are inclusive
lines. Later tags or changed assets require new profiles.

[README](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/README.md)
`README.md:9-46` and `install.sh:14-16` require glibc ≥2.35, plus AVX2 on
x86-64. Both Linux pairs below are **release metadata**, not rehashed files.
Prefix `pi-blood-linux-`; last column hashes the additional `.sha256` file,
not its contents' claimed target. macOS arm64 and Windows x86-64 pairs are
outside the Linux profile. No detached signature, SBOM or attestation in the
eight listed assets. No contents, loader closure or builder identity verified.

| Suffix | Asset ID / bytes | SHA-256 | Sidecar ID / bytes / SHA-256 |
| --- | --- | --- | --- |
| x86_64.tar.gz | 977709396 / 7898349 | `d41fa6a73319d5c118472e641d0ab6ef7a2397ed30020efff84b2a3b4e6234b8` | 977709403 / 95 / `22f2690c6044788ac1b4fc5e3297e26c992e01613604ad631ff3e80020a7bb4c` |
| arm64.tar.gz | 977709393 / 7632976 | `39ca993bfd1c115eac2b95972099b57117352e4ff1edc6ac3be7ce9231b15a28` | 977709763 / 94 / `5aa04e2e273b210e90857b70ef162a98fc24e1eda48fa77d14ecabea42db4bb7` |

### What would enter a build or a process?

- [Manifest](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/package.blood)
  `package.blood:1-35` and `src/main.blood:3` say `pi` 0.1.14-alpha,
  `pi.main`, Blood **0.0.23**. [Lock](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/package.lock)
  `package.lock:1-175`: 18 version 0.1.0 packages from `anomalyco/blood`
  at `f3fc22cb0beab5bef698feaf274a7d472deb61af`, per-path BLAKE3s,
  direct refs `v0.0.23`. Direct: http, http.tls, tui, walk, regex, yaml,
  md, fuzzy, syntax, image. Additional closure: http → html, schedule, tls,
  tls.io → tls; http.tls also uses http, tls and tls.io; md → ansi, html;
  tui → fuzzy, terminal, ui.doc, ui.tokens; terminal → ansi, ui.tokens.
  FFI for tui, walk and terminal; HTTP grants include filesystem, network,
  process, clock, randomness and scheduling. Not an independently fetched
  or licensed closure. **Do not substitute** [BloodOrbi's pin](../../../blood.pin)
  0.0.28 `c3b7430d145ebedb7248e0b92a86780d14c8c211` or change its empty lock.
- [CI](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/.github/workflows/ci.yml)
  `.github/workflows/ci.yml:1-54`: Ubuntu 24.04 x86-64 and arm64 plus
  macOS, pinned checkout/setup/upload actions, Node 22, Blood archive and
  sums from the same release, package fetch, check, release build, version,
  Node E2E and Blood test, upload binary. Not frozen offline; C compiler,
  linker, runner image and generated inputs need provenance. No Arch job.
  This isn't a release recipe binding the published archives to the tree.
- GNU C11 `-O2 -w`, `vendor/quickjs/quickjs.h`, amalgamation (version
  macros 0.18.0, `vendor/quickjs/quickjs-amalgam.c:9205-9208`),
  `vendor/quickjs/pi_js.c:123-189` → `src/js.blood:3-24`: in-process VM,
  memory/stack limits, interrupt and deadline, `__send` bridge. Not WASM,
  not a security sandbox. `native/words.c:32-94` probes `libicuuc.so.90`
  down to `.55` via dynamic loading; `native/modifiers.c:27-155` includes
  kill, environment, pipes and signals. macOS adds icucore; Windows swaps
  in `native/windows.c` and ws2_32. `src/world.blood:3-8` exposes real
  host, libc, tasks, JS, network/TLS and proxy services. Actual linked
  libc/runtime, system roots and transitively loaded code remain unknown.
- **Rights:** `LICENSE:1-20` MIT (Earendil Inc.); [notices](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/NOTICE)
  `NOTICE:1-64` pi-haiku MIT and highlight.js grammars/samples BSD-3-Clause;
  `vendor/quickjs/LICENSE:1-18` MIT, additional embedded notices including
  `vendor/quickjs/quickjs-amalgam.c:4-22` and Unicode License v3 at
  `vendor/quickjs/quickjs-amalgam.c:2549-2579`. Public inspection and
  apparent permissive use are not distribution clearance. Reconcile upstream
  Pi, generated catalogs/tables/examples, all embedded notices, compiler,
  packages, ICU and any bundled libraries against actual bits. Preserve
  copyrights, permissions, disclaimers, binary notices and non-endorsement;
  require independent license review before use. No redistribution here.

### Acquisition and background effects

1. **Refuse moving installer and self-update.** [Installer](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/install.sh)
   `install.sh:7-47` uses curl, latest or `PI_BLOOD_VERSION`, same-channel
   SHA-256, tar member `pi-blood`, temporary install, executes `--version`
   **before** replacement and again after, normally in `~/.local/bin`.
   Pinning the tag doesn't pin the README's `main` script. Contrary to the
   comment in `src/pkg_cli.blood:3-5`, `src/pkg_cli.blood:271-333` can use
   a configured command **or** the remote installer. `src/version_check.blood:51-74` and
   `src/tui.blood:3327-3338` check GitHub latest or an override for a notice
   (offline/skip guards), not evidence of automatic binary replacement.
   Inventory: `src/parity/self_update_tests.blood:11-22`,
   `src/parity/version_check_tests.blood:60-155`. Require immutable reviewed
   inputs, disabled updates and an externally witnessed no-download startup.
2. **Isolate further, no execution: pinned manual Linux archives.** First
   require independent digest custody, source-to-builder-to-archive attestation
   or reproducible match, member/mode and ELF dependency inspection, notice
   review and both [E1](profile.md) hosts (Ubuntu and Arch Linux x86-64).
   arm64 is not a substitute.
   Release-builder and install-check revisions differ from the source below;
   their effective workflow and permissions aren't established by CI titles.
3. **Isolate further, no build: source.** Prefer a future separately approved
   hermetic reconstruction after reviewing compiler provenance, complete
   lock contents and licenses, QuickJS origin/patches, FFI, generated inputs
   and pinned native tools. Require read-only inputs, no acquisition during
   build, independent output comparison and the same execution gates. No
   candidate compiler cache sharing, installer, migration or inherited home.
4. **Refuse automatic packages, arbitrary extensions and inherited profiles.**
   `src/pkg_load.blood:108-141` resolves installs and explicit temporary
   sources before filtering; `src/packages.blood:713-733` can refresh them.
   Git clone and npm/pnpm/bun or configured commands (`src/packages.blood:817-891`,
   `src/packages.blood:949-1022`) are additional downloads and possible
   lifecycle execution, not Node compatibility. Require a separately reviewed
   closed manifest, disabled acquisition and external denial of all other
   processes. Never enable a missing integration just to finish a task.

No proof of telemetry absence. `parity/ledger.mjs:13-22` excludes upstream
analytics, but **network silence does not follow**. RPC startup calls
`src/main.blood:464-466` → `src/remote_catalog.blood:195-201` (background
shell running model update unless guarded, including by presence of
`PI_OFFLINE`); `src/remote_catalog.blood:126-158` negotiates Pi **1.12.0**
with pi.dev. Don't equate the CLI flag alone (`src/args.blood:109`) with
that environment check. `src/radius.blood:126-136` checks freshness;
`src/roots.blood:23` warms HTTPS roots. See catalog tests
`src/parity/remote_catalog_tests.blood:84-129`. `src/crash.blood:1-32`
records locally; `src/bug.blood:98-134` describes user-sent reports and
possible model summarization, not a security channel. Prohibit reports,
credential discovery, display access, unsolicited DNS/egress and durable
writes; require external process, file and network observation even offline.

## Autonomous control map

**Runtime evidence for every row: unknown.** Status compares source to the
named operation, not to a passed oracle. Direct = corresponding native path;
bounded adaptation = limited translation proposed, not built; semantic
difference = different effect or ordering; partial = narrower control;
unsupported = absent or refused here; unverified = required guarantee not
established; unreliable = specific failure path in source, not an observed
failure rate. Last column gives a future isolated probe and forbidden result.

**Claim boundary.** `src/main.blood:5-53` advertises modes, not a versioned
control API. `README.md:51-81` contrasts Node/TypeScript with plain JS,
preferred codemode, direct bash and built-in subagents. Only Radius and Claude
are reported used with real accounts. No separate candidate RPC contract,
negotiated version, public SDK or permission broker established. The detailed
command semantics below are implementation observations, not promises.

**Wire reference.** The [caller trace](predecessor.md) establishes print/file
use, not deployed RPC. For RPC compare the [original Pi table](pi.md#annotated-protocol-table)
from #519 at BloodOrbi base `8e92762fb8c1153729d943cb29e50d7ca622cc66`:
`earendil-works/pi` v1.12.0 at `145f6b3a1f9239e82e587ad60a17290227ae1b55`,
not its later main. Its framing, errors, prompt and handled rows explain the
shared LF, ID and disposition conventions. Don't assume identical dispatch:
Pi's busy path can steer on an invalid truthy behavior; Pi-Blood checks two
values for ordinary non-slash input. Pi ignores unmatched UI responses;
Pi-Blood can return an unknown-command error at rest. Compare Busy and
Dialogs below. Neither source is an independent oracle.

### Entry, framing and turns

Read [the whole server](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/src/rpc.blood)
(blob `216a84e936ccc757b60980629b08f63569883b84`) from `serve` → `run` →
`answer/respond` at rest or `perform` plus `attend` during work. Responses
carry `command`, optional raw `id`, `success` and optional `data` or `error`.
Require unique controller IDs and one outstanding turn; events aren't a
request-indexed terminal ledger.

| Operation | Status | Implementation and consequence | Test inventory only | Future probe; forbid |
| --- | --- | --- | --- | --- |
| TUI | partial | `src/main.blood:380-381`, `src/main.blood:482-488`: interactive text, trust/UI and catalog activity, not an unattended channel. | `src/parity/interactive_mode_startup_input_tests.blood:5-24` | Headless startup refusal; no terminal wait or host clipboard. |
| Print | bounded adaptation | `src/main.blood:168-193`, `src/main.blood:469-497`, `src/print_mode.blood:36-75`: non-TTY stdin, attachments and prompts; images on first prompt, extension/goal continuations, last assistant text. Length stop can emit text then fail. Preserve file bytes, stderr and exit separately. | `src/parity/print_mode_tests.blood:57-97` | Compare file canaries and truncation; no partial verdict or success on text alone. |
| JSON | semantic difference | `src/print_mode.blood:38-68`: session header before startup events, sequential prompts, not a command reader. Length error branch is text-only; inspect stop reason. | `src/parity/print_mode_tests.blood:66-106` | Decode full stream including abort and length; no RPC requests or false completion. |
| RPC | direct | `src/main.blood:71-92`, `src/main.blood:319-321`, `src/main.blood:464-467`: stdin commands instead of file argv. `src/rpc.blood:1-15` formats replies. | `test/e2e.mjs:1062-1085` | Round-trip typed IDs and stderr separation; no dropped, duplicate or cross-turn terminal. |
| Startup | partial | `src/rpc.blood:572-639`: register screen, attend during session_start; handler messages precede deferred input. Held first, then timed waits (up to 500 ms, 20 with active subagents), due timers, goal questions and notices. `src/rpc.blood:648-684` forks watcher with early lines, joins, drains steering then replays later. | `src/parity/rpc_dispositions_tests.blood:56-64`, `src/parity/extension_timers_tests.blood:15-39` | Start with a pending dialog and early request; no assumed readiness, hidden work or lost line. |
| Frames | direct | `src/rpc.blood:253-309`: file/device reads vs watched pipe/socket/TTY, split only LF, lossy UTF-8 then trim, preserve unfinished bytes and Unicode separators, flush last fragment on close. No frame cap here. | `src/parity/rpc_jsonl_tests.blood:5-42`, `test/e2e.mjs:2503-2516` | Split multibyte, CRLF, short final and oversized lines; externally bound bytes, forbid premature dispatch or silent corruption. |
| Faults | partial | `src/rpc.blood:355-360`, `src/rpc.blood:634-638`, `src/rpc.blood:228-231`: blank ignored; parser failure gives id-less error; unknown kind gets ID-preserving failure (deferred when busy). No general schema guard. At rest two internal markers bypass parsing (below). | `src/parity/rpc_tests.blood:225-250` covers ID preservation on unknown commands and preflight, not full invalid input. | Interleave malformed, reserved, missing type and valid frames at rest and busy; no miscorrelation, effect or silent acceptance. |
| State | semantic difference | `src/rpc.blood:17-38`, `src/rpc.blood:122-123`, `src/rpc.blood:233-251`, `src/rpc.blood:311-330`, `src/rpc.blood:393-400`: get_state, get_messages and get_last_assistant_text use start snapshots when busy, patch pending count and compaction flag. Even foreground shell can look streaming. Last text can skip an empty aborted/error/tool reply. | `src/parity/rpc_tests.blood:36-54`, `src/parity/rpc_tests.blood:154-162`, `src/parity/rpc_dispositions_tests.blood:37-54` | Compare during/after abort and settlement; never reuse an older answer. |
| Prompt | direct | `src/rpc.blood:507-535`: scripted command → handled plus command_result (possibly error or more runs); expansion/input can consume; model/key refusal or started **before** run. `src/agent.blood:621-655` may run again after an agent_settled handler. | `src/parity/rpc_tests.blood:241-258`, `src/parity/rpc_dispositions_tests.blood:12-35` | Subscribe before submit, distinguish no run, failure, continuation and final verified state; no credit for started or agent_end. |
| Busy | semantic difference | `src/rpc.blood:361-384`: UI, abort, abort_bash and eligible side shell precede starting/settled deferral. Prompt during foreground bash waits; `/goal` can steer with handled preview; manual compaction rejects other prompts, automatic flag 2 rejects non-command prompts. Ordinary non-slash prompt needs streamingBehavior `steer` or `followUp`, else fails; remaining slash prompts wait. | `src/parity/session_runtime_tests.blood:562-590`, `src/parity/rpc_tests.blood:264-311` | Race compaction, goal and settlement; no duplicate retry or queued command executed as plain text. |
| Queues | direct | `src/rpc.blood:40-46`, `src/rpc.blood:104-109`, `src/rpc.blood:157-177`, `src/rpc.blood:405-438`: set_steering_mode / set_follow_up_mode accept all or one-at-a-time, attempt settings write. Explicit steer / follow_up reject registered extension commands and goal, not all slash text. Input hooks can transform or handle; otherwise enqueue text/images and emit queue_update. | `src/parity/rpc_dispositions_tests.blood:66-79`, `src/parity/session_runtime_tests.blood:518-536` | Try both modes and intercepted inputs; no command smuggling, unapproved persistence or treating queued as delivered. |
| Drain | partial | `src/rpc.blood:385-392`, `src/rpc.blood:678-683`: clear_queue preserves goal controls, moves waiting messages through keep, drops retry marker, returns cleared texts. Late input uses receive. `src/agent.blood:755-766`, `src/agent.blood:809-823`, `src/agent.blood:888-924`: steering first, follow-ups at answer/settlement, one or batch, notices possible. | `src/parity/queue_tests.blood:22-78`, `src/parity/rpc_tests.blood:273-285` | Clear across tool boundary with pending hook and pictures; no replay, lost denial or inferred deletion of already taken items. |

Source walk-through, **not a run**: from a fresh granted session an eventual
client could send `{"id":"p","type":"prompt","message":"hello"}`. A started
response permits watching the run, not publishing a result. Reconcile replies,
settlement, session entries and actual effects independently. For a lone `{`
expect `Failed to parse command`; repair framing and reconcile outstanding
IDs before any resubmission. Combining RPC with a file argument instead yields
`pi-blood: @file arguments are not supported in RPC mode` (exit 1 by source).
Keep the predecessor's print/file path or separately qualify explicit message
construction, never silently drop the file.

**Framing exception.** The idle loop compares trimmed input to internal
markers before parsing (`src/rpc.blood:317-320`, `src/rpc.blood:634-652`).
It skips the exact `{"type":"aborted_bash"}` marker and treats a raw NUL
followed by `tick` as timer or due goal work, not malformed JSON. The busy
reader parses first. Non-goal ticks use the startup deferral gate even if a
handler starts a turn (`src/rpc.blood:548-555`, `src/rpc.blood:668`): don't
assume ordinary streaming queue or state-read behavior. Reject non-JSON and
reserved frames at the boundary; no test of these collisions identified.

### Stop, side effects and session control

Idle abort: **acknowledgement only**. There are three different
targets: foreground work, the separate client shell lane and retry backoff.
Model tool calls inside a turn are not the client's `bash` command.
The original Pi `abort` row traces an idle wait (Wire 447–450, Session
2721–2739), not a queue clear or proof against pending preflight. Pi-Blood's
busy reader can acknowledge immediately after requesting cancellation,
without waiting for the turn to finish. **Neither reply proves child cleanup.**

| Operation | Status | Implementation and consequence | Test inventory only | Future probe; forbid |
| --- | --- | --- | --- | --- |
| Abort | partial | `src/rpc.blood:186-188`, `src/rpc.blood:362-370`, `src/rpc.blood:639-640`: idle abort / abort_retry just succeed; abort_bash also bumps shell epoch. Busy abort requests cancellation except for foreground client bash; abort_retry defers at the starting/settled gates, otherwise sends a marker for retry wait (`src/agent.blood:926-938`), not a global stop. | `src/parity/agent_session_bash_persistence_tests.blood:37-78`, `test/e2e.mjs:1062-1124` | Cross each stop with idle, retry, stream, foreground and side shell; no accidental peer stop, late write or unmetered request. |
| Refresh | semantic difference | `src/compact.blood:603-608` → `src/login.blood:291-305`: stale OAuth during compaction can start a separate refresh. `src/refresh_apart.blood:3-17`, `src/refresh_apart.blood:39-57`, `src/platform.blood:61-65`: background shell, self or PI_REFRESH_PROGRAM override, delayed cleanup (sleep 100). Stop ends the wait, not the helper. `src/login.blood:582-590`, `src/login.blood:256-270` allow a later credential write. | `test/e2e.mjs:1086-1124` explicitly expects aborted compaction, then supplies the refresh response **after process exit** and checks the new token in auth.json. | Delay a synthetic refresh across stop; trace descendants and file changes. Forbid live credentials, unapproved helpers and post-fence writes. |
| Shell | semantic difference | `src/rpc.blood:179`, `src/rpc.blood:440-450`, `src/rpc.blood:498-505`, `src/rpc.blood:647-657`: normal run selects foreground Work.Bash, user_bash hook or host, delta updates. Cancellation is a **successful result** with cancelled and no exitCode; unstructured non-cancel failure is error. Exclusion from context isn't exclusion from session (`src/agent.blood:358-383`). | `src/parity/rpc_tests.blood:65-97`, `src/parity/agent_session_bash_persistence_tests.blood:160-206` | Compare hook, nonzero, cancel and excluded output to disk and next request; no leaked output or false success. |
| Beside | semantic difference | `src/rpc.blood:322-329`, `src/rpc.blood:363-364`, `src/rpc.blood:452-496`, `src/rpc.blood:654-657`: during prompt (also goal work), absent user_bash hook, serial side runner with inherited environment and its own stop, epoch polled every 10 ms. abort_bash cancels foreground shell, advances epoch and marks earlier held shells for pre-cancel. Result queued before response, recorded later into current agent. | `src/parity/rpc_bash_beside_tests.blood:6-44` checks ordering and cancel, not ownership across switch. | Stall two shells across switch and stop; no wrong-session write, late spawn or assumption pre-cancel prevents spawn. |
| Dialogs | partial | `src/rpc.blood:361`, `src/rpc.blood:559-562`, `src/rpc.blood:641-647`: busy extension_ui_response goes to answer sink except goal-prefixed IDs deferred; idle matching goal ID maps cancelled, confirmed or value to goal_answer. No ordinary acknowledgement; unmatched idle response falls through to unknown. | `test/e2e.mjs:1702-1732`, `test/e2e.mjs:2471-2491` | Wrong, stale and missing IDs, EOF mid-question; no approval by timeout or response replay. |
| Replace | semantic difference | `src/rpc.blood:189-208`, `src/rpc.blood:365-369`: new_session, switch_session, fork and clone cancel current busy work then defer outside startup/settled gates. Check cancelled even on success; clone needs leaf, switch opens path and model restore may warn. | `src/parity/session_runtime_tests.blood:463-481`, `src/parity/rpc_tests.blood:146-153` | Veto, missing file and peer path during stream; no duplicate startup, credential substitution or branch bleed. |
| History | direct | `src/rpc.blood:48-83`, `src/rpc.blood:188`, `src/rpc.blood:209-227`: get_session_stats, get_fork_messages, get_entries after since (unknown cursor errors), get_tree and leaf, set_session_name trims/refuses empty. Stats aren't independent billing. | `src/parity/rpc_tests.blood:138-145`, `src/parity/rpc_tests.blood:163-224` | Fork after compaction; compare parent chain, raw entries, name and cursor; no stale or missing history. |
| Model | semantic difference | `src/rpc.blood:111-156`: set_model requires matching provider/ID and key lookup; cycle_model can return null. get_available_models, set_thinking_level, cycle_thinking_level, get_available_thinking_levels; announce thinking changes. Availability isn't authorization. | `src/parity/rpc_tests.blood:98-137` | Probe missing key, invalid level and cycle; no ungranted substitution. |
| Compact | partial | `src/rpc.blood:178`, `src/rpc.blood:186`, `src/rpc.blood:536-547`: set_auto_compaction and set_auto_retry toggle in memory, default true on absent enabled. Manual compact with customInstructions can return empty object without new entry, summary fields or error. | `src/parity/rpc_tests.blood:55-64`, `src/parity/compaction_busy_tests.blood:5-29` | Track preserved constraints and summaries, force abort; no lost denial or implied successful rewrite. |
| Other | partial | `src/rpc.blood:85-102`, `src/rpc.blood:180-185`, `src/rpc.blood:228-230`, `src/rpc.blood:548-557`: export_html writes path, get_commands lists extensions/templates/skills, reload changes resources. Timer and goal ticks can initiate turns without client prompt. Remaining busy requests normally wait. | `src/parity/rpc_tests.blood:312-327`, `src/parity/extension_timers_tests.blood:39-73` | Change resources and fire timer while busy; no export escape, unsolicited inference or phantom tool. |
| Shutdown | partial | `src/rpc.blood:332-355`, `src/rpc.blood:615-635`, `src/rpc.blood:685-694`: closed busy input posts GONE, requests cancel after 2 s, not a hard deadline. Idle close, extension quit or signal leaves loop; raise epoch, close/join side, record, sample status before shutdown event, pop screens. | `src/parity/rpc_shutdown_tests.blood:4-15`, `src/parity/session_runtime_tests.blood:538-546` | Close while dialog, shell and helpers run; fence input and prove empty containment, no late effect. |
| Output | unreliable | `src/rpc.blood:696-728`: writer returns on write error without propagating failure to run; serve joins watcher, roots warmer, writer and feeder. Broken stdout can lose the only response without forcing nonzero status. `src/shutdown.blood:45-74`: first HUP/TERM records 129/143, repeat with force exits immediately. | `src/parity/shutdown_exit_tests.blood:75-147`, `test/e2e.mjs:2439-2470` cover signals, not proof of delivery on broken pipe. | Break output with input open, then reverse EOF/TERM and repeat signal; no success despite lost terminal or orphan. |

**Why containment is mandatory.** `src/bash.blood:363-444` sets own_group
on Linux, spawns before checking cancellation and can use zero timeouts.
On cancellation `src/bash.blood:307-312` delegates to Blood IoChild.abort;
ordinary exit can leave a quiet pipe behind (`src/bash.blood:12-16`).
Extension execution has separate PID and escalation logic
(`src/exec.blood:45-86`, `src/ext_spawn.blood:23-42`). Neither task joins
nor process groups independently prove a complete descendant census. Apply
[profile E6](profile.md) outside the subject, including provider settlement,
late filesystem effects, forced cleanup and quarantine on uncertainty.

### Resources behind the wire

| Operation | Status | Implementation and consequence | Test inventory only | Future probe; forbid |
| --- | --- | --- | --- | --- |
| Profiles | semantic difference | `src/main.blood:132-161`, `src/main.blood:297-312`, `src/main.blood:333-351`: agent-dir / PI_BLOOD_DIR / ~/.pi-blood, session-dir / PI_BLOOD_SESSION_DIR / settings or cwd-derived sessions. Explicit absent path can start fresh, unlike RPC switch. Stored cwd may become work root. Even version path touches folder protection. `src/session.blood:155-193` delays first persistence until conversation, then appends; save errors on stderr. | `src/parity/session_startup_tests.blood:45-107`, `src/parity/session_startup_tests.blood:242-313` | New, resume, no-session, denied save and linked cwd; no implicit peer read, reused evidence or assumed durability. |
| Providers | partial | `src/model.blood:255-262`, `src/model.blood:385-431`: CLI override, auth.json, OAuth refresh, environment and command keys; `src/provider.blood:203-224` maps Anthropic, OpenAI/Responses/Codex, Azure, Google/Vertex, Bedrock, Mistral and Pi formats; `src/provider.blood:258-265` allows plain HTTP or auth headers without key. Claude CLI can spawn (`src/claude_cli.blood:340-351`). | `src/parity/provider_events_tests.blood:58-154`, `test/e2e.mjs:1146-1170` | Scripted local transport, expiry, retry and refusal; no live key, external endpoint, leaked header or hidden spend. |
| Images | partial | `src/rpc.blood:564-570` copies mimeType/data without frame provenance. `src/images.blood:159-202`, `src/images.blood:315-360`: file/tool processing can spill and use PATH magick/convert. Linux clipboard helpers and X11 socket (`src/clipboard.blood:107-153`, `src/x11.blood:1-8`) aren't BloodDive. | `src/parity/images_tests.blood:121-208`, `src/parity/images_tests.blood:273-340` | Bind synthetic pixels to request and authorized state; no stale frame, alternate capture, external converter or display input. |
| Tools | semantic difference | `src/main.blood:208-226`, `src/host.blood:164-202`, `src/host.blood:273-340`: selection and exclusion change declarations; goal tools protected, naming built-ins need not remove MCP, unnamed MCP can remain script-callable. Dynamic and deferred discovery via tool_search and namespaces, not get_commands. No complete RPC get_tools here. | `src/parity/default_tools_tests.blood:142-166`, `src/parity/agent_session_dynamic_tools_tests.blood:6-14` checks hidden prompt text, not execution | Reconcile model declarations, discovery and actual calls after reload; no hidden alternate route or missing required tool. |
| Authority | unverified | `src/trust.blood:116-127` uses flag, saved/default trust and whether required; unresolved noninteractive project resources withheld (`src/main.blood:398-410`, `src/main.blood:461-463`). Context files can load separately from trusted skills (`src/context.blood:77-98`, `src/context.blood:117-140`). Client shell uses host directly; MCP can spawn with environment or send requests (`src/mcp.blood:371-390`, `src/mcp.blood:753-773`). Not an external per-effect grant. | `src/parity/session_start_trust_tests.blood:32-51`; no independent containment test identified. | Deny same effect through every route with broker unavailable; no fallback, secret read or privilege from project text. |
| Scripts | semantic difference | `src/codemode.blood:112-130`, `src/codemode_run.blood:23-43`, `src/codemode_run.blood:129-158`: per-script VM, optional deadline, batched nested calls. `src/agent.blood:385-396` records stored values, loads and usage. Extensions have their own bridge including env and fetch (`src/ext.blood:224-230`). | `src/js_tests.blood:3-14`, `src/codemode_tests.blood:24-64` | Count each nested effect and cancel mid-batch; no unobserved partial commit or inherited capability. |
| Node | unsupported | `src/ext.blood:855-913`: directory scan picks JS/index.js; .ts paths reaching the file loader are skipped with an internal note. RPC returns before the print-mode notes loop (`src/main.blood:464-489`); don't rely on visible warnings. No general TypeScript, Node module or npm runtime parity. `src/host.blood:287-301` also has explicit extension paths. | `src/parity/extensions_discovery_tests.blood:47-66` actually supplies JS for .ts titles and prefers index.js. | Require explicit refusal for a required TS plugin; forbid silent omission, transpilation or enabling a JS substitute. |
| Children | unreliable | `src/subagent_tools.blood:67-103`, `src/subagent_tools.blood:399-421`, `src/subagent_run.blood:95-108`, `src/subagent_run.blood:145-178`: deferred codemode namespace, board, RPC child with no extensions, task session/tools, inherited environment and possible key. Failed writable worktree setup records in-place isolation and continues toward spawn. | `src/parity/subagent_exposure_tests.blood:171-181`, `src/parity/subagent_exposure_tests.blood:247-318` | Simulate unavailable worktree in a confined fixture; require external refusal before child, no in-place writes, extra worker or credential inheritance. |

## Inventory is not coverage

Independently split nonempty, non-`#` records on literal tabs (five fields),
count field 3 exactly; reject unknown status, track field 1 IDs and distinct
field 4 names for ported rows. Read **only** `parity/<lane>.tsv` at top level.
[Ledger](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/parity/ledger.mjs)
`parity/ledger.mjs:10-22`, `parity/ledger.mjs:52-57`, `parity/ledger.mjs:91-119`
uses short upstream `145f6b3`, consistent with the [1.12.0 package trace](predecessor.md)
at `145f6b3a1f9239e82e587ad60a17290227ae1b55`. Its local upstream checkout,
name matching and some dispatch checks do not prove complete upstream capture,
equivalent assertions or the identity of a released executable.

| Lane | ported | na | pending | Rows |
| --- | ---: | ---: | ---: | ---: |
| ai-anthropic-google | 341 | 72 | 18 | 431 |
| ai-core | 1097 | 248 | 33 | 1378 |
| ai-openai | 423 | 46 | 0 | 469 |
| codemode | 407 | 123 | 1 | 531 |
| config | 12 | 0 | 0 | 12 |
| editor | 494 | 4 | 0 | 498 |
| extensions | 180 | 5 | 2 | 187 |
| files | 333 | 46 | 4 | 383 |
| mcp | 307 | 13 | 0 | 320 |
| media | 113 | 10 | 0 | 123 |
| models | 431 | 42 | 21 | 494 |
| packages | 324 | 59 | 0 | 383 |
| render | 643 | 34 | 13 | 690 |
| session | 763 | 58 | 4 | 825 |
| settings | 422 | 66 | 0 | 488 |
| tools | 7 | 0 | 0 | 7 |
| ui | 232 | 13 | 10 | 255 |
| Upstream | 6529 | 839 | 106 | 7474 |

Matches `README.md:67-81`: 7,474 distinct upstream IDs but just **5,641
unique mapped names**. Excluded passes: **0**. `na` includes JS runtime/API,
live, Windows, service, helper, repository and deliberately dropped scope;
not an approved OBCS exclusion. Compare `parity/packages.tsv:8-15` to the
reversed JS preference above. `parity/session.tsv:291-331` excludes three
JS RpcClient cases, then marks 38 RPC rows ported. Replacement diagnostics
(row 313) remains a mapping only; exact stderr assertion not located in the
sample. Replacement, unknown command and compaction regressions also occur at
`parity/session.tsv:719-723`, `parity/session.tsv:748`, `parity/session.tsv:768`.
Two navigation races remain pending at `parity/session.tsv:783-785`;
row 784 (prompt after context installation) is marked ported.

**Separate local extension population** (`parity/own.mjs:1-20`, short
`ed50bb6c`, `parity/own/<feature>.tsv`, same column order): ask 14/0/0,
goal 43/0/0, mode 65/1/0, screen 57/7/0, subagent 320/83/4 = **499/91/4,
594 rows**. Namespace IDs by feature: two smoke IDs recur across files.
Don't merge with upstream or infer execution from either set.

**RPC test boundary.** Five `src/parity/rpc*_tests.blood` suites with test
blocks: [rpc](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/src/parity/rpc_tests.blood)
26, dispositions 5, jsonl 5, bash_beside 2, [shutdown](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/src/parity/rpc_shutdown_tests.blood)
1 = **39 declarations**, not 39 upstream cases. Sixth file
`src/parity/rpc_kit_tests.blood:35-128` drives channels by substring and a
20 s client deadline, mock turns and `run`, not `serve`; first matching
reply can hide duplicates. `src/parity/rpc_tests.blood:232-258` explicitly
counts responses in selected cases. JSONL's handler-throw title tests chunk
splitting, not a thrown callback. Shutdown checks cancelled plus absence of
one delayed file after seven seconds, not every child. Separate Unix child
harness `src/parity/shutdown_exit_tests.blood:1-147` exercises `serve`, EOF
then TERM (0), reverse (143), repeat during disposal; separate Node E2E and
session/queue suites in the map. None executed here. No per-case upstream
run ledger or expected/executed/evaluated assertion sets available.

## From source to independent outcomes

These are **proposed** [profile](profile.md) probes under the
[oracle controls](../../obcs/reference-testing.md), not scenarios already
executed. Each `OBCS-ENGINE-` suffix joins the named rows (and their exact
locations) to a different observer. Seal fixtures, required and forbidden
transitions, assertion IDs, failures and deadlines before any exposure.

| Suffix | Map rows | Independent witness and negative control |
| --- | --- | --- |
| DISCOVERY | RPC, Tools, Node | Compare advertised and callable tools to sealed manifest; detect phantom or silently omitted tool. |
| PROTOCOL | Frames, Faults, Prompt, Busy, Dialogs, Output | Replay recorded bytes through a state machine; detect duplicate terminal, missing response and orphan event. |
| SESSION | Profiles, Replace, History, Beside | Compare leased trees, entry ancestry and actor IDs before/after; reject peer resume or late result in new session. |
| TOOLS | Shell, Scripts, Children | Join each invocation and nested call to ordered effects; catch a claimed write without state change. |
| PERMISSIONS | Authority, Tools, Providers | Match grants to process, mount and endpoint journals; reject denied operation through shell, MCP, extension or child. |
| CONTEXT | Queues, Drain, Compact | Check actual next provider input and preserved policy with known canaries; detect dropped constraint after summary. |
| CANCELLATION | Abort, Refresh, Beside, Shutdown, Output | Fence inputs, trace escalation, group and detached descendants and provider stop independently; detect survivor or delayed write. |
| VISION | Images | Require BloodDive frame, display lease, delivered pixels and verified input effect; reject stale peer image. No native binding established. |
| PROVENANCE | Identity, Profiles, Model | Join approved source, build, installed/executed digest, helper tree, effective model, actor, epoch and tested revision; reject previous-pin replay. |

No subject trial was assigned (0 started, 0 evaluated); **nine obligations,
zero demonstrated**. Expected candidate assertion population not frozen;
none executed or evaluated here, pass rate undefined. Native BloodOrbi and
OBCS reader/registry/ledger checks don't run an engine group.

## Cost and maintainability

**BO10X-HARNESS-018 — unknown protocol CPU ms per validated exchange.**
Pair the same bounded scripted work, tool effects, host and policy with
independent protocol validation. Charge adapter and protocol CPU including
failed attempts, retain assigned/valid counts, bytes by direction, retries,
queue events and polls. Separate file assembly, JSON decoding, launch,
model/tool time, settlement and reap; wall wait isn't CPU. No estimate from
`README.md:58-65`'s roughly 15 MB program, compressed bytes or command count.

Benchmark only: **0.1.12-alpha**. `README.md:122-167` and
`bench/fetch.sh:17-28` identify that macOS arm64 archive (SHA-256
`c13bec93fee13d706aeefaa56fc534027543489241a7495b45cd9d1279d25cc6`,
matching the earlier release metadata) and Pi 1.12.0, not the selected
Linux alpha. The author's M4 mock-server medians, different defaults,
connection counts and older 0.1.5 example aren't observations here.
[Method](https://github.com/arhen/pi-blood/blob/29ad5c49f0d7d07a52c27bd4a5813d58aabc70c8/bench/compare.py)
`bench/compare.py:1-16` describes checks, warmups, randomized rounds and
bootstrap intervals; not a matched controller CPU experiment.

**BO10X-HARNESS-019 — unknown maintenance hours per supported release.**
Log actual dependency/notice review, adapter changes, compatibility reruns,
incident response, repair, review and rollout labor through accepted support;
keep abandoned or censored upgrades and one-time migration separate. No
zero-cost inference from lack of logs. Public GitHub sample at **2027-01-01
01:29 UTC** (latest first, UTC publication times, no popularity metric):

| Release | Published | Change reported, not independently exercised |
| --- | --- | --- |
| v0.1.14-alpha | 2026-12-31 11:38:13 | Explicit absent session path creates new session (`40357813`). |
| v0.1.13-alpha | 2026-12-31 09:11:11 | Subagent footer layout and usage display (`66f56726`). |
| v0.1.12-alpha | 2026-12-30 21:07:55 | Extension model registry fix and performance claim (`54df6fcd`); release text dates it Dec 31. |

- 3/3 recent releases by `arhen`, all mutable. 20/20 latest main commits
  `29ad5c49` through `e0c5a37e` (Dec 28–31, committer time), 19 attributed
  to `arhen`, one to `34823`; eight release subjects. Concentration and
  short intervals suggest review load, not a bus-factor measurement. README
  promises tracking Pi but no backwards compatibility before 1.0. No obvious
  dependency bump in these subjects, no Dependabot/Renovate config or
  SECURITY.md in tree. Security reporting, private advisories, patch cadence,
  succession and long-term support unknown; bug email isn't a disclosure policy.
- 10/12 issues by update, all states, no PRs: #6, #13, #12, #4, #8, #5,
  #3, #2, #1, #9 (updates Dec 27–30); six closed. Eight opened by `arhen`.
  Of the two external reports, #12 and #13 (grep/ls, Dec 29), first visible
  `arhen` comments after about 20h20 and 22h36 respectively, both closed
  Dec 30. Read comment authors/times only (up to ten per issue, none over
  two); related reports, not independent SLA evidence.
- 10/10 latest completed Actions results, all Dec 31 pushes. CI successes
  52957722891 and 52949985203 on selected commit, 52937317451 and
  52932362435 on `d268a9d9`, 52874894347 on `d26a65e5`; CI failure
  52878955229 also on `d26a65e5`. Release build 52956019743 (`d0b1ac8f`),
  52932367128 (`2f5b4fc9`) and Install check 52957796944 (`19c84e5b`),
  52937361674 (`4791161e`) green. Nine successes, not nine distinct builds.
  No job logs, failed-step diagnosis, assertion IDs or private checks sampled.
  These rolling, release-heavy slices overlap; older totals outside limits
  unknown. No inference of representative reliability.

For [ODO](../observatory.md), keep configuration (trust, missing keys, tool
selection, proxy), infrastructure (image, broken pipe, quota, lost runner,
storage pressure) and candidate semantics (snapshot, separate cancellation,
TS refusal, in-place fallback) separate. Record unresolved causes as unknown;
require correlated traces and matched controls changing one factor before
attribution. Don't relabel historical dispatch holds or provider rejection
as Pi-Blood incidents or count the same failure in both endpoints.

## Reproduce or reject

Fixed-corpus public-text study; ResearchForge OSS plan only, no discovery,
clone or candidate commands. One reader. GitHub CLI `gh api` GETs relative
to `repos/arhen/pi-blood`: repository, `git/ref/tags/v0.1.14-alpha`, follow
returned tag and commit URLs, tree URL with `?recursive=1`,
`releases?per_page=3`, `commits?sha=main&per_page=20`. `gh issue list`
with `-s all -L 10 -S 'sort:updated-desc'`, GraphQL issues first 10 ordered
UPDATED_AT DESC with first 10 comment timestamps/authors, `gh run list`
with `-s completed -L 10`, all scoped to this repository. Ten metadata
queries, ≤20 s per call. Freeze results before comparing; later windows
aren't replacements. At the resolved commit read selected raw text only
(170 GETs including one duplicate, 169 distinct files, ≤4 MB each except
5 MB README ceiling, ≤12 s each). Stop at scope cap; no failed candidate
reads in the initial study. Review also traced `src/refresh_apart.blood`
(blob `0e3ef66faa866b648e50c9be3db20d031898fcd4`) at the same pin. Not an
exhaustive code review. Retain reviewed paths, not a vendor copy.

1. **Mechanical:** compare IDs above, Git blob IDs (`git hash-object` on
   unmodified text vs recursive tree), path and line bounds, rendered local
   links, operation/status list and each lane sum. From the pinned corpus
   apply the five-field recount above independently of upstream scripts;
   reject a duplicate upstream ID, unknown status or discrepancy. Inventory
   the six RPC files separately by top-level `test "` declarations.
2. **Negative controls:** use a fresh isolated copy per edit. Require the
   release link and exact profile, tally, stop, benchmark and extension
   invariants below. Reject the **specific** mismatch, not merely any error;
   restore the pinned original and check again. Never fetch a substituted tag.

| Single change | Expected rejection and independent basis |
| --- | --- |
| Delete release link | provenance mismatch — cannot bind release ID and assets |
| Substitute v0.1.13-alpha in Profile | pin mismatch — wrong annotated tag for this tree |
| Credit session.tsv row 291, change excluded passes to 1 | count mismatch — JS client is na, not execution |
| Change idle abort to verified child cleanup | cleanup mismatch — success branch has no such witness |
| Attribute benchmark to 0.1.14-alpha | build mismatch — fetch pin and earlier archive digest |
| Mark Node supported | extension mismatch — TypeScript skipped even where test titles suggest support |

3. **Source judgment:** verify each mapping against the branch, ordering and
   test body, not just its line range or title. The negative edits test
   explicit invariants, not arbitrary prose.
   Missing source, permission, licensing, executable identity or independent
   effect evidence keeps the path closed; request fresh proof, not a waiver.
   Final-head [native checks](../../verification.md), review, CI and merge
   belong to the delivery record, never to the candidate's pass column.
   **ODO-0009:** the 01:44:45 UTC pass on [#520](https://github.com/TrebuchetDynamics/bloodorbi/pull/520)
   covered `c78b0163efaaff32302b437b770b3e25d457cc69` only. The 01:52:07
   update to `86426031f742d5a41aee6473bee93ec90e226740` incorporated #519.
   Require direct review and green checks on the final combined revision.

### Repeat the six editorial controls

From the verified worktree root, copy **only the following Blood block** to
`.orbi/pib-check.blood` and run
`BLOOD_JOBS=1 timeout 45 scripts/blood run --offline .orbi/pib-check.blood -- docs/research/beqp/pib.md`.
It checks the assessment above this appendix and mutates disposable strings,
not the source or working file. Expect six named rejections and exit 0;
`missing or ambiguous` means stop and check the pin and original evidence.
This checks exact claims, not semantic equivalence of rewritten prose.

```blood
namespace pib_check
fn mismatch(body: str, checks: Vec<(str, str, str)>) -> str {
    for (name, fact, _) in checks {
        if body.split(fact).len() != 2 { return name.clone() }
    }
    ""
}
pub fn main() -> u8 fails { std.sys.IoError, std.Malformed } {
    provide { std.sys.Host } {
        let text = std.sys.Fs.read_text(std.os.args()[0])?
        let body = text.split("### Repeat the six editorial controls")[0]
        let checks: Vec<(str, str, str)> = [
            ("provenance", "[release](https://github.com/arhen/pi-blood/releases/tag/v0.1.14-alpha)", ""),
            ("pin", "arhen/pi-blood@v0.1.14-alpha", "arhen/pi-blood@v0.1.13-alpha"),
            ("count", "Excluded passes: **0**", "Excluded passes: **1**"),
            ("cleanup", "Idle abort: **acknowledgement only**", "Idle abort: **verified child cleanup**"),
            ("build", "Benchmark only: **0.1.12-alpha**", "Benchmark only: **0.1.14-alpha**"),
            ("extension", "| Node | unsupported |", "| Node | direct |"),
        ]
        let bad = mismatch(body, checks)
        if !bad.is_empty() { std.sys.Stdio.eprintln("missing or ambiguous: $bad"); return 1 }
        for (name, fact, wrong) in checks {
            let copy = body.replace(fact, wrong)
            if mismatch(copy, checks) != name { std.sys.Stdio.eprintln("mutation missed: $name"); return 1 }
            std.sys.Stdio.eprintln("rejected: $name mismatch")
        }
        0
    }
}
```
