# Replay a BEQP arm without running it

Generation Zero · #417 · existing ORBI only. The independent [Blood
validator](../../obcs/manifest.blood) checks identity, **not** compatibility,
permission or a score. `obcs replay SHA256` compares two observations of one
assignment. It does not call an engine, resolve a tag, contact a broker, accept
a seal from the subject or authorize a trial.

## Intake before installation

1. The evaluator freezes one plan per arm and assignment outside candidate and
   installer writes. A **named independent reviewer** checks public origins,
   immutable package/artifact pins, dependency set (including transitive and
   helper inputs), licenses and supply-chain assessment. Retain the decision,
   reviewer and exact approved bundle digest with that plan. Approval of a
   different arm, self-review, missing approval or unresolved risk: stop.
2. Only the authorized predecessor (`existing-orbi`) may stage that approved
   inert bundle. Verify its digest before staging, then recheck the staged
   bytes. No extraction, install hooks, network fallback or additional files.
   Use a separate read-only store outside the installer. Bind the plan,
   reviewer, dependency digest and stager to a retained intake receipt.
   The local exercise uses **one harmless text file**, not a package. Private
   directory modes do not protect against the owner or a concurrent writer.
3. The evaluator independently verifies the installation and observed binary,
   rechecks custody and obtains the authorized profile and grant for the exact
   resolution. Preserve the plan; attach new records. Freeze the prior bytes
   and SHA-256 independently before collecting the replay. Retain originals
   outside the subject's control. No staging service or approval is assumed.

## Identity contract

