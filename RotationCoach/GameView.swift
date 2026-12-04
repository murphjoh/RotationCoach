//
//  GameView.swift
//  RotationCoach
//
//

import SwiftUI

struct GameView: View {
    @Environment(\.dynamicTypeSize) private var textSize
    @State private var finishIsPresented = false

    let game: Game
    let saveGame: (Game) -> Bool

    var body: some View {
        if game.isFinished {
            finishedView
        } else {
            liveView
        }
    }

    private var liveView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                scoreboard
                if textSize.isAccessibilitySize {
                    VStack(spacing: 10) {
                        courtLineup
                        benchLineup
                    }
                } else {
                    HStack(alignment: .top, spacing: 10) {
                        courtLineup
                        benchLineup
                    }
                }
                nextSubstitution
                PlayingTimeView(game: game)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 8) {
                Button("Next Shift", systemImage: "arrow.right") {
                    var nextGame = game
                    nextGame.advance()
                    _ = saveGame(nextGame)
                }
                .buttonStyle(CourtButtonStyle())
                .accessibilityIdentifier("nextShift")

                HStack {
                    Button("Undo Shift", systemImage: "arrow.uturn.backward") {
                        var nextGame = game
                        nextGame.undo()
                        _ = saveGame(nextGame)
                    }
                    .disabled(game.currentShift == 1)
                    .accessibilityIdentifier("undoShift")

                    Spacer(minLength: 12)

                    Button("Finish Game", systemImage: "flag.checkered") {
                        finishIsPresented = true
                    }
                    .accessibilityIdentifier("finishGame")
                }
                .font(.subheadline.weight(.semibold))
                .controlSize(.large)
                .buttonStyle(.borderless)
                .padding(.horizontal, 4)
            }
            .frame(maxWidth: 600)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(Color.night)
        }
        .confirmationDialog("Finish this game?", isPresented: $finishIsPresented, titleVisibility: .visible) {
            Button("End Game") {
                var finishedGame = game
                finishedGame.finish()
                _ = saveGame(finishedGame)
            }
            Button("Keep Playing", role: .cancel) { }
        } message: {
            Text("The current shift will be included in everyone’s totals.")
        }
    }

    private var scoreboard: some View {
        ZStack(alignment: .leading) {
            CourtGraphic(compact: true)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Label("CURRENT SHIFT", systemImage: "basketball")
                    .font(.system(.caption, design: .monospaced, weight: .semibold))
                    .tracking(1.4)

                Text(game.currentShift, format: .number)
                    .font(.system(size: textSize.isAccessibilitySize ? 62 : 78, weight: .black, design: .rounded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .accessibilityIdentifier("currentShift")
            }
            .foregroundStyle(Color.night)
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
        }
        .frame(height: 133)
    }

    private var courtLineup: some View {
        lineup("On Court", symbol: "figure.basketball", players: game.onCourt, accent: Color.courtOrange)
            .accessibilityIdentifier("courtLineup")
    }

    private var benchLineup: some View {
        lineup("On Bench", symbol: "pause", players: game.onBench, accent: Color.secondaryInk)
            .accessibilityIdentifier("benchLineup")
    }

    private func lineup(_ title: String, symbol: String, players: [Int], accent: Color) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(title, systemImage: symbol)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(accent)
                .accessibilityAddTraits(.isHeader)

            if players.isEmpty {
                Text("No players on the bench")
                    .font(.subheadline)
                    .foregroundStyle(Color.secondaryInk)
            }
            ForEach(players, id: \.self) { player in
                Text(game.players[player])
                    .font(.body.weight(.medium))
                    .accessibilityIdentifier("lineupPlayer\(player)")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.scorePanel, in: RoundedRectangle(cornerRadius: 18))
    }

    private var nextSubstitution: some View {
        VStack(alignment: .leading, spacing: 9) {
            Text("Next Substitution")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            if game.nextPlayersIn.isEmpty {
                Text("Everyone stays on the court.")
                    .font(.subheadline)
                    .foregroundStyle(Color.secondaryInk)
            } else {
                substitution("IN", players: game.nextPlayersIn, color: Color.subGreen)
                substitution("OUT", players: game.nextPlayersOut, color: Color.courtOrange)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.scorePanel, in: RoundedRectangle(cornerRadius: 18))
    }

    private func substitution(_ direction: String, players: [Int], color: Color) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(direction)
                .font(.system(.caption, design: .monospaced, weight: .bold))
                .foregroundStyle(color)
                .frame(minWidth: 34, alignment: .leading)

            Text(players.map { game.players[$0] }.joined(separator: ", "))
                .font(.subheadline)
        }
        .accessibilityElement(children: .combine)
    }

    private var finishedView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "flag.checkered")
                        .font(.largeTitle)
                        .accessibilityHidden(true)
                    Text("Game Complete")
                        .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                        .accessibilityAddTraits(.isHeader)
                        .accessibilityIdentifier("gameComplete")
                    Text("\(game.completedShifts) shifts · \(game.players.count) players")
                        .font(.subheadline.weight(.semibold))
                }
                .foregroundStyle(Color.night)
                .padding(22)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.courtOrange, in: RoundedRectangle(cornerRadius: 22))

                PlayingTimeView(game: game)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    let samplePlayers = (1...7).map { "Player \($0)" }
    GameView(game: Game(players: samplePlayers)) { _ in true }
        .preferredColorScheme(.dark)
}
