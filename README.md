# Advent of Code 2026 in Odin

## Results

A release build in Odin uses `-o:minimal` optimization by default, but all solutions are tested with `-o:speed` and `-o:aggressive` as well.

The timing code is very simple, it basically just does this:

```odin
start := time.tick_now()
partX_solution := partX(string(input))
duration := time.tick_since(start)
```

The following hardware was used:

- Windows 11
- i7-13620H
- 32GB RAM

Both parts run completely separately. They receive the same input, but the parsed input from part 1 is not reused for part 2 (some puzzles run part 2 faster with a different data structure than the one part 1 uses). Shared functions are in common.odin.

| Day | Part | `-o:minimal` | `-o:speed` | `-o:aggressive` |
| -- | -- | -- | -- | -- |
| [Day 1](https://adventofcode.com/2026/day/1) | [Part 1](day1/part1.odin) | 71.200μs | 4.600μs | 4.700μs |
| [Day 1](https://adventofcode.com/2026/day/1) | [Part 2](day1/part2.odin) | 84.300μs | 9.700μs | 8.400μs |
| [Day 2](https://adventofcode.com/2026/day/2) | [Part 1](day2/part1.odin) | 4.700μs | 1.800μs | 1.600μs |
| [Day 2](https://adventofcode.com/2026/day/2) | [Part 2](day2/part2.odin) | 6.200μs | 1.500μs | 1.500μs |

Just for fun, I will compare my solutions with the goated solutions at [https://github.com/maneatingape/advent-of-code-rust](https://github.com/maneatingape/advent-of-code-rust).

For this comparison, Odin solutions are generated with `odin run dayX -o:speed -show-timings` to get the runtimes and compile time. Rust solutions are benchmarked with `cargo +nightly bench year2026::dayXX` and the compile time with `cargo clean; cargo build --release --timings`.

| Day   | Part | Odin Runtime | Rust Runtime | Odin Compile Time | Rust Compile Time |
| -- | -- | -- | -- | -- | -- |
| Day 1 | Part 1 | 4.600μs | 8.593μs | 1.509s | 13.72s |
| Day 1 | Part 2 | 9.700μs | 8.593μs | | |
| Day 2 | Part 1 | 1.800μs | 0.467μs | 1.417s | 13.39s |
| Day 2 | Part 2 | 1.500μs | 0.349μs | | |

## How to run

Make sure to place your input in `dayX/input/input.txt`. Note that all solutions assume that there is no trailing newline.

```bash
odin run dayX
```

Running in debug mode enables a tracking allocator that detects memory leaks and bad frees.

```bash
odin run dayX -debug
```

The sample input is already included in the repo (`dayX/input/sample.txt`). To run the code on the sample input, set:

```bash
odin run dayX -define:USE_SAMPLE_INPUT=true [-debug]
```