Follow [#23](../decisions/evidence.md): at most 16,384 bytes per input before
strict derived JSON decoding; exact `std.json.encode` UTF-8, no final LF.
No normalization, alternate escapes, duplicate/unknown fields, repairs or
reordering **on wire**. Logical `Fact` input must contain each name in the
example exactly once; normalize to the fixed `ARM_FIELDS` order **before**
encoding. IDs remain strings. Use public tokens (1–64 ASCII letters, digits,
`_` or `-`), never paths, credentials or raw provider data.

- **Planned** = SHA-256 of `plan` (`beqp-arm-v1`). `upstream` is owner/repo,
  `commit` full lowercase Git SHA-1, `build_ns` canonical signed UTC epoch ns.
  Repo and tag can include dots. Tag can instead be `inapplicable:untagged`
  or `unavailable:not-published`. Keep channel, tag, engine label and install
  method separate from immutable pins. `series` distinguishes `upstream-pi`
  (`earendil-works/pi`), `pi-bolt`, `deployed-harness`, `workstation` and
  `challenger` (including differently named engines). Never pool them.
  `mode` is `offline` or `live`, `cache` cold or warm; `grant` is an opaque
  reference or `unavailable:not-granted`. A missing grant blocks even offline.
- Digest fields are lowercase SHA-256 of the exact pinned bytes or external
  revision records. `package` and `artifact` identify the per-arm package and
  distribution, not the installed binary. Include the local patch, compiler
  and options, dependency bundle, runtime/helpers, plugins, adapter and effective
  configuration. Bind OS image, hardware, isolation, cache policy, provider,
  immutable model revision, settings, task compiler, tools and instructions.
  `profile` pins the [common profile](../research/beqp/profile.md); `design`
  pins its population, assignments, seeds, roles, exclusions, schedule and
  stopping rules. Bind both limit annexes, policy, fixture, task bank, workload,
  benchmark, OBCS scenarios, BO10X registry, price book and evaluator separately.
- `history` pins the **entire** [#357 register](../research/reference-profiles.md)
  at `d6a9fc4`, including all 24 fields and unresolved OpenCode slot 11. No
  later measurement can fill that gap. No OpenCode install is required.
  `baseline` is a separate public #368 reference envelope: `bo10x-368-v1:`
  plus the accepted baseline SHA-256 when available, otherwise
  `unavailable:not-published`. It neither imports that schema nor validates
  the target. This is not the BO10X registry pin.
- **Resolved** = SHA-256 of canonical `{plan,binary,intake}` after installation.
  Before that both additional fields must read `unavailable:pending-install`;
  this snapshot has a replay pin but no resolved identity. `binary` is the
  executable SHA-256. `intake` is SHA-256 of canonical
  `{planned,reviewer,dependencies,stager}` in that order. Hashes bind records,
  not authority. Replay checks consistency only. The [synthetic evaluator
  tests](../../obcs/manifest_tests.blood) separately supply a retained `Intake`
  from the independent review and predecessor, check it against the plan and
  bundle, and require a `TrialGrant` for exact resolved bytes, profile and
  grant ID. A fresh grant cannot substitute for a missing or stale intake.
  Live use remains blocked.
- **Sealed** = SHA-256 of the separate independent witness record
  `{resolved,campaign,witness}`. For formal comparison require that sealed
  key: the evaluator selects `Formal` when binding receipts and rejects even
  a matching standalone receipt without a seal. A real seal also needs
  #9's protected channel and independent authority; neither exists here.
  Initial `previous` is `inapplicable:initial`. For approved corrections retain
  the old sealed key and results, pin it as `previous`, use a different campaign
  ID, obtain fresh approval and reseal. Never rewrite an observation.
- Bind every ODO and BO10X-HARNESS receipt by full manifest digest **and**
  assignment, then run, attempt, finding and evidence digest. `blocked` (no
  authority/infrastructure), `unsupported` (capability absent), `incomplete`
  (evidence gap) and `failed` (observed violation) are separate findings;
  preserve simultaneous causes as separate receipts. An investigation may
  establish failure. No pass or conformance is inferred from identity or gaps.

## Offline replay

After [verification](../verification.md), in a stable private 0700 directory
with `umask 077`, use independent single-link regular files `frozen-v1.json`
and `observed-v1.json`. Supply the trusted SHA-256 of the frozen snapshot,
not a digest computed from the observation. Resolved arms also require
`store-v1/` (0500), containing only `public.bin` (0400, 1–16,384 bytes).

`timeout 5 /path/to/build/obcs replay SHA256` exits 0 for exact replay and
reports planned and, if installed, resolved identity, plus any missing binary
or grant. **No trial authority**, even on exit 0. Exit 2 rejects invalid or
changed input; e.g. `Rejected BEQP case=unknown field=changed: architecture upstream`.
Only field names, never either value, are reported. Restore the independent
inputs or start a new approved campaign; do not update the pin to fit a change.

`timeout 300 sh scripts/verify-obcs` exercises this vector under two locales,
then checks drift, redaction and store substitution. The text `approved inert
dependencies` stands in for the approved bundle and other synthetic digest
inputs. The offline trial checks the bytes `synthetic executable` against the
binary pin. Neither is installed or run. Expected frozen SHA-256:
`69c5d71ddd43c9a4ddd6823b1f8163f58e58b7142116f1bcdf5bec40e6d7a54d`.

<details><summary>Exact synthetic record (one line, omit final LF)</summary>

```json
{"plan":{"schema":"beqp-arm-v1","fields":[{"name":"adapter","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"architecture","value":"x86_64"},{"name":"artifact","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"assessment","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"assignment","value":"task-7"},{"name":"baseline","value":"unavailable:not-published"},{"name":"benchmark","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"bo10x","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"build_ns","value":"9007199254740993"},{"name":"cache","value":"cold"},{"name":"cache_policy","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"campaign","value":"first"},{"name":"campaign_limits","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"channel","value":"release"},{"name":"commit","value":"c3b7430d145ebedb7248e0b92a86780d14c8c211"},{"name":"compiler","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"configuration","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"dependencies","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"design","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"engine","value":"another-engine"},{"name":"evaluator","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"fixture","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"grant","value":"fixture-grant"},{"name":"hardware","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"helpers","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"history","value":"fcf8342d0cdba1cfdc9501b1abc8c0456e0f2aded7e219a9eef1981b5e414ffe"},{"name":"host_limits","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"install","value":"archive"},{"name":"instructions","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"isolation","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"mode","value":"offline"},{"name":"model","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"model_settings","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"obcs","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"options","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"os","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"package","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"patch","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"plugin","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"policy","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"previous","value":"inapplicable:initial"},{"name":"price_book","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"profile","value":"1b4c8f40f5cd6733ec28e49a5da2bcffc77abf2b95520783e60134aa1d61ff4e"},{"name":"provider","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"reviewer","value":"fixture-reviewer"},{"name":"runtime","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"series","value":"challenger"},{"name":"source","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"tag","value":"v1.0"},{"name":"task_bank","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"task_compiler","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"tools","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"},{"name":"upstream","value":"example/another-engine"},{"name":"workload","value":"6e4f6f0233ad43ec416c7de9b566a36c2a7e815cae5546bb24015fcbeffca774"}]},"binary":"eb4ffe43c9edcf310dc3513998df4fa1700fc6570c6c46e32dd3af9e028fe720","intake":"88503088a65a9812723404b548cf6ae20cc43b4b452454ab0802753bf5bc71d9"}
```

</details>
