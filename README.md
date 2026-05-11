# todero-v3-ffi-spm

Public Swift Package Manager wrapper for the Todero V3 native runtime.

## Release process
- Binary artifacts are built and published by `shellaia/todero-protocol-native`.
- This repo publishes an SPM `binaryTarget` pointing to the versioned `v3_ffi.xcframework.zip` release asset.
- Versions are tagged as `vX.Y.Z`.

## Updating the package for a new native release
When `shellaia/todero-protocol-native` publishes a new Apple xcframework artifact, this repo must be updated so `Package.swift` points to the new release asset and carries the correct SwiftPM checksum.

The low-level update command is:

```bash
./scripts/update_package.sh <version> <asset-url>
```

Example for version `0.0.51`:

```bash
cd /Volumes/ExternalSSD/data/IdeaProjects/todero-ecosystem/todero-v3-ffi-spm
./scripts/update_package.sh 0.0.51 https://github.com/shellaia/todero-protocol-native/releases/download/v0.0.51/v3_ffi.xcframework.zip
```

What this does:
- downloads the published `v3_ffi.xcframework.zip`
- computes the SwiftPM checksum for that exact artifact
- updates `Package.swift` with the new versioned URL and checksum

After running it, verify the manifest before tagging:

```bash
sed -n '1,160p' Package.swift
```

Confirm:
- the URL points to the intended `vX.Y.Z` release asset
- the checksum is a real computed value, not a placeholder

## Publishing a new wrapper version
The wrapper repo version must match the `todero-protocol-native` release version exactly.

Manual publish sequence:

```bash
cd /Volumes/ExternalSSD/data/IdeaProjects/todero-ecosystem/todero-v3-ffi-spm
./scripts/update_package.sh 0.0.51 https://github.com/shellaia/todero-protocol-native/releases/download/v0.0.51/v3_ffi.xcframework.zip
git add Package.swift
git commit -m "chore(release): update package for v0.0.51"
git push origin main
git tag v0.0.51
git push origin v0.0.51
```

This order matters:
- push `main` first so the tagged commit is already on the default branch
- tag only after verifying `Package.swift`
- keep tags immutable once published, because Xcode/SwiftPM caches can break badly if an existing tag is moved

## One-command publish helper
If you want the repo to update, commit, push, tag, and publish in one command, use:

```bash
./scripts/publish_package_release.sh v0.0.51
```

This helper:
- normalizes `v0.0.51` or `0.0.51`
- builds the GitHub release asset URL automatically
- runs `update_package.sh`
- commits the updated manifest
- pushes `main`
- creates and pushes the matching tag

Use it only when:
- the `todero-protocol-native` release asset already exists publicly
- you are on the correct branch
- your worktree is clean enough for a release commit

## Release checklist
Before publishing a new wrapper version:

1. Confirm `shellaia/todero-protocol-native` has published the target `vX.Y.Z` release.
2. Confirm `v3_ffi.xcframework.zip` is publicly downloadable from that release and includes the macOS slice required by this package.
3. Run `update_package.sh` and verify `Package.swift`.
4. Commit and push `main`.
5. Tag `vX.Y.Z` and push the tag.
6. Validate externally with SwiftPM/Xcode package resolution against that tag.

## Consumer usage
Add this package in Xcode and depend on the `V3FFI` product.
