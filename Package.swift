// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bluesky-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bluesky API", targets: ["Bluesky API"]),
        .library(name: "Bluesky API HTTP Client", targets: ["Bluesky API HTTP Client"]),
        .library(name: "Bluesky API Test Support", targets: ["Bluesky API Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Bluesky API HTTP Client: the origins and the session's or the service's authorization over http-client"),
        .trait(name: "Generator", description: "Bluesky API Generator: writes Sources/Bluesky API/Generated from the pinned Lexicons"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/bluesky-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/bluesky-lexicon",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/command", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Interface", "Form", "JSON"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Bluesky API",
            dependencies: [
                .product(name: "Bluesky", package: "bluesky-publications"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Bluesky API HTTP Client",
            dependencies: [
                .target(name: "Bluesky API"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Bluesky API Test Support",
            dependencies: [
                .target(name: "Bluesky API")
            ]
        ),
        .executableTarget(
            name: "Bluesky API Generator",
            dependencies: [
                .product(name: "Bluesky Lexicon Command", package: "bluesky-lexicon", condition: .when(traits: ["Generator"])),
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"])),
                .product(name: "Command", package: "command", condition: .when(traits: ["Generator"])),
                .product(name: "Process", package: "process", condition: .when(traits: ["Generator"])),
                .product(name: "Process Current", package: "process", condition: .when(traits: ["Generator"])),
            ]
        ),
        .testTarget(
            name: "Bluesky API Tests",
            dependencies: [
                .target(name: "Bluesky API"),
                .target(name: "Bluesky API HTTP Client"),
                .target(name: "Bluesky API Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "JSON", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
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
