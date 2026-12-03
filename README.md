# Advent of Code 2026 in Odin

## Results

A release build in Odin uses `-o:minimal` optimization by default, but all solutions are tested with `-o:speed` and `-o:aggressive` as well.

| Day | Part | `-o:minimal` | `-o:speed` | `-o:aggressive` |
| -- | -- | -- | -- | -- |
| [Day 1](https://adventofcode.com/2026/day/1) | [Part 1](day1/part1.odin) | 71.200μs | 4.600μs | 4.700μs |
| [Day 1](https://adventofcode.com/2026/day/1) | [Part 2](day1/part2.odin) | 84.300μs | 9.700μs | 8.400μs |
| [Day 2](https://adventofcode.com/2026/day/2) | [Part 1](day2/part1.odin) | 4.700μs | 1.800μs | 1.600μs |
| [Day 2](https://adventofcode.com/2026/day/2) | [Part 2](day2/part2.odin) | 6.200μs | 1.500μs | 1.500μs |
| [Day 3](https://adventofcode.com/2026/day/3) | [Part 1](day3/part1.odin) | 664.833μs | 1.800μs | 157.384μs |
| [Day 3](https://adventofcode.com/2026/day/3) | [Part 2](day3/part2.odin) | 54.628ms | 16.923ms | 16.215μs |

Note: Both parts run completely separately. They receive the same input, but the parsed input from part 1 is not reused for part 2 (some puzzles run part 2 faster with a different data structure than the one part 1 uses).

<sup>Note: we DO NOT talk about day 3</sup>

## How to run

Make sure to place your input in `dayX/input/input.txt`. Note that some solutions require that the file uses LF and there is no trailing newline.

```bash
odin run dayX
```

Running in debug mode enables a tracking allocator that detects memory leaks and bad frees.

```bash
odin run dayX -debug
```

If you don't want to install odin just to run these solutions, run `download_local_odin.py`, which installs the latest odin version to `.odin`:

```bash
.odin/odin run dayX [-debug]
.odin\odin.exe run dayX [-debug]
```
