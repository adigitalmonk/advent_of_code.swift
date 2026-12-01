import Library

@available(macOS 13.0, *)
public struct Year2024 {
  public static func run() {
    runDay1()
    runDay2()
    runDay3()
  }

  static func runDay1() {
    let data = Loader.loadData(from: "data/2024/day1/input.txt")
    print("2024: Day 1 Part 1:", Day1.part1(using: data))
    print("2024: Day 1 Part 2:", Day1.part2(using: data))
  }

  static func runDay2() {
    let data = Loader.loadData(from: "data/2024/day2/input.txt")
    print("2024: Day 2 Part 1:", Day2.part1(using: data))
    print("2024: Day 2 Part 2:", Day2.part2(using: data))
  }

  static func runDay3() {
    let data = Loader.loadData(from: "data/2024/day3/input.txt")
    print("2024: Day 3 Part 1:", Day3.part1(using: data))
    print("2024: Day 3 Part 2:", Day3.part2(using: data))
  }
}
