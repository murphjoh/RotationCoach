//
//  PlayingTimeView.swift
//  RotationCoach
//
//

import SwiftUI

struct PlayingTimeView: View {
    let game: Game

    var body: some View {
        let counts = game.playingTime

        VStack(alignment: .leading, spacing: 12) {
            Text("Playing Time")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)
            Text("Completed shifts per player")
                .font(.subheadline)
                .foregroundStyle(Color.secondaryInk)

            ForEach(game.players.indices, id: \.self) { player in
                VStack(spacing: 5) {
                    HStack {
                        Text(game.players[player])
                        Spacer()
                        Text(counts[player], format: .number)
                            .fontWeight(.semibold)
                            .monospacedDigit()
                    }
                    .font(.subheadline)
                    if game.completedShifts > 0 {
                        ProgressView(value: Double(counts[player]), total: Double(game.completedShifts))
                            .tint(Color.courtOrange)
                    }
                }
                .accessibilityIdentifier("playingTime\(player)")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.scorePanel, in: RoundedRectangle(cornerRadius: 18))
    }
}
