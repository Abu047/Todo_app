# To-Do List App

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
    flutter create . --platforms=web,android   # only if android/ and web/ are missing
    flutter pub get
    flutter run -d chrome --web-port 5000

Using a fixed web port matters because browser storage is kept per address,
so saved to-dos are found again after a restart.

## Folder structure
    lib/app/                          router and theme
    lib/domain/                       Todo model, repository interface
    lib/features/todos/data/          repositories (in-memory and shared_preferences)
    lib/features/todos/presentation/  screens, dialog and providers
    test/                             unit tests for add, complete, delete and restore

## AI usage
I used **Claude (Anthropic)** as a helper during this assignment.

**What I used it for**
- Reviewing and simplifying the code structure of the project.
- Drafting this README.

**Why this is reasonable**
- The tool was used for setup and explanation, not to replace understanding.
  I read the code, ran the app, and tested every feature myself (add, complete,
  delete with Undo, edit, and persistence after refresh).
- I can explain how the app works: Riverpod `Notifier` holds the list state,
  `go_router` handles the details route, and `PrefsTodoRepository` saves the
  list as JSON in `shared_preferences`.
- All AI output was checked by running the app and the tests
  (`flutter test`) before submitting.

> Edit this section so it matches exactly what you did. Your instructor
> expects an honest statement.
