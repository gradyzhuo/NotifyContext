// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "NotifyContext",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "SMTP", targets: ["SMTP"]),
        .library(name: "MicrosoftGraph", targets: ["MicrosoftGraph"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Kitura/Swift-SMTP", from: "5.1.0"),
    ],
    targets: [
        .target(
            name: "SMTP",
            dependencies: [
                .product(name: "SwiftSMTP", package: "Swift-SMTP"),
            ]
        ),
        .testTarget(
            name: "SMTPTests",
            dependencies: ["SMTP"]
        ),
        .target(
            name: "MicrosoftGraph",
            dependencies: []
        ),
        .testTarget(
            name: "MicrosoftGraphTests",
            dependencies: ["MicrosoftGraph"]
        ),
    ]
)
