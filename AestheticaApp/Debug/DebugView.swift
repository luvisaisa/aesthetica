import SwiftUI

struct DebugView: View {
    @ObservedObject var model: AppModel
    @State private var seedText = ""

    var body: some View {
        List {
            Section("Validation") {
                Text(model.validationReport.summary)
                    .font(.footnote.monospaced())
            }
            Section("Save") {
                Button("Reset Save") { model.resetSave() }
                Text(model.saveInspectText)
                    .font(.caption.monospaced())
                    .textSelection(.enabled)
            }
            Section("Seed") {
                TextField("Deterministic Seed", text: $seedText)
                    .keyboardType(.numberPad)
                Button("Set Seed") {
                    model.setSeed(UInt64(seedText) ?? 0)
                }
            }
            Section("Route Jump") {
                ForEach(AppRoute.allCases) { route in
                    Button(route.title) { model.route = route }
                }
            }
        }
        .navigationTitle("Debug")
    }
}
