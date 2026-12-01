import AoCCommon
import Testing

@Suite("Test String Parsing extensions")
struct StringParsingTests {
  @Test
  func `String.lines()`() throws {
    let str = "abcd123--\nwxyz"
    try #expect(str.lines() == ["abcd123--", "wxyz"])
  }

  @Test
  func `String.characterLines()`() throws {
    let str =
      """
      AB
      CD
      """

    try #expect(str.characterLines() == [[Character("A"), Character("B")], [Character("C"), Character("D")]])
  }

  @Test
  func `String.numberRanges()`() throws {
    let str = "10-12,13-15"
    let parsed = try str.numberRanges()
    #expect(parsed.count == 2)
    #expect(parsed[0] == (10, 12))
    #expect(parsed[1] == (13, 15))
  }

  @Test
  func `String.numbers()`() throws {
    let str = "1\n-2\n3\n"
    try #expect(str.numbers() == [1, -2, 3])
  }
}
