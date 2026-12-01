// swift-tools-version: 6.4

import PackageDescription

let dependencies: [Target.Dependency] = [
  .product(name: "Parsing", package: "swift-parsing"),
  .product(name: "Collections", package: "swift-collections"),
]

let package = Package(
  name: "AoCCommon",
  platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27)],
  products: [
    .library(
      name: "AoCCommon",
      targets: ["AoCCommon"],
    ),
  ],
  dependencies: [
    .package(
      url: "https://github.com/pointfreeco/swift-parsing", "0.15.3" ..< "0.16.0",
    ),
    .package(
      url: "https://github.com/apple/swift-collections.git", from: "1.7.0",
    ),
    .package(
      url: "https://github.com/apple/swift-docc-plugin", from: "1.5.0",
    ),
  ],
  targets: [
    .target(
      name: "AoCCommon",
      dependencies: dependencies,
    ),
    .testTarget(
      name: "AoCCommonTests",
      dependencies: [
        "AoCCommon",
        .product(name: "Parsing", package: "swift-parsing"),
      ],
    ),
  ],
)
