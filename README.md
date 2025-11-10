# MVVM Guess the Number (Roku SceneGraph)

A tiny “Guess the Number” game built with the MVVM pattern on Roku SceneGraph. Two screens: Welcome and Game. On the Game screen the user types a number into a StandardKeyboardDialog and gets instant feedback in the dialog title (Higher / Lower / Correct). Two buttons are available: Restart and Exit.

## Features
- Target range: 1–100
- Live feedback in the StandardKeyboardDialog title while typing
- Buttons: Restart (generate a new number) and Exit (return to root)
- MVVM: the ViewModel encapsulates validation and comparison; the Model stores the target number

## Project structure
- `components/Screens/Views/Welcome/WelcomeScreen.xml(.brs)` — welcome screen with Start/Exit (PAButton)
- `components/Screens/Views/Game/GameScreen.xml(.brs)` — keyboard dialog and wiring to the ViewModel
- `components/Screens/ViewModels/GameViewModel.brs` — public methods like `evaluate()` and `restart()`
- `components/Screens/Models/GameModel.brs(.xml)` — target number generation and accessors
- `components/Base/*` — base screens and navigation controller

## Game logic (short)
- Empty input → "Guess a number between 1 and 100" or "Try to guess a number!"
- Non‑digit input → "Enter digits only" or "Enter digits only (1-100)"
- Guess < target → "Higher"
- Guess > target → "Lower"
- Guess == target → "Correct! Press Restart for a new round."

## Run in VS Code
1) Create a `.env` in the project root:
```
ROKU_DEV_TARGET="<ROKU_IP>"
ROKU_DEV_PASSWORD="<DEVELOPER_PASSWORD>"
```
2) Open Run and Debug, choose your configuration, and sideload to your Roku device.

Note: Roku device must have Developer Mode enabled.

## Navigation
- Welcome: Start → shows GameScreen; Exit → closes the channel
- Game: Restart → generates a new number and clears input; Exit → pops to root

## Button styling
Buttons are styled in `WelcomeScreen.brs` via `setFields`:
- Text colors (focused/unfocused)
- Button backgrounds (focused/unfocused) from `pkg:/images/common/`
- No icons by default

## Notes
- RNG uses the standard `Rnd` to produce a value in 1..100
- All UI strings are in English


