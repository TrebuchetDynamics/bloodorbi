# What ORBI asks Pi to do

**Both delivery roles start a print-mode child.** The task is a file argument,
progress comes from a session file, and only review parses a verdict from
stdout. Neither a successful RPC response nor a progress message proves that
one of these processes completed. **The deployed executable, interpreter,
provider, model, cost and latency remain unknown for both roles.**

[BEQP #405](https://github.com/TrebuchetDynamics/bloodorbi/issues/405) · #406 ·
Generation Zero, existing ORBI · run/attempt `e888d811` · BloodOrbi base
`ca03c1db7854eb9d248a3d50aca774a56baf2713`. This is a source trace, not
an engine trial. [#5 verification](../../verification.md) at merge `e29927a9`
(native checks retained, OBCS added), [#11 accounting](../construction.md)
at `42fac03d` and [#357 profiles](../reference-profiles.md) at `ac34f35c`
survive at this base. The latter two documents are unchanged since merge.

## Role matrix: ordinary issue to reviewed PR

Read `*` as **each of provider, model and thinking independently**. The input
column abbreviates the common argv below. The last column is a Runner gate,
not sufficient evidence for independent acceptance.

| Role | Session caller | Host keys, first set wins | Command | Input | Required effect |
| --- | --- | --- | --- | --- | --- |
| implement | `run_pi` | `pi_*` | `pi_executable` else `pi` | `--print @task-context.md` | clean commit and verified PR |
| review | `run_review` | `review_pi_*` then `pi_*` | `pi_executable` else `pi` | `--print @task-context.md` | pass on re-frozen head |

1. **Implement.** [Fresh claim → `_run_session`](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/implementation_delivery.py#L503-L637)
   publishes a start **before** the claim race can still yield without a
   launch. Progress publication is best effort. [run_pi](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_session.py#L527-L761)
   renders `prompt` (default `prompts/prompt.md`) with issue, frozen base,
   run, policy, configured and validated repository context paths, filtered
   skills and template-dependent comments. Task material includes the
   worktree instruction and optional resume context. The caller ignores
   returned prose. After normal return [deliver_pr](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/runner.py#L1077-L1240)
   requires the expected branch, no uncommitted delivery changes and a
   nonempty change from base. Runner handles base refresh, push, PR and
   verification. A closed-issue stop, takeover or ops path isn't this case.
2. **Review.** [Round → verdict → re-freeze](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_merge.py#L343-L541)
   starts [run_review](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_session.py#L777-L888)
   in the same worktree and run, **new process and session**, not the
   implementer resumed. `prompt_review` (default `prompts/prompt_review.md`)
   takes PR, base/head and round; template slots trigger fresh issue reads
   and feedback. The reviewer can fix and push in-session. Runner takes the
   rendered body hash and [validates stdout](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_verdict.py#L57-L168):
   expect `REVIEW_VERDICT` JSON; also allows validated JSON embedded in
   final prose, not a bare unmarked object. Identical duplicates agree;
   conflicting, malformed marked or absent verdicts fail. `pass` needs
   zero blockers and majors. Findings or a human decision aren't a pass
   ([five-round limit](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_rounds.py#L61)).
   Match the verdict head to the re-read PR, not necessarily its starting
   head. Defer a new push for checks; a recorded clean review can permit
   merge-only without another launch. Require independent review and green
   checks on the final head plus verified integration, not the fixer's claim.

### From configuration to exec

- **ORBI R = 0.7.95, `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66`.**
  [Default-branch policy](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config.py#L4-L118)
  (`.github/orbi.toml`) overrides individual host policy keys such as steering
  at claim. **Context paths are additive:** `run_pi` appends validated
  worktree-relative entries to the host list for `CONTEXT_FILES`; `run_review`
  doesn't supply that template field. Pi's own discovery is separate.
  Absence or a transport failure can leave host policy; an invalid policy
  blocks the claim. Record which occurred.
  [Host-only keys](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config_read.py#L71-L96)
  such as executable, model, prompts, extensions and skills cannot be set
  that way. In [host `orbi.toml`](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L508-L683),
  explicit relative prompt paths use the config directory. The defaults use
  explicit `deploy_home` if set, otherwise the config directory. In contrast,
  `pi_executable` is one nonempty string, not a shell command:
  resolve a name on child PATH, or use the specified path (relative paths
  depend on cwd). No review executable override or fallback on failure.
  [Prerequisite check](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_exec.py#L63-L133)
  uses `which` and a 30 s `--version` probe, not a launch receipt. For
  `required command missing: pi (not on PATH)` restore the approved CLI
  on the service PATH or correct `pi_executable` and recheck; never silently
  substitute another distribution.
- **Model.** [Builder](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_command.py#L55-L108)
  omits unresolved flags. Example: only `review_pi_model` set over a full
  implement triple changes the model but inherits provider **and** thinking.
  With `pi_providers`, ORBI [checks both distinct selections](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_providers.py#L20-L58)
  against that file before merging catalogs. The [selection check](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_providers.py#L164-L200)
  skips a model-only selection; with a provider it checks that provider,
  its key references and any specified model ID. A model alone still goes
  to Pi for resolution.
  [prepare_pi_agent_dir → launch_pi_session](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_session.py#L349-L524)
  writes `.orbi/pi-agent` for `PI_CODING_AGENT_DIR`: file providers win
  over user IDs, auth is re-linked if present, settings copied. A complete
  pair sets defaults and scopes `enabledModels` to that pair; otherwise
  filter existing patterns, dropping an empty result. Remove a zero HTTP
  idle setting. Without provider data Runner doesn't set this directory;
  inherited environment and Pi settings matter. Neither branch proves auth.
- **Files and tools.** [build_pi_command](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_command.py#L184-L292)
  writes both UTF-8 files first in excluded `D = <worktree>/.pi-session`.
  This avoids per-argument size limits. Both callers leave built-in tools
  enabled, disable extension auto-discovery but add each enabled extension
  explicitly ([local paths checked, npm version or git ref required](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L686-L750)),
  and omit `--no-skills` and `--no-context-files`. Drop
  `review-fix-loop` from configured skills for both, also `tdd-dev` for
  review. This is **not** a denial of discovering those skills elsewhere.
  Neither sets `--continue`. Final order (brackets optional, `*` repeated):

  ```text
  executable --no-extensions [--extension source]* [--skill path]*
    [--provider P] [--model M] [--thinking T] --print --session-dir D
    --system-prompt D/system-prompt.md [@image]* @D/task-context.md
  ```

  [stream_pi → _stream_pi_once](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L627-L704)
  calls `Popen` directly in the worktree with stdin `/dev/null` (no piped
  prompt), separate output pipes, inherited environment plus enabled extension
  variables and optional agent directory, notification token removed and
  session guard set last. Not a clean environment. The log argv hides both
  contents and omits skills, boundaries and added images. Don't reconstruct
  exec from it or export raw logs.

## What the selected program might do

**Upstream Pi is the semantic reference, not an identified child.** The
[ORBI installer](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/install.sh#L105-L176)
skips an already working `pi`, otherwise checks Node ≥22.19.0 and installs
an **unversioned** global npm package with scripts disabled (user prefix
if necessary). That managed route neither pins nor selects the process.
At `145f6b3a1f9239e82e587ad60a17290227ae1b55` the [package](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/package.json)
is `@earendil-works/pi-coding-agent` 1.12.0, `pi` → `dist/bundle/cli.js`;
[source entry](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli.ts)
uses `/usr/bin/env node`. Bind the actual shim, bundle, Node/V8 binary,
flags, JIT and cache state separately. A version match identifies no bytes.

| Call site at this Pi pin | Obligation and limit |
| --- | --- |
| [Mode selection](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/main.ts#L110-L126) and [dispatch](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/main.ts#L945-L1100) | Both rows reach text `runPrintMode`, not interactive UI, `--mode json` or RPC. CLI uses [session services → SDK](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/agent-session-services.ts#L210-L239) internally; ORBI doesn't embed the SDK. |
| [Resource loader](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/resource-loader.ts#L620-L721) and [prompt resolution](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/resource-loader.ts#L197-L212) | CLI system prompt supersedes discovery of the base file. Missing or unreadable path can become literal text. Appended instructions, skills, templates, context files and explicit extensions can still change inputs. Capture actual loaded resources and [project trust](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/project-trust.ts#L55-L96): extension decision, saved trust and policy matter; unresolved ask without UI denies trust. |
| [File processor](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli/file-processor.ts#L30-L88) → [initial message](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/cli/initial-message.ts) | Nonempty text becomes BOM-stripped content inside a file marker with absolute name, not the literal `@` string. Empty files skipped; missing file gives `Error: File not found:` and exit 1. Restore **both** matched inputs before retry. Image hints or a [declared capability](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/model_catalog.py#L53-L96) don't prove delivery of pixels. |
| [CLI resolution](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/main.ts#L509-L567) → [SDK](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/sdk.ts#L210-L269) → [catalog](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/model-resolver.ts#L442-L648) | Explicit model first; provider alone gives `--provider requires --model`. Ambiguity can fail; a custom ID may warn and proceed. Fresh scope prefers saved pair in scope else first scoped model; absent that, saved default then provider recommendation/default or first available. Restored session selection precedes saved default on resume. Explicit thinking beats suffix/scoped choice, then restored/per-model/global defaults as applicable, clamped to capability. Runtime errors or no print model exit 1. |
| [Print](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/print-mode.ts#L55-L181) | Awaits `session.prompt`; text comes from a final assistant message. Error, abort, exception or length stop yields 1; truncation can **print text first**. No final assistant need not yield failure. TERM/HUP tries tracked detached cleanup and disposal; repeat forces exit. |
| **Not invoked:** [RPC contract](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/docs/rpc.md#L50-L74) and [handler](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/modes/rpc/rpc-mode.ts#L409-L450) | Long-lived LF-delimited JSON, `prompt.message` on stdin, correlated responses and events on stdout. `success` at preflight can mean started, queued or handled (possibly no run). Subscribe first; for active work `agent_end` can precede retries, `agent_settled` means no automatic continuation, not verified work. Abort acknowledgement isn't cleanup. [RPC with @file](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/main.ts#L709-L718) gives `Error: @file arguments are not supported in RPC mode`, exit 1. Restore print/file for these rows; don't impose RPC on a challenger. |

**Pi-Bolt is another distribution.** Annotated tag `pi-bolt-v1.7.3`
(`199feb5c363bd85838a0ddc789f75aac30ef8f62`) peels to
`aca14ee45729a194197b32f8df9951d36180a361`. The [manifest](https://github.com/opensec-git/Pi-Bolt/blob/aca14ee45729a194197b32f8df9951d36180a361/sources.json)
names a Pi 1.11.0 fork/profile, Bun `17e422fa` and WebKit `065946ca`,
**plus both patch sets**. [Build choices](https://github.com/opensec-git/Pi-Bolt/blob/aca14ee45729a194197b32f8df9951d36180a361/docs/BUILDING.md#L53-L161)
include patched Bun/JavaScriptCore with AOT image, runtime JIT off by default
or on for dynamically loaded code, and stock Bun as a different comparison.
Record ABI, profile, compiled plugins, runtime and patch digests independently.
[Discovery](https://github.com/opensec-git/Pi-Bolt/blob/aca14ee45729a194197b32f8df9951d36180a361/packages/coding-agent/src/core/resource-loader.ts#L874-L929)
still distinguishes CLI extensions from automatic ones. A [compiled extension](https://github.com/opensec-git/Pi-Bolt/blob/aca14ee45729a194197b32f8df9951d36180a361/packages/coding-agent/src/core/extensions/loader.ts#L1040-L1108)
can fall back to files after change or failure. Hold policy, actual tools,
context and warm state fixed or separate strata. [Bolt print](https://github.com/opensec-git/Pi-Bolt/blob/aca14ee45729a194197b32f8df9951d36180a361/packages/coding-agent/src/modes/print-mode.ts#L35-L258)
tracks the last prompt's reply, guards against old replies and gives disposal
5 s before forced exit with the selected status. Even zero can hide incomplete
shutdown. Don't pool startup, reliability or cost with upstream.

Public [release metadata](https://github.com/opensec-git/Pi-Bolt/releases/tag/pi-bolt-v1.7.3),
asset `945659707`, `pi-bolt-linux-x64.tar.gz`, SHA-256
`ad0197d75916b2e26e8fa6a00951d3f36d4d821af33f714c37792b784ec69a65`:
archive reference only, not downloaded, not the JIT variant, extracted
executable, embedded interpreter or B1 receipt.

## What Runner can observe, and what survives interruption

1. **Progress.** [Provider configuration](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_stream_log.py#L128-L175)
   precedes spawn. `process_spawned` and `run_start` precede any required
   response. [The watcher](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_activity.py#L79-L122)
   reads complete newline-terminated objects from `D/*.jsonl`, defers the
   partial tail, skips malformed JSON/nonobjects and restarts at zero on
   shrink. It [excludes pre-spawn files](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_activity.py#L224-L274)
   and resets on switching to a newer file by mtime. This is a heuristic,
   not writer authentication. [Pi persistence](https://github.com/earendil-works/pi/blob/145f6b3a1f9239e82e587ad60a17290227ae1b55/packages/coding-agent/src/core/session-manager.ts#L1190-L1221)
   can defer file creation until a user or assistant message.
2. **Milestones.** [Fold](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_activity.py#L327-L467)
   session ID, `model_change` selection, user → `first_request`, assistant
   (even `errorMessage`) → `first_response`, `toolCall` → action and
   `toolResult.isError` → error/ok. A summary isn't a paired operation
   receipt. [Poll loop](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L737-L854)
   drains pipes and polls (15 s select interval by default; ready pipes can
   wake sooner). `session_created`, `first_request_started` and
   `first_response_received` may coincide or escape live polling. Journal
   activity/heartbeat and throttled progress aren't wire timestamps.
3. **Wait or stop.** Neither role caller supplies a total timeout. An optional
   monotonic deadline kills Pi. [Watch defaults](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L43-L53)
   and [kill paths](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L858-L1018)
   distinguish stale wall-clock activity after `toolResult` (`model_wait`,
   not every slow first turn) from ordinary idle. Kill at 1,800 s stale
   model wait or optionally after sustained all-idle `/slots` evidence
   (60 s default grace, no URL by default). These are heuristics, not proof
   of provider fault. [Idle recovery](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_idle.py#L25-L145)
   warns at 300 s, snapshots descendants by `/proc` ancestry and start
   ticks, then paces TERM and KILL of surviving targets in further windows.
   Allow confirmation grace and wait for recognized tool deadlines (wait
   cap 3,600 s, escalation counter paused); 12 counted windows exhaust
   recovery and kill Pi. Changed activity resets the stall. Not a wall cap.
4. **Reaping.** [Runner stop](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/runner.py#L348-L400)
   marks interruption. As in the [session finally block](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L1021-L1055),
   [shutdown_child](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_recovery.py#L49-L79)
   targets the direct live child: TERM, default 15 s grace, KILL if needed,
   then wait (no final timeout). Session teardown clears ownership and
   [drains each pipe](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_stream_log.py#L214-L239)
   to EOF or 30 s **silence**, logging `pi_drain_abandoned` on loss. A busy
   writer can extend this. Neither EOF nor reaping proves descendants gone:
   later forks, reparenting, held pipes and SIGKILL bypassing disposal need
   external containment evidence before reuse.
5. **Disposition.** [Final journal refresh and classification](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L1051-L1171)
   use the same baseline on normal loop exit. No first response logs
   `startup_failed` (kill reason, stderr class such as `auth_failure`,
   then missing milestones or raw exit); that log alone doesn't reject
   a zero exit. Idle, swallowed/dead model wait and timeout take precedence
   over exit status.
   A nonzero exit can trigger [429 backoff](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_process.py#L530-L618)
   (not balance stop; persisted run budget, five retries, hint or exponential
   from 30 s capped at 300 s). Otherwise `first_request` makes interruption
   recoverable; a session file alone does not. Zero normally returns stripped
   stdout. Implement-only trusted steering (default enabled, 60 s poll,
   three rounds) can terminate, rewrite the context file and respawn;
   issue closure stops instead. Neither steering, a scheduled
   resume nor the retry counter measures provider requests.

**Credit rule, stricter than the source:** retain every spawn and its own
terminal result. A failed, killed, refused, timed-out or incomplete attempt
cannot inherit credit from earlier text, an acknowledgement, a tool result,
a prior session or a later success. Missing or conflicting ownership, stream,
exit, effect or cleanup evidence withholds verification. A resumed run keeps
its history; count a newly dispatched try after terminal outcome separately.

## Redacted operator observation schema

One protected record per role invocation, with ordered child events, joined
by existing IDs, not path, PID or timestamp alone. For each field retain
`value or unknown`, source/issuer, independent witness, capture UTC, immutable
receipt revision/digest, status (confirmed, missing, disputed) and reason.
Keep competing receipts. Publish **only approved aliases, public pins,
counts and omissions**; withhold raw paths, prompts, arguments, environment,
credentials, identifiers of people/accounts, logs and private fingerprints.

| Group | Required protected bindings |
| --- | --- |
| Scope | Repository and issue IDs, authority/generation, run, attempt, role, round, spawn ordinal, prior/retry link, lease, session, worktree alias, frozen base and expected head, workload and policy revisions. |
| Identity | ORBI source, install and local delta; winning executable key and PATH resolution, shim/symlink chain, actual exec image digest and PID/start identity, interpreter path/version/digest or embedded runtime build evidence, ABI, patches, JIT, artifact and extension digests. Keep managed package, distribution and process distinct. |
| Inputs | Per-key host/repo/default winners and read errors, redacted argv shape, stdin, cwd class, transport, template and two file digests at write/read, attachments, effective discovery/trust, tools, extension permissions, settings, requested vs selected vs serving provider/model/revision and thinking, credential status only. |
| Time and effects | UTC and calibrated monotonic bounds, event source/order/loss, grant, hold, ready, selection, claim or review handoff, spawn, file/session, submission, refusal/first usable response, tool request/result and externally verified effect, terminal state and exit/signal, retry cause, usage and billing basis. |
| Disposition | Stop request, signals, reap, drain/loss, owned descendants and unrelated sentinel before/after, verified release or censor time, commit/tree, PR, verdict and body revision, tested head, CI, review, merge and cleanup receipts. |

No deployment fields filled from this run. Join the [B1 profile](../reference-profiles.md)
only through an independently approved [#375 B2 window](https://github.com/TrebuchetDynamics/bloodorbi/issues/375)
with matched identities at both ends. A later build needs another stratum;
no retroactive repair by host inspection. Missing private receipts stay
unknown even if the public path is reproducible.

## ODO-0002 and the two harness endpoints

Use [#355](https://github.com/TrebuchetDynamics/bloodorbi/issues/355)'s
[historical cuts](../early-cohort.md): first eight through `8c2f3553`, next
two through `415f8129` (2026-12-31 16:08 UTC exclusive). Do not add this
later observation to B0 or reconstruct the root. For future #11 cohorts
freeze `[start, cutoff)` by attempt start, carry-ins separate; censor only
known ongoing work at cutoff. Missing clocks aren't censoring.

[Reported B1 order](../observatory.md#odo-0002-who-could-release-work):
16:08:47 UTC one slot, zero ready; 16:10 board holds and four later empty
polls before release. Separate authorization and holds from label visibility,
complete discovery and dispatch. #17 ready preceded the expanded mandate
reaching the planner. Selection → fresh claim → implementation start was
reported, not independently timed. The [16:31:49 notice](https://github.com/TrebuchetDynamics/bloodorbi/issues/17#issuecomment-8259669655)
is publication, not exec. No excess administrative or scheduler time follows.

**One public example, not a population.** `db800bc5` links #17 to the
[opened PR notice](https://github.com/TrebuchetDynamics/bloodorbi/issues/17#issuecomment-8259826646)
and [one-round pass report](https://github.com/TrebuchetDynamics/bloodorbi/issues/17#issuecomment-8259966500).
[PR #354](https://github.com/TrebuchetDynamics/bloodorbi/pull/354) opened
16:38:39, [CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53001201044/job/164107569065)
finished green 16:39:24 on `a9dad2e5`, merge `332aa605` at 16:44:44 has the
same tree. Count one link per column per role: C = public fact corroborated,
M = missing independent binding, D = conflicting receipts. First and last
columns are shared delivery facts, counted within each row only. Middle five
require role-specific receipts; a report of a review isn't its process exit.

| Role in #17 | Run → PR | Grant → claim or review handoff | Handoff → exec identity | Exec → usable reply | Tool → effect | Child → exit and reap | Head → CI and merge | C / M / D |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Implementation | C | M | M | M | M | M | C | 2 / 5 / 0 |
| Review | C | M | M | M | M | M | C | 2 / 5 / 0 |

- **BO10X-HARNESS-017 (avoidable launches):** require prior knowledge of a
  preventable condition, witnessed starts and independent no-progress
  classification per 100 comparable attempts including failures. Preserve
  required review, useful diagnosis and repair. #355 ODO-0010's reported
  rejection after response is separate: retain the failure, distinguish
  rescheduling from witnessed resubmission. No avoided count here.
- **BO10X-HARNESS-018 (protocol overhead):** pair identical bounded work
  and capture bytes, records, retries and adapter time by direction. Split
  ready→claim, claim→spawn, spawn→submission, submission→first usable reply,
  tool intervals, terminal→reap and later verification. Isolate file I/O,
  polling and serialization from provider/tool time; don't subtract unmatched
  clocks or charge RPC traffic to print. Neither shell commands nor JSONL
  records count HTTP attempts. Both endpoints lack an attributable sample.
  Reconcile grants and discovery in [#53](https://github.com/TrebuchetDynamics/bloodorbi/issues/53),
  event joins in [#419](https://github.com/TrebuchetDynamics/bloodorbi/issues/419)
  and witnessed intervals in #375; otherwise withhold comparison.

## Behavioral checks still owed

[Registry](../../../obcs/registry.blood) and [oracle rules](../../obcs/reference-testing.md)
are not passes. These are proposed bounded controls, not oracle changes.
Use one synthetic good trace and one fault per case, fixed deadline,
disposable scope and independent effect ledger. `ENGINE-*` abbreviates
`OBCS-ENGINE-*` under #405. Compare effects, not Pi's transport names.

| ID and intended effect | Actor, current site and observation | Mismatch → corrective test |
| --- | --- | --- |
| G1 · launch intended role | Runner `build_pi_command` → `Popen`, role flags and PID | Config isn't exec → [#57](https://github.com/TrebuchetDynamics/bloodorbi/issues/57) vary review model only; refuse missing CLI or wrong runtime. |
| G2 · preserve stream integrity | Runner `SessionWatcher` and pipes, phase and tool summary | Skipped or partial rows → #57 split UTF-8, corrupt then truncate; mark loss, never infer completion. |
| G3 · bound session lifetime | Runner idle tracker, model wait, `shutdown_child` | Child reap isn't containment → [#58](https://github.com/TrebuchetDynamics/bloodorbi/issues/58) compare slow tool with hung turn; require owned tree empty by deadline. |
| G4 · enforce models, tools and context | Runner catalog and Pi loader, declared images and discovered tools | Flags aren't authority → #58 inject forbidden tool and image canary; witness denial and actual input. |
| ENGINE-STARTUP · usable authenticated start | Runner `first_response` from assistant | Refusal also sets flag → #57 contrast valid turn, pre-submit expiry, post-submit refusal and identical tool text. |
| ENGINE-PROMPT · exact authorized material | Runner files → Pi `processFileArguments` and system loader | Literal path or lost tail → #419 check first/last canaries in oversized UTF-8 inputs and remove one file. |
| ENGINE-SESSION · current attempt only | Runner baseline and final refresh, review re-freeze | mtime or old pass can mislead → #419 switch file, inject foreign event and change head; reject reuse. |
| ENGINE-CANCELLATION · stop effects safely | Runner steering/stop and print disposal | Held pipe or escaped worker → #58 force TERM-resistant child and late write; bound drain, preserve unrelated sentinel, prohibit reuse until release. |
| ENGINE-PROVENANCE · attribute result | Operator joins exec, session, tested head and merge | Same package version, changed interpreter → #375 withhold identity and performance credit; never borrow a receipt across arms. |

## Reproduce without starting an engine

Directed pin review, no discovery or candidate execution. For each GitHub
`OWNER/REPO/blob/SHA/PATH` above, strip the line fragment and check the
linked lines against the corresponding raw text. From the repository root:

```sh
timeout 15 curl -fsS --max-time 12 --max-filesize 500000 \
  "https://raw.githubusercontent.com/$OWNER/$REPO/$SHA/$PATH_IN_REPO"
timeout 15 git ls-remote --tags https://github.com/opensec-git/Pi-Bolt.git 'refs/tags/pi-bolt-v1.7.3*'
timeout 15 gh release view pi-bolt-v1.7.3 -R opensec-git/Pi-Bolt --json assets --jq '.assets[] | select(.name == "pi-bolt-linux-x64.tar.gz") | [.apiUrl,.digest]'
```

53 pinned text reads; four tree requests (recursive Bolt inventory hit the
4 MB limit; root and targeted files sufficed). Three release REST lookups
included a 404 for `v1.7.3` before identifying the prefixed tag. For CLI
reproduction select by name: `gh` returns a node ID, not the numeric asset ID.
The review stopped at both callers, their terminal paths and the comparison
sites above, not an exhaustive inventory. No private input requested.

Local result: 57/57 pinned source links matched retrieved text and line
bounds, 9/9 local links resolved. Both role rows and 12/12 synthetic vectors
(two positive, ten negative) evaluated as expected. Zero engine trials;
G1–G4 have no independently executable case pack at this base. Neither
links, native suite infrastructure nor fixture checks establish conformance
or speed.

After [bootstrap](../../verification.md), run from the checkout root.
Shell only copies the page and extracts the Blood block for the native check.
Exit 0 requires both unique role rows and all six vectors
per row. Exit 1 means row shape/configuration mismatch, 2 evidence mismatch,
3 missing role. Restore from the pin, not by weakening the expected values.

```sh
set -eu
mkdir -p .orbi
trial=$(mktemp -d .orbi/roles.XXXXXX)
trap 'rm -rf "$trial"' EXIT
cp docs/research/beqp/predecessor.md "$trial/page.md"
sed -n '/^```blood$/,/^```$/ { /^```/!p; }' "$trial/page.md" > "$trial/roles.blood"
BLOOD_JOBS=1 timeout 60 scripts/blood run --offline "$trial/roles.blood" -- "$trial/page.md"
```

This narrow control assumes all other bindings good. `node-A` is a synthetic
matched interpreter receipt, not a version. For each row keep the positive
effect while changing one or more inputs in memory: remove the interpreter,
substitute RPC for print/file, attach a prior success to exit 1, kill after a
current success, or replay stale success even with exit 0. Only the intact
fixture gets credit. The RPC substitution is wrong **for these call sites**.

```blood
namespace bloodorbi.research

priv fn credit(runtime: str, input: str, effect: str, required: str,
               event: str, exit: str) -> str {
    if runtime != "node-A" { return "identity missing" }
    if input != "`--print @task-context.md`" { return "wrong transport" }
    if exit != "0" || event != "current" || effect != required { return "not complete" }
    return "supported fixture"
}

pub fn main() -> u8 fails { std.sys.IoError, std.Malformed } {
    provide { std.sys.Host } {
        let doc = std.sys.Fs.read_text(std.os.args()[0])?
        let seen = [false, false]
        for line in doc.lines() {
            if !line.starts_with("| implement |") && !line.starts_with("| review |") { continue }
            let row = line.split(" | ")
            let review = row[0] == "| review"
            let i: u64 = if review { 1 } else { 0 }
            let caller = if review { "`run_review`" } else { "`run_pi`" }
            let keys = if review { "`review_pi_*` then `pi_*`" } else { "`pi_*`" }
            let required = if review { "pass on re-frozen head |" } else { "clean commit and verified PR |" }
            if seen[i] || row.len() != 6 || row[1] != caller || row[2] != keys ||
               row[3] != "`pi_executable` else `pi`" { return 1 }
            seen[i] = true
            let input = row[4]
            let effect = row[5]
            if credit("node-A", input, effect, required, "current", "0") != "supported fixture" ||
               credit("", input, effect, required, "current", "0") != "identity missing" ||
               credit("node-A", "rpc prompt", effect, required, "current", "0") != "wrong transport" ||
               credit("node-A", input, effect, required, "prior", "1") != "not complete" ||
               credit("node-A", input, effect, required, "current", "killed") != "not complete" ||
               credit("node-A", input, effect, required, "prior", "0") != "not complete" { return 2 }
        }
        if !seen[0] || !seen[1] { return 3 }
        return 0
    }
}
```
