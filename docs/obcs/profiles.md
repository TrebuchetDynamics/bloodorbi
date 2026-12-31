# Which ORBI did we measure?

**Keep separate upstream and release references.** Both clean source installs
and the public wheel print `orbi 0.7.95`. Even byte-identical help cannot
identify a checkout, let alone an authorized deployment. Use these profiles
for public CLI characterization only. **No-go for deployment equivalence,
configuration conformance or promotion** on this evidence.

Generation Zero · existing ORBI · [#30](https://github.com/TrebuchetDynamics/bloodorbi/issues/30)
· run/attempt `45b1ba3f` · model/cost unknown · frozen base
`2323f213fe211b9f8789c1fa7ac4b519120f0147` · [measured recipe](https://github.com/TrebuchetDynamics/bloodorbi/blob/f7a2a9bf0e02f8c074e59d9f1be2a5b6b47f5c4b/docs/obcs/profiles.sh).

## Public inputs and identity

- **Upstream / editable** — [5e8cdcce4b0e2a71c71fc42e68409818750136db](https://github.com/orbi-build/orbi/tree/5e8cdcce4b0e2a71c71fc42e68409818750136db),
  tree `c3223d5fb8ef4ad0c67e5307422b71a0e1b6bf2f`.
- **Release / editable** — [d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66](https://github.com/orbi-build/orbi/tree/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66),
  tree `8c951cc12859505d7cd2184de21bb9d9fb085b77`.
- **Release / wheel** — [PyPI orbi-cli 0.7.95](https://pypi.org/pypi/orbi-cli/0.7.95/json),
  `orbi_cli-0.7.95-py3-none-any.whl` (930914 bytes), SHA-256
  `bbb4c5c897d57714e034d668a8d6daf2830ba7dea36032a6fd3f281f8c232252`.
  The published digest matched. All 210 files under `orbi/` matched both
  `src/orbi` directories recursively. This verifies payload agreement, not
  publisher attestation or a unique build commit.

Use the **recipe SHA-256 + input above + fixture SHA-256** as the comparison
key, recording the flag separately. The [offline check](profiles.sh) prints
its digest (`ebd67bd9be46f17b8bca9e6c1c83830afc27f764ed7f64f1a8be4154b032eb9a`)
and pins each commit's Git tar SHA-256, both wheels, uv, interpreter and
libpython, fixtures and expected output. Changing even one pin makes a new
comparison; never pool old results under it. Only install verified archives,
not the mutable worktree. Require a clean detached checkout even for the
source comparison. Missing inputs block reproduction; don't substitute an
alias, local edit, system Python or online resolution.

**Operator overlay: unavailable.** Require separate operator authorization
bound to actual deployed bytes, revision, known patches, effective settings
and runtime before describing a deployment. **Corrected expectations:
unavailable.** Keep any independently reviewed correction keyed to the
original observation and decision; do not rewrite it or infer a correction
from agreement. Neither missing layer means an empty overlay.

## Results and limits

One paired experiment with a clean repeat for each install form. **Six
installs, 24 calls**, all exit 0, stderr empty on the CLI, identical stdout
per flag (SHA-256 of raw bytes, including final newline):

- `--version`: `orbi 0.7.95`, `e4399db660e497e22a1409c0f5b1e0b75d1478ca80df836c994bc88fde00ca66`.
- `--help`: `1b34f65770177515c9311319538ddaf119cb15d2b253b556514f5d95c19b8be4`.

Each call had an empty home, a new Git repo on `main` with only synthetic
origin `https://example.invalid/synthetic/fixture.git`, and one of:

- Default: no config file or selector; fixture `924a020f5d0cb27fb5359c5d77177195ab7bf266be6247d7360b33ab96d4a308`.
- Override: `ORBI_CONFIG=probe.toml`, `human_review_gate = true` plus LF;
  fixture `80f816c98fba32fd888575ee28594e714b053ed986c9f60830ce79c574e767ee`.

No persistent changes to either fixture after each call or installation
after each quartet. Compared sorted GNU tar bytes including hidden files,
normalizing owner, group and mtime; not transient writes or a system audit.
Install itself creates the tool environment and launcher; editable installs
also have extracted source and build metadata. Probe homes and installations
were removed. No observed socket creation or connection attempts.

**Why no difference?** Comparing the two trees (`diff -qr --exclude=.git`
on the checkouts, exit 1) found only README and release documentation/index
changes. Both have `src/orbi` tree `1f32b65ec92ca7fe6d45fe9050496851a508bdc8`.
The [parser](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/cli_parser.py#L18-L33)
uses `--config` over `ORBI_CONFIG` over `orbi.toml`, but these two flags
[exit during parsing](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/cli.py#L189-L213),
before command configuration or dispatch. **Never invoke bare `orbi`**:
that can run a worker tick. This explains why changing the input didn't
exercise B3. [Host defaults](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/config.py#L160-L189)
include concurrency 1, human review gate off and English messages. At claim,
[repository policy](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/repo_config.py#L2-L24)
(default `.github/orbi.toml` on the default branch) overrides allowed host
keys individually; omissions inherit and host-only keys block the claim.
These are source readings, not exercised precedence, review or provider paths.

## Reproduce from the worktree root

Use disposable credential-free Linux x86-64, no inherited sockets, Git 2.43.0,
GNU tar 1.35, coreutils 9.4, unzip 6.0, strace 6.8, curl and jq. Pre-stage
uv 0.11.3 and its CPython 3.14.7 GNU x86-64 installation. Both sources
[require](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/pyproject.toml#L39-L66)
Python ≥3.14, setuptools ≥77 for building (here **80.9.0**) and **no**
third-party runtime dependencies. The shell only stages/checks external
files and processes, not product logic or an OBCS evaluator.

**Acquisition only** (once per input; no execution of downloaded code):

```sh
set -eu
umask 077
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
u=5e8cdcce4b0e2a71c71fc42e68409818750136db
r=d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66
mkdir -p .orbi
mkdir .orbi/public .orbi/public/wheels
(
  cd .orbi/public
  for rev in "$u" "$r"; do
    git init -q "$rev"
    (ulimit -f 65536; timeout 60 git -C "$rev" fetch --no-tags --depth=1 https://github.com/orbi-build/orbi "$rev")
    timeout 15 git -C "$rev" checkout -q --detach FETCH_HEAD
    git -C "$rev" log -1 --format='%H %T'
  done
  for path in orbi-cli/0.7.95 setuptools/80.9.0; do
    meta=${path%/*}.json
    timeout 20 curl -q -fsS --max-filesize 524288 "https://pypi.org/pypi/$path/json" -o "$meta"
    url=$(jq -er '.urls[]|select(.packagetype=="bdist_wheel" and .yanked==false)|.url' "$meta")
    case $url in https://files.pythonhosted.org/packages/*) ;; *) exit 1;; esac
    timeout 30 curl -q -fsS --max-filesize 2097152 "$url" -o "wheels/${url##*/}"
  done
)
```

**Offline only** from here. The launcher clears the environment, disables
index, cache, config discovery and Python downloads and follows children
with socket/connect/bind/listen/accept/accept4 denied (`EPERM`). No network
namespace was available here (`unshare -n true`: exit 1, operation not
permitted). The first installer trial denying all `%network` exited 101:
uv needs a local Unix socketpair for signals. Allowing that pair while
blocking external sockets fixed setup; this is not hostile-code containment.

```sh
uv=$(command -v uv)
py=$(timeout 5 uv --offline --no-config --no-python-downloads python find 3.14)
py=$(realpath "$py")
probe() { timeout 180 env -i PATH=/usr/bin:/bin sh docs/obcs/profiles.sh "$1" "$uv" "$2"; }
probe .orbi/public "$py"
```

Expect `Public version, help and state matched`, exit 0. Negative controls
on these **disposable inputs only** (each probe below exited 1 before install):

```sh
reject() {
  rc=0
  probe "$1" "$2" >.orbi/refusal.log 2>&1 || rc=$?
  test "$rc" = 1
  grep -F "$3" .orbi/refusal.log
}
reject .orbi/public /missing 'FAILED open or read'
repo=.orbi/public/$u
bad=$(mktemp -d "$PWD/.orbi/mismatch.XXXXXX")
ln -s "$PWD/.orbi/public/$r" "$bad/$u"
ln -s "$PWD/.orbi/public/wheels" "$bad/wheels"
reject "$bad" "$py" "Expected clean detached checkout: $u"
rm -rf "$bad"
timeout 5 git -C "$repo" switch -q -c mutable
reject .orbi/public "$py" "Expected clean detached checkout: $u"
timeout 5 git -C "$repo" checkout -q --detach "$u"
touch "$repo/unprovided.patch"
reject .orbi/public "$py" "Expected clean detached checkout: $u"
rm "$repo/unprovided.patch"
printf 'README.md export-ignore\n' >"$repo/.git/info/attributes"
reject .orbi/public "$py" "$u.tar: FAILED"
rm "$repo/.git/info/attributes"
```

Missing Python: `FAILED open or read`. Branch, unknown file or supplying
`$r` at `$u` (tested via a temporary symlink): `Expected clean detached
checkout`. Changing archive contents without changing HEAD: `<sha>.tar:
FAILED`. Stop and restore the exact pinned input, not the checksum.
Withhold the wheel to verify **no network fallback**:

```sh
(
  home=$(mktemp -d "$PWD/.orbi/empty.XXXXXX")
  trap 'rm -rf "$home"' EXIT
  calls=socket,connect,bind,listen,accept,accept4
  rc=0
  timeout 10 env -i HOME="$home" TMPDIR="$home" PATH=/usr/bin:/bin \
    strace -f -qq -e signal=none -e trace="$calls" -e inject="$calls":error=EPERM -o "$home/net" \
    "$uv" tool install --offline --no-config --no-cache --no-index --no-python-downloads \
    --python "$py" orbi-cli==0.7.95 || rc=$?
  test "$rc" = 1
  test -f "$home/net"
  test ! -s "$home/net"
)
rm -rf .orbi/public
```

Observed `index lookups were disabled`, exit 1, empty socket trace. Missing
tools, tracer failure or timeout are infrastructure blocks, not observations.

## Admission

P2 / B3 **EXTENDED** proposal. The [review gate](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_merge.py#L489-L545)
is not a protected successor campaign. Keep suite, thresholds, evidence and
promoted bytes under the [independent evaluator](reference-testing.md),
outside candidate writes. Any oracle change needs its own reviewed decision.

Verified #5 [review](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
[green job](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
on `4e6dea333b39bea7654d7b335fc2a646565405dd` and [#80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80)
merge `e29927a9f406f00952830ddcc90210de0c01b4cd` in base ancestry. No revert
or native input change; CI added `timeout 240 sh compat/data.sh` only.
For #30 require the [clean run](../verification.md#clean-run), that extra
check, focused results and `git diff --check`. Join `45b1ba3f` to the Runner
PR, actual tested head, successful head-bound CI, independent review and
confirmed merge. Revalidate changed heads and check for later reverts before
use. Hold dependents until those receipts agree; closure grants no authority.
