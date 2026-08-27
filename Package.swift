// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Disclosure",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "DisclosureCore", targets: ["DisclosureCore"])
    ],
    targets: [
        .target(
            name: "DisclosureCore",
            path: "Core"
        ),
        .testTarget(
            name: "DisclosureCoreTests",
            dependencies: ["DisclosureCore"],
            path: "Tests/CoreTests"
        )
    ]
)
