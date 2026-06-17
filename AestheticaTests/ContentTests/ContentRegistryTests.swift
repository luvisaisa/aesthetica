import XCTest
@testable import AestheticaApp

final class ContentRegistryTests: XCTestCase {
    func test_bundledContent_whenLoaded_validatesWithExpectedCounts() throws {
        let registry = try ContentRegistry.loadBundled()
        let report = ContentValidator().validate(registry)

        XCTAssertTrue(report.isValid, report.summary)
        XCTAssertEqual(registry.levels.count, 12)
        XCTAssertEqual(registry.tiles.count, 6)
        XCTAssertEqual(registry.specials.count, 3)
        XCTAssertEqual(registry.boardElements.count, 2)
        XCTAssertEqual(registry.decorItems.count, 12)
        XCTAssertEqual(registry.perks.count, 6)
        XCTAssertEqual(registry.sets.count, 1)
        XCTAssertEqual(registry.rooms.first?.zones.count, 6)
    }

    func test_contentValidation_whenLevelReferencesMissingTile_fails() throws {
        var registry = try ContentRegistry.loadBundled()
        registry.levels[0] = LevelDefinition.testCopy(of: registry.levels[0], tilePool: ["missing_tile"])

        let report = ContentValidator().validate(registry)

        XCTAssertFalse(report.isValid)
        XCTAssertTrue(report.errors.contains { "\($0)".contains("missing_tile") })
    }

    func test_contentValidation_whenChapterReferencesInvalidUnlockChoice_fails() throws {
        var registry = try ContentRegistry.loadBundled()
        let chapter = registry.chapters[0]
        registry.chapters[0] = ChapterDefinition(
            id: chapter.id,
            worldId: chapter.worldId,
            displayName: chapter.displayName,
            chapterIndex: chapter.chapterIndex,
            levelIds: chapter.levelIds,
            unlocksNextChapterId: chapter.unlocksNextChapterId,
            unlockChoiceIdAfterComplete: "missing_choice",
            baseDifficultyTier: chapter.baseDifficultyTier
        )

        let report = ContentValidator().validate(registry)

        XCTAssertFalse(report.isValid)
        XCTAssertTrue(report.errors.contains { "\($0)".contains("missing_choice") })
    }

    func test_contentValidation_whenUnlockChoicePickCountInvalid_fails() throws {
        var registry = try ContentRegistry.loadBundled()
        registry.aestheticUnlockChoices[0] = AestheticUnlockChoiceDefinition(
            id: "bad_choice",
            offeredWorldIds: ["plant_greenhouse", "dreamy_bedroom", "kawaii_kitchen"],
            pickCount: 2,
            difficultyScaleByUnlockOrder: true
        )

        let report = ContentValidator().validate(registry)

        XCTAssertFalse(report.isValid)
        XCTAssertTrue(report.errors.contains { "\($0)".contains("pickCount") })
    }

    func test_chapterState_whenBundled_representsFutureUnlockChoiceWithoutPlayableExtraWorlds() throws {
        let registry = try ContentRegistry.loadBundled()
        let chapter = try XCTUnwrap(registry.y2kChapter)
        let choice = try XCTUnwrap(registry.aestheticUnlockChoices.first)

        XCTAssertEqual(chapter.levelIds.count, 12)
        XCTAssertEqual(chapter.unlocksNextChapterId, "y2k_mall_floor_2")
        XCTAssertEqual(chapter.unlockChoiceIdAfterComplete, choice.id)
        XCTAssertEqual(choice.offeredWorldIds.count, 3)
        XCTAssertEqual(choice.pickCount, 1)
        XCTAssertEqual(registry.worlds.filter(\.firstPlayable).map(\.id), ["y2k_mall"])
    }
}

private extension LevelDefinition {
    static func testCopy(of level: LevelDefinition, tilePool: [ContentID]) -> LevelDefinition {
        LevelDefinition(
            id: level.id,
            worldId: level.worldId,
            chapterId: level.chapterId,
            index: level.index,
            board: BoardDefinition(
                width: level.board.width,
                height: level.board.height,
                tilePool: tilePool,
                seedKey: level.board.seedKey,
                blockers: level.board.blockers,
                dropObjects: level.board.dropObjects,
                fixedTiles: level.board.fixedTiles
            ),
            moves: level.moves,
            objectives: level.objectives,
            rewards: level.rewards,
            tutorialBeat: level.tutorialBeat,
            unlocks: level.unlocks
        )
    }
}
