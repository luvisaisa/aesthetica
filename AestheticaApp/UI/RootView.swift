import SwiftUI

struct RootView: View {
    @EnvironmentObject private var model: AppModel

    var body: some View {
        NavigationStack {
            Group {
                if model.validationReport.isValid {
                    routeView
                } else {
                    ContentErrorView(report: model.validationReport)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Debug") { model.route = .debug }
                }
            }
        }
    }

    @ViewBuilder
    private var routeView: some View {
        switch model.route {
        case .chapterMap:
            ChapterMapView(model: model)
        case .levelPreStart:
            PlaceholderRouteView(route: .levelPreStart, detail: "Objectives, moves, first-clear rewards, replay rewards, and active room powers.")
        case .board:
            BoardRouteView(model: model)
        case .reward:
            PlaceholderRouteView(route: .reward, detail: "Score, rating stars, Style Stars, Y2K Tokens, fragments, and captures.")
        case .itemReveal:
            PlaceholderRouteView(route: .itemReveal, detail: "Decor reveal, rarity, category, size, set membership, perk summary, and fragment progress.")
        case .roomEditor:
            PlaceholderRouteView(route: .roomEditor, detail: "Y2K Lounge zones, drawer, selected item card, active loadout, set panel, and style score.")
        case .collection:
            PlaceholderRouteView(route: .collection, detail: "Y2K item list with owned, locked, fragment-progress, filters, and Plasma TV locked progress.")
        case .debug:
            DebugView(model: model)
        }
    }
}

struct ContentErrorView: View {
    let report: ContentValidationReport

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Content Validation Failed")
                .font(.title2.bold())
            Text(report.summary)
                .font(.footnote.monospaced())
        }
        .padding()
        .navigationTitle("AESTHETICA")
    }
}
