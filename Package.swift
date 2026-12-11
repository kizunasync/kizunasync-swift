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
      url: "https://github.com/kizunasync/kizunasync/releases/download/v0.2.7-turso.1/KizunaSyncFfi.xcframework.zip",
      checksum: "cd449715bd60cd2dacebb7df1967e0e092c4580df6ddd0070045fe31664e7442"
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
