// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DeskPup",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(
            name: "DeskPup",
            path: "Sources/DeskPup",
            swiftSettings: []
        )
    ]
)
