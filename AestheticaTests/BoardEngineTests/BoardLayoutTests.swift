import XCTest
@testable import AestheticaApp

final class BoardLayoutTests: XCTestCase {
    func test_allFirstPlayableBoards_whenLoaded_areSevenBySeven() throws {
        let registry = try ContentRegistry.loadBundled()

        for level in registry.levels {
            XCTAssertEqual(level.board.width, 7, level.id)
            XCTAssertEqual(level.board.height, 7, level.id)
        }
    }

    func test_placeholderBoardLayout_whenSeeded_isDeterministic() throws {
        let registry = try ContentRegistry.loadBundled()
        let level = try XCTUnwrap(registry.level(id: "level_001"))
        let factory = BoardLayoutFactory()

        let first = factory.placeholderCells(for: level, seed: 42)
        let second = factory.placeholderCells(for: level, seed: 42)

        XCTAssertEqual(first, second)
        XCTAssertEqual(first.count, 49)
    }

    func test_placeholderBoardLayout_whenSeedChanges_changesTileOrdering() throws {
        let registry = try ContentRegistry.loadBundled()
        let level = try XCTUnwrap(registry.level(id: "level_001"))
        let factory = BoardLayoutFactory()

        let first = factory.placeholderCells(for: level, seed: 1).map(\.tileId)
        let second = factory.placeholderCells(for: level, seed: 2).map(\.tileId)

        XCTAssertNotEqual(first, second)
    }
}
