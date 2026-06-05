// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TextStyleKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "TextStyleKit", targets: ["TextStyleKit"]),
    ],
    targets: [
        .target(name: "TextStyleKit"),
    ]
)
