// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AoC",
    targets: [
        .target(
            name: "Days"),
        .executableTarget(
            name: "AoC",
            dependencies: [
                .target(name: "Days")
            ]),
        .testTarget(
            name: "AoCTest",
            dependencies: [
                .target(name: "AoC"),
                .target(name: "Days")
            ])
    ]
)
