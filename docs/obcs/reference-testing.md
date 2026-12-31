# What should count as an OBCS pass?

**Decision v1 · Generation Zero · [#21](https://github.com/TrebuchetDynamics/bloodorbi/issues/21) · run/attempt `d11c171a` · 2026-12-31**

**Use an independent behavioral contract plus observed effects.** Run the
predecessor on the same fixtures to find differences, not to decide correctness.
Two implementations can print “merged” and leave the same branch tip while
one wrote before approval. Neither a source inventory nor agreement on output
can detect that error. Reject a reference-only pass rate for qualification.

For each scenario freeze the permitted outcomes, required and forbidden
state transitions, and evidence needed to distinguish them. Score both
implementations against that rule. Record agreement separately: a shared
violation fails both, and an unclassified difference needs adjudication,
not an automatic update to the expected result.

This is a proposed **EXTENDED** comparison for **P2** (frozen conformance and
promotion) and **O4** (longitudinal research). It selects controls, not new
oracle rules, thresholds or authority. Preserve unrelated behavior. Hold any
oracle-changing departure for a separate independently reviewed decision.

## What the reference actually measures

At `yvescomputer/v8-blood@4ea6687dbed81d2da41e94b1e7ba8101ec476811`:

- **Recounted:** [ledger](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/docs/LEDGER.tsv),
  3,307 distinct paths excluding the header: **638 done, 423 partial,
  2,144 todo, 102 n/a**. These match the [published scope](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/README.md#L36-L46),
  not a measure of language behavior. One compiler replaces several; WebAssembly
  and Intl are absent. [Departures](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/docs/DEPARTURES.md#L3-L32)
  distinguish a nonmoving heap from an observable difference: the authors
  report preserving sealed elements' non-configurability even where V8 does not.
- **Published, not rerun:** [STATUS](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/docs/STATUS.md#L75-L97)
  identifies V8 `9fc97780` and Test262 `3bdf15a6e2` (upstream abbreviations).
  The port passed 50,429/50,675 executed tests (**99.51%**) but only
  50,429/54,111 listed (**93.20%**): 3,436 Intl skips, 246 failures, zero
  crashes or timeouts. Mode runs are another unit (96,731/97,098). All modes
  must pass. The [V8 expectations](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/docs/STATUS.md#L199-L223)
  explain all 246 according to the authors; the [normal runner](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/test262.mjs#L389-L411)
  annotates failures after execution, not as passes or actual skips.
- **Inspected, not run:** [differential fuzzing](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/fuzz/fuzz.py)
  feeds the same seeded program and prelude to Node and d8 in a fixed time
  zone. It normalizes some messages and compares numbered output pieces
  starting from Node's keys. Useful for localization, but extra candidate-only
  pieces can escape that comparison. Agreement also misses shared bugs.
- **Recomputed from published ratios**, not timings: the 12-library geometric
  mean d8/Node is **1.50× first, 1.95× warm**, unlike the [small hot programs](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/docs/STATUS.md#L18-L59)
  at 0.93×. [Library measurement](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/libraries/run.py#L16-L29)
  keeps the best of three **by second-half mean** and the first round of that
  same trial. [Round timing](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/libraries/programs.js#L34-L39)
  starts inside the process, not at cold process launch. Neither a warm
  winner nor a microbenchmark describes end-to-end delivery.

### The Node self-test has a blind spot

**Observed:** exit 0, `35 of 35 answers of the runner are right`, empty
network trace for the calls below, unchanged checkout. **34 expectations
checked**, not 35. The [self-test loop](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/test262.mjs#L358-L375)
compares filename prefixes with outcomes but continues past Node's crash
expectation **after** collecting results. The summary still includes it.
The following interpretation comes from the [fixtures](https://github.com/yvescomputer/v8-blood/tree/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/test262/selftest/test)
and [classification code](https://github.com/yvescomputer/v8-blood/blob/4ea6687dbed81d2da41e94b1e7ba8101ec476811/tools/test262.mjs#L237-L275),
not a per-test report from the command:

- **16 pass:** `pass-negative-runtime.js` requires a runtime `ReferenceError`.
  The right error at the right phase is a behavioral pass.
- **16 fail:** `fail-negative-runtime-type.js` asks for the same error but
  `null.x` throws `TypeError`. A real failure is the expected runner answer.
- **1 timeout:** `timeout-endless.js` loops; the self-test caps each run at
  five seconds and classifies lateness before the kill signal.
- **1 skip:** `intl402/skip-ecma402.js` would throw. The folder rule records
  the reason before launching any mode. No execution, no behavioral credit.
- **1 crash:** `crash-abort.js` uses `%SystemBreak()`. Node does not assert
  this d8-specific expectation. Crash detection remains **unverified**, not
  a missing installation or proof the classifier works.

## Controls to carry forward

Use the [pinned ORBI profiles](profiles.md) to distinguish public source
and wheel observations from operator settings and corrected expectations.

The [ORBI workflow](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/docs/workflow.mdx#L26-L45)
at `d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66` has a [review gate](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/review_merge.py#L489-L545)
that rechecks the verdict head against the PR and defers for checks on a
review fix. [Attempt history](https://github.com/orbi-build/orbi/blob/d8b711fc97ee39d3c3209a6467e5e45d2d2e9b66/src/orbi/delivery_history.py#L210-L242)
reconstructs outcomes from trusted comments. Neither supplies a protected
successor campaign. The following are **design choices**, not observed passes.

1. **Coverage.** Replace path/lines with stable capability ID, obligation and
   required scenarios/modes; replace Blood file/note with implementation and
   evidence links, owner and reason. Map done → implemented, partial → list
   gaps, todo → unsupported, n/a → independently justified exclusion. Keep
   all rows. Record reference behavior, proposed departure, observable impact
   and decision revision separately. Freeze the inventory before running;
   publish required, executed, passed, failed, crashed, timed out, skipped and
   blocked by category. Count retries separately, not as new coverage. Missing
   required modes block credit; zero executed is undefined, not 100%.
   Calibrate the evaluator with known pass, wrong outcome, hang, process
   death and skip fixtures. A missing assertion must block calibration.
   **Negative control below:** nine reads pass but recovery is absent. Hold
   despite 9/9; restore and exercise recovery against the frozen contract.
2. **Causal matching.** Start both runs from separate copies of the same state
   with scripted external services. An independent observer checks requests,
   denials, durable changes and final state against required **and forbidden**
   effects. Match actor, attempt, target/head, operation, payload, multiplicity
   and causal predecessors. Normalize only declared incidental values with a
   consistent ID mapping. Allow independent events to commute, not a write
   before its gate. For example, require green checks and approval for H before
   one merge of H. Reject approval for H′, an extra write later undone, or a
   duplicate merge after a lost response, even with identical final output.
   Missing observation is inconclusive. These judgments need policy review:
   a trace diff alone cannot decide which reorderings are legal.
3. **Measurement.** Freeze workload, host/resources, concurrency, budgets,
   clock boundaries and repetitions. Pair fresh process/empty cache with a
   declared warm-up and retained cache, resetting external state each time.
   Time admission through verified terminal effects, show setup and waits
   separately, keep every sample, report counts and distributions by regime
   and category, including failures and censored timeouts. No best-run filter
   or cached verdicts. Compare only like workloads with correct effects.
4. **Replay.** Retain the original failing fixture, versions/digests, seed,
   event schedule, clock, injected faults, service replies and sanitized trace.
   Replay offline from the snapshot; shrink only while preserving the same
   violation and keep both witnesses. Refuse drift; a seed alone cannot
   reconstruct external events. [Blood verify](https://github.com/anomalyco/blood/blob/c3b7430d145ebedb7248e0b92a86780d14c8c211/pkg/verify/README.md)
   at `c3b7430d145ebedb7248e0b92a86780d14c8c211` documents tapes, failure IDs
   and shrinking, not a recorder of external effects. Sampled or bounded
   results are not proofs.
5. **History and promotion.** Follow the [construction protocol](../research/construction.md).
   Append every attempt, including interruptions, retries, causes, unknowns,
   costs and interventions. Compare fixed cohorts by suite/oracle version;
   retain old results and date corrections. An independent evaluator must
   control suite, thresholds, evidence store and promotion outside candidate
   writes. Bind the verdict to their frozen inputs, tested head and artifact
   digest. Reject changed inputs or artifact substitution; requalify instead
   of rebuilding after approval. Promote only the tested bytes.

## Reproduce the evidence

One bounded comparison, no repeat needed. Fixed public revisions only;
no discovery, installs, provider calls, d8 build, fuzz campaign, timing run
or full Test262. Only the self-test executed external project code.
No BloodOrbi throughput, compatibility, security or qualification result follows.

Use Bash 5.2 on Linux x86-64 with Git 2.43, GNU tools, strace 6.8 and an
already authorized Node v26.15.1 (V8 `14.6.202.34-node.59`, executable SHA-256
below). Run from the worktree with no credentials or inherited sockets. The
shell only checks published data and drives the public fixture, not OBCS.
Use a fresh private directory; after fetch stay offline. The trace denies
socket creation and connection operations in the process tree, allowing local
socket pairs for child pipes. It is not a security sandbox.

```bash
(
set -eu -o pipefail
umask 077
export LC_ALL=C GIT_TERMINAL_PROMPT=0 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
mkdir -p .orbi
work=$(mktemp -d "$PWD/.orbi/reference.XXXXXX")
trap 'rm -rf "$work"' EXIT
cd "$work"
rev=4ea6687dbed81d2da41e94b1e7ba8101ec476811
git init -q v8
cd v8
(ulimit -f 65536; timeout 60 git fetch --depth=1 --no-tags https://github.com/yvescomputer/v8-blood "$rev")
timeout 20 git checkout -q --detach FETCH_HEAD
test "$(git rev-parse HEAD)" = "$rev"
test -z "$(git status --porcelain)"
awk -F '\t' '
  NR==1 {if ($0!="path\tlines\tstatus\tblood_file\tnote") exit 1; next}
  NF!=5 || !$1 || seen[$1]++ {exit 1}
  {n[$3]++}
  END {for (s in n) print s,n[s]; print "total",NR-1}
' docs/LEDGER.tsv | sort | diff -u <(printf '%s\n' 'done 638' 'n/a 102' 'partial 423' 'todo 2144' 'total 3307') -
find tools/test262/selftest/test -type f -name '*.js' ! -name '*_FIXTURE*' -printf '%f\n' |
  awk -F- '{n[$1]++} END {for (s in n) print s,n[s]}' | sort |
  diff -u <(printf '%s\n' 'crash 1' 'fail 16' 'pass 16' 'skip 1' 'timeout 1') -
awk -F'|' '
  /[|] typescript / {libraries=1}
  /[|] geometric mean/ {libraries=0}
  libraries {n++; first+=log($5); warm+=log($8)}
  /[|] \*\*total\*\*/ && !total++ {
    ran=$3+$4+$5+$6; all=ran+$7
    printf "pass/executed %.2f%%; pass/listed %.2f%%\n",100*$3/ran,100*$3/all
  }
  END {
    if (n!=12 || ran!=50675 || all!=54111) exit 1
    printf "first %.2f; warm %.2f\n",exp(first/n),exp(warm/n)
  }
' docs/STATUS.md
# Synthetic rows: category, required, executed, passed
printf '%s\n' 'read 9 9 9' 'recovery 1 0 0' | awk '
  {all+=$2; ran+=$3; pass+=$4; if ($2 && !$3) missing=$1}
  END {
    print pass "/" ran " executed; " pass "/" all " required; missing " missing
    if (pass!=ran || pass>=all || missing!="recovery") exit 1
  }'
nodebin=$(timeout 5 node -p process.execPath)
printf '%s  %s\n' 6ed25b3b5f44fc7cc4802bd4e71535b0a55a0b693f4d60c7f134b0ee06042a33 "$nodebin" | sha256sum -c -
test "$(timeout 5 "$nodebin" --version)" = v26.15.1
mkdir ../home
ulimit -c 0
calls=socket,connect,bind,listen,accept,accept4
timeout 45 env -i PATH="${nodebin%/*}:/usr/bin:/bin" HOME="$PWD/../home" TMPDIR="$PWD/../home" \
  strace -f -qq -e signal=none -e trace="$calls" -e inject="$calls":error=EPERM -o ../net \
  node tools/test262.mjs --engine node --selftest -j 2 | tee ../answer
test -f ../net && test ! -s ../net || { echo 'Check network isolation' >&2; exit 1; }
test "$(cat ../answer)" = '35 of 35 answers of the runner are right'
test -z "$(git status --porcelain)"
rmdir ../home
)
```

Expect silent diffs, `99.51%` vs `93.20%`, `first 1.50; warm 1.95`,
`9/9 executed; 9/10 required; missing recovery`, digest `OK` and the summary
above (exit 0). `FAILED` from `sha256sum` or `Check network isolation` blocks
verification: restore the exact authorized binary or offline tracing environment,
then start fresh. An outer timeout or missing tool is not a fixture result.

### Delivery binding

Frozen BloodOrbi base `f10e3be976016d11e41c530e5c5afba196ff5c8f` includes
[#5 review](https://github.com/TrebuchetDynamics/bloodorbi/issues/5#issuecomment-8249444631),
[green CI](https://github.com/TrebuchetDynamics/bloodorbi/actions/runs/52934865490)
on `4e6dea333b39bea7654d7b335fc2a646565405dd` and [#80](https://github.com/TrebuchetDynamics/bloodorbi/pull/80)
merge `e29927a9f406f00952830ddcc90210de0c01b4cd` (same tree). No subsequent
change to scripts, package, pin, workflow or verification contract at this base.

For #21 use the [native clean run](../verification.md#clean-run) including
`git diff --check`. Join the issue's `d11c171a` receipt to the Runner PR,
tested SHA, successful head-bound CI, independent review and confirmed merge;
check this record survived at the consuming revision. If the head changes,
revalidate. Until those receipts agree, **hold dependents**. Closure alone
never releases work or transfers dispatch from existing ORBI.
