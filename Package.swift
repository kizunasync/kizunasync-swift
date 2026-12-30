// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "kizunasync-swift",
  platforms: [.iOS(.v16), .macOS(.v13)],
  products: [
    .library(name: "KizunaSync", targets: ["KizunaSync"]),
    // Typed UniFFI host used by the Expo Modules API 2.0 integration.
    .library(name: "KizunaSyncFfi", targets: ["KizunaSyncFfi"]),
    // The engine binary alone, which @kizunasync/rn-uniffi links. Apps depend on KizunaSync.
    .library(name: "KizunaSyncEngine", targets: ["KizunaSyncFfiRust"]),
  ],
  targets: [
    .binaryTarget(
      name: "KizunaSyncFfiRust",
      url: "https://github.com/kizunasync/kizunasync/releases/download/v1.0.0-rc.1/KizunaSyncFfi.xcframework.zip",
      checksum: "82831330914bbbd137f4de87eba84e382a869d46f727aec33eedff5f998c6cac"
    ),
    .target(
      name: "KizunaSyncFfi",
      dependencies: ["KizunaSyncFfiRust"],
      path: "Sources/KizunaSyncFfi"
    ),
    .target(
      name: "KizunaSync",
      dependencies: ["KizunaSyncFfi"],
      path: "Sources/KizunaSync"
    ),
  ]
)
