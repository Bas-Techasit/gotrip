import SwiftUI
import GoTripAPI

extension EnvironmentValues {
    @Entry var api: any APIProtocol = UnavailableAPI()
}

nonisolated struct UnavailableAPI: APIProtocol {
    func getStatus(_ input: Operations.getStatus.Input) async throws
        -> Operations.getStatus.Output
    {
        throw URLError(.notConnectedToInternet)
    }
}

#if DEBUG
nonisolated struct FakeAPI: APIProtocol {
    let result: Result<Operations.getStatus.Output, any Error>
    func getStatus(_ input: Operations.getStatus.Input) async throws
        -> Operations.getStatus.Output
    {
        try result.get()
    }
}
#endif
