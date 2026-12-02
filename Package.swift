// swift-tools-version: 6.4
import PackageDescription

let dependencies: [Target.Dependency] = [
  .product(
    name: "Algorithms",
    package: "swift-algorithms",
  ),
  .product(
    name: "Collections",
    package: "swift-collections",
  ),
  .product(
    name: "ArgumentParser",
    package: "swift-argument-parser",
  ),
]

let package = Package(
  name: "AdventOfCode",
  platforms: [
    .macOS(.v27),
    .iOS(.v27),
    .watchOS(.v27),
    .tvOS(.v27),
  ],
  dependencies: [
    .package(
      url: "https://github.com/apple/swift-algorithms.git",
      .upToNextMajor(from: "1.2.0"),
    ),
    .package(
      url: "https://github.com/apple/swift-collections.git",
      .upToNextMajor(from: "1.1.4"),
    ),
    .package(
      url: "https://github.com/apple/swift-argument-parser.git",
      .upToNextMajor(from: "1.5.0"),
    ),
  ],
  targets: [
    .executableTarget(
      name: "AdventOfCode",
      dependencies: dependencies,
      resources: [
        .copy("Data"),
      ],
      swiftSettings: [
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .strictMemorySafety(),
        .treatAllWarnings(as: .error),
      ],
    ),
    .testTarget(
      name: "AdventOfCodeTests",
      dependencies: [
        "AdventOfCode",
      ] + dependencies,
      swiftSettings: [
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .strictMemorySafety(),
        .treatAllWarnings(as: .error),
      ],
    ),
  ],
  swiftLanguageModes: [.v6],
)
