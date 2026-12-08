import XCTest
@testable import Markdownosaur

final class MarkdownosaurTests: XCTestCase {
    func testSingleNewlineRendersAsLineBreak() throws {
        let rendered = "first line\nsecond line".markdownString()

        XCTAssertEqual(rendered.string, "first line\nsecond line")
    }

    func testHardLineBreakStillRendersAsLineBreak() throws {
        let rendered = "first line  \nsecond line".markdownString()

        XCTAssertEqual(rendered.string, "first line\nsecond line")
    }
}
