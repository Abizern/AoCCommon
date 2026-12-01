import AoCCommon
import Testing

@Suite("Real Modulo function")
struct RealModulo {
  @Test
  func `mod function`() {
    #expect(mod(10, 10) == 0)
    #expect(mod(13, 10) == 3)
    #expect(mod(-10, 10) == 0)
    #expect(mod(-2, 10) == 8)
  }
}
