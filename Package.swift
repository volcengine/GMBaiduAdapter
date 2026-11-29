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
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "7.9.10")
    ],
    targets: [
        .binaryTarget(
            name: "GMBaiduAdapter",
            url: "\(mainURL)/CSJMBaiduAdapter/10.060.0/CSJMBaiduAdapter.zip",
            checksum: "f062242fb474849ecf867487d9eb3de1cbdfab38e82dad60c2d085f68343e157"
        ),
        .testTarget(
            name: "GMBaiduAdapterTests",
            dependencies: ["GMBaiduAdapter"]
        )
    ]
)
