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
            url: "https://github.com/shellaia/todero-protocol-native/releases/download/v0.0.46/v3_ffi.xcframework.zip",
            checksum: "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
        )
    ]
)
