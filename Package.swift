// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TreeSitterObjc",
    products: [
        .library(name: "TreeSitterObjc", targets: ["TreeSitterObjc"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ChimeHQ/SwiftTreeSitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterObjc",
            dependencies: [],
            path: ".",
            sources: [
                "src/parser.c",
                "src/scanner.c",
            ],
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterObjcTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterObjc",
            ],
            path: "bindings/swift/TreeSitterObjcTests"
        )
    ],
    cLanguageStandard: .c11
)
