import GoTripAPI
import SwiftUI

/// หน้าทริปของฉัน (ยังเป็นโครงเปล่าใน M0)
/// MV pattern: View ถือ state ของหน้าเองด้วย @State และดึง service จาก Environment
struct MyTripsView: View {
    @Environment(\.api) private var api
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
        backendStatus = await BackendStatus.load(using: api)
    }
}

#if DEBUG
    #Preview("Backend UP") {
        let statusSchema = Components.Schemas.Status(
            service: "gotrip-api",
            version: "1.2.0",
            environment: .staging,
            serverTime: Date()
        )
        let okResponse = Operations.getStatus.Output.Ok(
            body: .json(statusSchema)
        )

        MyTripsView()
            .environment(
                \.api,
                FakeAPI(
                    statusResult: .success(.ok(okResponse)),
                    sessionResult: .failure(URLError(.notConnectedToInternet))
                )
            )
    }
#endif

#Preview("เชื่อมต่อไม่ได้") {
    MyTripsView()
        .environment(\.api, UnavailableAPI())
}
