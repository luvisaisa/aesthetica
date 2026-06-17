// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "Aesthetica",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .executable(name: "AestheticaApp", targets: ["AestheticaApp"])
    ],
    targets: [
        .executableTarget(
            name: "AestheticaApp",
            path: "AestheticaApp",
            resources: [
                .process("Content/Resources")
            ]
        ),
        .testTarget(
            name: "AestheticaTests",
            dependencies: ["AestheticaApp"],
            path: "AestheticaTests"
        )
    ]
)
