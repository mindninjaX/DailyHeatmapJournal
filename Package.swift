// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DailyJournal",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "DailyJournal", targets: ["DailyJournal"])
    ],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "DailyJournal",
            dependencies: [],
            path: "Sources/DailyJournal"
        )
    ]
)
