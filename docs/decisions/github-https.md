# GitHub HTTPS: no transport qualified

**Generation Zero · existing ORBI · 2027-01-01 UTC.** Keep the GitHub peer
and dependent scheduling work on hold until respecified. Prefer one bounded
`gh api` process per authorized REST read **for the next guarded trial**, not
for deployment. It needs no new client implementation, but a process limit
is not a request limit. No fallback. No change to the application or oracle.

[#26](https://github.com/TrebuchetDynamics/bloodorbi/issues/26) · run/attempt
`ce2317e6` · model/cost unknown · initial base
`ddb7803877fd52cffc94d97f9eeaf715f2109eaf` · integrated review base
`1343436128f0e907d583719538664b24f4a199e2` · [delivery #532 and review](https://github.com/TrebuchetDynamics/bloodorbi/pull/532)
· [head checks](https://github.com/TrebuchetDynamics/bloodorbi/pull/532/checks).
Match the checkout SHA in the smoke log to the reviewed PR head.

**Missing infrastructure:** the base [workload gate](isolation.md) requires
an independently owned disposable guard, including rescue after supervisor
loss, private loopback and witnessed denial of outside access. None supplied.
No fixture setup, clients, listeners, credentials, TLS handshakes or HTTP
attempts for any alternative. No canary result, cancellation timing or cleanup
witness. This is not a certificate failure or permission to try host loopback.
The following narrower results are reproducible without a workload launch.

## One evidence pass per alternative

- **GitHub CLI 2.104.0**, Go 1.27.4, binary SHA-256
  `fca7ac8a8386e3ad65c9a96a96cbf272d1dcc4f76de174dae91d54e50729e240`.
  [Command source](https://github.com/cli/cli/blob/3d5a9e355a837f2f5ee78d7484c118cc1342ad1a/pkg/cmd/api/api.go#L397-L469)
  and [go-gh v2.17.0](https://github.com/cli/go-gh/blob/6058590e56396892ea9e86349491d20f3180e97c/pkg/api/http_client.go#L54-L128)
  use Go's default transport in a clean configuration. Expect chain and name
  verification, **not tested**. No CLI switch to forbid redirects or impose
  an end-to-end byte/time cap. The [auth wrapper](https://github.com/cli/cli/blob/3d5a9e355a837f2f5ee78d7484c118cc1342ad1a/api/http_client.go#L227-L290)
  checks a changed hostname before adding a token, not scheme and port.
  This does not prove a leak or safe forwarding. Even without `--paginate`,
  a final response cannot account for hidden hops. Require independent
  origin enforcement and per-attempt observation or reject this route.
- **CLI output is not an envelope.** With `--include`, no color, no TTY,
  [response processing](https://github.com/cli/cli/blob/3d5a9e355a837f2f5ee78d7484c118cc1342ad1a/pkg/cmd/api/api.go#L479-L567)
  emits status and headers before the body, treats 304 as an error and can
  copy a 200 body without validating JSON. [Duplicate fields are joined;
  JSON errors and GraphQL can buffer before output](https://github.com/cli/cli/blob/3d5a9e355a837f2f5ee78d7484c118cc1342ad1a/pkg/cmd/api/api.go#L619-L665).
  A pipe cap alone cannot bound memory. Never infer completeness from exit
  zero or erase status on nonzero. A timeout or group kill alone does not
  [prove cancellation](subprocess.md#measured-controls).
- **Distribution libcurl** `8.5.0-2ubuntu10.18`, GnuTLS 3.8.3, linked library
  SHA-256 `1a2c5e970db6cf797938981e1c6d03131dec28a402b73c14b5214a283e7af57b`.
  The one-symbol [Blood binding](../../compat/https/package.blood) queries the
  linked library's option table, not `curl` CLI behavior. Eleven controls
  present, invented name absent. Per [libcurl security guidance](https://curl.se/libcurl/security.html),
  require HTTPS only, disposable CA, [peer verification](https://curl.se/libcurl/c/CURLOPT_SSL_VERIFYPEER.html)
  on and [hostname verification](https://curl.se/libcurl/c/CURLOPT_SSL_VERIFYHOST.html)
  at 2, following off. Prefer one transfer with status and header callback,
  capped write callback, connect/total deadlines and progress abort enabled.
  No proof of setup, callback safety, transfer counts, status, headers, TLS
  or cancellation from symbol lookup. More binding work than the CLI; no
  variadic calls, callbacks or transfer capability granted here.
- **Blood 0.0.28** `#de7e0ab5`, store `#b6a0044a`. The pinned
  [HTTP guide](https://github.com/anomalyco/blood/tree/c3b7430d145ebedb7248e0b92a86780d14c8c211/pkg/http)
  documents single-hop `ClientFetch`, status and `headers.get_bytes`, phase
  deadlines, task cancellation and an 8 MiB buffered default. Streaming
  `max_body_bytes` defaults to none. Avoid status filtering, redirect and
  retry helpers. The release's `guide packages` explicitly says its TLS
  and cryptography are unaudited and not for production. Reject regardless
  of API shape. Chain/name validation and all wire behavior unmeasured;
  restrict to separately guarded isolated loopback, no real credentials.

## Reproduce the offline result

Use the [clean run](../verification.md#clean-run), then the following from
root. On Ubuntu 24.04 the local link used `libcurl4-gnutls-dev`; the
[Ubuntu head job](../../.github/workflows/toolchain.yml) uses
`libcurl4-openssl-dev`. Record the actual backend separately. CLI inventory
needs the named `gh` and Go; CI tests the offline probe only, not that CLI.

```sh
set -eu
git rev-parse HEAD HEAD^{tree}
timeout 10 gh --version
sha256sum "$(command -v gh)"
timeout 10 go version -m "$(command -v gh)"
timeout 10 gh api --help
timeout 10 gh help environment
timeout 15 scripts/blood guide packages
timeout 240 sh compat/https.sh
git diff --check
```

[Driver](../../compat/https.sh): one frozen check, lint and build. Record the
Ubuntu development package's version and backend with `/usr/bin/curl-config`
and hash its library; these are package facts, not TLS results. Run one
native probe with Stdio and option lookup only, empty environment except
PATH and private HOME. `strace` forces network calls to fail. Require an
empty trace and remove the temporary binary and trace. Exit 0 means **offline
assertions only**; expect 11 options, both `Synthetic:` lines and
`HTTPS BLOCKED: no independent guard or TLS receipts; requests=0`.

[Controlled transcripts](../../compat/https/main.blood) use the CLI status
LF and field CRLF format, not live output. Synthetic limits: 256 bytes per
frame, eight per body. Only the first `\r\n\r\n` ends the headers. Count
all subsequent bytes, including JSON whitespace. Completion and cache match
are injected facts.

| Input | Required observation |
| --- | --- |
| 200 complete typed array | Empty distinguished from data at the cap; nine bytes oversize |
| 200 empty bytes, malformed, partial, trailing garbage or wrong shape | Invalid; even valid empty JSON with early disconnect is incomplete |
| 304 | Revalidated only on matching cache, otherwise stale |
| 302, denied 403 | Redirect and denial, never data |
| 403 exhausted, 403/429 with delay | Cooldown; verify 429, 17 seconds, 7 remaining and reset 1234 independently for core, search and graphql |
| 429 with oversized or disconnected body | Body fails; status, delay and quota still readable from the captured headers |
| 200 `[\r\n\r\n12]`, 429 `[\r\n\r\n123]` with delay 17 | Eight bytes: data. Nine bytes: oversize with delay and core quota intact |
| 429 padded to 256 bytes, then 257 | Oversize with headers preserved at the frame cap; unknown beyond it |
| Missing header boundary, dropped delay, wrong resource, missing reset, duplicate or joined fields | Reject evidence mismatch or return unknown |

These tests compare parsing only. Restore the required tool or field on
failure; never remove tracing or substitute a client.

### Offline negative controls

Reproduce from the bootstrapped root with the PR history present. The first
case makes every 200 of accepted size look empty (equivalent to the original
uncommitted status-only control). Expect assertion failure on nonempty data,
exit 101. The second replays the **local GnuTLS diagnostic only**: on that
build `openat` 36 read `/etc/hosts`. Simulating its absence during the old
`curl_version()` inventory produced denied datagram sockets (old trace
check: exit 1). The two `grep` checks below require both observations
(exit 0 each). The index is host-specific, not a portable test; include
`openat` in the trace or the injection may not take effect. [Original smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53098389411/job/164425513624)
reported two denied local sockets and an unexpected trace (exit 1); the extra
syscall wasn't logged, so its cause is not proven. Keep the lookup removed.

```sh
(
set -eu
umask 077
mkdir -p .orbi
trial=$(mktemp -d "$PWD/.orbi/negative.XXXXXX")
trap 'rm -rf "$trial"' EXIT
ln -s "$PWD/scripts" "$trial/scripts"
unpack() {
    git archive "$1" compat/https compat/https.sh >"$trial/src.tar"
    tar -xf "$trial/src.tar" -C "$trial"
}
unpack 4b130a5db85c4bf6d5a2238924007fc080116513
sed -i '/let \.Ok(items)/,/^    "data"$/c\    "empty"' "$trial/compat/https/main.blood"
rc=0; (cd "$trial" && timeout 240 sh compat/https.sh) || rc=$?
test "$rc" = 101
unpack dec82e0b12354b9666f056732cc27702c37d7c93
cd "$trial/compat/https"
BLOOD_JOBS=1 BLOOD_NO_VERDICT_CACHE=1 timeout 90 ../../scripts/blood --frozen build --offline -o "$trial/probe"
cd "$trial"
timeout -k 2 8 env -i PATH=/usr/bin:/bin HOME="$trial" \
    strace -f -qq -e signal=none -e trace=%net,openat -e inject=%net:error=EPERM \
    -e inject=openat:error=ENOENT:when=36 -o diag ./probe </dev/null
grep -q '/etc/hosts.*ENOENT.*INJECTED' diag
grep -q 'socket(AF_INET.*SOCK_DGRAM.*EPERM.*INJECTED' diag
)
```

## Minimum downstream contract

**J1/G2 EXTENDED**, not conformance. Relative to ORBI
[J1](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/gh_rate_limit.py)
and [G2](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/pi_activity.py),
centralize read **and** write accounting across timers and never turn lost
stream data into completion. Keep [ownership](../architecture/README.md#state-authority-and-evidence):

1. Policy binds method, HTTPS origin including port, operation, repository,
   identity/scope, attempt and expected head. The separate GitHub peer gets
   one permit, no free-form command, endpoint, proxy, inherited config,
   prompts, debug, automatic retries or token refresh. Fence cancellation
   before effects. Bound work, memory, both streams, decoded bytes and reap;
   quarantine uncertain cleanup. Never replay an uncertain write.
2. Extend the v1 receipt with observation time/expiry, representation and
   validator identity, page coverage, command count, actual attempts by
   origin/resource (including failures), exit/signal, status if seen,
   framing/completion, byte counts and truncation. Preserve typed
   `X-RateLimit-{Resource,Limit,Used,Remaining,Reset}`, `Retry-After` seconds,
   GraphQL cost/errors and unknowns even on failure. Return typed facts or
   explicit cause and recovery. Publish only bounded sanitized summaries;
   no raw headers, bodies, URLs, tokens or stderr.
3. Scheduling reserves before dispatch by host, budget owner and resource,
   with shared secondary limits. Unknown counts are not zero. Hold affected
   scopes on ambiguous evidence. Honor the later applicable delay and UTC
   reset when exhausted; for secondary refusal without guidance wait at
   least a minute, then bounded exponential backoff and one coordinated
   recovery probe. No reads or writes through cooldown. Don't freeze an
   independent healthy budget. Permission loss requires restored authority.
4. Same freshness rule for all paths: complete, current, authorized facts
   for the exact head before action. Missing pages, partial JSON, late or
   changed-head results block; empty data is not proof of green checks.
   For two independent facts with a common deadline (illustrative, no wire
   measurements):

| Strategy | Budget and freshness consequence |
| --- | --- |
| [Conditional REST](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api) first | Two single-page reads, count both attempts. Authorized 304 saves primary quota only; reuse only the matching scoped representation. Charge each additional page to its [resource](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api). |
| [Bounded GraphQL](https://docs.github.com/en/graphql/overview/rate-limits-and-query-limits-for-the-graphql-api) | One two-field batch if permitted; reserve points, cap nodes, pages, bytes and time. One call is not one point. Even 200 can include refusal or partial data with errors; hold incomplete results. |
| [Optional webhooks](https://docs.github.com/en/webhooks/using-webhooks/best-practices-for-using-webhooks) | Zero idle polls from the hook itself. Verify signature and source scope, deduplicate delivery IDs, coalesce invalidations. Events cannot certify freshness; budget authoritative rereads and periodic gap reconciliation even after silence. No listener here. |

## Reopening and delivery

Require a separately approved [guard profile](isolation.md#what-would-have-to-be-demonstrated)
first. In private loopback only, use disposable trust and a scoped synthetic
canary. For each exact client/backend count commands, handshakes and HTTP
attempts independently at both origins. Require matching trusted name to
succeed, wrong SAN and untrusted chain to fail before HTTP, and foreign
redirects (also same name/different port) to stop after one request with
zero destination credentials. Replay the table over HTTPS; compare observed
status and typed fields with the sender, disconnect mid-body, stream past
limits and cancel a stalled read. Reject any leak, unsafe acceptance,
hidden attempt, lost delay/quota, partial success or unproven bound. Witness
reap, disposal of keys, tokens and scratch, and no residuals. No weakening
verification. A missing case cannot qualify a transport.

Verified #5 [PR #80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80),
[green smoke](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490/job/163886393301)
on `4e6dea333b39bea7654d7b335fc2a646565405dd`, [reported review pass and merge](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631).
Merge `e29927a9f406f00952830ddcc90210de0c01b4cd` is in ancestry, identical
tree `a0cecc788489a9ccc3f8f11adb0da2e712a2e546`. No subsequent CLI, pin,
bootstrap, launcher, smoke or verify script changes through the integrated base.

**ODO-0009:** the 06:16:27 UTC pass covers only `4a1e9dc0c971426ba8262a5e70205e127b6846bd`.
On `4b130a5db85c4bf6d5a2238924007fc080116513` after #530, [Arch passed](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53100013743/job/164430677877)
but [Ubuntu stopped](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/53100013723/job/164430677753)
with exit 124 during storage, before HTTPS. Adding the [framing cases](https://github.com/TrebuchetDynamics/bloodorbi/pull/532#issuecomment-8274744225)
to that parser failed the eight-byte assertion (exit 101 with `timeout 240 sh compat/https.sh`).
Neither earlier revision supplies final evidence.

Join `ce2317e6` to the marked Runner PR, actual final SHA/tree, focused
transcript, both green head jobs, independent boundary review on that head,
confirmed merge and later history. Revalidate changed heads. Neither a
reviewed no-go nor closure releases dependents; require positive evidence
and explicit owner admission. Oracle changes need separate review.
