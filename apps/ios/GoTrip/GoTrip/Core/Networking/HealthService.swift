import SwiftUI

/// ผลจาก GET /actuator/health ของ Spring Boot เช่น {"status":"UP"}
struct HealthResponse: Decodable, Sendable, Equatable {
    let status: String
}

/// สัญญาของ service ที่เช็กว่า Backend พร้อมหรือไม่
/// เป็น protocol เพื่อสลับตัวจริง / ตัวปลอม (test, Preview) ได้
protocol HealthChecking: Sendable {
    func check() async throws -> HealthResponse
}

/// ตัวจริง เรียก Backend ผ่าน URLSession
/// จะถูกแทนด้วย client ที่ generate จาก openapi.yaml (GET /api/v1/status) ใน E1
struct URLSessionHealthService: HealthChecking {
    let baseURL: URL
    var session: URLSession = .shared

    func check() async throws -> HealthResponse {
        var request = URLRequest(url: baseURL.appending(path: "actuator/health"))
        request.timeoutInterval = 5
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(HealthResponse.self, from: data)
    }
}

/// ตัวปลอมสำหรับ Preview — คืนค่าที่กำหนด ไม่ต้องเปิด Backend
struct PreviewHealthService: HealthChecking {
    let result: Result<HealthResponse, Error>
    func check() async throws -> HealthResponse { try result.get() }
}

/// ช่องใน Environment ให้ View ดึง service ไปใช้
/// ค่าเริ่มต้นเป็นตัวที่ "เชื่อมต่อไม่ได้" เพื่อให้เห็นชัดถ้าลืมฉีดตัวจริงใน GoTripApp
extension EnvironmentValues {
    @Entry var healthService: any HealthChecking = PreviewHealthService(result: .failure(URLError(.notConnectedToInternet)))
}
