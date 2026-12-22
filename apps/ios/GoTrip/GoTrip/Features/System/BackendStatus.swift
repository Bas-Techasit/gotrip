import Foundation
import GoTripAPI

enum BackendEnvironment: String {
    case dev, staging
}

/// สถานะการเชื่อมต่อ Backend (Model)
/// logic ทั้งหมดอยู่ที่นี่ View แค่เรียก load แล้วแสดงผล
enum BackendStatus: Equatable, Sendable {
    case checking
    case up(version: String, environment: BackendEnvironment)
    case serverError(detail: String?)
    case unreachable

    /// เรียก service แล้วแปลงผลเป็นสถานะ ไม่ throw — ทุกกรณีกลายเป็นสถานะที่แสดงได้
    static func load(using service: any APIProtocol) async -> BackendStatus {
        do {
            switch try await service.getStatus() {
            case .ok(let ok):
                let status = try ok.body.json
                let environment: BackendEnvironment =
                    switch status.environment {
                    case .dev: .dev
                    case .staging: .staging
                    }
                return .up(version: status.version, environment: environment)

            case .internalServerError(let error):
                return .serverError(
                    detail: try error.body.application_problem_plus_json.detail
                )
                
            case .undocumented(let code, _):
                return serverError(detail: String(code))
            }
        } catch {
            return .unreachable
        }
    }
}
