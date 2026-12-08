public struct Dispatcher: Sendable {
    let options: Options
    let run: @Sendable ([String]) -> Void
    let log: @Sendable (String) -> Void

    public init(options: Options, run: @escaping @Sendable ([String]) -> Void, log: @escaping @Sendable (String) -> Void) {
        self.options = options
        self.run = run
        self.log = log
    }

    public func terminated(bundleID: String?) {
        guard let id = bundleID, options.bundles.contains(id) else { return }
        log(Log.record(event: "app.terminated", attributes: ["bundle": id]))
        run(options.command)
    }
}
