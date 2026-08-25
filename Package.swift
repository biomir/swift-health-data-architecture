// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftHealthDataArchitecture",
    platforms: [
        .macOS(.v13),
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "HealthDataCore",
            targets: ["HealthDataCore"]
        )
    ],
    targets: [
        .target(name: "HealthDataCore"),
        .testTarget(
            name: "HealthDataCoreTests",
            dependencies: ["HealthDataCore"]
        )
    ]
)
