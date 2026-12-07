import Foundation

/// Plain labels: boards by size, puzzles by their place in the list.
enum Naming {
    static func size(_ n: Int) -> String { "\(n) × \(n)" }
    static func puzzle(_ number: Int) -> String { "Puzzle \(number)" }
}
