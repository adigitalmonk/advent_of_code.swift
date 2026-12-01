import Library
import Testing
import Year2026

@Suite struct Year2026_Day1Test {
  @Test("Day 1 Part 1", arguments: zip(
    ["data/2026/day1/demo.txt"],
    [186276]
  )) func day1Part1(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day1.part1(using: data)
    #expect(result == solution)
  }
}
