import Foundation

public struct BoardCellViewModel: Equatable, Identifiable {
    public var id: String { "\(cell.row)-\(cell.col)" }
    public let cell: Cell
    public let tileId: ContentID
}

public struct BoardLayoutFactory {
    public init() {}

    public func placeholderCells(for level: LevelDefinition, seed: UInt64) -> [BoardCellViewModel] {
        var cells: [BoardCellViewModel] = []
        let pool = level.board.tilePool
        for row in 0..<level.board.height {
            for col in 0..<level.board.width {
                let index = Int((UInt64(row * level.board.width + col) + seed) % UInt64(pool.count))
                cells.append(BoardCellViewModel(cell: Cell(row: row, col: col), tileId: pool[index]))
            }
        }
        return cells
    }
}
