// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ChaoDemo",
    platforms: [.iOS(.v16)],
    targets: [
        .executableTarget(name: "ChaoDemo", path: "Sources/ChaoDemo")
    ]
)
