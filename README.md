# Matrica Book App

A simple book inventory management application built with Flutter. This project was created as a showcase for implementing Clean Architecture, BLoC state management, and an offline-first data synchronization strategy.

## Tech Stack
- **Framework**: Flutter (Dart)
- **State Management**: flutter_bloc
- **Remote DB**: Firebase Cloud Firestore
- **Local Cache**: Hive
- **Utilities**: equatable, internet_connection_checker

## Architecture
The app follows a standard Clean Architecture pattern divided into three layers:
- **Domain**: Contains the core business logic (`BookEntity`). Independent of any external packages.
- **Data**: Handles data retrieval and storage. It uses a Repository pattern to route requests between the remote Firestore DB and local Hive cache depending on network availability.
- **Presentation**: UI and State Management. Uses BLoC to handle user events and update the UI based on immutable states.

## Features
- View a list of books
- Add, edit, and delete books
- **Offline-first support**: The app caches data locally using Hive. If there's no internet connection, it will automatically serve data from the local cache.

## How to Run

1. Clone this repository
2. Run `flutter pub get` to install dependencies
3. Make sure you have an emulator running or a physical device connected
4. Run the app:
   ```bash
   flutter run
   ```
