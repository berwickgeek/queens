import Foundation

/// Plain labels: boards by size, puzzles by their place in the list.
enum Naming {
    static func size(_ n: Int) -> String { "\(n) × \(n)" }
    static func puzzle(_ number: Int) -> String { "Puzzle \(number)" }
    /// The heading for a difficulty tier, 1 to 4.
    static func tier(_ tier: Int) -> String {
        switch tier {
        case 1: "Easy"
        case 2: "Medium"
        case 3: "Hard"
        default: "Expert"
        }
    }
}
