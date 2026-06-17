import Foundation

public typealias ContentID = String

public struct WorldDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let name: String
    public let firstPlayable: Bool
    public let chapterIds: [ContentID]
    public let tileIds: [ContentID]
    public let specialIds: [ContentID]
    public let boardElementIds: [ContentID]
    public let roomId: ContentID
    public let currencyIds: [ContentID]
}

public struct ChapterDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let worldId: ContentID
    public let displayName: String
    public let chapterIndex: Int
    public let levelIds: [ContentID]
    public let unlocksNextChapterId: ContentID?
    public let unlockChoiceIdAfterComplete: ContentID?
    public let baseDifficultyTier: Int
}

public struct AestheticUnlockChoiceDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let offeredWorldIds: [ContentID]
    public let pickCount: Int
    public let difficultyScaleByUnlockOrder: Bool
}

public struct TileDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let worldId: ContentID
    public let displayName: String
    public let iconRole: String
    public let colorTag: String
    public let silhouette: String
    public let createsSpecialBias: ContentID?
}

public struct SpecialDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let displayName: String
    public let creation: String
    public let effect: String
    public let params: [String: ContentValue]
}

public struct BoardElementDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let displayName: String
    public let behavior: String
    public let blocksTileSwap: Bool
    public let objectiveEvent: String
}

public struct LevelDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let worldId: ContentID
    public let chapterId: ContentID
    public let index: Int
    public let board: BoardDefinition
    public let moves: Int
    public let objectives: [ObjectiveDefinition]
    public let rewards: RewardBundleDefinition
    public let tutorialBeat: String?
    public let unlocks: [UnlockDefinition]?
}

public struct BoardDefinition: Codable, Equatable {
    public let width: Int
    public let height: Int
    public let tilePool: [ContentID]
    public let seedKey: String
    public let blockers: [BoardElementPlacement]?
    public let dropObjects: [DropObjectPlacement]?
    public let fixedTiles: [FixedTilePlacement]?
}

public struct BoardElementPlacement: Codable, Equatable {
    public let elementId: ContentID
    public let cells: [Cell]
    public let hitPoints: Int
}

public struct DropObjectPlacement: Codable, Equatable {
    public let objectId: ContentID
    public let itemId: ContentID
    public let startCell: Cell
    public let captureZoneId: ContentID
    public let rewardOnWin: RewardDefinition
}

public struct FixedTilePlacement: Codable, Equatable {
    public let tileId: ContentID
    public let cell: Cell
}

public struct Cell: Codable, Equatable, Hashable {
    public let row: Int
    public let col: Int
}

public enum ObjectiveDefinition: Codable, Equatable {
    case collectTiles(tileId: ContentID, count: Int)
    case clearBlockers(elementId: ContentID, count: Int)
    case captureDropObject(itemId: ContentID, count: Int)

    private enum CodingKeys: String, CodingKey { case type, tileId, elementId, itemId, count }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(String.self, forKey: .type)
        let count = try container.decode(Int.self, forKey: .count)
        switch type {
        case "collectTiles":
            self = .collectTiles(tileId: try container.decode(ContentID.self, forKey: .tileId), count: count)
        case "clearBlockers":
            self = .clearBlockers(elementId: try container.decode(ContentID.self, forKey: .elementId), count: count)
        case "captureDropObject":
            self = .captureDropObject(itemId: try container.decode(ContentID.self, forKey: .itemId), count: count)
        default:
            throw DecodingError.dataCorruptedError(forKey: .type, in: container, debugDescription: "Unsupported objective type \(type)")
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .collectTiles(tileId, count):
            try container.encode("collectTiles", forKey: .type)
            try container.encode(tileId, forKey: .tileId)
            try container.encode(count, forKey: .count)
        case let .clearBlockers(elementId, count):
            try container.encode("clearBlockers", forKey: .type)
            try container.encode(elementId, forKey: .elementId)
            try container.encode(count, forKey: .count)
        case let .captureDropObject(itemId, count):
            try container.encode("captureDropObject", forKey: .type)
            try container.encode(itemId, forKey: .itemId)
            try container.encode(count, forKey: .count)
        }
    }
}

public struct DecorItemDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let displayName: String
    public let worldId: ContentID
    public let category: String
    public let size: String
    public let rarity: String
    public let setIds: [ContentID]
    public let aestheticTags: [String]
    public let colorTags: [String]
    public let placement: PlacementRule
    public let perkId: ContentID?
    public let activeEligible: Bool
    public let unlock: UnlockSourceDefinition
    public let duplicateBehavior: String
    public let fragmentUnlockCount: Int?
}

