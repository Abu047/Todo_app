# To-Do List App

By: Felmeta Bersisa

Flutter Assignment 1, built with Flutter, go_router and Riverpod.

## Features
- Add a to-do (title required, description optional)
- Newest items appear first
- Mark items as completed (animated strike-through)
- Delete with the trash button (or swipe left), with an Undo button
- Details screen (`/todos/:id`) and edit dialog
- Starts with an empty list
- Data is saved on the device with `shared_preferences`

## Run
```
flutter pub get
flutter run
```

## Folder structure
```
lib/app/                          router and theme
lib/domain/                       Todo model, repository interface
lib/features/todos/data/          repositories (in-memory and shared_preferences)
lib/features/todos/presentation/  screens and providers
```

## Saving data (shared_preferences)
`PrefsTodoRepository` saves the list as JSON text on the device, so to-dos
survive an app restart or a browser refresh. `main.dart` swaps it in with a
provider override; the screens never change.

On the web, data is stored per address, so run with a fixed port:
```
flutter run -d chrome --web-port 5000
```

## AI usage
I used **Claude (Anthropic)** as a helper during this assignment.

**What I used it for**
- Reviewing and simplifying the code structure of the project.
- Drafting this README.

