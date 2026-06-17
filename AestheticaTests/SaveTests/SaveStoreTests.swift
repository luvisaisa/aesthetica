import XCTest
@testable import AestheticaApp

final class SaveStoreTests: XCTestCase {
    func test_defaultSave_whenCreated_hasVersionOneAndInitialProgressState() {
        let save = SaveDataV1.default()

        XCTAssertEqual(save.schemaVersion, 1)
        XCTAssertEqual(save.progress.unlockedLevelIndex, 1)
        XCTAssertEqual(save.progress.unlockedChapterIds, ["y2k_mall_floor_1"])
        XCTAssertEqual(save.progress.unlockedWorldIds, ["y2k_mall"])
        XCTAssertEqual(save.room.roomId, "y2k_lounge")
    }

    func test_saveData_whenEncodedDecoded_roundTrips() throws {
        var save = SaveDataV1.default()
        save.debug.deterministicSeed = 987
        let data = try JSONEncoder.aestheticaPretty.encode(save)

        let decoded = try JSONDecoder.aesthetica.decode(SaveDataV1.self, from: data)

        XCTAssertEqual(decoded, save)
    }

    func test_saveStore_whenReset_restoresDefaultSave() throws {
        let store = SaveStore(url: temporaryURL())
        var save = SaveDataV1.default()
        save.debug.deterministicSeed = 123
        try store.saveData(save)

        let reset = try store.reset()

        XCTAssertEqual(reset, SaveDataV1.default())
        XCTAssertEqual(try store.loadOrCreate(), SaveDataV1.default())
    }

    func test_saveMigrator_whenVersionOne_loadsSave() throws {
        let save = SaveDataV1.default()
        let data = try JSONEncoder.aestheticaPretty.encode(save)

        let migrated = try SaveMigrator().migrate(data)

        XCTAssertEqual(migrated, save)
    }

    func test_saveStore_whenSeedSet_persistsAndReadsSeed() throws {
        let store = SaveStore(url: temporaryURL())

        let updated = try store.setDeterministicSeed(44)

        XCTAssertEqual(updated.debug.deterministicSeed, 44)
        XCTAssertEqual(try store.loadOrCreate().debug.deterministicSeed, 44)
    }

    func test_saveData_whenInspected_exposesJSONText() throws {
        let save = SaveDataV1.default()

        let inspect = try save.inspectJSON()

        XCTAssertTrue(inspect.contains("\"schemaVersion\" : 1"))
        XCTAssertTrue(inspect.contains("\"deterministicSeed\" : 0"))
    }

    private func temporaryURL() -> URL {
        FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
            .appendingPathComponent("save.json")
    }
}
