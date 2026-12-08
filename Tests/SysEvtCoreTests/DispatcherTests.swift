import Testing
@testable import SysEvtCore

final class Recorder: @unchecked Sendable {
    var commands: [[String]] = []
    var logs: [String] = []
}

@Test func runsCommandOnlyForWatchedBundle() {
    let r = Recorder()
    let d = Dispatcher(
        options: Options(bundles: ["a"], command: ["/bin/true"]),
        run: { r.commands.append($0) },
        log: { r.logs.append($0) }
    )
    d.terminated(bundleID: "a")
    d.terminated(bundleID: "b")
    d.terminated(bundleID: nil)
    #expect(r.commands == [["/bin/true"]])
    #expect(r.logs.count == 1)
    #expect(r.logs[0].contains("\"bundle\":\"a\""))
}
