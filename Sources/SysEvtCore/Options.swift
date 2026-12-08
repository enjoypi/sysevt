public enum OptionsError: Error, Equatable {
    case missingBundle
    case missingBundleValue
    case missingCommand
    case unknown(String)
}

public struct Options: Sendable {
    public let bundles: Set<String>
    public let command: [String]

    public static let usage = "Usage: sysevt --bundle <bundleID>... -- <command> [args...]"

    public static func parse(_ args: [String]) throws -> Options {
        var bundles = Set<String>()
        var rest = args[...]
        while let arg = rest.popFirst() {
            switch arg {
            case "--bundle":
                guard let value = rest.popFirst() else { throw OptionsError.missingBundleValue }
                bundles.insert(value)
            case "--":
                guard !bundles.isEmpty else { throw OptionsError.missingBundle }
                guard !rest.isEmpty else { throw OptionsError.missingCommand }
                return Options(bundles: bundles, command: Array(rest))
            default:
                throw OptionsError.unknown(arg)
            }
        }
        throw bundles.isEmpty ? OptionsError.missingBundle : OptionsError.missingCommand
    }
}
