// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "todero-v3-ffi-spm",
    platforms: [
        .iOS(.v13),
        .macOS(.v14)
    ],
    products: [
        .library(name: "V3FFI", targets: ["V3FFI"]),
    ],
    targets: [
        .binaryTarget(
            name: "V3FFI",
            url: "https://github.com/shellaia/todero-protocol-native/releases/download/v0.1.9/v3_ffi.xcframework.zip",
            checksum: "f07a668d55e86c1a36564882b0e4b8fc8d9d7909ffc9ebaea1e40b045ad6e51a"
        )
    ]
)
