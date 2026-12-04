# Rotation Coach

Rotation Coach is an iPhone app for intramural basketball teams. Set up a roster, choose your starting five, and see who comes in and goes out on the next shift. Playing-time totals show how many completed shifts each player has played.

## Run the app

Open `RotationCoach.xcodeproj` in Xcode, choose an iPhone simulator, and press Run. Choose **Set Up Game**, enter five to ten players, and star five starters. Tap **Save Lineup** to use that lineup again, then tap **Start**.

During a game, **Next Shift** rotates the bench in. **Undo Shift** reverses the last shift, and **Finish Game** shows everyone’s totals.

## Technologies used

- **SwiftUI** for the roster editor, scoreboard, and playing-time progress bars.
- **SwiftData** for the saved lineup and current game on the device.
- **Swift arrays and the remainder operator** for rotating the five players on court.

## Screenshots

| Starting lineup | Live substitutions | Shift totals |
| :---: | :---: | :---: |
| <img src="Showcase/roster.png" alt="Roster editor with five starred starters" width="220"> | <img src="Showcase/live-game.png" alt="Live scoreboard showing who subs in and out" width="220"> | <img src="Showcase/summary.png" alt="Final shift totals for each player" width="220"> |

## Demo

![Rotation Coach demo thumbnail](Showcase/demo-thumbnail.jpg)

## AI assistance

John Murphy chose the intramural basketball idea and requested the features and design changes. ChatGPT Codex generated and tested the Swift implementation.

## Contact

John Murphy, Boston College Class of 2028. [LinkedIn](https://www.linkedin.com/in/john-murphy-25bb933a8/)
