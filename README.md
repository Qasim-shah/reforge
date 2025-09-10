# Reforge — Fitness App (Flutter)

Reforge is a simple fitness app I built to track workouts and stay consistent. It focuses on the basics: log sets, view history, and keep momentum — without trying to do everything at once.

What it does
- Email sign-in and a basic account flow (Firebase Auth)
- Create workouts and log sets/reps/weight
- See recent history at a glance
- Dark, clean UI with sensible defaults

Stack and structure
- Flutter (Material) with `provider` for state
- Firebase (Auth + Firestore) for user data
- Modular screens and a small `services/` layer (e.g., `AuthService`)

How I approached it
- Start with the core loop: sign in → log a set → see progress
- Keep the UI fast and readable; favor a single dark theme
- Use Firebase to avoid backend boilerplate and keep sync simple
- Keep state management light with Provider; only reach for more when needed

Getting started
1) Install Flutter and set up Firebase for the project.
2) Generate `firebase_options.dart` (the code references it) and add it to the app.
3) Run:
   - `flutter pub get`
   - `flutter run`

Notes
- This is intentionally focused: a practical daily tool rather than a complex platform. I’d add analytics, templates, and social features only after the core flow feels effortless.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
