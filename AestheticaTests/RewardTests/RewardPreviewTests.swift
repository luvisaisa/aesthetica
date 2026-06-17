import XCTest
@testable import AestheticaApp

final class RewardPreviewTests: XCTestCase {
    func test_rewardPreview_whenBuiltFromLevelData_exposesFirstClearAndReplayCounts() throws {
        let registry = try ContentRegistry.loadBundled()
        let level = try XCTUnwrap(registry.level(id: "level_005"))

        let preview = RewardPreview(bundle: level.rewards)

        XCTAssertEqual(preview.firstClearCount, 3)
        XCTAssertEqual(preview.replayCount, 2)
    }
}
