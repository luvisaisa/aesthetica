import Foundation

public struct EffectResolver {
    public init() {}

    public func normalizedEffects(for activeItemIds: [ContentID], registry: ContentRegistry) -> [PerkDefinition] {
        let itemById = Dictionary(uniqueKeysWithValues: registry.decorItems.map { ($0.id, $0) })
        let perkById = Dictionary(uniqueKeysWithValues: registry.perks.map { ($0.id, $0) })
        return activeItemIds.compactMap { itemId in
            guard let perkId = itemById[itemId]?.perkId else { return nil }
            return perkById[perkId]
        }
    }
}
