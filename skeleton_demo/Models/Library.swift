import Foundation

struct Library: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let githubURL: String
    let stars: Int
    let forks: Int
    let openIssues: Int
    let language: String
    let license: String
    let lastUpdated: String
    let category: String
    let color: String

    var formattedStars: String {
        if stars >= 1000 {
            return String(format: "%.1fK", Double(stars) / 1000.0)
        }
        return "\(stars)"
    }

    var formattedForks: String {
        if forks >= 1000 {
            return String(format: "%.1fK", Double(forks) / 1000.0)
        }
        return "\(forks)"
    }
}

class LibraryStore: ObservableObject {
    @Published var libraries: [Library] = []
    @Published var isLoading = false

    init() {
        loadLibraries()
    }

    func loadLibraries() {
        isLoading = true

        // 실제 데이터로 초기화 (스타 수 기준 정렬)
        libraries = [
            Library(
                name: "Alamofire",
                description: "Elegant HTTP Networking in Swift",
                githubURL: "https://github.com/Alamofire/Alamofire",
                stars: 42120,
                forks: 7638,
                openIssues: 46,
                language: "Swift",
                license: "MIT",
                lastUpdated: "Sep 19, 2025",
                category: "Networking",
                color: "blue"
            ),
            Library(
                name: "RxSwift",
                description: "Reactive Programming in Swift",
                githubURL: "https://github.com/ReactiveX/RxSwift",
                stars: 24649,
                forks: 4180,
                openIssues: 44,
                language: "Swift",
                license: "MIT",
                lastUpdated: "Sep 18, 2025",
                category: "Reactive Programming",
                color: "purple"
            ),
            Library(
                name: "Kingfisher",
                description: "A lightweight, pure-Swift library for downloading and caching images from the web",
                githubURL: "https://github.com/onevcat/Kingfisher",
                stars: 24036,
                forks: 2722,
                openIssues: 167,
                language: "Swift",
                license: "MIT",
                lastUpdated: "Sep 18, 2025",
                category: "Image Loading",
                color: "orange"
            ),
            Library(
                name: "Realm",
                description: "Realm is a mobile database: a replacement for Core Data & SQLite",
                githubURL: "https://github.com/realm/realm-swift",
                stars: 16542,
                forks: 2202,
                openIssues: 485,
                language: "Objective-C",
                license: "Apache 2.0",
                lastUpdated: "Sep 18, 2025",
                category: "Database",
                color: "green"
            ),
            Library(
                name: "Swinject",
                description: "Dependency injection framework for Swift with iOS/macOS/Linux",
                githubURL: "https://github.com/Swinject/Swinject",
                stars: 6627,
                forks: 543,
                openIssues: 66,
                language: "Swift",
                license: "MIT",
                lastUpdated: "Sep 18, 2025",
                category: "Dependency Injection",
                color: "red"
            ),
            Library(
                name: "SDWebImageSwiftUI",
                description: "SwiftUI Image loading and Animation framework powered by SDWebImage",
                githubURL: "https://github.com/SDWebImage/SDWebImageSwiftUI",
                stars: 2472,
                forks: 250,
                openIssues: 82,
                language: "Swift",
                license: "MIT",
                lastUpdated: "Sep 19, 2025",
                category: "Image Loading",
                color: "indigo"
            )
        ]

        // 로딩 시뮬레이션
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.isLoading = false
        }
    }
}