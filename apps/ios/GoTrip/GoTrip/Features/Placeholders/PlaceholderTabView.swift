import SwiftUI

/// หน้าว่างของแท็บที่ยังไม่ได้ทำ
struct PlaceholderTabView: View {
    let title: String
    let systemImage: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "ยังไม่เปิดให้ใช้",
                systemImage: systemImage,
                description: Text("หน้า\(title)จะทำในรอบถัดไป")
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.backgroundPrimary)
            .navigationTitle(title)
        }
    }
}

#Preview {
    PlaceholderTabView(title: "สำรวจ", systemImage: "safari")
}
