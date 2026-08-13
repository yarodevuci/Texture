// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Texture",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AsyncDisplayKit",
            targets: ["AsyncDisplayKit"]
        )
    ],
    targets: [
        .target(
            name: "AsyncDisplayKit",
            path: "Source",
            publicHeadersPath: "include",
            cSettings: [
                .unsafeFlags(["-fno-exceptions", "-Wno-parentheses"])
            ],
            cxxSettings: [
                .unsafeFlags(["-fno-exceptions", "-Wno-parentheses"])
            ],
            linkerSettings: [
                .linkedLibrary("c++"),
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreText"),
                .linkedFramework("CoreFoundation")
            ]
        )
    ],
    cxxLanguageStandard: .cxx11
)
