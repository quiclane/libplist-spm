// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "libplist-spm",
    platforms: [
        .macOS(.v12),
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "LibPlist",
            targets: ["LibPlist"]
        )
    ],
    targets: [
        .target(
            name: "LibPlist",
            path: "Sources/LibPlist",
            publicHeadersPath: "include",
            cSettings: [
                .define("HAVE_STRNDUP", to: "1"),
                .define("PACKAGE_VERSION", to: "\"2.3.0\""),
                .headerSearchPath("include"),
                .headerSearchPath("src"),
                .headerSearchPath("libcnary/include")
            ]
        )
    ]
)
