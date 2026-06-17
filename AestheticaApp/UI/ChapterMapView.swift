import SwiftUI

struct ChapterMapView: View {
    @ObservedObject var model: AppModel

    var body: some View {
        let chapter = model.registry.y2kChapter
        List {
            Section("Y2K Mall Floor 1") {
                ForEach(chapter?.levelIds ?? [], id: \.self) { levelId in
                    let level = model.registry.level(id: levelId)
                    Button {
                        model.route = .levelPreStart
                    } label: {
                        HStack {
                            Text("Level \(level?.index ?? 0)")
                            Spacer()
                            Text(level?.id ?? levelId)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            Section("Shortcuts") {
                Button("Room Editor") { model.route = .roomEditor }
                Button("Collection") { model.route = .collection }
                Button("Board Placeholder") { model.route = .board }
            }
            Section("Future State") {
                Text("Y2K Mall Floor 2 locked")
                Text("New aesthetic choice pending after chapter completion")
            }
        }
        .navigationTitle(chapter?.displayName ?? "Y2K Mall Floor 1")
    }
}
