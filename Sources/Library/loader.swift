import Foundation

public struct Loader {
  public static func loadData(from fileName: String) -> String {
    // TODO: Handle when file not found more gracefully
    try! String(contentsOfFile: fileName, encoding: .utf8)
      .trimmingCharacters(in: .whitespacesAndNewlines)
  }
}
