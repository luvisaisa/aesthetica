import Foundation

public struct ObjectiveSummary: Equatable {
    public let labels: [String]

    public init(level: LevelDefinition) {
        self.labels = level.objectives.map { objective in
            switch objective {
            case let .collectTiles(tileId, count):
                return "Collect \(count) \(tileId)"
            case let .clearBlockers(elementId, count):
                return "Clear \(count) \(elementId)"
            case let .captureDropObject(itemId, count):
                return "Capture \(count) \(itemId)"
            }
        }
    }
}
