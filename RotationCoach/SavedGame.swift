//
//  SavedGame.swift
//  RotationCoach
//
//

import SwiftData

@Model
class SavedGame {
    var players: [String]
    var currentShift: Int
    var isFinished: Bool

    var game: Game {
        Game(players: players, currentShift: currentShift, isFinished: isFinished)
    }

    init(game: Game) {
        players = game.players
        currentShift = game.currentShift
        isFinished = game.isFinished
    }

    func update(with game: Game) {
        players = game.players
        currentShift = game.currentShift
        isFinished = game.isFinished
    }
}
