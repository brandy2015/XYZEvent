// swift-tools-version: 6.2
import PackageDescription
let package = Package(name: "XYZEvent", platforms: [.iOS(.v18)], products: [.library(name: "XYZEvent", targets: ["XYZEvent"])], targets: [.target(name: "XYZEvent", path: "XYZEvent/Source", swiftSettings: [.defaultIsolation(MainActor.self)])], swiftLanguageModes: [.v6])
