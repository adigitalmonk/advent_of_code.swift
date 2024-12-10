import Foundation

enum ReportMode {
  case increasing
  case decreasing
}

struct Report {
  let mode: ReportMode
  let levels: [Int]

  static func getMode(first: Int, second: Int) -> ReportMode {
    if first < second {
      ReportMode.increasing
    } else {
      ReportMode.decreasing
    }
  }

  func safe() -> Bool {
    var previous: Int? = nil
    for level in self.levels {
      if let previous = previous {
        if self.mode != Report.getMode(first: previous, second: level) {
          return false
        }
        let delta = abs(previous - level)
        if delta < 1 || delta > 3 {
          return false
        }
      }
      previous = level
    }
    return true
  }

  static func dampenedSafe(levels: [Int]) -> Bool {
    var previous: Int? = nil
    var previousMode: ReportMode? = nil
    for level in levels {
      if let previous = previous {
        let currentMode = Report.getMode(first: previous, second: level)
        if let previousMode = previousMode {
          if previousMode != currentMode {
            return false
          }
        }
        previousMode = currentMode
        let delta = abs(previous - level)

        if delta < 1 || delta > 3 {
          return false
        }
      }
      previous = level
    }
    return true
  }

  static func from(levels: [Int]) -> Self {
    let mode = getMode(first: levels[0], second: levels[1])

    return Self(
      mode: mode,
      levels: levels
    )
  }
}

public struct Day2 {
  public static func part1(using rawData: String) -> Int {
    return parse(rawData).count { report in
      let safe = report.safe()
      return safe
    }
  }

  public static func part2(using rawData: String) -> Int {
    return parse(rawData).count { report in
      var snapshot = report.levels
      if Report.dampenedSafe(levels: snapshot) {
        return true
      }

      for i in 0..<snapshot.count {
        snapshot.remove(at: i)
        if Report.dampenedSafe(levels: snapshot) {
          return true
        }
        snapshot = report.levels
      }
      return false
    }
  }

  static func parse(_ rawData: String) -> [Report] {
    rawData.components(separatedBy: "\n").map { line in
      let levels = line.components(separatedBy: " ").map { value in
        if let value = Int(value) {
          return value
        }
        return 0
      }
      return Report.from(levels: levels)
    }
  }
}
