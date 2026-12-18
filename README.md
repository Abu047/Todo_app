# To-Do List App

Flutter Assignment 1, built with Flutter, go_router and Riverpod.

## Screens
**Todo List (`/`)**
- Shows every to-do: title, a checkbox and the due date (if set).
- The checkbox marks a to-do done or not done. Done titles are struck through.
- Tap a to-do to open its detail screen. The delete icon removes it, with an Undo message.
- The + button opens the detail screen for a new to-do.
- An empty list shows a message and an "Add your first todo" button.

**Todo Detail (`/todo/:id` and `/todo/new`)**
- Fields: title (required), note (optional), due date (optional, `showDatePicker`).
- Save stores the to-do and returns to the list. It is disabled while the title is empty.
- An existing to-do has a Delete button (with Undo on the list).
- An id that does not exist shows "Todo not found".

Data is saved on the device with `shared_preferences`.

## Run
    flutter create . --platforms=web,android   # only if android/ and web/ are missing
    flutter pub get
    flutter run -d chrome --web-port 5000

Using a fixed web port matters because browser storage is kept per address,
so saved to-dos are found again after a restart.

## Test
    flutter test

## Folder structure
    lib/app/                          router and theme
    lib/domain/                       Todo model, repository interface
    lib/features/todos/data/          repositories (in-memory and shared_preferences)
    lib/features/todos/presentation/  screens, providers, delete-with-undo
    test/                             unit and widget tests

## AI usage
I used **Claude (Anthropic)** as a helper during this assignment.

**What I used it for**
- Setting up my environment: installing the Flutter SDK, fixing the FVM
  `dart.flutterSdkPath` error and the SDK-clone error in VS Code, and running
  the app in Chrome.
- Help structuring and updating the code (Riverpod state, go_router routes,
  the detail screen) to match the assignment spec.
- Drafting this README.

**Why this is reasonable**
- The tool was used for setup and explanation, not to replace understanding.
  I read the code, ran the app, and tested every feature myself (add, mark
  done, delete with Undo, edit, due date, and persistence after refresh).
- I can explain how the app works: a Riverpod `Notifier` holds the list,
  `go_router` provides `/todo/:id` and `/todo/new`, and `PrefsTodoRepository`
  saves the list as JSON in `shared_preferences`.
- All AI output was checked by running the app and `flutter test` before
  submitting.

> Edit this section so it matches exactly what you did.
