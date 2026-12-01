import AoCCommon
import Testing

@Suite("Grid initialiser")
struct GridInitialiserTests {
  @Test
  func `Can initialise a grid with an array of arrays`() {
    let rows = [[1, 2], [3, 4]]
    let grid = Grid(rows: rows)
    #expect(grid.width == 2)
    #expect(grid.height == 2)
  }
}

@Suite("Grid accessors")
struct GridAccessorsTests {
  let grid = Grid(rows: [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ])

  @Test
  func `Subscripts`() {
    let grid = Grid(rows: [[1, 2], [3, 4]])
    #expect(grid.row(0) == [1, 2])
    #expect(grid.row(1) == [3, 4])
    #expect(grid[1, 1] == 4)
    #expect(grid[Cell(0, 0)] == 1)
    #expect(grid.row(-1) == nil)
    #expect(grid.row(2) == nil)
    #expect(grid[0, 2] == nil)
    #expect(grid[Cell(2, 2)] == nil)
  }

  @Test
  func `Positional validations`() {
    let grid = Grid(rows: [[1, 2], [3, 4]])
    #expect(grid.isValidRow(0))
    #expect(grid.isValidRow(1))
    #expect(grid.isValidRow(2) == false)
    #expect(grid.isValidColumn(0))
    #expect(grid.isValidColumn(1))
    #expect(grid.isValidColumn(2) == false)
    #expect(grid.isValid(0, 0))
    #expect(grid.isValid(1, 1))
    #expect(grid.isValid(2, 0) == false)
    #expect(grid.isValid(0, 2) == false)
  }

  @Test
  func `Positional validations using cells`() {
    let grid = Grid(rows: [[1, 2], [3, 4]])
    let validPositions = [(0, 0), (1, 1)].map(Cell.init)
    let invalidPositions = [(2, 0), (0, 2)].map(Cell.init)
    #expect(validPositions.allSatisfy(grid.isValid))
    #expect(invalidPositions.allSatisfy { !grid.isValid($0) })
  }

  @Test
  func `Element accessors`() {
    let grid = Grid(rows: [[1, 2], [3, 4]])
    #expect(grid.element(Cell(0, 0)) == 1)
    #expect(grid.element(Cell(1, 1)) == 4)
    #expect(grid.element(Cell(2, 0)) == nil)
    #expect(grid.element(Cell(0, 2)) == nil)
  }

  @Test
  func `Find element`() {
    #expect(grid.firstCell(for: 2) == Cell(0, 1))
    #expect(grid.firstCell(for: 10) == nil)
  }
}

@Suite("Neighbours within a Grid")
struct GridNeighbours {
  let grid = Grid(rows: [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ])

  @Test
  func `Cell based neighbours`() {
    let cell = Cell(1, 1)
    let allNeighbours = cell.neighbours()
    let orthogonalNeighbours = cell.orthogonalNeighbours()
    let diagonalNeighgbours = cell.diagonalNeighbours()
    #expect(grid.neighbours(cell) == allNeighbours)
    #expect(grid.orthogonalNeighbours(cell) == orthogonalNeighbours)
    #expect(grid.diagonalNeighbours(cell) == diagonalNeighgbours)
  }

  @Test
  func `Cell bassed neighbours in a corner`() {
    let cell = Cell(0, 0)
    #expect(grid.neighbours(cell).count == 3)
    #expect(grid.orthogonalNeighbours(cell).count == 2)
    #expect(grid.diagonalNeighbours(cell).count == 1)
  }

  @Test
  func `Cell based neighbours on a side`() {
    let cell = Cell(1, 0)
    #expect(grid.neighbours(cell).count == 5)
    #expect(grid.orthogonalNeighbours(cell).count == 3)
    #expect(grid.diagonalNeighbours(cell).count == 2)
  }
}

@Suite("Lazy sequences")
struct GridLazyAccessorTests {
  let grid = Grid(rows: [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ])

