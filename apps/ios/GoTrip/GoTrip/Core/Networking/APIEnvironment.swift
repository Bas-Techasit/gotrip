import GoTripAPI
import SwiftUI

extension EnvironmentValues {
    @Entry var api: any APIProtocol = UnavailableAPI()
}

nonisolated struct UnavailableAPI: APIProtocol {
    func getStatus(_ input: Operations.getStatus.Input) async throws
        -> Operations.getStatus.Output
    {
        throw URLError(.notConnectedToInternet)
    }

    func createSession(_ input: Operations.createSession.Input) async throws
        -> Operations.createSession.Output
    {
        throw URLError(.notConnectedToInternet)
    }
}

nonisolated struct FakeAPI: APIProtocol {
    nonisolated struct NotStubbed: Error {}

    var statusResult: Result<Operations.getStatus.Output, any Error> = .failure(NotStubbed())
    var sessionResult: Result<Operations.createSession.Output, any Error> = .failure(NotStubbed())

    func getStatus(_ input: Operations.getStatus.Input) async throws
        -> Operations.getStatus.Output
    {
        try statusResult.get()
    }

    func createSession(_ input: Operations.createSession.Input) async throws
        -> Operations.createSession.Output
    {
        try sessionResult.get()
    }
}
