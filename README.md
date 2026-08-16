# BRIDGE — AI Parenting Assistant

BRIDGE is a mobile companion app that helps parents pause, reflect, and
reconnect with their kids through short guided sessions, mood reflection,
and a library of grounding resources.

This repository contains the **Flutter frontend** — a production-structured
UI and app shell (theming, navigation, auth screens, and the 5 core tabs)
built to plug into a real backend and Firebase project.

## Features

- **Authentication** — Google, Apple, and email/password sign-in, backed by
  Firebase Auth, with sign-up, sign-in, and password-reset flows.
- **5-tab navigation** — Home, Sessions, Reflection, Library, and Profile.
- **Session chat** — an atmospheric, full-screen chat interface for guided
  sessions with an ambient animated background and audio player.
- **Splash screen** — animated brand intro that routes to the right place
  based on auth state.
- **Reflection dashboard** — placeholders for mood trends, top emotions, and
  session-frequency insights, ready to wire up to real analytics.
- **Resource library** — searchable categories for grounding exercises,
  articles, resources, and crisis hotlines.
- **Material 3 design system** — brand colors, typography, spacing, and
  component theming centralized under `lib/theme/` and `lib/constants/`.

## Tech Stack

| Concern              | Choice                                  |
|-----------------------|------------------------------------------|
| Framework             | Flutter (iOS & Android)                  |
| Design                | Material 3, custom brand theme           |
| State management      | Provider                                 |
| Auth                   | Firebase Auth, Google Sign-In, Sign in with Apple |
| Local storage          | shared_preferences                       |
| Fonts                  | google_fonts (Poppins + Inter)           |
| Animation              | flutter_animate, custom `AnimationController`s |

## Brand

| Token       | Hex       |
|-------------|-----------|
| Teal        | `#1A4D4D` |
| Sand        | `#F5F0E8` |
| Terracotta  | `#E8A58B` |
| Success     | `#4CAF50` |
| Warning     | `#FFC107` |
| Error       | `#E74C3C` |

## Project Structure

```
lib/
├── main.dart                     # App entry point: Firebase + Provider setup
├── firebase_options.dart         # Firebase config (placeholder — see below)
├── theme/                        # Colors, typography, ThemeData
├── constants/                    # App constants, strings, spacing, sizes
├── models/                       # UserModel, ChatMessage
├── services/                     # FirebaseAuthService
├── providers/                    # AuthProvider (app-facing auth state)
├── screens/                      # Splash, auth flow, 5 tabs, session chat
├── widgets/                      # Buttons, cards, dialogs, text fields, nav bar
├── navigation/                   # Route tables for auth flow + main app
└── utils/                        # Logger, form validators

test/
├── widget_test.dart
├── unit_tests/                   # Model, validator, constants, auth-service tests
└── test_fixtures/                # Shared mock data
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- Xcode (for iOS) / Android Studio (for Android)
- A [Firebase](https://console.firebase.google.com) project (for real auth)

### Install & Run

```bash
git clone https://github.com/<your-org>/bridge-app.git
cd bridge-app
flutter pub get
flutter run
```

The app runs out of the box with **placeholder** Firebase configuration —
you'll see the full UI, but sign-in calls will fail until you complete the
Firebase setup below.

### Firebase Setup

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com).
2. Add an Android app (package `com.bridge.app`) and an iOS app (bundle id
   `com.bridge.app`).
3. Enable **Google**, **Apple**, and **Email/Password** sign-in under
   Authentication > Sign-in method.
4. Generate real config with the FlutterFire CLI, which replaces
   `lib/firebase_options.dart`:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
5. For Google Sign-In on Android, add your SHA-1/SHA-256 fingerprints in the
   Firebase console. For Sign in with Apple, enable the capability in Xcode
   and configure your Apple Developer Services ID.

See `.env.example` for the full list of configuration values referenced by
this setup (useful for CI secrets even though the app reads them via
`firebase_options.dart`, not a `.env` file, at runtime).

## Development

```bash
flutter pub get       # install dependencies
flutter analyze        # static analysis
dart format .           # format code
flutter test            # run unit + widget tests
flutter run              # run on a connected device/emulator
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for local setup, code style, and the
PR process.

## Roadmap / Next Steps

- Wire the session chat screen to a real conversational backend.
- Persist session history and reflection analytics (Firestore or a custom
  API).
- Replace reflection-dashboard chart placeholders with real charts.
- Add push notifications for session reminders.
- Ambient audio playback (currently a presentational placeholder widget).

## License

MIT — see [LICENSE](LICENSE).
