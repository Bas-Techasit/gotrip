import Foundation
import Testing

@testable import GoTripAPI

struct FlexibleISO8601DateTranscoderXCTests {
    private let transcoder = FlexibleISO8601DateTranscoder()

    @Test("Decode ISO8601 ที่มีเศษวินาที 6 หลัก (Microseconds)")
    func decodeSixDigitFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46.033311Z"
        let date = try transcoder.decode(serverTime)

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let components = calendar.dateComponents(
            [.year, .month, .day, .hour, .minute, .second, .nanosecond],
            from: date
        )

        #expect(components.year == 2026)
        #expect(components.month == 12)
        #expect(components.day == 21)
        #expect(components.hour == 5)
        #expect(components.minute == 23)
        #expect(components.second == 46)

        // 0.033311 วินาที = 33,311,000 nanoseconds (เผื่อค่าความคลาดเคลื่อนของ Double เล็กน้อย)
        let nanoseconds = try #require(components.nanosecond)
        #expect(abs(nanoseconds - 33_311_000) < 1_000)
    }

    @Test("Decode ISO8601 ที่มีเศษวินาที 3 หลัก (Milliseconds)")
    func decodeThreeDigitFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46.120Z"
        let date = try transcoder.decode(serverTime)

        // 1797830626 คือ Unix Timestamp ของ 2026-12-21T05:23:46Z
        #expect(abs(date.timeIntervalSince1970 - 1797830626.120) < 0.0001)
    }

    @Test("Decode ISO8601 ที่ไม่มีเศษวินาที")
    func decodeWithoutFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46Z"
        let date = try transcoder.decode(serverTime)

        #expect(date.timeIntervalSince1970 == 1797830626.0)
    }

    @Test("โยน DecodingError เมื่อรูปแบบวันที่ไม่ถูกต้อง")
    func decodeInvalidFormatThrows() {
        let invalidTime = "21/12/2026"

        #expect(throws: DecodingError.self) {
            try transcoder.decode(invalidTime)
        }
    }
}
