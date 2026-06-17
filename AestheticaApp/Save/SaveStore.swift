import Foundation

public enum SaveStoreError: Error, Equatable {
    case unsupportedVersion(Int)
}

public struct SaveMigrator {
    public init() {}

    public func migrate(_ data: Data) throws -> SaveDataV1 {
        let probe = try JSONDecoder.aesthetica.decode(SaveVersionProbe.self, from: data)
        guard probe.schemaVersion == 1 else { throw SaveStoreError.unsupportedVersion(probe.schemaVersion) }
        return try JSONDecoder.aesthetica.decode(SaveDataV1.self, from: data)
    }
}

private struct SaveVersionProbe: Codable {
    let schemaVersion: Int
}

public final class SaveStore {
    public let url: URL
    private let migrator: SaveMigrator

    public init(url: URL, migrator: SaveMigrator = SaveMigrator()) {
        self.url = url
        self.migrator = migrator
    }

    public static func appDocumentsStore() throws -> SaveStore {
        let base = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
        return SaveStore(url: base.appendingPathComponent("aesthetica-save-v1.json"))
    }

    public func loadOrCreate() throws -> SaveDataV1 {
        guard FileManager.default.fileExists(atPath: url.path) else {
            let save = SaveDataV1.default()
            try saveData(save)
            return save
        }
        return try migrator.migrate(Data(contentsOf: url))
    }

    public func saveData(_ save: SaveDataV1) throws {
        let data = try JSONEncoder.aestheticaPretty.encode(save)
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try data.write(to: url, options: [.atomic])
    }

    @discardableResult
    public func reset() throws -> SaveDataV1 {
        let save = SaveDataV1.default()
        try saveData(save)
        return save
    }

    public func setDeterministicSeed(_ seed: UInt64) throws -> SaveDataV1 {
        var save = try loadOrCreate()
        save.debug.deterministicSeed = seed
        try saveData(save)
        return save
    }
}
