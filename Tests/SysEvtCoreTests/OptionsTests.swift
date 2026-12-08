import Testing
@testable import SysEvtCore

@Test func parsesBundlesAndCommand() throws {
    let o = try Options.parse(["--bundle", "a", "--bundle", "b", "--", "/bin/echo", "x"])
    #expect(o.bundles == ["a", "b"])
    #expect(o.command == ["/bin/echo", "x"])
}

@Test func rejectsMissingBundle() {
    #expect(throws: OptionsError.missingBundle) { try Options.parse(["--", "/bin/echo"]) }
    #expect(throws: OptionsError.missingBundle) { try Options.parse([]) }
}

@Test func rejectsMissingCommand() {
    #expect(throws: OptionsError.missingCommand) { try Options.parse(["--bundle", "a"]) }
    #expect(throws: OptionsError.missingCommand) { try Options.parse(["--bundle", "a", "--"]) }
}

@Test func rejectsBundleWithoutValue() {
    #expect(throws: OptionsError.missingBundleValue) { try Options.parse(["--bundle"]) }
}

@Test func rejectsUnknownArgument() {
    #expect(throws: OptionsError.unknown("-x")) { try Options.parse(["-x"]) }
}

@Test func usageStartsWithUsage() {
    #expect(Options.usage.hasPrefix("Usage: "))
}
