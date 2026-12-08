import AppKit
import SysEvtCore

func emit(_ line: String) {
    FileHandle.standardOutput.write(Data((line + "\n").utf8))
}

func launch(_ command: [String]) {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: command[0])
    process.arguments = Array(command.dropFirst())
    process.terminationHandler = { p in
        emit(Log.record(event: "command.exited", attributes: ["status": String(p.terminationStatus)]))
    }
    do {
        try process.run()
    } catch {
        emit(Log.record(event: "command.failed", attributes: ["error": "\(error)"]))
    }
}

let options: Options
do {
    options = try Options.parse(Array(CommandLine.arguments.dropFirst()))
} catch {
    FileHandle.standardError.write(Data("\(error)\n\(Options.usage)\n".utf8))
    exit(2)
}

let dispatcher = Dispatcher(options: options, run: launch, log: emit)
let center = NSWorkspace.shared.notificationCenter
let token = center.addObserver(forName: NSWorkspace.didTerminateApplicationNotification, object: nil, queue: .main) { note in
    let app = note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication
    dispatcher.terminated(bundleID: app?.bundleIdentifier)
}
emit(Log.record(event: "watcher.started", attributes: ["bundles": options.bundles.sorted().joined(separator: ",")]))
withExtendedLifetime(token) { RunLoop.main.run() }
