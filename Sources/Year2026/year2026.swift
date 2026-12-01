import Library

public struct Year2026 {
  public static func run() {
    runDay1()
  }

  static func runDay1() {
    let data = Loader.loadData(from: "data/2024/day1/input.txt")
    print("2026: Day 1 Part 1:", Day1.part1(using: data))
    // print("2024: Day 1 Part 2:", Day1.part2(using: data))
  }
}
