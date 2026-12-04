//
//  RotationCoachApp.swift
//  RotationCoach
//
//

import SwiftUI
import SwiftData

@main
struct RotationCoachApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [SavedGame.self, SavedLineup.self])
    }
}
