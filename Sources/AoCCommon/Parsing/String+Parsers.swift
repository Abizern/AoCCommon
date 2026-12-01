import Foundation
import Parsing

public extension String {
  /// Parses the string into an array of lines `([String])` separated by newline characters.
  ///
  /// For example, given an input:
  /// ```string
  /// """
  /// abc
  /// def
  /// """
  /// ```
  ///
  /// the parser returns
  /// ```swift
  /// ["abc", "def"]
  /// ```
  ///
  /// - Returns: An array of `String`, one for each line in the input.
  /// - Throws: A parsing error if the input does not represent a sequence of
  ///   newline-separated lines.
  @inlinable
  func lines() throws -> [String] {
    try LinesParser().parse(self)
  }

  /// Parses the string into an array of character `([[Character]])` lines.
  ///
  /// Each line is parsed as a sequence of characters up to (but not including)
  /// a newline. The entire input must consist solely of newline-separated lines.
  /// If the contents do not match this structure, the method throws a parsing
  /// error.
  ///
  /// for example, given an input:
  /// ```string
  /// """
  /// ab
  /// cd
  /// """
  /// ```
  ///
  /// the parser returns
  /// ```swift
  /// [['a', 'b'], ['c', 'd']]
  /// ```
  ///
  /// - Returns: A 2D array, where each inner array contains the characters of
  ///   one line.
  /// - Throws: A parsing error if the input is not a sequence of newline-
  ///   separated character lines.
  @inlinable
  func characterLines() throws -> [[Character]] {
    try CharacterLinesParser().parse(self)
  }

  /// Parse a single line of number ranges into an array of tuples
  ///
  /// A common input pattern is to have a list of number ranges on a single line.
  /// This can be parsed into an array of tuples. The numbers are separated by a "-"
  /// and each range is separated by a "," with no spaces in between.
  ///
  /// For example, given the input:
  /// ```swift
  /// try "1-2,10-16".numberRanges() // -> [(1, 2), (10, 16)]
  /// ```
  @inlinable
  func numberRanges() throws -> [(Int, Int)] {
    try NumberRanges().parse(self)
  }

  /// Parses the string into an array of integers, one per line.
  ///
  /// A common input pattern is a list of numbers with one number on each line.
  /// Numbers may be negative, and a trailing newline is accepted.
  ///
  /// For example, given the input:
  /// ```swift
  /// try "1\n-2\n3\n".numbers() // -> [1, -2, 3]
  /// ```
  ///
  /// - Returns: An array of `Int`, one for each line in the input.
  /// - Throws: A parsing error if any line is not a single integer.
  @inlinable
  func numbers() throws -> [Int] {
    try NumberList().parse(self)
  }
}
