import AoCCommon
import Testing

@Suite("Solve Linear Diophantine simultaneus equations")
struct LinearDiophantine {
  @Test
  func `System with solution`() {
    guard let result = diophantineEEA(ax: 94, bx: 22, ay: 34, by: 67, cx: 8400, cy: 5400)
    else {
      #expect(Bool(false), "This should not be nil")
      return
    }
    #expect(result.m == 80)
    #expect(result.n == 40)
  }

  @Test
  func `System with no solutions`() {
    #expect(diophantineEEA(ax: 26, bx: 67, ay: 66, by: 21, cx: 12748, cy: 12176) == nil)
  }
}
