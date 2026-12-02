import Foundation

class InstanceCounter {
  typealias CountPair = (key: Int, value: Int)

  private var counts: [Int: Int] = [:]

  func count(this value: Int) {
    counts[value, default: 0] += 1
  }

  func getHighest(take range: ClosedRange<Int>) -> [Int] {
    return sortAndTake(take: range) { $0.1 > $1.1 }
  }

  func getLowest(take range: ClosedRange<Int>) -> [Int] {
    return sortAndTake(take: range) { $0.1 < $1.1 }
  }

  private func sortAndTake(
    take range: ClosedRange<Int>,
    by: (CountPair, CountPair) -> Bool
  ) -> [Int] {
    let sortedValues = counts.sorted(by: by)
    let takenValues = sortedValues[range]
    return takenValues.map { $0.key }
  }
}

public struct Day1 {
  private static func buildCounter(with rawData: String) -> InstanceCounter {
    let counter = InstanceCounter()
    rawData.components(separatedBy: "\n").forEach { number in
      guard let number = Int(number) else { return }
      counter.count(this: number)
    }
    return counter
  }

  private static func solve(using rawData: String, withValues: (InstanceCounter) -> [Int]) -> Int {
    let counter = buildCounter(with: rawData)
    return withValues(counter).reduce(1) { x, y in x * y }
  }

  public static func part1(using rawData: String) -> Int {
    return solve(using: rawData) {
      counter in counter.getHighest(take: 0...2)
    }
  }

  public static func part2(using rawData: String) -> Int {
    return solve(using: rawData) {
      counter in counter.getLowest(take: 0...2)
    }
  }
}
