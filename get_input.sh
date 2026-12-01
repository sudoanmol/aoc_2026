#!/usr/bin/env bash
# Usage: ./get_input.sh <day>   e.g. ./get_input.sh 1
# Creates <day>/input.txt and <day>/solution.rs (never overwrites either).
# Session cookie: put AOC_SESSION=... in .env next to this script.
set -euo pipefail

YEAR=2026
day="${1:-}"
if [[ ! "$day" =~ ^[0-9]+$ ]] || ((day < 1 || day > 25)); then
  echo "usage: $0 <day 1-25>" >&2
  exit 1
fi

cd "$(dirname "$0")"

if [[ -f .env ]]; then
  set -a
  source .env
  set +a
fi
mkdir -p "$day"

if [[ ! -s "$day/input.txt" ]]; then
  : "${AOC_SESSION:?set AOC_SESSION in .env}"
  curl -fsS --cookie "session=$AOC_SESSION" -A "aoc-input-script" \
    "https://adventofcode.com/$YEAR/day/$day/input" -o "$day/input.txt"
  echo "saved $day/input.txt"
else
  echo "$day/input.txt already exists, skipping download"
fi

if [[ ! -e "$day/solution.rs" ]]; then
  cat > "$day/solution.rs" <<'RS'
// Run: rustc -O solution.rs -o /tmp/aoc_solution && /tmp/aoc_solution
use std::fs;

fn part1(input: &str) -> impl std::fmt::Display {
    let _ = input;
    todo!()
}

fn part2(input: &str) -> impl std::fmt::Display {
    let _ = input;
    todo!()
}

fn main() {
    let dir = std::path::Path::new(file!()).parent().unwrap();
    let input = fs::read_to_string(dir.join("input.txt")).unwrap();
    println!("part 1: {}", part1(&input));
    println!("part 2: {}", part2(&input));
}
RS
  echo "created $day/solution.rs"
fi

# Register the day with Cargo so rust-analyzer (autocomplete) and `cargo run --bin dayN` work.
if ! grep -q "name = \"day$day\"" Cargo.toml; then
  printf '\n[[bin]]\nname = "day%s"\npath = "%s/solution.rs"\n' "$day" "$day" >> Cargo.toml
  echo "registered day$day in Cargo.toml"
fi
