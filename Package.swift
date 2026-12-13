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
      url: "https://github.com/kizunasync/kizunasync/releases/download/v0.2.7-turso.2/KizunaSyncFfi.xcframework.zip",
      checksum: "17940c8064c033f13baab969da5ea60fd7b90c9a7b6e192741a27fcc9ca46965"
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
