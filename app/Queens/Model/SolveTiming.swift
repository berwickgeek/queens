import Foundation

/// One clock for the solve celebration, shared by the haptic pattern and the board so they land together.
/// Times are seconds after the celebration starts (solveTrigger bumps), except `entrance`.
enum SolveTiming {
    /// Wait after the last crown is placed, so its entrance finishes before the bounce.
    static let entrance = 0.45
    /// Each row starts its bounce this much after the row above.
    static let rowStagger = 0.07
    /// From a row's start to the top of its bounce.
    static let peak = 0.18

    static func rowPeak(_ row: Int) -> Double { Double(row) * rowStagger + peak }
    /// The big beat once every row has bounced: board pulse, sheen, gilded frame.
    static func finale(rows: Int) -> Double { rowPeak(rows - 1) + 0.3 }

    /// The royal road: a dotted route drawn crown to crown, top row to bottom, once the sheen has passed.
    static func roadStart(rows: Int) -> Double { finale(rows: rows) + 0.5 }
    /// Time for the road to travel from one crown to the next.
    static let roadLeg = 0.09
    /// The road reaches this row's crown, and its kingdom ripples.
    static func roadReach(_ row: Int, rows: Int) -> Double { roadStart(rows: rows) + Double(row) * roadLeg }
    static func roadEnd(rows: Int) -> Double { roadReach(rows - 1, rows: rows) }
    /// How long the finished road stays before fading.
    static let roadLinger = 0.9

    /// Lanterns rise from every crown as the road arrives at the last one.
    static func lanterns(rows: Int) -> Double { roadEnd(rows: rows) }
    /// The ribbon unfurls under the board.
    static func ribbon(rows: Int) -> Double { roadEnd(rows: rows) + 0.2 }
    /// The wax seal stamps onto the ribbon.
    static func stamp(rows: Int) -> Double { ribbon(rows: rows) + 0.75 }
    /// A new best: the bells run up after the seal lands.
    static let bestRun = 0.25

    /// How long the lanterns take to rise and fade. A festival sends up more, for longer.
    static func lanternSpan(_ flourish: Flourish) -> Double { flourish == .festival ? 4.6 : 3.4 }
    /// A shooting star crosses the sky above the board once the lanterns are up.
    static func comet(rows: Int) -> Double { lanterns(rows: rows) + 0.4 }
    static let cometFlight = 1.1
}

/// The board's entrance when a puzzle opens, shared by BoardView and the haptic pattern.
/// Times are seconds after the game screen appears.
enum Entrance {
    /// Lets the navigation push settle before the sheet drops.
    static let delay = 0.3
    /// The sheet drops in on a spring of this duration and lands `land` after it starts.
    static let drop = 0.5
    static let land = 0.3
    /// Kingdom tiles (wash, pencil grid and ink outline) drop into the empty frame one after another,
    /// top to bottom, starting as the sheet lands. The gap shrinks on bigger boards so every board's
    /// tiles are down in the time a 7x7's take.
    static func stagger(kingdoms n: Int) -> Double { min(0.09, 0.54 / Double(max(n - 1, 1))) }
    /// Reduce Motion: each wash fades in over this instead of dropping.
    static let bloomFade = 0.35
    static func bloom(_ rank: Int, of n: Int) -> Double { delay + land + Double(rank) * stagger(kingdoms: n) }
    /// A tile falls `lift` points for `fall` seconds, then shudders and throws dust for `shudder` and `dust`.
    static let lift: CGFloat = 46
    static let fall = 0.28
    static let shudder = 0.22
    static let dust = 0.6
    /// When kingdom `rank` of `n` hits the sheet.
    static func landing(_ rank: Int, of n: Int) -> Double { bloom(rank, of: n) + fall }
    /// The last tile has stopped shuddering: the board-wide lines take over, any marks fade in and the clock starts.
    static func settle(kingdoms: Int) -> Double { landing(kingdoms - 1, of: kingdoms) + shudder }
    /// The whole entrance, last dust settled, for a board of `kingdoms`.
    static func end(kingdoms: Int) -> Double { landing(kingdoms - 1, of: kingdoms) + dust }
}

/// A rare extra on a solve, drawn by chance so a coronation is now and then not the usual one.
enum Flourish: String {
    case none, festival, comet

    static func draw() -> Flourish {
        #if DEBUG
        if let forced = UserDefaults.standard.string(forKey: "flourish").flatMap(Flourish.init(rawValue:)) { return forced }
        #endif
        switch Int.random(in: 0..<16) {
        case 0: return .festival
        case 1: return .comet
        default: return .none
        }
    }
}
