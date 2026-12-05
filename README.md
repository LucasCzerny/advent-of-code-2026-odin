# Advent of Code 2026 in Odin

## Results

All solutions are tested with `-o:speed`.

| Day | Part 1 | Part 2 |
| -- | -- | -- |
| [Day 1](https://adventofcode.com/2026/day/1) | [4.917μs](day1/part1.odin) | [9.310μs](day1/part2.odin) |
| [Day 2](https://adventofcode.com/2026/day/2) | [1.957μs](day2/part1.odin) | [1.623μs](day2/part2.odin) |
| [Day 3](https://adventofcode.com/2026/day/3) | [157.696μs](day3/part1.odin) | [2.406ms](day3/part2.odin) |
| [Day 4](https://adventofcode.com/2026/day/4) | [131.743μs](day4/part1.odin) | [124.303μs](day4/part2.odin) |
| [Day 5](https://adventofcode.com/2026/day/5) | [7.096μs](day5/part1.odin) | [363.605μs](day5/part2.odin) |

Note: Both parts run completely separately. They receive the same input, but the parsed input from part 1 is not reused for part 2 (some puzzles run part 2 faster with a different data structure than the one part 1 uses).

Difference to [advent-of-code-rust](https://github.com/manea#tingape/advent-of-code-rust) (using `rust time for part X = parse time + part X time`):

| Day | Odin | Rust | Diff |
|--|--|--|--|
| Day 1 Part 1 | 4.917μs | 7.542μs | 🟡 -2.625μs |
| Day 1 Part 2 | 9.310μs | 7.542μs | 🟡 +1.768μs |
| Day 2 Part 1 | 1.957μs | 0.782μs | 🟡 +1.175μs |
| Day 2 Part 2 | 1.623μs | 1.042μs | 🟡 +0.581μs |
| Day 3 Part 1 | 157.696μs | 579.356μs | 🟢🟢 -421.660μs |
| Day 3 Part 2 | 2.406ms | 579.356μs | 🔴🔴 +1.827ms |
| Day 4 Part 1 | 131.743μs | 93.595μs | 🔴 +38.148μs |
| Day 4 Part 2 | 124.303μs | 97.620μs | 🔴 +26.683μs |
| Day 5 Part 1 | 7.096μs | 36.380μs | 🟢🟢 -29.284μs |
| Day 5 Part 2 | 363.605μs | 97.620μs | 🔴 +265,985 |

## How to run

Make sure to place your input in `dayX/input/input.txt`.

```bash
odin run dayX
```

Running in debug mode enables a tracking allocator that detects memory leaks and bad frees.

```bash
odin run dayX -debug
```

If you don't want to install odin just to run these solutions, run `download_local_odin.py`, which installs the latest odin version to `.odin`.

```bash
.odin/odin run dayX [-debug]
.odin\odin.exe run dayX [-debug]
```
