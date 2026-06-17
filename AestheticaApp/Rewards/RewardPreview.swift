import Foundation

public struct RewardPreview: Equatable {
    public let firstClearCount: Int
    public let replayCount: Int

    public init(bundle: RewardBundleDefinition) {
        self.firstClearCount = bundle.firstClear.count
        self.replayCount = bundle.replay.count
    }
}
