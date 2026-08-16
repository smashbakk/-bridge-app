# Contributing to BRIDGE

Thanks for your interest in contributing! This document covers the local
setup, code style, and PR process for the BRIDGE Flutter app.

## Development Setup

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (stable channel).
2. Clone the repo and fetch dependencies:
   ```bash
   git clone https://github.com/<your-org>/bridge-app.git
   cd bridge-app
   flutter pub get
   ```
3. Configure Firebase — see [README.md > Firebase Setup](README.md#firebase-setup).
4. Run the app:
   ```bash
   flutter run
   ```

## Code Style

- Run `dart format .` before committing. CI enforces formatting.
- Run `flutter analyze` and resolve any issues; the lint set is defined in
  `analysis_options.yaml`.
- Follow the existing project structure — screens in `lib/screens/`,
  reusable UI in `lib/widgets/`, business logic in `lib/services/` and
  `lib/providers/`.
- Source all colors, spacing, and text styles from `lib/theme/` and
  `lib/constants/` rather than hardcoding values in widgets.
- Prefer small, focused widgets over deeply nested build methods.
- Add a doc comment to public classes/members when their purpose or a
  non-obvious constraint isn't clear from the name alone; skip comments that
  just restate the code.

## Commit Conventions

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add mood tracking to the reflection screen
fix: correct password validator minimum length
docs: update Firebase setup instructions
refactor: extract shared card padding into AppSpacing
test: add coverage for UserModel serialization
```

## Testing

- Add or update tests under `test/unit_tests/` for services, models, and
  utilities, and widget tests alongside `test/widget_test.dart` for UI.
- Run the full suite before opening a PR:
  ```bash
  flutter test
  ```

## Pull Request Process

1. Fork the repo and create a branch off `main`:
   `git checkout -b feat/short-description`.
2. Keep PRs focused — one feature or fix per PR.
3. Make sure `flutter analyze`, `dart format --set-exit-if-changed .`, and
   `flutter test` all pass locally (CI runs the same checks).
4. Fill out the PR description: what changed and why, and how you tested it.
5. Request a review. Address feedback with new commits rather than
   force-pushing over review history until the PR is approved.

## Reporting Issues

Open a GitHub issue with steps to reproduce, expected vs. actual behavior,
and your Flutter/Dart version (`flutter --version`).
