// swift-tools-version:5.9
import PackageDescription

// VLCKit4chan — codec-stripped MobileVLCKit binary distribution for iOS.
//
// After each GitHub Actions run, update url + checksum from the build log
// or the .sha256 release asset.
//
// For local iteration (before publishing a release):
//   .binaryTarget(name: "MobileVLCKit", path: "./output/VLCKit.xcframework")
//
// IMPORTANT: the binaryTarget name must match the module inside the
// xcframework. VLCKit's Apple build produces VLCKit.xcframework containing
// MobileVLCKit.framework on iOS, so the target — and the import in your app —
// is `MobileVLCKit`, not `VLCKit4chan`. Verify with:
//   find output/VLCKit.xcframework -name "*.framework"

let package = Package(
    name: "VLCKit4chan",
    // Bump this if the built VLCKit declares a higher minimum deployment.
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "VLCKit4chan", targets: ["MobileVLCKit"])
    ],
    targets: [
        .binaryTarget(
            name: "MobileVLCKit",
            url: "https://github.com/<your-org>/<your-repo>/releases/download/<tag>/VLCKit.xcframework.zip",
            checksum: "<paste-sha256-from-build-output>"
        )
    ]
)

// ---------------------------------------------------------------------------
// Usage in your app:
//
// import MobileVLCKit   (the product you add in Xcode is "VLCKit4chan")
//
// Playback pipeline:
//   1. URLSession.downloadTask  → save raw file to disk
//   2. Check extension:
//        .webm → VLCMediaPlayer plays VP8/VP9 + Vorbis/Opus directly
//        .ogg  → VLCMediaPlayer plays Vorbis directly
//        else  → AVPlayer (MP4/H.264+AAC, MP3, FLAC are handled natively)
//   3. Render with mediaPlayer.drawable = someView
//
// Never route MP4/MP3/FLAC to VLCKit in this build — those decoders are
// deliberately stripped to keep the IPA small.
// ---------------------------------------------------------------------------
