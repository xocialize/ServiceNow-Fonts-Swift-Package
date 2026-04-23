// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ServiceNowFonts",
    platforms: [.iOS(.v15), .macOS(.v12), .watchOS(.v8), .tvOS(.v15)],
    products: [
        .library(
            name: "ServiceNowFonts",
            targets: ["ServiceNowFonts"]
        ),
    ],
    targets: [
        .target(
            name: "ServiceNowFonts",
            dependencies: [],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "ServiceNowFontsTests",
            dependencies: ["ServiceNowFonts"]
        ),
    ]
)
