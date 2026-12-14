# Sudoku Game in x86 Assembly

A simple console-based **9x9 Sudoku game** written in x86 Assembly language using the **Irvine32** library.

## Features
- **9x9 Grid Display:** Draws a clean Sudoku board in the console (`0` represents an empty cell).
- **Rule Validation:** Automatically checks rows, columns, and 3x3 boxes so no number repeats.
- **Protected Cells:** Prevents overwriting numbers that are already filled.
- **Win Detection:** Detects when the entire board is solved and displays a winning message.

## How to Play
1. Run the program in Visual Studio (with MASM and Irvine32 configured).
2. Enter the **Row** number (`1–9`), or enter `0` to quit the game.
3. Enter the **Column** number (`1–9`).
4. Enter the **Number** (`1–9`) you want to place in that cell.
5. Repeat until all empty cells (`0`s) are filled!

## Requirements
- Windows OS
- Visual Studio (with MASM / C++ Desktop Development workload)
- **Irvine32** library (`Irvine32.inc`)

## Project Structure
- `SUDOKU.asm` — Main assembly source code containing the board data, grid printer (`PrintBoard`), move validator (`IsValid`), win checker (`CheckComplete`), and game loop (`main`).
