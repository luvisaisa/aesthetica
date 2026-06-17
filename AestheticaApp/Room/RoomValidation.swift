import Foundation

public enum RoomValidationError: Error, Equatable {
    case unknownItem(ContentID)
    case unknownZone(ContentID)
    case incompatibleCategory(itemId: ContentID, zoneId: ContentID)
    case incompatibleSize(itemId: ContentID, zoneId: ContentID)
    case invalidSubslot(zoneId: ContentID, index: Int)
    case itemNotOwned(ContentID)
    case itemNotActiveEligible(ContentID)
    case loadoutTooLarge(Int)
}

public struct RoomPlacementService {
    public init() {}

    public func validatePlacement(itemId: ContentID, zoneId: ContentID, subslotIndex: Int?, registry: ContentRegistry) -> Result<Void, RoomValidationError> {
        guard let item = registry.decorItems.first(where: { $0.id == itemId }) else { return .failure(.unknownItem(itemId)) }
        guard let zone = registry.rooms.flatMap(\.zones).first(where: { $0.id == zoneId }) else { return .failure(.unknownZone(zoneId)) }
        guard zone.acceptedCategories.contains(item.category) else { return .failure(.incompatibleCategory(itemId: itemId, zoneId: zoneId)) }
        guard zone.acceptedSizes.contains(item.size) else { return .failure(.incompatibleSize(itemId: itemId, zoneId: zoneId)) }
        if let subslotIndex, !(0..<zone.subslotCount).contains(subslotIndex) {
            return .failure(.invalidSubslot(zoneId: zoneId, index: subslotIndex))
        }
        return .success(())
    }
}

public struct ActiveLoadoutService {
    public init() {}

    public func validate(loadout itemIds: [ContentID], save: SaveDataV1, registry: ContentRegistry) -> Result<Void, RoomValidationError> {
        guard itemIds.count <= (registry.rooms.first?.activeSlotCount ?? 0) else { return .failure(.loadoutTooLarge(itemIds.count)) }
        for itemId in itemIds {
            guard save.inventory.ownedItems[itemId]?.unlocked == true else { return .failure(.itemNotOwned(itemId)) }
            guard registry.decorItems.first(where: { $0.id == itemId })?.activeEligible == true else { return .failure(.itemNotActiveEligible(itemId)) }
        }
        return .success(())
    }
}
