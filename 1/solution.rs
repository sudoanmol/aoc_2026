// Run: rustc -O solution.rs -o /tmp/aoc_solution && /tmp/aoc_solution
use std::fs;
use std::collections::HashMap;

fn part1(input: &str) -> impl std::fmt::Display {
    let mut m: HashMap<i64, i64> = HashMap::new();
    for line in input.lines() {
        let n: i64 = line.parse().unwrap();
        if let Some(v) = m.get_mut(&n) {
            *v +=  1
        } else {
            m.insert(n, 1);
        }
    }

    let mut counts: Vec<(i64, i64)> = m.into_iter().collect();
    counts.sort_by(|a,b| b.1.cmp(&a.1));
    let result: i64 = counts.iter().take(3).map(|(id, _)| id).product();
    result
}

fn part2(input: &str) -> impl std::fmt::Display {
    let mut m: HashMap<i64, i64> = HashMap::new();
    for line in input.lines() {
        let n: i64 = line.parse().unwrap();
        if let Some(v) = m.get_mut(&n) {
            *v +=  1
        } else {
            m.insert(n, 1);
        }
    }

    let mut counts: Vec<(i64, i64)> = m.into_iter().collect();
    counts.sort_by(|a,b| a.1.cmp(&b.1));
    let result: i64 = counts.iter().take(3).map(|(id, _)| id).product();
    result
}

fn main() {
    let dir = std::path::Path::new(file!()).parent().unwrap();
    let input = fs::read_to_string(dir.join("input.txt")).unwrap();
    println!("part 1: {}", part1(&input));
    println!("part 2: {}", part2(&input));
}
