import Foundation
import OpenAPIRuntime
import HTTPTypes

struct MockClientTransport: ClientTransport {
    var statusCode: Int
    var jsonString: String
    var contentType: String

    func send(
        _ request: HTTPRequest,
        body: HTTPBody?,
        baseURL: URL,
        operationID: String
    ) async throws -> (
        HTTPResponse, HTTPBody?
    ) {
        let httpResponse = HTTPResponse(
            status: .init(code: statusCode),
            headerFields: [.contentType: contentType]
        )
        
        let responseBody = HTTPBody(jsonString)
        return (httpResponse, responseBody)
    }
}
