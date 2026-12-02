import AoCCommon
import Testing

@Suite("Counting frequencies")
struct CountingTests {
  @Test
  func `frequencies counts each value`() {
    #expect([3, 4, 2, 1, 3, 3].frequencies() == [3: 3, 4: 1, 2: 1, 1: 1])
  }

  @Test
  func `frequencies of an empty sequence is empty`() {
    #expect([Int]().frequencies().isEmpty)
  }

  @Test
  func `frequencies works on characters`() {
    #expect("abca".frequencies() == ["a": 2, "b": 1, "c": 1])
  }

  @Test
  func `frequencyPairs counts each value`() {
    // Tuples aren't Equatable and the order is unspecified, so sort and compare fields.
    let pairs = [3, 4, 2, 1, 3, 3].frequencyPairs().sorted { $0.value < $1.value }
    #expect(pairs.map(\.value) == [1, 2, 3, 4])
    #expect(pairs.map(\.count) == [1, 1, 3, 1])
  }

  @Test
  func `frequencyPairs of an empty sequence is empty`() {
    #expect([Int]().frequencyPairs().isEmpty)
  }
}
