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
            url: "https://github.com/shellaia/todero-protocol-native/releases/download/v0.0.50/v3_ffi.xcframework.zip",
            checksum: "7be4e8c2c437bfc620e23935178ae8149594647b7630e62dba658db8d7f2234a"
        )
    ]
)
