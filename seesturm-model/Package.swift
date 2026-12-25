// swift-tools-version: 6.1
// This is a Skip (https://skip.dev) package.
import PackageDescription

let package = Package(
    name: "seesturm-model",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "SeesturmModel", type: .dynamic, targets: ["SeesturmModel"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.9.26"),
        .package(url: "https://github.com/skiptools/skip-fuse.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-model.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-fuse-ui.git", from: "1.21.0"),
        
        // firebase
        .package(url: "https://github.com/skiptools/skip-firebase.git", from: "0.22.0")
    ],
    targets: [
        .target(name: "SeesturmModel", dependencies: [
            .product(name: "SkipFuse", package: "skip-fuse"),
            .product(name: "SkipModel", package: "skip-model"),
            .product(name: "SkipFuseUI", package: "skip-fuse-ui"),
            
            // firebase
            .product(name: "SkipFirebaseFirestore", package: "skip-firebase")
        ], plugins: [.plugin(name: "skipstone", package: "skip")])
    ]
)
