import Days
import Foundation

@available(macOS 13.0, *)
@main
struct AoC {
  static func main() {
    runDay1()
    runDay2()
    runDay3()
  }

  static func runDay1() {
    let data = Loader.loadData(from: "data/day1/input.txt")
    print("Day 1 Part 1:", Day1.part1(using: data))
    print("Day 1 Part 2:", Day1.part2(using: data))
  }

  static func runDay2() {
    let data = Loader.loadData(from: "data/day2/input.txt")
    print("Day 2 Part 1:", Day2.part1(using: data))
    print("Day 2 Part 2:", Day2.part2(using: data))
  }

  static func runDay3() {
    let data = Loader.loadData(from: "data/day3/input.txt")
    print("Day 3 Part 1:", Day3.part1(using: data))
    print("Day 3 Part 2:", Day3.part2(using: data))
  }
}
