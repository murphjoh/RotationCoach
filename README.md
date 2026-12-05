# Rotation Coach

I play intramural basketball at BC, and I wanted an easier way to keep track of subs. Rotation Coach lets you set your starting five, see who should come in next, and keep track of how many shifts each player has played.

## Screenshots

<img src="Showcase/roster.png" alt="Setting the starting lineup with numbered players" width="215"> <img src="Showcase/live-game.png" alt="Live game showing the next substitutions" width="215"> <img src="Showcase/summary.png" alt="Completed shifts for each player" width="215">

## Demo

<img src="Showcase/demo-thumbnail.jpg" alt="Rotation Coach app demo preview" width="480">

## Run it

Open `RotationCoach.xcodeproj` in Xcode and choose an iPhone simulator. Enter five to ten players, star your starters, and tap **Start**. Use **Save Lineup** if you want to keep the same roster for the next game.

## What I used

- **SwiftUI** for the roster form, scoreboard, and shift totals.
- **SwiftData** to save the lineup and let you pick up a game where you left off.
- **Swift arrays** and the remainder operator to work through the roster and loop back to the first player.

I used ChatGPT Codex to generate and test the Swift code.

## Contact

John Murphy, Boston College Class of 2028. [LinkedIn](https://www.linkedin.com/in/john-murphy-25bb933a8/)
