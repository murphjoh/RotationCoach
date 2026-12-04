//
//  ContentView.swift
//  RotationCoach
//
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var savedGames: [SavedGame]
    @Query private var savedLineups: [SavedLineup]
    @State private var setupIsPresented = false
    @State private var saveFailed = false

    var body: some View {
        NavigationStack {
            Group {
                if let game = savedGames.first?.game {
                    GameView(game: game, saveGame: saveGame)
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button("New Game", systemImage: "plus") {
                                    setupIsPresented = true
                                }
                                .accessibilityIdentifier("newGame")
                            }
                        }
                } else {
                    welcomeView
                }
            }
            .background(Color.night.ignoresSafeArea())
            .navigationTitle("Rotation Coach")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $setupIsPresented) {
                NavigationStack {
                    RosterView(
                        savedPlayers: savedLineups.first?.players ?? [],
                        replacesGame: savedGames.first?.isFinished == false,
                        startGame: storeGame,
                        saveLineup: saveLineup
                    )
                }
            }
            .alert("Couldn’t save the game", isPresented: $saveFailed) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Try again. Your last saved game is still available.")
            }
        }
    }

    private var welcomeView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                CourtGraphic()
                    .frame(height: 210)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Make the next sub easy.")
                        .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                    Text("Set a lineup, rotate the bench in, and see how many shifts everyone played.")
                        .font(.body)
                        .foregroundStyle(Color.secondaryInk)
                }

                Button(savedLineups.isEmpty ? "Set Up Game" : "Use Saved Lineup", systemImage: "person.3") {
                    setupIsPresented = true
                }
                .buttonStyle(CourtButtonStyle())
                .accessibilityIdentifier("setUpGame")
            }
            .padding(20)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
    }

    private func saveGame(_ game: Game) -> Bool {
        let didSave = storeGame(game)
        saveFailed = !didSave
        return didSave
    }

    private func storeGame(_ game: Game) -> Bool {
        if let savedGame = savedGames.first {
            savedGame.update(with: game)
        } else {
            modelContext.insert(SavedGame(game: game))
        }
        return saveChanges()
    }

    private func saveLineup(_ players: [String]) -> Bool {
        if let savedLineup = savedLineups.first {
            savedLineup.players = players
        } else {
            modelContext.insert(SavedLineup(players: players))
        }
        return saveChanges()
    }

    private func saveChanges() -> Bool {
        do {
            try modelContext.save()
            return true
        } catch {
            modelContext.rollback()
            return false
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [SavedGame.self, SavedLineup.self], inMemory: true)
        .preferredColorScheme(.dark)
}
