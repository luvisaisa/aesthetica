import SwiftUI

struct PlaceholderRouteView: View {
    @EnvironmentObject private var model: AppModel
    let route: AppRoute
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(route.title)
                .font(.title.bold())
            Text(detail)
                .foregroundStyle(.secondary)
            HStack {
                Button("Chapter Map") { model.route = .chapterMap }
                Button("Board") { model.route = .board }
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .navigationTitle(route.title)
    }
}
