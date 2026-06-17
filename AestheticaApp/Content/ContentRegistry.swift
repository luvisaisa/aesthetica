import Foundation

public struct ContentRegistry: Equatable {
    public var worlds: [WorldDefinition]
    public var chapters: [ChapterDefinition]
    public var aestheticUnlockChoices: [AestheticUnlockChoiceDefinition]
    public var tiles: [TileDefinition]
    public var specials: [SpecialDefinition]
    public var boardElements: [BoardElementDefinition]
    public var levels: [LevelDefinition]
    public var decorItems: [DecorItemDefinition]
    public var perks: [PerkDefinition]
    public var sets: [SetDefinition]
    public var rooms: [RoomDefinition]
    public var rewardTables: [RewardTableDefinition]

    public static func loadBundled(bundle: Bundle = .aestheticaContent) throws -> ContentRegistry {
        let loader = JSONContentLoader(bundle: bundle)
        return try ContentRegistry(
            worlds: loader.load("worlds"),
            chapters: loader.load("chapters"),
            aestheticUnlockChoices: loader.load("aesthetic-unlock-choices"),
            tiles: loader.load("tiles"),
            specials: loader.load("specials"),
            boardElements: loader.load("board-elements"),
            levels: loader.load("levels-y2k-first-12"),
            decorItems: loader.load("decor-items-y2k-first-playable"),
            perks: loader.load("perks-y2k-first-playable"),
            sets: loader.load("sets-y2k-first-playable"),
            rooms: loader.load("room-zones-y2k-lounge"),
            rewardTables: loader.load("reward-tables-y2k-first-12")
        )
    }

    public var y2kChapter: ChapterDefinition? {
        chapters.first { $0.id == "y2k_mall_floor_1" }
    }

    public func level(id: ContentID) -> LevelDefinition? {
        levels.first { $0.id == id }
    }
}

public struct JSONContentLoader {
    public let bundle: Bundle

    public func load<T: Decodable>(_ resourceName: String) throws -> [T] {
        guard let url = bundle.url(forResource: resourceName, withExtension: "json") else {
            throw ContentValidationError.missingResource(resourceName)
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder.aesthetica.decode([T].self, from: data)
    }
}

private final class AestheticaBundleMarker {}

extension Bundle {
    static var aestheticaContent: Bundle {
        #if SWIFT_PACKAGE
        return .module
        #else
        let markerBundle = Bundle(for: AestheticaBundleMarker.self)
        if markerBundle.url(forResource: "worlds", withExtension: "json") != nil {
            return markerBundle
        }
        if Bundle.main.url(forResource: "worlds", withExtension: "json") != nil {
            return .main
        }
        return Bundle.allBundles.first { $0.url(forResource: "worlds", withExtension: "json") != nil } ?? markerBundle
        #endif
    }
}

extension JSONDecoder {
    static var aesthetica: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .useDefaultKeys
        return decoder
    }
}

extension JSONEncoder {
    static var aestheticaPretty: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return encoder
    }
}
