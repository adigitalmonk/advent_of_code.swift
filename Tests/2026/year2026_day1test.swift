import Library
import Testing
import Year2026

@Suite struct Year2026_Day1Test {
  @Test(
    "Day 1 Part 1",
    arguments: zip(
      ["data/2026/day1/demo.txt", "data/2026/day1/input.txt"],
      [186276, 41_573_070]
    )) func day1Part1(
      input: String, solution: Int
    )
  {
    let data = Loader.loadData(from: input)
    let result = Day1.part1(using: data)
    #expect(result == solution)
  }

  @Test(
    "Day 1 Part 2",
    arguments: zip(
      ["data/2026/day1/demo.txt", "data/2026/day1/input.txt"],
      [193050, 171_338_496]
    )) func day1Part2(
      input: String, solution: Int
    )
  {
    let data = Loader.loadData(from: input)
    let result = Day1.part2(using: data)
    #expect(result == solution)
  }
}
