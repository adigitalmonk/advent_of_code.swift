import Library
import Testing

@testable import Year2024

@Suite struct Year2024_Day3Test {
  @Test("Parser Parses") func day3LazyParser() {
    let result = Day3.Parser.parse(from: "adon't()bdon't()cdo()ddo()e")
    #expect(result == "ade")
  }

  @Test(
    "Day 3 Part 1",
    arguments: zip(
      ["data/2024/day3/demo.txt", "data/2024/day3/input.txt"],
      [161, 173_419_328]
    )
  ) func day3Part1(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day3.part1(using: data)
    #expect(result == solution)
  }

  @Test(
    "Day 3 Part 2",
    arguments: zip(
      ["data/2024/day3/demo_2.txt", "data/2024/day3/input.txt"],
      [48, 90_669_332]
    )
  ) func day3Part2(
    input: String, solution: Int
  ) {
    let data = Loader.loadData(from: input)
    let result = Day3.part2(using: data)
    #expect(result == solution)
  }
}
