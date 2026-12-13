// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GachlabCapacitorDndPlugin",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "GachlabCapacitorDndPlugin",
            targets: ["DoNotDisturbPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "DoNotDisturbPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Plugin"),
        .testTarget(
            name: "DoNotDisturbPluginTests",
            dependencies: ["DoNotDisturbPlugin"],
            path: "ios/PluginTests")
    ]
)
