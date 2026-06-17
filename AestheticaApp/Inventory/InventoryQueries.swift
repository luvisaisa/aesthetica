import Foundation

public struct InventoryQueries {
    public init() {}

    public func isOwned(_ itemId: ContentID, in save: SaveDataV1) -> Bool {
        save.inventory.ownedItems[itemId]?.unlocked == true
    }

    public func fragmentCount(for itemId: ContentID, in save: SaveDataV1) -> Int {
        save.inventory.fragments[itemId] ?? 0
    }
}
