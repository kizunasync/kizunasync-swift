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
      url: "https://github.com/kizunasync/kizunasync/releases/download/v0.3.0-alpha.1/KizunaSyncFfi.xcframework.zip",
      checksum: "5197e77617ddb27de25efdd98f7ea6fbf2c8c34002c1b5671842e2dfdbf03256"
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
