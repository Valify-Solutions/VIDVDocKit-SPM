// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VIDVDocKit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "VIDVDocKit",
            targets: ["VIDVDocKitWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/uqudo-io/SPM-UqudoSDK.git", exact: "3.11.1"),
        .package(url: "https://github.com/krzyzanowskim/OpenSSL.git", exact: "3.3.3001")
    ],
    targets: [
        .target(
            name: "VIDVDocKitWrapper",
            dependencies: [
                .target(name: "VIDVDocKit"),
                .product(name: "UqudoSDK", package: "SPM-UqudoSDK"),
                .product(name: "OpenSSL", package: "OpenSSL")
            ],
            path: "Sources/VIDVDocKitWrapper"
        ),
        .binaryTarget(
            name: "VIDVDocKit",
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVDocKit/1.0.0-uae/VIDVDocKit.zip",
            checksum: "d8a81d7c870551c31bc8b1ee0de20f01534a4c3fc333f856e0ab5f767d740bec"
        )
    ]
)
