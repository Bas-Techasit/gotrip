import XCTest

@testable import GoTripAPI

final class FlexibleISO8601DateTranscoderXCTests: XCTestCase {
    private let transcoder = FlexibleISO8601DateTranscoder()

    func testDecodeSixDigitFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46.033311Z"
        let date = try transcoder.decode(serverTime)

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let components = calendar.dateComponents([.second, .nanosecond], from: date)

        XCTAssertEqual(components.second, 46)
        let nanoseconds = try XCTUnwrap(components.nanosecond)
        XCTAssertEqual(Double(nanoseconds), 33_311_000, accuracy: 1_000)
    }

    func testDecodeThreeDigitFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46.120Z"
        let date = try transcoder.decode(serverTime)

        XCTAssertEqual(date.timeIntervalSince1970, 1797830626.120, accuracy: 0.0001)
    }

    func testDecodeWithoutFractionalSeconds() throws {
        let serverTime = "2026-12-21T05:23:46Z"
        let date = try transcoder.decode(serverTime)

        XCTAssertEqual(date.timeIntervalSince1970, 1797830626.0)
    }

    func testDecodeInvalidFormatThrows() {
        let invalidTime = "21/12/2026"

        XCTAssertThrowsError(try transcoder.decode(invalidTime)) { error in
            XCTAssertTrue(error is DecodingError)
        }
    }
}
