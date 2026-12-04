//
//  RosterView.swift
//  RotationCoach
//
//

import SwiftUI

struct RosterView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var players: [RosterEntry]
    @State private var savedNames: [String]
    @State private var confirmReplacement = false
    @State private var saveFailed = false

    let replacesGame: Bool
    let startGame: (Game) -> Bool
    let saveLineup: ([String]) -> Bool

    init(
        savedPlayers: [String],
        replacesGame: Bool,
        startGame: @escaping (Game) -> Bool,
        saveLineup: @escaping ([String]) -> Bool
    ) {
        let names = savedPlayers.isEmpty ? Array(repeating: "", count: Game.courtSize) : savedPlayers
        _players = State(initialValue: names.enumerated().map { index, name in
            RosterEntry(name: name, isStarter: index < Game.courtSize)
        })
        _savedNames = State(initialValue: savedPlayers)
        self.replacesGame = replacesGame
        self.startGame = startGame
        self.saveLineup = saveLineup
    }

    private var starterCount: Int {
        players.filter(\.isStarter).count
    }

    private var namedStarters: [String] {
        players.filter(\.isStarter).map(\.cleanName).filter { !$0.isEmpty }
    }

    private var orderedNames: [String] {
        let benchNames = players.filter { !$0.isStarter }.map(\.cleanName).filter { !$0.isEmpty }
        return namedStarters + benchNames
    }

    private var hasDuplicateNames: Bool {
        Set(orderedNames.map { $0.lowercased() }).count != orderedNames.count
    }

    private var canPlay: Bool {
        namedStarters.count == Game.courtSize && !hasDuplicateNames
    }

    private var lineupIsSaved: Bool {
        canPlay && savedNames == orderedNames
    }

    var body: some View {
        Form {
            Section {
                ForEach($players) { $player in
                    HStack(spacing: 10) {
                        Button {
                            player.isStarter.toggle()
                        } label: {
                            Label(player.isStarter ? "Starter" : "Bench", systemImage: player.isStarter ? "star.fill" : "star")
                                .labelStyle(.iconOnly)
                                .font(.body.weight(.semibold))
                                .foregroundStyle(player.isStarter ? Color.courtOrange : Color.secondaryInk)
                                .frame(minWidth: 44, minHeight: 44)
                        }
                        .buttonStyle(.borderless)
                        .disabled(!player.isStarter && starterCount == Game.courtSize)
                        .accessibilityIdentifier("starter\(number(for: player.id))")

                        TextField("Player \(number(for: player.id))", text: $player.name)
                            .textContentType(.givenName)
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled()
                            .accessibilityIdentifier("player\(number(for: player.id))")

                        if players.count > Game.courtSize {
                            Button(role: .destructive) {
                                let id = player.id
                                players.removeAll { $0.id == id }
                            } label: {
                                Label("Remove player \(number(for: player.id))", systemImage: "minus.circle")
                                    .labelStyle(.iconOnly)
                            }
                            .buttonStyle(.borderless)
                        }
                    }
                }

                if players.count < Game.maximumPlayers {
                    Button("Add Player", systemImage: "plus.circle") {
                        players.append(RosterEntry())
                    }
                    .accessibilityIdentifier("addPlayer")
                }
            } header: {
                Text("Roster")
            } footer: {
                Text("Enter 5 to 10 players. Star five to start on the court. To swap a starter, unstar one first.")
            }

            Section {
                Button(lineupIsSaved ? "Lineup Saved" : "Save Lineup", systemImage: lineupIsSaved ? "checkmark.circle" : "bookmark") {
                    if saveLineup(orderedNames) {
                        savedNames = orderedNames
                    } else {
                        saveFailed = true
                    }
                }
                .disabled(!canPlay || lineupIsSaved)
                .accessibilityIdentifier("saveLineup")
            } footer: {
                Text("Start your next game with these players and starters.")
            }

            if hasDuplicateNames {
                Text("Give each player a distinct name or nickname.")
                    .foregroundStyle(Color.courtOrange)
                    .accessibilityIdentifier("duplicateNameMessage")
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .scrollContentBackground(.hidden)
        .background(Color.night)
        .navigationTitle("Set Up Game")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
                    .accessibilityIdentifier("cancelSetup")
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Start") {
                    if replacesGame {
                        confirmReplacement = true
                    } else {
                        start()
                    }
                }
                .disabled(!canPlay)
                .accessibilityIdentifier("startGame")
            }
        }
        .alert("Replace the saved game?", isPresented: $confirmReplacement) {
            Button("Cancel", role: .cancel) { }
            Button("Replace Game", role: .destructive, action: start)
        } message: {
            Text("Starting with this roster will replace the previous game’s shift counts.")
        }
        .alert("Couldn’t save the roster", isPresented: $saveFailed) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("The names you entered are still here. Try again.")
        }
    }

    private func number(for id: UUID) -> Int {
        (players.firstIndex { $0.id == id } ?? 0) + 1
    }

    private func start() {
        if startGame(Game(players: orderedNames)) {
            dismiss()
        } else {
            saveFailed = true
        }
    }
}

private struct RosterEntry: Identifiable {
    let id = UUID()
    var name = ""
    var isStarter = false

    var cleanName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

#Preview {
    NavigationStack {
        RosterView(savedPlayers: [], replacesGame: false, startGame: { _ in true }, saveLineup: { _ in true })
    }
    .preferredColorScheme(.dark)
}
