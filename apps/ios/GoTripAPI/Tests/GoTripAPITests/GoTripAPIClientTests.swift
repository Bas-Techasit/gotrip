import Foundation
import Testing

@testable import GoTripAPI

struct GoTripAPIClientTests {

    @Test("เรียก getStatus() สำเร็จและ Decode serverTime (6 หลัก), version, environment ได้ถูกต้อง")
    func getStatusSuccess() async throws {
        let mockJSON = """
            {
                "service": "gotrip-api",
                "serverTime": "2026-12-21T05:23:46.033311Z",
                "version": "1.2.0",
                "environment": "staging"
            }
            """

        let mockTransport = MockClientTransport(
            statusCode: 200,
            jsonString: mockJSON,
            contentType: "application/json"
        )

        let serverURL = try #require(URL(string: "http://example.test"))
        let client = GoTripAPIClient.make(
            serverURL: serverURL,
            transport: mockTransport
        )

        let output = try await client.getStatus()
        let status = try output.ok.body.json

        #expect(status.version == "1.2.0")
        #expect(status.environment == .staging)

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let components = calendar.dateComponents(
            [.year, .month, .day, .hour, .minute, .second, .nanosecond],
            from: status.serverTime
        )

        #expect(components.year == 2026)
        #expect(components.month == 12)
        #expect(components.day == 21)
        #expect(components.hour == 5)
        #expect(components.minute == 23)
        #expect(components.second == 46)

        let nanoseconds = try #require(components.nanosecond)
        #expect(abs(nanoseconds - 33_311_000) < 1_000)
    }
}
