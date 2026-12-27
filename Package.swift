// swift-tools-version:5.9
// Swift Package for the HiTechCloud Storage SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudStorage",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudStorage", targets: ["HiTechCloudStorage"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudStorage",
            path: "swift/Sources/HiTechCloudStorage"
        ),
        .testTarget(
            name: "HiTechCloudStorageTests",
            dependencies: ["HiTechCloudStorage"],
            path: "swift/Tests/HiTechCloudStorageTests"
        ),
        .executableTarget(
            name: "HiTechCloudStorageExample",
            dependencies: ["HiTechCloudStorage"],
            path: "swift/Examples/Basic"
        ),
    ]
)
