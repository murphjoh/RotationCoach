//
//  Game.swift
//  RotationCoach
//
//

import Foundation

struct Game {
    static let courtSize = 5
    static let maximumPlayers = 10

    let players: [String]
    private(set) var currentShift: Int
    private(set) var isFinished: Bool

    var benchSize: Int {
        players.count - Self.courtSize
    }

    var completedShifts: Int {
        isFinished ? currentShift : currentShift - 1
    }

    var onCourt: [Int] {
        lineup(for: currentShift)
    }

    var onBench: [Int] {
        players.indices.filter { !onCourt.contains($0) }
    }

    var nextPlayersIn: [Int] {
        lineup(for: currentShift + 1).filter { !onCourt.contains($0) }
    }

    var nextPlayersOut: [Int] {
        let nextLineup = lineup(for: currentShift + 1)
        return onCourt.filter { !nextLineup.contains($0) }
    }

    var playingTime: [Int] {
        var counts = Array(repeating: 0, count: players.count)
        for shift in 1..<(completedShifts + 1) {
            for player in lineup(for: shift) {
                counts[player] += 1
            }
        }
        return counts
    }

    init(players: [String], currentShift: Int = 1, isFinished: Bool = false) {
        self.players = players
        self.currentShift = currentShift
        self.isFinished = isFinished
    }

    mutating func advance() {
        guard !isFinished else { return }
        currentShift += 1
    }

    mutating func undo() {
        guard !isFinished, currentShift > 1 else { return }
        currentShift -= 1
    }

    mutating func finish() {
        isFinished = true
    }

    private func lineup(for shift: Int) -> [Int] {
        // Move the starting index by the bench size so everyone sitting comes in.
        // The remainder wraps the lineup around to the front of the roster.
        let start = ((shift - 1) * benchSize) % players.count
        return (0..<Self.courtSize).map { (start + $0) % players.count }
    }
}
