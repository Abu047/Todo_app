# To-Do List App

Flutter Assignment 1, built with go_router and Riverpod.

## Features
- Add a to-do (title required, description optional)
- Newest items appear first
- Mark items as completed (animated strike-through)
- Delete with the trash button (or swipe left), with an Undo button
- Starts with an empty list
- Details screen
- Edit an item
- Data is saved on the device

## Run
    flutter pub get
    flutter run

## Folder structure
    lib/app/                          router and theme
    lib/domain/                       Todo model, repository interface
    lib/features/todos/data/          repositories (in-memory and shared_preferences)
    lib/features/todos/presentation/  screens and providers

## Saving data (shared_preferences)
`PrefsTodoRepository` saves the list as JSON text on the device, so to-dos
survive an app restart or a browser refresh. `main.dart` swaps it in with a
provider override; the screens never change.

On the web, data is stored per address. Run with a fixed port so it is found
again after you stop and start the app:

    flutter run -d chrome --web-port 5000
