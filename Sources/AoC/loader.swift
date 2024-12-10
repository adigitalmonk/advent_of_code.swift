import Foundation

public struct Loader {
  public static func loadData(from fileName: String) -> String {
    try! String(contentsOfFile: fileName, encoding: .utf8)
      .trimmingCharacters(in: .whitespacesAndNewlines)
  }
}
