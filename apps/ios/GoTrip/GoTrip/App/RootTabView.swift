import GoTripAPI
import SwiftUI

/// แท็บหลัก 4 แท็บของแอป ตามหน้า UI สี
/// ยังใช้สีของระบบไปก่อน สีจริงมาพร้อม issue Design Token
struct RootTabView: View {
    var body: some View {
        TabView {
            Tab("ทริปของฉัน", systemImage: "suitcase") {
                MyTripsView()
            }
            Tab("สำรวจ", systemImage: "safari") {
                PlaceholderTabView(title: "สำรวจ", systemImage: "safari")
            }
            Tab("กิจกรรม", systemImage: "bell") {
                PlaceholderTabView(title: "กิจกรรม", systemImage: "bell")
            }
            Tab("โปรไฟล์", systemImage: "person.crop.circle") {
                PlaceholderTabView(
                    title: "โปรไฟล์",
                    systemImage: "person.crop.circle"
                )
            }
        }
    }
}

#Preview {
    RootTabView()
        .environment(
            \.api,
            GoTripAPIClient.make(serverURL: AppConfig.apiBaseURL)
        )
}
