import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @StateObject private var libraryStore = LibraryStore()

    var body: some View {
        TabView(selection: $selectedTab) {
            // 스타 수 기준으로 정렬된 순서

            // 1. Alamofire - 42,120 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "Alamofire" } ?? libraryStore.libraries[0])
                .tabItem {
                    Image(systemName: "network")
                    Text("Alamofire")
                }
                .tag(0)

            // 2. RxSwift - 24,649 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "RxSwift" } ?? libraryStore.libraries[1])
                .tabItem {
                    Image(systemName: "arrow.triangle.2.circlepath")
                    Text("RxSwift")
                }
                .tag(1)

            // 3. Kingfisher - 24,036 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "Kingfisher" } ?? libraryStore.libraries[2])
                .tabItem {
                    Image(systemName: "photo")
                    Text("Kingfisher")
                }
                .tag(2)

            // 4. Realm - 16,542 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "Realm" } ?? libraryStore.libraries[3])
                .tabItem {
                    Image(systemName: "cylinder")
                    Text("Realm")
                }
                .tag(3)

            // 5. Swinject - 6,627 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "Swinject" } ?? libraryStore.libraries[4])
                .tabItem {
                    Image(systemName: "arrow.triangle.branch")
                    Text("Swinject")
                }
                .tag(4)

            // 6. SDWebImageSwiftUI - 2,472 stars
            LibraryDetailView(library: libraryStore.libraries.first { $0.name == "SDWebImageSwiftUI" } ?? libraryStore.libraries[5])
                .tabItem {
                    Image(systemName: "square.and.arrow.down")
                    Text("SDWeb")
                }
                .tag(5)
        }
        .accentColor(.blue)
        .onAppear {
            // 앱 시작 시 데이터 로드
            if libraryStore.libraries.isEmpty {
                libraryStore.loadLibraries()
            }
        }
    }
}

#Preview {
    ContentView()
}