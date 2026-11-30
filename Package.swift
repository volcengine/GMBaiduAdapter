// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Public"

let package = Package(
    name: "GMBaiduAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "GMBaiduAdapter",
            targets: ["GMBaiduAdapter"]
        )
    ],
    dependencies: [
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "7.8.15")
    ],
    targets: [
        .binaryTarget(
            name: "GMBaiduAdapter",
            url: "\(mainURL)/CSJMBaiduAdapter/10.060.0/CSJMBaiduAdapter.zip",
            checksum: "8a0ae40044f624454c24854ed30d8ec062af2b1c71de44fb77b6373557bd8190"
        ),
        .testTarget(
            name: "GMBaiduAdapterTests",
            dependencies: ["GMBaiduAdapter"]
        )
    ]
)
