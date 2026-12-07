import SwiftUI

struct RealmView: View {
    let size: Int
    @Environment(ProgressStore.self) private var store

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 4)

    var body: some View {
        let puzzles = PuzzleLibrary.shared.puzzles(size)
        ScrollViewReader { proxy in
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(tiers(puzzles), id: \.tier) { group in
                        Section {
                            ForEach(group.puzzles) { puzzle in
                                NavigationLink(value: Route.puzzle(puzzle.id)) {
                                    PuzzleTile(puzzle: puzzle, record: store.records[puzzle.id])
                                }
                                .buttonStyle(PressableStyle())
                                .id(puzzle.id)
                            }
                        } header: {
                            TierHeader(tier: group.tier,
                                       solved: group.puzzles.filter { store.records[$0.id]?.solvedOnce == true }.count,
                                       total: group.puzzles.count)
                        }
                    }
                }
                .padding(20)
                .frame(maxWidth: 640)
                .frame(maxWidth: .infinity)
            }
            .onAppear {
                if let first = puzzles.first(where: { store.records[$0.id]?.solvedOnce != true }) {
                    proxy.scrollTo(first.id, anchor: .center)
                }
            }
        }
        .background(PaperBackground())
        .navigationTitle(Naming.size(size))
        .navigationBarTitleDisplayMode(.inline)
    }

    /// The puzzles grouped by tier, easiest first. The library already orders them that way.
    private func tiers(_ puzzles: [Puzzle]) -> [(tier: Int, puzzles: [Puzzle])] {
        Dictionary(grouping: puzzles, by: \.tier).sorted { $0.key < $1.key }.map { ($0.key, $0.value) }
    }
}

/// A difficulty heading above its tiles: name, dots and how many are crowned.
private struct TierHeader: View {
    let tier: Int
    let solved: Int
    let total: Int

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text(Naming.tier(tier))
                .font(.headlineSm)
                .foregroundStyle(Theme.ink)
            TierDots(tier: tier, dot: 5)
                .alignmentGuide(.firstTextBaseline) { $0[.bottom] }
            Spacer(minLength: 8)
            Text("\(solved) of \(total)")
                .font(.bodySm)
                .foregroundStyle(Theme.muted)
        }
        .padding(.top, tier == 1 ? 0 : 16)
        .padding(.bottom, 2)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(Naming.tier(tier)), \(solved) of \(total) crowned")
        .accessibilityAddTraits(.isHeader)
    }
}

private struct PuzzleTile: View {
    let puzzle: Puzzle
    let record: PuzzleRecord?

    var body: some View {
        let solved = record?.solvedOnce == true
        let inProgress = record?.inProgress == true
        // The square sets the size; the content sits on it, so it can never spill over the border.
        RoundedRectangle(cornerRadius: 12)
            .fill(solved ? Theme.region(puzzle.number - 1) : Theme.card)
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(inProgress ? Theme.ink : Theme.border, lineWidth: inProgress ? 2 : 1)
            )
            .overlay(alignment: .topTrailing) {
                // A small gold crown marks a puzzle that has been crowned.
                if solved {
                    ZStack {
                        Crown().fill(Theme.gold)
                        Crown().stroke(Theme.goldDeep, lineWidth: 0.7)
                    }
                    .frame(width: 15, height: 15)
                    .rotationEffect(.degrees(12))
                    .padding(6)
                }
            }
            .overlay {
                VStack(spacing: 6) {
                    Text("\(puzzle.number)")
                        .font(.serif(22))
                        .foregroundStyle(Theme.ink)
                    if solved, let best = record?.bestTime {
                        Text(formatTime(best))
                            .font(.sans(12, .bold).monospacedDigit())
                            .foregroundStyle(Theme.ink.opacity(0.75))
                    } else {
                        TierDots(tier: puzzle.tier, dot: 5)
                    }
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Puzzle \(puzzle.number), \(solved ? "crowned" : inProgress ? "in progress" : "difficulty \(puzzle.tier)")")
    }
}
