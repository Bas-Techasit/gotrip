import GoTripAPI
import SwiftUI

@main
struct GoTripApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(
                    \.api,
                    GoTripAPIClient.make(serverURL: AppConfig.apiBaseURL)
                )
        }
    }
}
