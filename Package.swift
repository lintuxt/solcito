// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "solcito",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "HIDTransport", targets: ["HIDTransport"]),
        .library(name: "HIDPP", targets: ["HIDPP"]),
        .executable(name: "solcito", targets: ["SolcitoCLI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/lintuxt/swift-cli-kit", from: "0.1.0"),
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.3.0"),
    ],
    targets: [
        .target(name: "HIDTransport"),
        .target(name: "HIDPP", dependencies: ["HIDTransport"]),
        .executableTarget(
            name: "SolcitoCLI",
            dependencies: [
                "HIDTransport",
                "HIDPP",
                .product(name: "CLIKit", package: "swift-cli-kit"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ]
        ),
        .testTarget(name: "HIDTransportTests", dependencies: ["HIDTransport"]),
        .testTarget(name: "HIDPPTests", dependencies: ["HIDPP"]),
    ]
)
