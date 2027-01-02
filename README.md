# BloodOrbi

BloodOrbi is a planned successor to ORBI, written in Blood, a language that
compiles to native code. The goal is to take an approved GitHub issue through
implementation, testing and independent review to a verified merge.

**The CLI reports its version and checks local prerequisites.** It doesn't
run agents or replace ORBI.

## Build and run locally

Use a clean, writable, executable checkout on **Linux x86-64-v3 with glibc
2.27+**. Ubuntu 24.04 is the CI environment. Start with the
[toolchain prerequisites](docs/toolchain.md) (including Git, HTTPS curl and
GNU tar), then add `binutils`, `lld`, `file`, `diffutils` and `strace` with
permission to trace your own children. No system Blood, credentials or display
are needed.

From the repository root, run each command only if the previous one succeeds:

```sh
timeout 240 scripts/bootstrap
timeout 300 scripts/verify
timeout 10 build/bloodorbi version
```

Bootstrap downloads and verifies [Blood 0.0.28](blood.pin) in `.tools/` on
first use. Verification works offline: it checks and lints the package, runs
48 native tests, builds `build/bloodorbi` and checks the CLI. Look for
`Native CLI smoke passed`. The last command exits 0 and prints:

```text
bloodorbi 0.1.0-dev
```

`--version` prints the same line. With no arguments the CLI prints the
original usage line and does nothing else. Unknown commands print an error
on stderr and exit 2.

### Command reference

Run `build/bloodorbi doctor` to check the platform and look for Git without
running it. Use `version --json`, `--version --json` or `doctor --json` for
one JSON document on stdout, including on error. For example, without Git:

```json
{"schema_version":1,"command":"doctor","status":"blocked","code":3,"reason":"Install Git on PATH","checks":[{"name":"platform","code":0,"reason":"Linux x86-64"},{"name":"git","code":3,"reason":"Install Git on PATH"}]}
```

Read `code` (also the process exit) and `status`, not the display text in
`reason`. Each check has a name, code and safe reason. Reject other schema
versions. An invalid command or option gives `2 usage` before any checks;
use exactly one trailing `--json`, with no value. A misplaced, repeated or
`--json=...` option still selects machine error output. Human errors go to
stderr only.

- `0 ok`: request fulfilled. Version reports `bloodorbi 0.1.0-dev` as its reason.
- `1 failed`: check directory access and Git execute permissions.
- `3 blocked`: install Git or put its directory on `PATH`, then rerun doctor.
- `4 unsupported`: use a supported host and a regular Git executable.

Doctor keeps all findings; failed takes precedence over blocked, then
unsupported. It checks Linux and x86-64 architecture, not CPU extensions or
libc versions: the build prerequisites above still apply. It checks `git`
metadata in absolute `PATH` directories only (regular file with an execute
bit), not effective permissions, identity, contents or version. No provider,
network, worker, prompt or state change is needed.

To verify a specific revision, follow the
[clean verification sequence](docs/verification.md#clean-run),
including the offline toolchain smoke test and clean Git status before and after.

### If the build stops

- **Unsupported platform:** `Unsupported host` stops bootstrap. Even on x86-64,
  the compiler probe can fail. Check execute permissions, CPU and glibc; use a
  supported host rather than substituting a different compiler.
- **Missing compiler:** if verification reports `Blood: Run scripts/bootstrap first`,
  run bootstrap from the root with HTTPS access to GitHub releases, then retry.
  On a checksum mismatch, stop and [check the pin and download](docs/toolchain.md#failures-and-rollback).
- **Wrong linker:** bootstrap reports a missing `ld.lld` or warns about a
  non-LLVM linker. Verification stops at the linker check (`Need LLVM LLD`
  for a GNU alias). Install LLVM LLD and put it first on `PATH`. Check that
  `ld.lld --version` reports LLD, not GNU ld, then retry verification.

## What remains planned

**Engine selection remains open.** OpenCode is one candidate, not a default.
No engine, model or desktop driver is integrated or needed for this build.
The [proposed architecture](docs/architecture/README.md) keeps scheduling,
checks and publication in native Blood. Only BloodDive would observe or act
on an isolated desktop, with separate authorization. `status`, `config`,
`explain` and `plan` are not available.

The separate OBCS package checks specifications and synthetic records, not
live engines. See the [selection decision and evidence limits](docs/decisions/engine.md)
before interpreting a successful build.

**Generation Zero:** only the current owner may dispatch work, and existing
ORBI alone delivers tracked changes. BloodOrbi is not self-hosting. A rehearsal
cannot transfer control. Both independent Escape Velocity qualification and
explicit operator authorization are still required. See the
[worker instructions](AGENTS.md).

## First build evidence

[PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80) delivered the
native version command. [CI on `4e6dea3`](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490)
passed; the [review and merge record](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631)
identifies merge `e29927a`. This evidence covers that revision only. Before
admitting dependent work, the owner must [reconcile the delivery evidence](docs/research/construction.md#reconcile-before-credit):
require independent green checks and review on the same final head and confirm
the merged content matches. A closed issue or a pass on an earlier head isn't enough.
