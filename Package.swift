// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "AoC",
  targets: [
    .target(name: "Library"),
    .target(name: "Year2024", dependencies: [.target(name: "Library")]),
    .target(name: "Year2026", dependencies: [.target(name: "Library")]),
    .executableTarget(
      name: "AoC",
      dependencies: [
        .target(name: "Library"),
        .target(name: "Year2024"),
        .target(name: "Year2026"),
      ]
    ),
    .testTarget(
      name: "AoCTest",
      dependencies: [
        .target(name: "Library"),
        .target(name: "Year2024"),
        .target(name: "Year2026"),
      ]),
  ]
)
