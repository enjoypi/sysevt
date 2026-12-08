import Foundation

public enum Log {
    public static func record(
        event: String,
        attributes: [String: String],
        date: Date = Date(),
        timeZone: TimeZone = .current
    ) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        formatter.timeZone = timeZone
        let nanos = UInt64((date.timeIntervalSince1970 * 1_000).rounded()) * 1_000_000
        let obj: [String: Any] = [
            "timeUnixNano": String(nanos),
            "time": "\(formatter.string(from: date))[\(timeZone.identifier)]",
            "body": event,
            "attributes": attributes,
        ]
        let data = try! JSONSerialization.data(withJSONObject: obj, options: [.sortedKeys, .withoutEscapingSlashes])
        return String(decoding: data, as: UTF8.self)
    }
}
