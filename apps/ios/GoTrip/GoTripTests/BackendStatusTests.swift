import Foundation
import Testing
@testable import GoTrip

/// MV pattern: test ที่ model (BackendStatus) ไม่ใช่ View
/// ใช้ PreviewHealthService เป็นตัวปลอม ไม่ต้องเปิด Backend จริง
struct BackendStatusTests {
    @Test func upWhenBackendIsHealthy() async {
        let status = await BackendStatus.load(using: PreviewHealthService(result: .success(.init(status: "UP"))))
        #expect(status == .up)
    }

    @Test func downWhenStatusIsNotUp() async {
        let status = await BackendStatus.load(using: PreviewHealthService(result: .success(.init(status: "DOWN"))))
        #expect(status == .down(status: "DOWN"))
    }

    @Test func unreachableWhenRequestFails() async {
        let status = await BackendStatus.load(using: PreviewHealthService(result: .failure(URLError(.cannotConnectToHost))))
        #expect(status == .unreachable)
    }
}
