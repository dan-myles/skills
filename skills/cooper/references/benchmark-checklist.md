# Benchmark checklist

Run this on every performance number before you report or act on it: a PR's before and after, a regression claim, a Climb harness, a choice between libraries or settings. `../../cooper-principle-explain-the-number/SKILL.md` says why. Answer each question from a run, not from reading code.

A quick ballpark the user asked for needs one run, but still answer 4 and 7 and say it was one run. A choice between options is never a ballpark.

## Before running anything

- Write the claim you expect to ship, such as "export is 30% faster at p50 on the 60k-row dataset". The questions test it.
- Read the measurement script: what it times, counts, and ignores.
- Check load (`uptime`) and cores (`nproc`, or `sysctl -n hw.ncpu` on macOS). If you can't stop other work, alternate the sides and say so.

## The questions

1. **Why isn't it twice as good?** Name the limiter from a profile in a run you don't report: CPU per process, the runtime's profiler (`node --cpu-prof`, `py-spy`, `perf`, Instruments), I/O wait, syscall counts. Map the hot spot to source. If the load generator saturates first, you measured it. If a change didn't move the number, the limiter says why.
2. **Was each side tuned?** Run every side as production does: release builds, production flags and env, batching, pools, cache warmth, same versions and data. If the limiter is a setting (a commit per row, a debug build, a missing index), tune that side and rerun before picking a winner.
3. **Did it break a limit?** Check bytes per second against disk and network bandwidth, and operations per second times cost per operation against your cores. Time saved can't exceed the changed piece's time: removing 10% of a run makes it at most about 11% faster. A result past a limit measured a cache, a no-op, or a bug.
4. **Did anything fail?** Count errors and non-success responses, and check outputs are correct. Fast rejections and slow retries both skew the number. If the script doesn't count errors, add it.
5. **Does it repeat?** At least five runs per side, alternated A, B, A, B. Report the median and range. A gap within the run-to-run spread is no measurable difference. When close, use a rank-sum test or the harness's statistics.
6. **Does it matter?** Next to any micro result, measure the end-to-end path a user waits on, at realistic sizes and concurrency, and report the micro result as a share of it.
7. **Did the work happen?** Confirm it ran inside the timed region: the request reached the server, the rows got written, the result got used. Unread generators, unawaited promises, results the compiler drops, and timeouts all time work that never ran.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with unit, run count, range, and limiter: "p50 41 ms → 33 ms, median of 7 runs per side, range 32–35 ms after, bound by JSON parsing on one core."
- Call it inconclusive when you can't name the limiter, a side ran untuned, or you couldn't answer 4 and 7. Name the gap.
- The PR body gets one headline number. Runs, range, and limiter evidence go in the details or a linked artifact.
