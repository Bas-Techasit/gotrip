import SwiftUI

@main
struct GoTripApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
                // ฉีด service ตัวจริงเข้า Environment ครั้งเดียวที่นี่
                // ทุก View ข้างในดึงไปใช้ได้ด้วย @Environment(\.healthService)
                .environment(\.healthService, URLSessionHealthService(baseURL: AppConfig.apiBaseURL))
        }
    }
}
