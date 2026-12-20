import SwiftUI

/// หน้าทริปของฉัน (ยังเป็นโครงเปล่าใน M0)
/// MV pattern: View ถือ state ของหน้าเองด้วย @State และดึง service จาก Environment
struct MyTripsView: View {
    @Environment(\.healthService) private var healthService
    @State private var backendStatus: BackendStatus = .checking

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Spacing.xl) {
                    BackendStatusCard(
                        status: backendStatus,
                        baseURL: AppConfig.apiBaseURL.absoluteString,
                        onRetry: refresh
                    )
                    ContentUnavailableView(
                        "ยังไม่มีทริป",
                        systemImage: "suitcase",
                        description: Text("รายการทริปจะมาใน M2")
                    )
                }
                .padding(Spacing.lg)
            }
            .background(.backgroundPrimary)
            .navigationTitle("ทริปของฉัน")
            .refreshable { await refresh() }
            .task { await refresh() }
        }
    }

    private func refresh() async {
        backendStatus = .checking
        backendStatus = await BackendStatus.load(using: healthService)
    }
}

#Preview("Backend UP") {
    MyTripsView()
        .environment(\.healthService, PreviewHealthService(result: .success(.init(status: "UP"))))
}

#Preview("เชื่อมต่อไม่ได้") {
    MyTripsView()
        .environment(\.healthService, PreviewHealthService(result: .failure(URLError(.cannotConnectToHost))))
}
