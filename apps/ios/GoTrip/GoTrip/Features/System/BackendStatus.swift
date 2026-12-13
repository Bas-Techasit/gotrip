import Foundation

/// สถานะการเชื่อมต่อ Backend (Model)
/// logic ทั้งหมดอยู่ที่นี่ View แค่เรียก load แล้วแสดงผล
enum BackendStatus: Equatable, Sendable {
    case checking
    case up
    case down(status: String)
    case unreachable

    /// เรียก service แล้วแปลงผลเป็นสถานะ ไม่ throw — ทุกกรณีกลายเป็นสถานะที่แสดงได้
    static func load(using service: any HealthChecking) async -> BackendStatus {
        do {
            let health = try await service.check()
            return health.status == "UP" ? .up : .down(status: health.status)
        } catch {
            return .unreachable
        }
    }
}
