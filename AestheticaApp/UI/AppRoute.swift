import Foundation

enum AppRoute: String, CaseIterable, Identifiable {
    case chapterMap
    case levelPreStart
    case board
    case reward
    case itemReveal
    case roomEditor
    case collection
    case debug

    var id: String { rawValue }

    var title: String {
        switch self {
        case .chapterMap: return "Chapter Map"
        case .levelPreStart: return "Level Pre-Start"
        case .board: return "Board"
        case .reward: return "Reward"
        case .itemReveal: return "Item Reveal"
        case .roomEditor: return "Room Editor"
        case .collection: return "Collection"
        case .debug: return "Debug"
        }
    }
}
