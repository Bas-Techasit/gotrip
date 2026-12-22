//
//  APIEnvironment.swift
//  GoTrip
//
//  Created by Techasit Chinsomrong on 22/12/2569 BE.
//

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
