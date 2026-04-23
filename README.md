# Flutter App Template

Production-ready Flutter app template with Clean Architecture, Riverpod 3.x, hybrid media player (audio + video), multi-flavor builds, and CI/CD.

## Features

- [x] Clean Architecture (domain / data / presentation per feature)
- [x] Riverpod 3.x state management with code generation
- [x] GoRouter 14 with StatefulShellRoute (bottom nav + auth guards)
- [x] Retrofit + Dio with 401 refresh lock/queue pattern
- [x] Hybrid media player: background audio (audio_service + just_audio) + inline/fullscreen video (video_player + chewie)
- [x] Three build flavors: dev / staging / prod with mock data for dev
- [x] Firebase (Auth, Messaging, Analytics, Crashlytics)
- [x] i18n with easy_localization (en/vi)
- [x] Secure token storage (flutter_secure_storage)
- [x] Freezed immutable models with JSON serialization
- [x] 10 unit + widget tests covering core and domain layers
- [x] GitHub Actions CI (test + build APK on every PR)

## Prerequisites

- Flutter 3.41.x (stable)
- Dart ≥ 3.10.0
- Java 17 (for Android builds)
- Xcode 15+ (for iOS builds)
- FlutterFire CLI (for Firebase setup)

## Setup

```bash
# 1. Clone
git clone <repo-url> my-app && cd my-app/flutter-app-template

# 2. Install dependencies
flutter pub get

# 3. Generate code (freezed, riverpod, retrofit)
make gen
# or: dart run build_runner build --delete-conflicting-outputs

# 4. Firebase (optional — template ships with placeholder google-services.json)
flutterfire configure
```

## Running

```bash
make run-dev       # Development (mock data, dev API)
make run-staging   # Staging
make run-prod      # Production

# Or directly:
flutter run --flavor dev -t lib/main_dev.dart
```

## Project Structure

```
lib/
  app.dart                    # MaterialApp + router setup
  main_dev.dart               # Dev entry point
  main_staging.dart           # Staging entry point
  main_prod.dart              # Prod entry point
  core/
    config/                   # AppConfig (flavors, API URLs)
    di/                       # Provider exports
    enums/                    # Shared enums (MediaType)
    errors/                   # Failure types + AppException
    network/                  # DioClient + AuthInterceptor
    providers/                # ThemeNotifier, LocaleNotifier, etc.
    router/                   # GoRouter config + auth guard
    services/                 # SecureStorageService, PrefsService, IsarService
    theme/                    # AppTheme, AppColors, AppTypography
    utils/                    # Result<T> sealed class
  features/
    auth/                     # Login, register, forgot password
    home/                     # Series list, search, series detail
    onboarding/               # Splash + onboarding pages
    player/                   # Audio + video media player
    profile/                  # User profile view + edit
    settings/                 # Theme, language, notifications

assets/
  images/onboarding/          # Onboarding illustrations
  translations/               # en.json, vi.json

test/
  helpers/                    # Mocks, test fixtures, container helper
  features/                   # Unit + widget tests per feature

integration_test/             # End-to-end tests
docs/                         # Architecture docs
```

## Architecture Overview

Each feature follows Clean Architecture with dependency injection via Riverpod. See [docs/architecture.md](docs/architecture.md) for patterns and design decisions.

For step-by-step guide to adding a new feature, see [docs/adding-a-feature.md](docs/adding-a-feature.md).

## Testing

```bash
make test              # Unit + widget tests with coverage
make test-integration  # Integration tests (requires device/emulator)
make lint              # flutter analyze
make format            # Check dart format
```

Coverage target: ≥70% for `core/` and `features/*/domain/`.

## Troubleshooting

**`build_runner` conflicts**: Run `make gen` (passes `--delete-conflicting-outputs`).

**isar_generator disabled**: `isar_generator ^3.1.0+1` conflicts with `riverpod_generator ^3.0.0` (both require different versions of `source_gen`). Re-enable when upgrading to isar 4.x or switching to drift/objectbox.

**Firebase not configured**: The template ships with a placeholder `google-services.json`. Run `flutterfire configure` to connect to your Firebase project.

**Mock data only in dev**: The dev flavor uses `MockAuthDataSource` and `MockContentDataSource` by default. Credentials: `test@example.com` / `password`.

## Adding a Feature

See [docs/adding-a-feature.md](docs/adding-a-feature.md).

## Flavor Guide

See [docs/flavors.md](docs/flavors.md).

## Code Standards

See [docs/code-standards.md](docs/code-standards.md).
