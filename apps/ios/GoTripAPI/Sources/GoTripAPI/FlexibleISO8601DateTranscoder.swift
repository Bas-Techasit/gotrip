// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import OpenAPIRuntime

struct FlexibleISO8601DateTranscoder: DateTranscoder {

    private let fractionalStyle = Date.ISO8601FormatStyle(
        includingFractionalSeconds: true
    )
    private let nonFractionalStyle = Date.ISO8601FormatStyle()

    func encode(_ date: Date) throws -> String {
        return date.formatted(fractionalStyle)
    }

    func decode(_ dateString: String) throws -> Date {
        guard
            let parsedDate = (try? fractionalStyle.parse(dateString))
                ?? (try? nonFractionalStyle.parse(dateString))
        else {
            throw DecodingError.dataCorrupted(
                .init(
                    codingPath: [],
                    debugDescription: "Invalid date format: \(dateString)"
                )
            )
        }
        return parsedDate
    }
}
