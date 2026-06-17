import SwiftUI

struct BoardRouteView: View {
    @ObservedObject var model: AppModel

    var body: some View {
        let level = model.registry.level(id: "level_001")
        VStack(spacing: 16) {
            if let level {
                HStack {
                    Text("Level \(level.index)")
                    Spacer()
                    Text("\(level.moves) moves")
                }
                .font(.headline)
                BoardSceneView(level: level, seed: model.save.debug.deterministicSeed)
                    .aspectRatio(1, contentMode: .fit)
                Text("SpriteKit placeholder grid from level data. No swaps, matches, cascades, blockers, or captures in M0.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } else {
                Text("Missing Level 1 content")
            }
        }
        .padding()
        .navigationTitle("Board")
    }
}
