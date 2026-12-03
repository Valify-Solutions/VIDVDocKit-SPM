// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VIDVDockitUAE",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "VIDVDockitUAE",
            targets: ["VIDVDockitUAEWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/uqudo-io/SPM-UqudoSDK.git", exact: "3.11.1"),
        .package(url: "https://github.com/krzyzanowskim/OpenSSL.git", exact: "3.3.3001")
    ],
    targets: [
        .target(
            name: "VIDVDockitUAEWrapper",
            dependencies: [
                .target(name: "VIDVDockitUAE"),
                .product(name: "UqudoSDK", package: "SPM-UqudoSDK"),
                .product(name: "OpenSSL", package: "OpenSSL")
            ],
            path: "Sources/VIDVDockitUAEWrapper"
        ),
        .binaryTarget(
            name: "VIDVDockitUAE",
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVDocKit/1.0.0-uae/VIDVDockitUAE.zip",
            checksum: "6e6907e2bafadb1d6ae8b1895dd923e1b1dfe9e5b313f8d7c15e5b374459737a"
        )
    ]
)
