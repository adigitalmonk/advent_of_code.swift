import AoC
import Days
import Testing

@Suite struct Day2Test {
  @Test(
    "Day 2 Part 1",
    arguments: zip(
      ["data/day2/demo.txt", "data/day2/input.txt"],
      [2, 383]
    )
  ) func day2Part1(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day2.part1(using: data)
    #expect(result == solution)
  }

  @Test(
    "Day 2 Part 2",
    arguments: zip(
      ["data/day2/demo.txt", "data/day2/input.txt"],
      [4, 436]
    )
  ) func day2Part2(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day2.part2(using: data)
    #expect(result == solution)
  }
}
