# Copilot Instructions for zol_app

## Project Overview
- **zol_app** is a Flutter mobile application. The codebase is organized for cross-platform deployment (Android, iOS, web, desktop).
- Main Dart source files are in `lib/`. Platform-specific code is in `android/`, `ios/`, `linux/`, `macos/`, `windows/`, and `web/`.
- Assets (e.g., logos) are in `assets/`.

## Architecture & Patterns
- The app uses a page-based navigation pattern. Each major screen is a separate Dart file in `lib/` (e.g., `homepage.dart`, `loginpage.dart`, `profile.dart`).
- No state management library is evident; state is likely managed locally within widgets.
- Platform integration (e.g., image picker, path provider) is handled via plugins, visible in the `build/` and `pubspec.yaml`.

## Developer Workflows
- **Build:** Use standard Flutter commands:
  - `flutter run` to launch the app.
  - `flutter build apk` or `flutter build ios` for platform builds.
- **Test:** Tests are in `test/` (e.g., `widget_test.dart`). Run with `flutter test`.
- **Assets:** Add images/logos to `assets/` and reference them in `pubspec.yaml`.
- **iOS Launch Images:** Customize via `ios/Runner/Assets.xcassets/LaunchImage.imageset/`.

## Conventions & Integration
- Each screen/page is a separate Dart file named after its function (e.g., `booknowpage.dart`, `changepasswordpage.dart`).
- Use descriptive filenames for new pages/components.
- External plugins are managed in `pubspec.yaml`. Run `flutter pub get` after changes.
- Android/iOS build configs are in their respective platform folders.

## Key Files & Directories
- `lib/`: Main Dart source files
- `assets/`: Images and other static assets
- `pubspec.yaml`: Dependency and asset management
- `test/`: Unit/widget tests
- `android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`: Platform-specific code

## Example Patterns
- To add a new page, create a Dart file in `lib/`, define a `StatelessWidget` or `StatefulWidget`, and add navigation logic.
- To use an asset, add it to `assets/`, then declare it in `pubspec.yaml` under `assets:`.

---

**If any section is unclear or missing important project-specific details, please provide feedback so this guide can be improved.**
