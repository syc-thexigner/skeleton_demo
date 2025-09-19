import SwiftUI

@main
struct LibraryCompareApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light) // 선택적: 라이트 모드 고정
        }
    }
}