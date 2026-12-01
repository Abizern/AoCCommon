# AoCCommon

[![Swift 6.4](https://img.shields.io/badge/Swift-6.4-F05138?logo=swift&logoColor=white)](https://swift.org)
[![Tests](https://github.com/Abizern/AoCCommon/actions/workflows/tests.yml/badge.svg)](https://github.com/Abizern/AoCCommon/actions/workflows/tests.yml)

Common utility code for Advent of Code solutions in Swift.

Mostly this is just Parsing with some grid and number theory helpers

## Installation
To use the `AoCCommon` library in a SwiftPM project, add the following line to the dependencies in your `Package.swift` file:

```swift
.package(url: "https://github.com/Abizern/AoCCommon", "0.3.0" ..< "0.4.0"),
```

This will define a dependency up to the next minor version.

Include `AoCCommon` as a dependency for your target:

```swift
.target(name: "<target>", dependencies: [
    .product(name: "AoCCommon", package: "AoCCommon"),
]),
```

## Documentation

To preview the DocC documentation locally, run:

```sh
./scripts/preview-documentation.sh
```

This builds and serves the documentation for the `AoCCommon` target so it can be viewed in a browser.