  @Test
  func `Lazy rows`() {
    for (r, row) in grid.rows.enumerated() {
      #expect(row == grid.row(r))
    }
  }

  @Test
  func `Lazy columns`() {
    var newArray = [[Int]]()
    for column in grid.cols {
      newArray.append(column)
    }

    #expect(newArray == [[1, 4, 7], [2, 5, 8], [3, 6, 9]])
  }
}

@Suite("Grid filter")
struct GridFilterTests {
  let grid = Grid(rows: [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ])

  @Test
  func `Filter even numbers returns correct cells`() {
    let cells = grid.cells { $0 % 2 == 0 }
    let expected: Set<Cell> = [Cell(0, 1), Cell(1, 0), Cell(1, 2), Cell(2, 1)]
    #expect(cells == expected)
    #expect(cells.count == expected.count)
  }

  @Test
  func `Filter with no matches returns empty`() {
    let cells = grid.cells { _ in false }
    #expect(cells.isEmpty)
  }
}

@Suite("Grid Description")
struct GridDescription {
  @Test
  func `Debug string`() {
    let grid = Grid(rows: [[1, 2, 3], [4, 5, 6], [7, 8, 9]])
    let expectation = "123\n456\n789"
    #expect(grid.description == expectation)
  }
}

@Suite("Grid Equatable conformance")
struct GridEquatable {
  @Test
  func `The same grid is equatable`() {
    let grid1: Grid<Int> = Grid(rows: [
      [0, 1, 3],
      [2, 3, 4],
    ])

    let grid2: Grid<Int> = Grid(rows: [
      [0, 1, 3],
      [2, 3, 4],
    ])
    #expect(grid1 == grid2)
  }

  @Test
  func `Differing grids are not equatable`() {
    let grid1: Grid<Int> = Grid(rows: [
      [0, 0, 3],
      [2, 0, 4],
    ])

    let grid2: Grid<Int> = Grid(rows: [
      [0, 1, 3],
      [2, 3, 4],
    ])
    #expect(grid1 != grid2)
  }
}

@Suite("Grid mapGrid")
struct GridMapGridTests {
  let intGrid = Grid(rows: [
    [1, 2, 3],
    [4, 5, 6],
  ])

  @Test
  func `mapGrid preserves shape and applies transform`() {
    let doubled = intGrid.mapGrid { $0 * 2 }

    #expect(doubled.width == intGrid.width)
    #expect(doubled.height == intGrid.height)

    // Values transformed in row-major order
    #expect(doubled.row(0) == [2, 4, 6])
    #expect(doubled.row(1) == [8, 10, 12])
  }

  @Test
  func `mapGrid supports changing element type`() {
    let charGrid = intGrid.mapGrid { Character("\($0)") }

    #expect(charGrid.width == intGrid.width)
    #expect(charGrid.height == intGrid.height)

    #expect(charGrid.row(0) == ["1", "2", "3"])
    #expect(charGrid.row(1) == ["4", "5", "6"])
  }

  @Test
  func `mapGrid on 1x1 grid`() {
    let grid = Grid(rows: [[42]])
    let stringGrid = grid.mapGrid { "v\($0)" }

    #expect(stringGrid.width == 1)
    #expect(stringGrid.height == 1)
    #expect(stringGrid.row(0) == ["v42"])
  }
}

@Suite("Grid iterateMap")
struct GridIterateMapTests {
  let grid = Grid(rows: [
    [1, 2],
    [3, 4],
  ])

  @Test
  func `iterateMap repeatedly applies the element transform`() {
    let sequence = grid.iterateMap { $0 + 1 }

    let states = Array(sequence.prefix(3))

    #expect(states.count == 3)

    #expect(states[0] == grid)

    #expect(states[1] == Grid(rows: [
      [2, 3],
      [4, 5],
    ]))

    #expect(states[2] == Grid(rows: [
      [3, 4],
      [5, 6],
    ]))
  }
}
