import XCTest
@testable import EudoraStore

/// Non-ASCII characters in a From line are shown in red; these pin the cutting.
final class NonASCIIRunsTests: XCTestCase {

    /// The real one: `uspto.gọv`, with U+1ECD for the o.
    func testHomographDomainIsolatesTheLookalikeLetter() {
        let from = "\"USPTO\" <teas@uspto.g\u{1ECD}v>"
        XCTAssertEqual(NonASCIIRuns.split(from), [
            .init("\"USPTO\" <teas@uspto.g", nonASCII: false),
            .init("\u{1ECD}", nonASCII: true),
            .init("v>", nonASCII: false),
        ])
        XCTAssertTrue(NonASCIIRuns.containsNonASCII(from))
    }

    func testPlainASCIIIsOneUnmarkedRun() {
        let from = "USPTO No-Reply <usptonoreply@uspto.gov>"
        XCTAssertEqual(NonASCIIRuns.split(from), [.init(from, nonASCII: false)])
        XCTAssertFalse(NonASCIIRuns.containsNonASCII(from))
    }

    func testEmptyGivesNoRuns() {
        XCTAssertEqual(NonASCIIRuns.split(""), [])
    }

    /// Cyrillic а (U+0430) for Latin a, twice and adjacent: one run.
    func testAdjacentNonASCIIMerge() {
        XCTAssertEqual(NonASCIIRuns.split("p\u{0430}\u{0430}l"), [
            .init("p", nonASCII: false),
            .init("\u{0430}\u{0430}", nonASCII: true),
            .init("l", nonASCII: false),
        ])
    }

    /// Plain o plus a combining dot below looks the same as U+1ECD and must be
    /// marked as a whole letter, not leave the o black.
    func testDecomposedLetterIsMarkedWhole() {
        let runs = NonASCIIRuns.split("go\u{0323}v")
        XCTAssertEqual(runs, [
            .init("g", nonASCII: false),
            .init("o\u{0323}", nonASCII: true),
            .init("v", nonASCII: false),
        ])
    }

    func testRunsReassembleToTheInput() {
        let s = "Jos\u{E9} \u{201C}Pep\u{E9}\u{201D} <jose@example.com>"
        XCTAssertEqual(NonASCIIRuns.split(s).map(\.text).joined(), s)
    }
}
