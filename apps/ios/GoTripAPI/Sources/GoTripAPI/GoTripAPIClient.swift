//
//  GoTripAPIClient.swift
//  GoTripAPI
//
//  Created by Techasit Chinsomrong on 21/12/2569 BE.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

public enum GoTripAPIClient {
    public static func make(serverURL: URL) -> Client {
        let sessionConfiguration = URLSessionConfiguration.default
        sessionConfiguration.timeoutIntervalForRequest = 30
        sessionConfiguration.timeoutIntervalForResource = 60
        return make(
            serverURL: serverURL,
            transport: URLSessionTransport(
                configuration: .init(
                    session: URLSession(configuration: sessionConfiguration)
                )
            )
        )
    }

    public static func make(serverURL: URL, transport: any ClientTransport)
        -> Client
    {
        return Client(
            serverURL: serverURL,
            configuration: Configuration(
                dateTranscoder: FlexibleISO8601DateTranscoder()
            ),
            transport: transport
        )
    }
}
