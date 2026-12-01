import Foundation

public struct Day1 {
  public static func part1(using rawData: String) -> Int {
    var (leftList, rightList) = buildLists(rawData)
    leftList.sort()
    rightList.sort()
    var distance = 0
    for (left, right) in zip(leftList, rightList) {
      distance += abs(left - right)
    }
    return distance
  }

  public static func part2(using rawData: String) -> Int {
    let (leftList, rightList) = buildLists(rawData)
    var distance = 0
    for left in leftList {
      let multiplier: Int = countInstances(needle: left, haystack: rightList)
      distance += (left * multiplier)
    }
    return distance
  }

  private static func countInstances(needle: Int, haystack: [Int]) -> Int {
    haystack.count { value in needle == value }
  }

  private static func buildLists(_ input: String) -> ([Int], [Int]) {
    var leftList: [Int] = []
    var rightList: [Int] = []

    input.components(separatedBy: "\n").forEach { raw_pair in
      let parts = raw_pair.components(separatedBy: "   ")
      leftList.append(Int(parts[0])!)
      rightList.append(Int(parts[1])!)
    }
    return (leftList, rightList)
  }
}
