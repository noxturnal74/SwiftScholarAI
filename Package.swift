// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftScholarAI",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .watchOS(.v8),
        .tvOS(.v15)
    ],
    products: [
        .library(
            name: "SwiftScholarAI",
            targets: ["SwiftScholarAI"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "SwiftScholarAI",
            dependencies: []),
        .testTarget(
            name: "SwiftScholarAITests",
            dependencies: ["SwiftScholarAI"]),
    ]
)
