@testable import AdventOfCode
import Testing

/// One off test to validate that basic data load testing works
struct AdventDayTests {
  @Test
  func initData() {
    let challenge: Day00 = .init()
    #expect(challenge.data.starts(with: "4514"))
  }
}
