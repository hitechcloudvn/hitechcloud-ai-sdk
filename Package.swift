// swift-tools-version:5.9
// Swift Package for the HiTechCloud AI Hub — AI Gateway SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudAi",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudAi", targets: ["HiTechCloudAi"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudAi",
            path: "swift/Sources/HiTechCloudAi"
        ),
        .testTarget(
            name: "HiTechCloudAiTests",
            dependencies: ["HiTechCloudAi"],
            path: "swift/Tests/HiTechCloudAiTests"
        ),
        .executableTarget(
            name: "HiTechCloudAiExample",
            dependencies: ["HiTechCloudAi"],
            path: "swift/Examples/Basic"
        ),
    ]
)
