import Foundation

public struct SaveDataV1: Codable, Equatable {
    public var schemaVersion: Int
    public var settings: SaveSettings
    public var progress: ProgressState
    public var wallet: WalletState
    public var inventory: InventoryState
    public var room: RoomState
    public var debug: DebugState

    public static func `default`() -> SaveDataV1 {
        SaveDataV1(
            schemaVersion: 1,
            settings: SaveSettings(reducedMotion: false, soundEnabled: true),
            progress: ProgressState(
                unlockedLevelIndex: 1,
                completedChapterIds: [],
                unlockedChapterIds: ["y2k_mall_floor_1"],
                unlockedWorldIds: ["y2k_mall"],
                pendingUnlockChoiceIds: [],
                completedLevels: [:],
                tutorialFlags: [:]
            ),
            wallet: WalletState(styleStars: 0, y2kTokens: 0),
            inventory: InventoryState(ownedItems: [:], fragments: [:]),
            room: RoomState(roomId: "y2k_lounge", placements: [:], activeLoadout: []),
            debug: DebugState(deterministicSeed: 0)
        )
    }

    public func inspectJSON() throws -> String {
        String(data: try JSONEncoder.aestheticaPretty.encode(self), encoding: .utf8) ?? "{}"
    }
}

public struct SaveSettings: Codable, Equatable {
    public var reducedMotion: Bool
    public var soundEnabled: Bool
}

public struct ProgressState: Codable, Equatable {
    public var unlockedLevelIndex: Int
    public var completedChapterIds: [ContentID]
    public var unlockedChapterIds: [ContentID]
    public var unlockedWorldIds: [ContentID]
    public var pendingUnlockChoiceIds: [ContentID]
    public var completedLevels: [ContentID: LevelProgress]
    public var tutorialFlags: [String: Bool]
}

public struct LevelProgress: Codable, Equatable {
    public var completed: Bool
    public var bestScore: Int
    public var bestRatingStars: Int
    public var firstClearClaimed: Bool
}

public struct WalletState: Codable, Equatable {
    public var styleStars: Int
    public var y2kTokens: Int
}

public struct InventoryState: Codable, Equatable {
    public var ownedItems: [ContentID: OwnedItem]
    public var fragments: [ContentID: Int]
}

public struct OwnedItem: Codable, Equatable {
    public var itemId: ContentID
    public var unlocked: Bool
    public var upgradeLevel: Int
    public var obtainedAtLevelId: ContentID?
}

public struct RoomState: Codable, Equatable {
    public var roomId: ContentID
    public var placements: [ContentID: RoomPlacement]
    public var activeLoadout: [ContentID]
}

public struct RoomPlacement: Codable, Equatable {
    public var itemId: ContentID
    public var zoneId: ContentID
    public var subslotIndex: Int?
}

public struct DebugState: Codable, Equatable {
    public var deterministicSeed: UInt64
}
