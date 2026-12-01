// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "vector",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Vector", targets: ["Vector"]),
        .library(name: "Vector Angle", targets: ["Vector Angle"]),

        .library(name: "Vector Foundation Integration", targets: ["Vector Foundation Integration"]),
        .library(name: "Vector Test Support", targets: ["Vector Test Support"]),
    ],
    traits: [
        .trait(name: "Angle", description: "Vector Angle: a unit vector given by azimuth and elevation"),
        .trait(name: "Shear", description: "Shear integration"),
        .trait(name: "Iterator", description: "Iterator integration"),
        .trait(name: "Sequence", description: "Sequence integration", enabledTraits: ["Iterator"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/shear", branch: "main"),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main"),
        .package(url: "https://github.com/rule-codes/sequence", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
    ],
    targets: [
        .target(
            name: "Vector",
            dependencies: [
                .product(name: "Shear", package: "shear"),
                .product(name: "Iterator", package: "iterator"),
                .product(name: "Sequence", package: "sequence"),
                .product(name: "Cardinal", package: "cardinal"),
            ],
            path: "Sources/Vector"
        ),
        .target(
            name: "Vector Angle",
            dependencies: [
                .target(name: "Vector"),
                .product(name: "Angle", package: "angle"),
            ],
            path: "Sources/Vector Angle"
        ),

        .target(
            name: "Vector Foundation Integration",
            dependencies: [
                .target(name: "Vector")
            ],
            path: "Sources/Vector Foundation Integration"
        ),
        .target(
            name: "Vector Test Support",
            dependencies: [
                .target(name: "Vector")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Vector Tests",
            dependencies: [
                .target(name: "Vector"),
                .target(name: "Vector Test Support"),
            ],
            path: "Tests/Vector Tests"
        ),
        .testTarget(
            name: "Vector Angle Tests",
            dependencies: [
                .target(name: "Vector"),
                .target(name: "Vector Angle"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Numeric", package: "numeric"),
            ],
            path: "Tests/Vector Angle Tests"
        ),
        .testTarget(
            name: "Vector Shear Tests",
            dependencies: [
                .target(name: "Vector"),
                .product(name: "Shear", package: "shear"),
            ],
            path: "Tests/Vector Shear Tests"
        ),
        .testTarget(
            name: "Vector Iterator Integration Tests",
            dependencies: [.target(name: "Vector"), .target(name: "Vector Test Support"), .product(name: "Iterator", package: "iterator")],
            path: "Tests/Vector Iterator Integration Tests"
        ),
        .testTarget(
            name: "Vector Sequence Integration Tests",
            dependencies: [
                .target(name: "Vector"), .target(name: "Vector Test Support"), .product(name: "Sequence", package: "sequence"),
                .product(name: "Cardinal", package: "cardinal"),
            ],
            path: "Tests/Vector Sequence Integration Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
