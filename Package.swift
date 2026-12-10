// swift-tools-version: 6.3

import Foundation
import PackageDescription

// Every root-level folder (except hidden/build ones) is bundled automatically.
// SwiftPM can't compile the .java/.cpp files, so they're carried as plain resources.
let packageRoot = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let ignoredFolders: Set<String> = ["Sources", "Tests", "Packages", "DerivedData"]

let topicFolders: [String] = (try? FileManager.default.contentsOfDirectory(
    at: packageRoot,
    includingPropertiesForKeys: [.isDirectoryKey],
    options: [.skipsHiddenFiles]
))?
    .filter { (try? $0.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true }
    .map(\.lastPathComponent)
    .filter { !ignoredFolders.contains($0) }
    .sorted() ?? []

let package = Package(
    name: "DSA",
    targets: [
        .executableTarget(
            name: "DSA",
            path: ".",
            exclude: ["README.md"] + ignoredFolders.filter {
                FileManager.default.fileExists(atPath: packageRoot.appendingPathComponent($0).path)
            },
            sources: ["DSA.swift"],
            resources: topicFolders.map { .copy($0) }
        )
    ],
    swiftLanguageModes: [.v6]
)
