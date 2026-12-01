# Parsing

Common parsers for the input strings in Advent of Code problems

Parsing is mainly provided through the [swift-parsing](https://swiftpackageindex.com/pointfreeco/swift-parsing) libary.
It is not re-exported: add `import Parsing` (and a dependency on the `Parsing` product) when composing parsers directly. The `String` extensions below need only `import AoCCommon`.

The smaller parsers provided can be used to compose more custom parsers when needed, but more common inputs are parsed 
through extensions on `String`, and these should be preferred

## Topics

### Number Parsers
- ``NumberPair``
- ``NumberPairs``
- ``NumberLine``
- ``NumberLines``
- ``NumberList``

### Digit Parsers
- ``SingleDigitLineParser``
- ``SingleDigitLinesParser``

### Grid Parsers
- ``SingleDigitGridParser``

### Lines of Text
- ``LinesParser``
- ``CharacterLineParser``
- ``CharacterLinesParser``

### String extensions
- ``Swift/String/lines()``
- ``Swift/String/characterLines()``
- ``Swift/String/numberRanges()``
- ``Swift/String/numbers()``

