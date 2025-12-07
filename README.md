# Advent of Code 2025

https://adventofcode.com/2025/

## Requirements

Ruby, see [mise.toml](mise.toml).

## Dependencies

Uses the [aoc-cli](https://github.com/apexatoll/aoc-cli) gem.

## Installation

```shell
bundle install
```

## Usage

### Initial setup

Store the Advent of Code session cookie as described in the [gem's README](https://github.com/apexatoll/aoc-cli#setting-your-session-key).

Then run:

```shell
aoc event init 2025
```

### Each day

```shell
# note: working directory must be `2025`
aoc puzzle init <DAY>
```

Solve the puzzle, then submit the answer:

```shell
# note: working directory must be `2025/<DAY>`
aoc puzzle solve --answer <ANSWER>
```