public struct PlacementRule: Codable, Equatable {
    public let acceptedZoneTypes: [String]
    public let blocksSubslots: Int?
    public let requiresAnchor: Bool?
}

public struct UnlockSourceDefinition: Codable, Equatable {
    public let source: String
    public let levelId: ContentID?
}

public struct PerkDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let itemId: ContentID
    public let displayName: String
    public let trigger: String
    public let effect: String
    public let value: ContentValue
    public let limit: String?
    public let worldAffinity: ContentID?
    public let description: String
}

public struct SetDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let displayName: String
    public let itemIds: [ContentID]
    public let thresholds: SetThresholds
}

public struct SetThresholds: Codable, Equatable {
    public let two: SetBonusDefinition
    public let four: SetBonusDefinition
    public let six: SetBonusDefinition
}

public struct SetBonusDefinition: Codable, Equatable {
    public let placedCount: Int
    public let effectId: ContentID?
    public let styleScoreBonus: Int
    public let roomVisual: String?
}

public struct RoomDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let worldId: ContentID
    public let displayName: String
    public let activeSlotCount: Int
    public let zones: [RoomZoneDefinition]
}

public struct RoomZoneDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let displayName: String
    public let zoneType: String
    public let acceptedCategories: [String]
    public let acceptedSizes: [String]
    public let subslotCount: Int
    public let anchorOnly: Bool?
}

public struct RewardBundleDefinition: Codable, Equatable {
    public let firstClear: [RewardDefinition]
    public let replay: [RewardDefinition]
    public let ratingStars: [RatingStarThreshold]?
}

public enum RewardDefinition: Codable, Equatable {
    case styleStars(amount: Int)
    case worldTokens(worldId: ContentID, amount: Int)
    case itemFragments(itemId: ContentID, amount: Int)
    case decorItem(itemId: ContentID)
    case unlock(unlock: UnlockDefinition)

    private enum CodingKeys: String, CodingKey { case type, amount, worldId, itemId, unlock }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(String.self, forKey: .type)
        switch type {
        case "styleStars":
            self = .styleStars(amount: try container.decode(Int.self, forKey: .amount))
        case "worldTokens":
            self = .worldTokens(worldId: try container.decode(ContentID.self, forKey: .worldId), amount: try container.decode(Int.self, forKey: .amount))
        case "itemFragments":
            self = .itemFragments(itemId: try container.decode(ContentID.self, forKey: .itemId), amount: try container.decode(Int.self, forKey: .amount))
        case "decorItem":
            self = .decorItem(itemId: try container.decode(ContentID.self, forKey: .itemId))
        case "unlock":
            self = .unlock(unlock: try container.decode(UnlockDefinition.self, forKey: .unlock))
        default:
            throw DecodingError.dataCorruptedError(forKey: .type, in: container, debugDescription: "Unsupported reward type \(type)")
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .styleStars(amount):
            try container.encode("styleStars", forKey: .type)
            try container.encode(amount, forKey: .amount)
        case let .worldTokens(worldId, amount):
            try container.encode("worldTokens", forKey: .type)
            try container.encode(worldId, forKey: .worldId)
            try container.encode(amount, forKey: .amount)
        case let .itemFragments(itemId, amount):
            try container.encode("itemFragments", forKey: .type)
            try container.encode(itemId, forKey: .itemId)
            try container.encode(amount, forKey: .amount)
        case let .decorItem(itemId):
            try container.encode("decorItem", forKey: .type)
            try container.encode(itemId, forKey: .itemId)
        case let .unlock(unlock):
            try container.encode("unlock", forKey: .type)
            try container.encode(unlock, forKey: .unlock)
        }
    }
}

public struct UnlockDefinition: Codable, Equatable {
    public let type: String
    public let id: ContentID
}

public struct RatingStarThreshold: Codable, Equatable {
    public let stars: Int
    public let minScore: Int
}

public struct RewardTableDefinition: Codable, Identifiable, Equatable {
    public let id: ContentID
    public let levelId: ContentID
    public let rewards: RewardBundleDefinition
}

public enum ContentValue: Codable, Equatable {
    case string(String)
    case int(Int)
    case double(Double)
    case bool(Bool)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Int.self) { self = .int(value) }
        else if let value = try? container.decode(Double.self) { self = .double(value) }
        else if let value = try? container.decode(Bool.self) { self = .bool(value) }
        else { self = .string(try container.decode(String.self)) }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .string(value): try container.encode(value)
        case let .int(value): try container.encode(value)
        case let .double(value): try container.encode(value)
        case let .bool(value): try container.encode(value)
        }
    }
}
