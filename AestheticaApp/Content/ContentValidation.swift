import Foundation

public enum ContentValidationError: Error, Equatable, CustomStringConvertible {
    case missingResource(String)
    case duplicateId(String)
    case wrongCount(String, expected: Int, actual: Int)
    case missingReference(String)
    case unsupportedBoardDimensions(String, width: Int, height: Int)
    case invalidUnlockChoice(String)
    case invalidRoomZone(String)

    public var description: String {
        switch self {
        case let .missingResource(name): return "Missing bundled content resource: \(name).json"
        case let .duplicateId(id): return "Duplicate content id: \(id)"
        case let .wrongCount(label, expected, actual): return "\(label) expected \(expected), found \(actual)"
        case let .missingReference(message): return "Missing reference: \(message)"
        case let .unsupportedBoardDimensions(levelId, width, height): return "\(levelId) uses unsupported board \(width)x\(height)"
        case let .invalidUnlockChoice(message): return "Invalid unlock choice: \(message)"
        case let .invalidRoomZone(message): return "Invalid room zone: \(message)"
        }
    }
}

public struct ContentValidationReport: Equatable {
    public let errors: [ContentValidationError]
    public var isValid: Bool { errors.isEmpty }
    public var summary: String {
        isValid ? "Content validation passed" : errors.map(\.description).joined(separator: "\n")
    }
}

public struct ContentValidator {
    public init() {}

    public func validate(_ registry: ContentRegistry) -> ContentValidationReport {
        var errors: [ContentValidationError] = []
        errors.append(contentsOf: duplicateErrors(registry))
        errors.append(contentsOf: countErrors(registry))
        errors.append(contentsOf: referenceErrors(registry))
        errors.append(contentsOf: boardDimensionErrors(registry))
        errors.append(contentsOf: unlockChoiceErrors(registry))
        errors.append(contentsOf: roomZoneErrors(registry))
        return ContentValidationReport(errors: errors)
    }

