//
//  SavedLineup.swift
//  RotationCoach
//
//

import SwiftData

@Model
class SavedLineup {
    var players: [String]

    init(players: [String]) {
        self.players = players
    }
}
