import AoCCommon
import Parsing
import Testing

@Suite("Test NumberPair")
struct NumberPairTests {
  @Test
  func `Default separates on commas`() throws {
    let str = "1,2"
    try #expect(NumberPair().parse(str) == (1, 2))
  }

  @Test
  func `Use a space separator`() throws {
    let str = "1 2"
    let parser = NumberPair(separator: " ")
    try #expect(parser.parse(str) == (1, 2))
  }

  @Test
  func `Transform the tuples`() throws {
    let str = "1 2"
    let parser = NumberPair(separator: " ") { a, b -> Int in
      a + b
    }
    try #expect(parser.parse(str) == 3)
  }

  @Test
  func `Multiple Lines`() throws {
    let str =
      """
      1,2
      3,4
      """
    let parser = Many {
      NumberPair()
    } separator: {
      "\n"
    } terminator: {
      End()
    }

    let parsed = try parser.parse(str)
    #expect(parsed[0] == (1, 2))
    #expect(parsed[1] == (3, 4))
  }
}

@Suite("Test NumberPairs")
struct NumberPairsTests {
  @Test
  func `default separator`() throws {
    let str =
      """
      1,2
      3,4
      """
    let parsed = try NumberPairs().parse(str)
    #expect(parsed[0] == (1, 2))
    #expect(parsed[1] == (3, 4))
  }
}

@Suite("Test NumberLine")
struct NumberLineTests {
  @Test
  func `Default separats on commas`() throws {
    let str = "1,2,3,4"
    let parsed = try NumberLine().parse(str)
    #expect(parsed == [1, 2, 3, 4])
  }

  @Test
  func `Separate on spaces`() throws {
    let str = "1 2 3 4"
    let parsed = try NumberLine(separator: " ").parse(str)
    #expect(parsed == [1, 2, 3, 4])
  }

  @Test
  func `Transformer`() throws {
    let str = "1 2 3 4"
    let parsed = try NumberLine(separator: " ") {
      $0 * 2
    }.parse(str)
    #expect(parsed == [2, 4, 6, 8])
  }
}

@Suite("Test NumberLines")
struct NumberrLinesTests {
  @Test
  func defaultSeparator() throws {
    let str =
      """
      1,2,3
      4,5,6
      """
    let parsed = try NumberLines().parse(str)
    #expect(parsed[0] == [1, 2, 3])
    #expect(parsed[1] == [4, 5, 6])
  }
}

@Suite("SingleDigitLineParser Test")
struct SingleDightLineParserTests {
  @Test
  func `Parse a single line`() throws {
    let str = "123"
    let parsed = try SingleDigitLineParser().parse(str)
    #expect(parsed == [1, 2, 3])
  }

  @Test
  func `Transform`() throws {
    let str = "123"
    let parser = SingleDigitLineParser { $0 * 2 }
    #expect(try parser.parse(str) == [2, 4, 6])
  }
}

@Suite("SingleDigitLinesParser Test")
struct SingleDightLinesParserTests {
  @Test
  func `parse single line`() throws {
    let str =
      """
      123
      456
      789
      """
    let parsed = try SingleDigitLinesParser().parse(str)
    #expect(parsed[0] == [1, 2, 3])
    #expect(parsed[1] == [4, 5, 6])
    #expect(parsed[2] == [7, 8, 9])
  }

  @Test
  func transform() throws {
    let str =
      """
      123
      456
      """
    let parser = SingleDigitLinesParser { $0 * 2 }
    let parsed = try parser.parse(str)
    #expect(parsed[0] == [2, 4, 6])
    #expect(parsed[1] == [8, 10, 12])
  }
}

@Suite("Parsing Number ranges")
struct NumberRangeParserTests {
  @Test
  func `Parse a single range`() throws {
    let str = "124-126"
    let parsed = try NumberRange().parse(str)
    #expect(parsed == (124, 126))
  }

  @Test
  func `Parse a line of number ranges`() throws {
    let str = "124-126,82-99,1111-536854"
    let parsed = try NumberRanges().parse(str)
    #expect(parsed.count == 3)
    #expect(parsed[0] == (124, 126))
    #expect(parsed[1] == (82, 99))
    #expect(parsed[2] == (1111, 536_854))
  }

  @Test
  func `Parse multiple number ranges on a line`() throws {
    let str = "1-2\n3-4"
    let parsed = try NumberRangeLines().parse(str)
    #expect(parsed.count == 2)
    #expect(parsed[0] == (1, 2))
    #expect(parsed[1] == (3, 4))
  }
}

@Suite("Test NumberList")
struct NumberListTests {
  @Test
  func `Parses one number per line`() throws {
    let str =
      """
      199
      -200
      208
      """
    try #expect(NumberList().parse(str) == [199, -200, 208])
  }

  @Test
  func `Accepts a trailing newline`() throws {
    try #expect(NumberList().parse("1\n2\n") == [1, 2])
  }

  @Test
  func `Transforms each number`() throws {
    let parser = NumberList { $0 * 2 }
    try #expect(parser.parse("1\n2\n3") == [2, 4, 6])
  }

  @Test
  func `Fails on a line with more than one number`() {
    #expect(throws: (any Error).self) {
      try NumberList().parse("1\n2 3\n4")
    }
  }

  @Test
  func `Fails on a blank line in the middle`() {
    #expect(throws: (any Error).self) {
      try NumberList().parse("1\n\n2")
    }
  }
}
