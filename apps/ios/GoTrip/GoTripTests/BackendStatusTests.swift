import Foundation
import GoTripAPI
import OpenAPIRuntime
import Testing

@testable import GoTrip

/// MV pattern: test ที่ model (BackendStatus) ไม่ใช่ View
/// ใช้ PreviewHealthService เป็นตัวปลอม ไม่ต้องเปิด Backend จริง
struct BackendStatusTests {
    @Test(
        "คืนค่า .up พร้อม version และ environment (.staging) เมื่อ API ตอบกลับ 200 OK"
    )
    func upWithStagingEnvironment() async {
        let statusSchema = Components.Schemas.Status(
            service: "gotrip-api",
            version: "1.2.0",
            environment: .staging,
            serverTime: Date()
        )
        let okResponse = Operations.getStatus.Output.Ok(
            body: .json(statusSchema)
        )
        let api = FakeAPI(result: .success(.ok(okResponse)))

        let status = await BackendStatus.load(using: api)

        #expect(status == .up(version: "1.2.0", environment: .staging))
    }

    @Test(
        "คืนค่า .up พร้อม environment (.dev) เมื่อ API ตอบกลับ environment อื่นที่ไม่ใช่ staging"
    )
    func upWithDevEnvironment() async {
        let statusSchema = Components.Schemas.Status(
            service: "gotrip-api",
            version: "1.0.0",
            environment: .dev,
            serverTime: Date()
        )
        let okResponse = Operations.getStatus.Output.Ok(
            body: .json(statusSchema)
        )
        let api = FakeAPI(result: .success(.ok(okResponse)))

        let status = await BackendStatus.load(using: api)

        #expect(status == .up(version: "1.0.0", environment: .dev))
    }

    @Test("คืนค่า .serverError พร้อม detail เมื่อเกิด Internal Server Error (500)")
    func serverErrorWithDetail() async {
        let problem = Components.Schemas.Problem(
            _type: "about/blank",
            title: "Internal Server Error",
            status: 500,
            detail: "Database connection timeout"
        )
        let errorResponse = Components.Responses.InternalError(
            body: .application_problem_plus_json(problem)
        )
        let api = FakeAPI(result: .success(.internalServerError(errorResponse)))

        let status = await BackendStatus.load(using: api)

        #expect(status == .serverError(detail: "Database connection timeout"))
    }

    @Test("คืนค่า .serverError พร้อมเลข status code เมื่อได้รับ undocumented response")
    func undocumentedStatusCode() async {
        let api = FakeAPI(
            result: .success(
                .undocumented(statusCode: 503, UndocumentedPayload())
            )
        )

        let status = await BackendStatus.load(using: api)

        #expect(status == .serverError(detail: "503"))
    }

    @Test("คืนค่า .unreachable เมื่อการเชื่อมต่อล้มเหลวหรือ throw error")
    func unreachableWhenRequestFails() async {
        let api = FakeAPI(result: .failure(URLError(.cannotConnectToHost)))

        let status = await BackendStatus.load(using: api)

        #expect(status == .unreachable)
    }
}

nonisolated struct FakeAPI: APIProtocol {
    let result: Result<Operations.getStatus.Output, any Error>
    func getStatus(_ input: Operations.getStatus.Input) async throws
        -> Operations.getStatus.Output
    {
        try result.get()
    }
}
