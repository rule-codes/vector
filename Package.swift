// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "vector",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Vector", targets: ["Vector"]),
        .library(name: "Vector Angle", targets: ["Vector Angle"]),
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
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Vector",
            dependencies: [
                .product(name: "Shear", package: "shear", condition: .when(traits: ["Shear"])),
                .product(
                    name: "Iterator",
                    package: "iterator",
                    condition: .when(traits: ["Sequence"])
                ),
                .product(
                    name: "Sequence",
                    package: "sequence",
                    condition: .when(traits: ["Sequence"])
                ),
                .product(name: "Finite", package: "finite"),
            ],
            path: "Sources/Vector"
        ),
        .target(
            name: "Vector Angle",
            dependencies: [
                .target(name: "Vector"),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Angle"])),
            ],
            path: "Sources/Vector Angle"
        ),
        .testTarget(
            name: "Vector Tests",
            dependencies: [
                .target(name: "Vector"),
                .product(
                    name: "Iterator",
                    package: "iterator",
                    condition: .when(traits: ["Sequence"])
                ),
                .product(
                    name: "Sequence",
                    package: "sequence",
                    condition: .when(traits: ["Sequence"])
                ),
                .product(
                    name: "Cardinal",
                    package: "cardinal",
                    condition: .when(traits: ["Sequence"])
                ),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/Vector Tests"
        ),
        .testTarget(
            name: "Vector Angle Tests",
            dependencies: [
                .target(name: "Vector"),
                .target(name: "Vector Angle"),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Angle"])),
                .product(name: "Numeric", package: "numeric", condition: .when(traits: ["Angle"])),
            ],
            path: "Tests/Vector Angle Tests"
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
