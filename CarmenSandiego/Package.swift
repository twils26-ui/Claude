// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CarmenSandiego",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "CarmenSandiego", targets: ["CarmenSandiego"])
    ],
    targets: [
        .target(
            name: "CarmenSandiego",
            path: "CarmenSandiego"
        )
    ]
)
