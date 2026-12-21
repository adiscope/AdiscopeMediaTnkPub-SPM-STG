// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdiscopeMediaTnkPub",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AdiscopeMediaTnkPub",
            targets: ["AdiscopeMediaTnkPubTarget"]
        ),
    ],
    targets: [
        .target(
            name: "AdiscopeMediaTnkPubTarget",
            dependencies: [
                .target(name: "AdiscopeMediaTnkPub"),
                .target(name: "TnkPubSdk"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AdiscopeMediaTnkPub",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SPM-STG/releases/download/5.7.0-rc.2/AdiscopeMediaTnkPub.xcframework.zip",
            checksum: "80736bc46f0e5503cc089ac18a138d3fe27af99e9952988691545581fdea9846"
        ),
        .binaryTarget(
            name: "TnkPubSdk",
            url: "https://github.com/adiscope/AdiscopeMediaTnkPub-SPM-STG/releases/download/5.7.0-rc.2/TnkPubSdk.xcframework.zip",
            checksum: "0d605ded1029ede00748e2668dda0ce9ebf65e0f04b25344be13a0ecfe3a5d5d"
        ),
    ]
)
