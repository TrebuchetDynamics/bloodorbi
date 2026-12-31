# Repository-local Blood

Use Linux x86-64 with an [x86-64-v3 CPU and glibc 2.27+](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/skills/blood/SKILL.md#install). Other architectures, musl, macOS and Windows are unsupported. Use a writable, executable checkout, `/bin/sh`, Git, curl with HTTPS and CA certificates, GNU tar, gzip, coreutils, findutils, awk, grep and sed (as on Ubuntu 24.04). Allow about 1 GiB free including the smoke test. No system Blood or GitHub login is needed.

For autonomous deliveries, use the [retained-work admission budget](research/storage.md#how-much-space-must-survive-a-retained-delivery)
in addition to these installation prerequisites. A successful bootstrap does
not establish room for verification, evidence or recovery.

From the repository root:

```sh
sh -n scripts/bootstrap
sh -n scripts/blood
scripts/bootstrap
scripts/blood --version
scripts/blood --help
```

The first bootstrap downloads one 149,681,457-byte archive over HTTPS (180-second limit). It checks SHA-256 before listing or extracting, permits only safe regular files and directories, and verifies the extracted files and version in private staging before renaming into `.tools/<archive-sha256>/`. The archive stays there for offline testing. Bootstrap rechecks an existing cache without downloading. The launcher checks the installed files on every call, disables automatic toolchain selection and uses the local executable, never `blood` on `PATH`. It gives Blood a local home and cache, ignoring inherited Blood store and cache paths. Use `build/` for generated output. Neither directory is tracked.

## Identity

[Release v0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28) targets [c3b7430d145ebedb7248e0b92a86780d14c8c211](https://github.com/anomalyco/blood/tree/c3b7430d145ebedb7248e0b92a86780d14c8c211). The compiler reports its own build and store identifiers; they are not a mapping to the tag commit.

```text
blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)
988ce52183d0709b86602a9cc49d8a83282b25a636c196c384806868568cba10  blood
```

The first line is `--version`; bootstrap also prints the second (executable SHA-256), the result of `command -v blood` without running that candidate, and the paths and versions of `ld` and `ld.lld`, or `not found`. `--help` starts with `usage: blood [options] <verb> [args]`.

[`blood.pin`](../blood.pin) is data, not a shell script. Its four lines are: tag and Git commit; archive SHA-256, byte limit and asset name; installed tree SHA-256; exact version output. The tree digest covers the compiler, `blood-dev`, adjacent `std-store` and all other shipped files. To reproduce it from `install/`:

```sh
find . -type f -exec sha256sum {} + | LC_ALL=C sort | sha256sum
```

## Repeat offline

```sh
scripts/bootstrap
scripts/smoke
git status --porcelain
```

The smoke test replays the archive through a disposable checkout with a fake `curl`, competing `blood` and misleading `ld.lld`. It checks rejected hosts, symlinks, partial and changed downloads, traversal, damaged cache and offline reuse. Expect `Offline toolchain smoke passed` and no status output on a clean checkout. No application is built or linked.

## Failures and rollback

- `Unsupported host`, a failed compiler probe or an illegal instruction: check that the checkout permits execution and use a supported Linux x86-64-v3 machine. Do not substitute another asset.
- `Run scripts/bootstrap first`, HTTP error or timeout: check HTTPS access to GitHub release downloads and rerun bootstrap. A failed download is not published.
- `Unsafe archive`, SHA-256 mismatch, missing files or unexpected version: stop and check the release and pin. Never accept a new digest from a failed download. For local damage, move aside only the affected `.tools/<archive-sha256>/` and bootstrap again. If a symlink is reported, inspect and remove the link, not its target.
- `ld.lld is not LLVM LLD`: check `command -v ld.lld` and `ld.lld --version`. A linker named `ld.lld` can actually be GNU ld. Before linking, use a command environment with genuine LLVM LLD ahead of the alias. Bootstrap only diagnoses this; it does not change `PATH` or install a linker.
- To roll back, set `GOOD` to a reviewed known-good Git revision, run `git restore --source="$GOOD" -- blood.pin`, then repeat setup and the offline check. A different archive digest selects a separate directory. Do not run an upstream installer or self-update the local copy.