    private func duplicateErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        let groups: [[ContentID]] = [
            registry.worlds.map(\.id), registry.chapters.map(\.id), registry.aestheticUnlockChoices.map(\.id),
            registry.tiles.map(\.id), registry.specials.map(\.id), registry.boardElements.map(\.id),
            registry.levels.map(\.id), registry.decorItems.map(\.id), registry.perks.map(\.id),
            registry.sets.map(\.id), registry.rooms.map(\.id), registry.rewardTables.map(\.id)
        ]
        let duplicates = groups.flatMap { ids in ids.filter { id in ids.filter { $0 == id }.count > 1 } }
        return Array(Set(duplicates)).map { .duplicateId($0) }
    }

    private func countErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        [
            count("Y2K Mall Floor 1 levels", 12, registry.levels.count),
            count("Y2K Mall tiles", 6, registry.tiles.count),
            count("Y2K Mall specials", 3, registry.specials.count),
            count("Y2K Mall board elements", 2, registry.boardElements.count),
            count("Y2K Mall decor items", 12, registry.decorItems.count),
            count("Y2K Mall perks", 6, registry.perks.count),
            count("Y2K Mall sets", 1, registry.sets.count),
            count("Y2K lounge rooms", 1, registry.rooms.count),
            count("Y2K lounge zones", 6, registry.rooms.first?.zones.count ?? 0)
        ].compactMap { $0 }
    }

    private func count(_ label: String, _ expected: Int, _ actual: Int) -> ContentValidationError? {
        expected == actual ? nil : .wrongCount(label, expected: expected, actual: actual)
    }

    private func referenceErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        var errors: [ContentValidationError] = []
        let worldIds = Set(registry.worlds.map(\.id))
        let chapterIds = Set(registry.chapters.map(\.id))
        let levelIds = Set(registry.levels.map(\.id))
        let tileIds = Set(registry.tiles.map(\.id))
        let specialIds = Set(registry.specials.map(\.id))
        let elementIds = Set(registry.boardElements.map(\.id))
        let itemIds = Set(registry.decorItems.map(\.id))
        let perkIds = Set(registry.perks.map(\.id))
        let setIds = Set(registry.sets.map(\.id))
        let roomIds = Set(registry.rooms.map(\.id))
        let unlockChoiceIds = Set(registry.aestheticUnlockChoices.map(\.id))
        let currencyIds: Set<ContentID> = ["style_stars", "y2k_tokens", "fragments"]

        for world in registry.worlds {
            errors.appendMissing(world.chapterIds, in: chapterIds, label: "world \(world.id) chapter")
            errors.appendMissing(world.tileIds, in: tileIds, label: "world \(world.id) tile")
            errors.appendMissing(world.specialIds, in: specialIds, label: "world \(world.id) special")
            errors.appendMissing(world.boardElementIds, in: elementIds, label: "world \(world.id) board element")
            errors.appendMissing([world.roomId], in: roomIds, label: "world \(world.id) room")
            errors.appendMissing(world.currencyIds, in: currencyIds, label: "world \(world.id) currency")
        }

        for chapter in registry.chapters {
            if !worldIds.contains(chapter.worldId) { errors.append(.missingReference("chapter \(chapter.id) world \(chapter.worldId)")) }
            errors.appendMissing(chapter.levelIds, in: levelIds, label: "chapter \(chapter.id) level")
            if let next = chapter.unlocksNextChapterId, next != "y2k_mall_floor_2" && !chapterIds.contains(next) {
                errors.append(.missingReference("chapter \(chapter.id) next chapter \(next)"))
            }
            if let choice = chapter.unlockChoiceIdAfterComplete, !unlockChoiceIds.contains(choice) {
                errors.append(.missingReference("chapter \(chapter.id) unlock choice \(choice)"))
            }
        }

        for level in registry.levels {
            if !worldIds.contains(level.worldId) { errors.append(.missingReference("level \(level.id) world \(level.worldId)")) }
            if !chapterIds.contains(level.chapterId) { errors.append(.missingReference("level \(level.id) chapter \(level.chapterId)")) }
            errors.appendMissing(level.board.tilePool, in: tileIds, label: "level \(level.id) tile pool")
            errors.appendMissing(level.board.blockers?.map(\.elementId) ?? [], in: elementIds, label: "level \(level.id) blocker")
            errors.appendMissing(level.board.dropObjects?.map(\.itemId) ?? [], in: itemIds, label: "level \(level.id) drop item")
            errors.appendMissing(level.board.dropObjects?.map(\.captureZoneId) ?? [], in: elementIds, label: "level \(level.id) capture zone")
            errors.appendMissing(level.board.fixedTiles?.map(\.tileId) ?? [], in: tileIds, label: "level \(level.id) fixed tile")
            errors.append(contentsOf: rewardErrors(level.rewards, itemIds: itemIds, worldIds: worldIds, currencyIds: currencyIds, label: "level \(level.id) rewards"))
        }

        for item in registry.decorItems {
            if !worldIds.contains(item.worldId) { errors.append(.missingReference("item \(item.id) world \(item.worldId)")) }
            errors.appendMissing(item.setIds, in: setIds, label: "item \(item.id) set")
            if let perkId = item.perkId, !perkIds.contains(perkId) { errors.append(.missingReference("item \(item.id) perk \(perkId)")) }
        }

        for perk in registry.perks {
            if !itemIds.contains(perk.itemId) { errors.append(.missingReference("perk \(perk.id) item \(perk.itemId)")) }
            if let affinity = perk.worldAffinity, !worldIds.contains(affinity) { errors.append(.missingReference("perk \(perk.id) world \(affinity)")) }
        }

        for set in registry.sets {
            errors.appendMissing(set.itemIds, in: itemIds, label: "set \(set.id) item")
        }

        for table in registry.rewardTables {
            if !levelIds.contains(table.levelId) { errors.append(.missingReference("reward table \(table.id) level \(table.levelId)")) }
            errors.append(contentsOf: rewardErrors(table.rewards, itemIds: itemIds, worldIds: worldIds, currencyIds: currencyIds, label: "reward table \(table.id)"))
        }
        return errors
    }

    private func rewardErrors(_ bundle: RewardBundleDefinition, itemIds: Set<ContentID>, worldIds: Set<ContentID>, currencyIds: Set<ContentID>, label: String) -> [ContentValidationError] {
        (bundle.firstClear + bundle.replay).compactMap { reward in
            switch reward {
            case .styleStars:
                return currencyIds.contains("style_stars") ? nil : .missingReference("\(label) style_stars")
            case let .worldTokens(worldId, _):
                return worldIds.contains(worldId) ? nil : .missingReference("\(label) token world \(worldId)")
            case let .itemFragments(itemId, _):
                return itemIds.contains(itemId) ? nil : .missingReference("\(label) item \(itemId)")
            case let .decorItem(itemId):
                return itemIds.contains(itemId) ? nil : .missingReference("\(label) item \(itemId)")
            case .unlock:
                return nil
            }
        }
    }

    private func boardDimensionErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        registry.levels.compactMap { level in
            level.board.width == 7 && level.board.height == 7 ? nil : .unsupportedBoardDimensions(level.id, width: level.board.width, height: level.board.height)
        }
    }

    private func unlockChoiceErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        let playableWorldIds = Set(registry.worlds.filter(\.firstPlayable).map(\.id))
        let lockedWorldIds = Set(registry.aestheticUnlockChoices.flatMap(\.offeredWorldIds))
        return registry.aestheticUnlockChoices.compactMap { choice in
            if choice.pickCount != 1 { return .invalidUnlockChoice("\(choice.id) pickCount must be 1") }
            if choice.offeredWorldIds.count != 3 { return .invalidUnlockChoice("\(choice.id) must offer three future worlds") }
            if !choice.offeredWorldIds.allSatisfy({ lockedWorldIds.contains($0) && !playableWorldIds.contains($0) }) {
                return .invalidUnlockChoice("\(choice.id) offered worlds must be locked non-playable ids")
            }
            return nil
        }
    }

    private func roomZoneErrors(_ registry: ContentRegistry) -> [ContentValidationError] {
        let allowedCategories: Set<String> = ["lighting", "seating", "surface", "wall", "floor", "plant", "tech", "collectible", "statement", "diva"]
        let allowedSizes: Set<String> = ["tiny", "small", "medium", "large", "statement", "diva"]
        return registry.rooms.flatMap { room in
            room.zones.compactMap { zone in
                if zone.subslotCount < 1 { return .invalidRoomZone("\(zone.id) must have at least one subslot") }
                if !Set(zone.acceptedCategories).isSubset(of: allowedCategories) { return .invalidRoomZone("\(zone.id) has unsupported categories") }
                if !Set(zone.acceptedSizes).isSubset(of: allowedSizes) { return .invalidRoomZone("\(zone.id) has unsupported sizes") }
                return nil
            }
        }
    }
}

private extension Array where Element == ContentValidationError {
    mutating func appendMissing(_ ids: [ContentID], in validIds: Set<ContentID>, label: String) {
        for id in ids where !validIds.contains(id) {
            append(.missingReference("\(label) \(id)"))
        }
    }
}
