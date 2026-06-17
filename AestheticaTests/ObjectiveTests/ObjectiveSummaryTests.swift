import XCTest
@testable import AestheticaApp

final class ObjectiveSummaryTests: XCTestCase {
    func test_objectiveSummary_whenLevelHasMultipleObjectives_preservesAllObjectiveFamilies() throws {
        let registry = try ContentRegistry.loadBundled()
        let level = try XCTUnwrap(registry.level(id: "level_012"))

        let summary = ObjectiveSummary(level: level)

        XCTAssertEqual(summary.labels.count, 3)
        XCTAssertTrue(summary.labels.contains { $0.contains("Capture") })
        XCTAssertTrue(summary.labels.contains { $0.contains("Collect") })
    }
}
