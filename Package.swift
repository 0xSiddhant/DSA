// swift-tools-version: 6.3

import Foundation
import PackageDescription

// Every root-level folder (except hidden/build ones) is bundled automatically.
// SwiftPM can't compile the .java/.cpp files, so those folders are carried as plain resources.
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

// Folders that contain Swift files are compiled into the target; the rest are bundled.
func containsSwift(_ folder: String) -> Bool {
    let url = packageRoot.appendingPathComponent(folder)
    let files = FileManager.default.enumerator(atPath: url.path)?.allObjects as? [String] ?? []
    return files.contains { $0.hasSuffix(".swift") }
}
// Loose .swift files at the repo root (DSA.swift, HelperFunction.swift, ...) are compiled too.
let rootSwiftFiles: [String] = ((try? FileManager.default.contentsOfDirectory(atPath: packageRoot.path)) ?? [])
    .filter { $0.hasSuffix(".swift") && $0 != "Package.swift" }
    .sorted()
let swiftFolders = topicFolders.filter(containsSwift)
let resourceFolders = topicFolders.filter { !swiftFolders.contains($0) }

let package = Package(
    name: "DSA",
    targets: [
        .executableTarget(
            name: "DSA",
            path: ".",
            exclude: ["README.md", "run.sh"] + ignoredFolders.filter {
                FileManager.default.fileExists(atPath: packageRoot.appendingPathComponent($0).path)
            },
            sources: rootSwiftFiles + swiftFolders,
            resources: resourceFolders.map { .copy($0) },
            swiftSettings: [.define("DSA_PACKAGE")]
        )
    ],
    swiftLanguageModes: [.v6]
)
