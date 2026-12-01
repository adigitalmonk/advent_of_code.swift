import Library
import Testing
import Year2024

@Suite struct Year2024_Day1Test {
  @Test(
    "Day 1 Part 1",
    arguments: zip(
      ["data/2024/day1/demo.txt", "data/2024/day1/input.txt"],
      [11, 1_603_498]
    )
  ) func day1Part1(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day1.part1(using: data)
    #expect(result == solution)
  }

  @Test(
    "Day 1 Part 2",
    arguments: zip(
      ["data/2024/day1/demo.txt", "data/2024/day1/input.txt"],
      [31, 25_574_739]
    )
  ) func day1Part2(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day1.part2(using: data)
    #expect(result == solution)
  }
}
