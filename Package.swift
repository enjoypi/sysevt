// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "sysevt",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "SysEvtCore"),
        .executableTarget(name: "sysevt", dependencies: ["SysEvtCore"]),
        .testTarget(name: "SysEvtCoreTests", dependencies: ["SysEvtCore"]),
    ]
)
