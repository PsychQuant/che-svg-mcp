// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CheSvgMCP",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "CheSvgMCPCore", targets: ["CheSvgMCPCore"])
    ],
    dependencies: [
        .package(url: "https://github.com/PsychQuant/che-mcp-kit-swift.git", .upToNextMinor(from: "0.3.0"))
    ],
    targets: [
        .target(
            name: "CheSvgMCPCore",
            dependencies: [.product(name: "CheMCPKit", package: "che-mcp-kit-swift")],
            path: "Sources/CheSvgMCPCore"
        ),
        .executableTarget(
            name: "CheSvgMCP",
            dependencies: ["CheSvgMCPCore"],
            path: "Sources/CheSvgMCP"
        ),
        .testTarget(
            name: "CheSvgMCPTests",
            dependencies: ["CheSvgMCPCore"],
            path: "Tests/CheSvgMCPTests"
        )
    ]
)
