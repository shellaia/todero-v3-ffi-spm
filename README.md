# todero-v3-ffi-spm

Public Swift Package Manager wrapper for the Todero V3 native runtime.

## Release process
- Binary artifacts are built and published by `shellaia/todero-protocol-native`.
- This repo publishes an SPM `binaryTarget` pointing to the versioned `v3_ffi.xcframework.zip` release asset.
- Versions are tagged as `vX.Y.Z`.

## Consumer usage
Add this package in Xcode and depend on the `V3FFI` product.
