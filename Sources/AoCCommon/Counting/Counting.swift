import Foundation

public extension Sequence where Element: Hashable {
  /// Count how many times each value occurs in the sequence.
  ///
  /// ```swift
  /// [3, 4, 2, 1, 3, 3].frequencies()
  /// // [3: 3, 4: 1, 2: 1, 1: 1]
  /// ```
  ///
  /// - Returns: A dictionary mapping each distinct element to the number of
  ///   times it appears.
  @inlinable
  func frequencies() -> [Element: Int] {
    reduce(into: [:]) { counts, element in
      counts[element, default: 0] += 1
    }
  }

  /// Count how many times each value occurs in the sequence, as an array of
  /// `(value, count)` pairs.
  ///
  /// The pairs are in no particular order.
  ///
  /// ```swift
  /// [3, 4, 2, 1, 3, 3].frequencyPairs()
  /// // [(value: 3, count: 3), (value: 4, count: 1), (value: 2, count: 1), (value: 1, count: 1)]
  /// ```
  ///
  /// - Returns: An array with one `(value, count)` pair for each distinct
  ///   element.
  @inlinable
  func frequencyPairs() -> [(value: Element, count: Int)] {
    frequencies().map { (value: $0.key, count: $0.value) }
  }
}
