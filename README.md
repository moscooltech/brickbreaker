# Offline Brick Breaker Game

A complete offline Brick Breaker game built with Flutter and Flame, designed for Android.

## Features
- **100% Offline**: No internet required.
- **Game Engine**: Built with Flame for robust physics and game loop.
- **Clean Architecture**: Modular code structure separating Game Logic, UI, and Data.
- **Levels**: Data-driven level system.
- **Power-ups**: Multiple power-up types.
- **Persistence**: Local high scores and settings.

## Building the Project

### Prerequisites
- This project is designed to be built via **GitHub Actions** if you do not have the Flutter SDK installed locally.
- If you do have Flutter installed: `flutter run`

### CI/CD Build (GitHub Actions)
1. Push this code to a GitHub repository.
2. Navigate to the **Actions** tab.
3. The **Flutter Build** workflow will automatically run.
4. Once completed, download the `release-apk` artifact.

## Project Structure
- `lib/game`: Flame game logic (Ball, Paddle, Bricks).
- `lib/screens`: Flutter UI screens (Menu, Settings, Game Over).
- `lib/models`: Data models.
- `lib/utils`: Constants and helpers.
