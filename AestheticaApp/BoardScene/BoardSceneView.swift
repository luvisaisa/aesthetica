import SpriteKit
import SwiftUI

struct BoardSceneView: View {
    let level: LevelDefinition
    let seed: UInt64

    var body: some View {
        SpriteView(scene: PlaceholderBoardScene(level: level, seed: seed))
            .background(Color.black.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

final class PlaceholderBoardScene: SKScene {
    private let level: LevelDefinition
    private let seed: UInt64
    private let layoutFactory = BoardLayoutFactory()
    private var highlightedNode: SKShapeNode?

    init(level: LevelDefinition, seed: UInt64) {
        self.level = level
        self.seed = seed
        super.init(size: CGSize(width: 700, height: 700))
        scaleMode = .resizeFill
        backgroundColor = .systemBackground
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func didMove(to view: SKView) {
        renderGrid()
    }

    override func didChangeSize(_ oldSize: CGSize) {
        removeAllChildren()
        renderGrid()
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let point = touches.first?.location(in: self) else { return }
        let cellSize = min(size.width / CGFloat(level.board.width), size.height / CGFloat(level.board.height))
        let col = max(0, min(level.board.width - 1, Int(point.x / cellSize)))
        let row = max(0, min(level.board.height - 1, level.board.height - 1 - Int(point.y / cellSize)))
        highlight(row: row, col: col, cellSize: cellSize)
        print("M0 board touch row=\(row) col=\(col)")
    }

    private func renderGrid() {
        let cellSize = min(size.width / CGFloat(level.board.width), size.height / CGFloat(level.board.height))
        let cells = layoutFactory.placeholderCells(for: level, seed: seed)
        for cell in cells {
            let x = CGFloat(cell.cell.col) * cellSize
            let y = CGFloat(level.board.height - 1 - cell.cell.row) * cellSize
            let rect = CGRect(x: x, y: y, width: cellSize, height: cellSize)
            let node = SKShapeNode(rect: rect.insetBy(dx: 2, dy: 2), cornerRadius: 6)
            node.fillColor = color(for: cell.tileId)
            node.strokeColor = .label
            node.lineWidth = 1
            addChild(node)

            let label = SKLabelNode(text: shortLabel(for: cell.tileId))
            label.fontName = "AvenirNext-Bold"
            label.fontColor = .label
            label.fontSize = max(12, cellSize * 0.22)
            label.verticalAlignmentMode = .center
            label.horizontalAlignmentMode = .center
            label.position = CGPoint(x: rect.midX, y: rect.midY)
            addChild(label)
        }
    }

    private func highlight(row: Int, col: Int, cellSize: CGFloat) {
        highlightedNode?.removeFromParent()
        let x = CGFloat(col) * cellSize
        let y = CGFloat(level.board.height - 1 - row) * cellSize
        let node = SKShapeNode(rect: CGRect(x: x, y: y, width: cellSize, height: cellSize).insetBy(dx: 4, dy: 4), cornerRadius: 6)
        node.strokeColor = .systemYellow
        node.lineWidth = 5
        node.fillColor = .clear
        addChild(node)
        highlightedNode = node
    }

    private func shortLabel(for tileId: ContentID) -> String {
        switch tileId {
        case "flip_phone": return "PH"
        case "purple_heart": return "HT"
        case "blue_star": return "ST"
        case "shopping_bag": return "BG"
        case "mirror_ball": return "MB"
        case "cd": return "CD"
        default: return "??"
        }
    }

    private func color(for tileId: ContentID) -> SKColor {
        switch tileId {
        case "flip_phone": return .systemPink
        case "purple_heart": return .systemPurple
        case "blue_star": return .systemTeal
        case "shopping_bag": return .systemOrange
        case "mirror_ball": return .systemGray
        case "cd": return .systemBlue
        default: return .systemMint
        }
    }
}
