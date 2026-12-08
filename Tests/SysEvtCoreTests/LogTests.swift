import Foundation
import Testing
@testable import SysEvtCore

@Test func formatsOtelRecord() throws {
    let date = Date(timeIntervalSince1970: 1_765_180_800.5)
    let tz = TimeZone(identifier: "Asia/Shanghai")!
    let line = Log.record(event: "app.terminated", attributes: ["bundle": "a"], date: date, timeZone: tz)
    let obj = try JSONSerialization.jsonObject(with: Data(line.utf8)) as! [String: Any]
    #expect(obj["timeUnixNano"] as? String == "1765180800500000000")
    #expect(obj["time"] as? String == "2025-12-08T16:00:00.500+08:00[Asia/Shanghai]")
    #expect(obj["body"] as? String == "app.terminated")
    #expect((obj["attributes"] as? [String: String])?["bundle"] == "a")
}
