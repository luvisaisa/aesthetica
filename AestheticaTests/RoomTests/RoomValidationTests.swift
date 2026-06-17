import XCTest
@testable import AestheticaApp

final class RoomValidationTests: XCTestCase {
    func test_roomPlacement_whenCategoryAndSizeMatch_acceptsPlacement() throws {
        let registry = try ContentRegistry.loadBundled()
        let service = RoomPlacementService()

        let result = service.validatePlacement(itemId: "bubble_lamp", zoneId: "left_lighting", subslotIndex: 0, registry: registry)

        guard case .success = result else {
            return XCTFail("Expected placement to succeed, got \(result)")
        }
    }

    func test_roomPlacement_whenCategoryIncompatible_rejectsPlacement() throws {
        let registry = try ContentRegistry.loadBundled()
        let service = RoomPlacementService()

        let result = service.validatePlacement(itemId: "bubble_lamp", zoneId: "sofa_zone", subslotIndex: 0, registry: registry)

        guard case let .failure(error) = result else {
            return XCTFail("Expected placement to fail, got \(result)")
        }
        XCTAssertEqual(error, .incompatibleCategory(itemId: "bubble_lamp", zoneId: "sofa_zone"))
    }

    func test_roomPlacement_whenSubslotOutOfRange_rejectsPlacement() throws {
        let registry = try ContentRegistry.loadBundled()
        let service = RoomPlacementService()

        let result = service.validatePlacement(itemId: "bubble_lamp", zoneId: "left_lighting", subslotIndex: 9, registry: registry)

        guard case let .failure(error) = result else {
            return XCTFail("Expected placement to fail, got \(result)")
        }
        XCTAssertEqual(error, .invalidSubslot(zoneId: "left_lighting", index: 9))
    }

    func test_activeLoadout_whenOwnedEligibleItemsWithinTwoSlots_accepts() throws {
        let registry = try ContentRegistry.loadBundled()
        var save = SaveDataV1.default()
        save.inventory.ownedItems["bubble_lamp"] = OwnedItem(itemId: "bubble_lamp", unlocked: true, upgradeLevel: 0, obtainedAtLevelId: "level_005")
        save.inventory.ownedItems["glass_coffee_table"] = OwnedItem(itemId: "glass_coffee_table", unlocked: true, upgradeLevel: 0, obtainedAtLevelId: "level_009")

        let result = ActiveLoadoutService().validate(loadout: ["bubble_lamp", "glass_coffee_table"], save: save, registry: registry)

        guard case .success = result else {
            return XCTFail("Expected loadout to succeed, got \(result)")
        }
    }

    func test_activeLoadout_whenItemUnowned_rejects() throws {
        let registry = try ContentRegistry.loadBundled()
        let save = SaveDataV1.default()

        let result = ActiveLoadoutService().validate(loadout: ["bubble_lamp"], save: save, registry: registry)

        guard case let .failure(error) = result else {
            return XCTFail("Expected loadout to fail, got \(result)")
        }
        XCTAssertEqual(error, .itemNotOwned("bubble_lamp"))
    }

    func test_activeLoadout_whenItemInactive_rejects() throws {
        let registry = try ContentRegistry.loadBundled()
        var save = SaveDataV1.default()
        save.inventory.ownedItems["heart_pillow"] = OwnedItem(itemId: "heart_pillow", unlocked: true, upgradeLevel: 0, obtainedAtLevelId: "level_010")

        let result = ActiveLoadoutService().validate(loadout: ["heart_pillow"], save: save, registry: registry)

        guard case let .failure(error) = result else {
            return XCTFail("Expected loadout to fail, got \(result)")
        }
        XCTAssertEqual(error, .itemNotActiveEligible("heart_pillow"))
    }
}
