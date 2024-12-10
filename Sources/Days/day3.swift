import Foundation

@available(macOS 13.0, *)
public struct Day3 {
  struct Parser {
    static func parse(from input: String) -> String {
      var parsed: [String] = []
      var emit = true

      input.replacingOccurrences(of: "do()", with: "🤔")
        .replacingOccurrences(of: "don't()", with: "😴")
        .split(separator: "")
        .forEach { char in
          if char == "🤔" {
            emit = true
          } else if char == "😴" {
            emit = false
          } else if emit {
            parsed.append(String(char))
          }
        }

      return parsed.joined()
    }
  }

  public static func part1(using rawInput: String) -> Int {
    let part1Target = /mul\((\d+),(\d+)\)/
    return rawInput.components(separatedBy: "\n").reduce(0) { partial, fullLine in
      partial + parseLine(target: part1Target, line: fullLine)
    }
  }

  public static func part2(using rawInput: String) -> Int {
    let part2Target = /mul\((\d+),(\d+)\)/
    let rawComponents = rawInput.components(separatedBy: "\n").joined()
    let parsedInput = Parser.parse(from: rawComponents)

    return parseLine(target: part2Target, line: parsedInput)
  }

  public static func parseLine(target: Regex<(Substring, Substring, Substring)>, line: String)
    -> Int
  {
    let captures = line.matches(of: target)
    return captures.reduce(0) { sigma, capture in
      let (_, alpha, beta) = capture.output
      if let alpha = Int(alpha), let beta = Int(beta) {
        return sigma + (alpha * beta)
      }
      return sigma
    }
  }
}
