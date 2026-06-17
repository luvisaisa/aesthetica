import Foundation

@MainActor
final class AppModel: ObservableObject {
    @Published var route: AppRoute = .chapterMap
    @Published private(set) var registry: ContentRegistry
    @Published private(set) var validationReport: ContentValidationReport
    @Published private(set) var save: SaveDataV1
    @Published private(set) var saveInspectText: String = ""

    private let saveStore: SaveStore

    init(registry: ContentRegistry, validationReport: ContentValidationReport, save: SaveDataV1, saveStore: SaveStore) {
        self.registry = registry
        self.validationReport = validationReport
        self.save = save
        self.saveStore = saveStore
        refreshInspect()
    }

    static func bootstrap() -> AppModel {
        do {
            let registry = try ContentRegistry.loadBundled()
            let report = ContentValidator().validate(registry)
            let store = try SaveStore.appDocumentsStore()
            let save = try store.loadOrCreate()
            return AppModel(registry: registry, validationReport: report, save: save, saveStore: store)
        } catch {
            let fallback = ContentRegistry.empty()
            let report = ContentValidationReport(errors: [.missingReference("bootstrap failed: \(error)")])
            let store = SaveStore(url: FileManager.default.temporaryDirectory.appendingPathComponent("aesthetica-save-v1.json"))
            return AppModel(registry: fallback, validationReport: report, save: .default(), saveStore: store)
        }
    }

    func resetSave() {
        if let reset = try? saveStore.reset() {
            save = reset
            refreshInspect()
        }
    }

    func setSeed(_ seed: UInt64) {
        if let updated = try? saveStore.setDeterministicSeed(seed) {
            save = updated
            refreshInspect()
        }
    }

    func refreshInspect() {
        saveInspectText = (try? save.inspectJSON()) ?? "{}"
    }
}

extension ContentRegistry {
    static func empty() -> ContentRegistry {
        ContentRegistry(worlds: [], chapters: [], aestheticUnlockChoices: [], tiles: [], specials: [], boardElements: [], levels: [], decorItems: [], perks: [], sets: [], rooms: [], rewardTables: [])
    }
}
