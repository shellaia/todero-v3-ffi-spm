// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "todero-v3-ffi-spm",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(name: "V3FFI", targets: ["V3FFI"]),
    ],
    targets: [
        .binaryTarget(
            name: "V3FFI",
            url: "https://github.com/shellaia/todero-protocol-native/releases/download/v0.0.51/v3_ffi.xcframework.zip",
            checksum: "360d18c284904e6198bf3041807e1774acc92734e61a3ce8c6fe63d492d9ded2"
        )
    ]
)
