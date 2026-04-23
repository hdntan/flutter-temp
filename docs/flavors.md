# Build Flavors

This project uses three Flutter build flavors: `dev`, `staging`, and `prod`.

## Flavor Configuration

| Flavor | API Base URL | Mock Data | App Name |
|--------|-------------|-----------|----------|
| dev | `https://api.dev.example.com` | Yes (default) | AppName Dev |
| staging | `https://api.staging.example.com` | No | AppName Staging |
| prod | `https://api.example.com` | No | AppName |

## Entry Points

Each flavor has its own `main_*.dart` entry point in `lib/`:

- `lib/main_dev.dart` — Development
- `lib/main_staging.dart` — Staging
- `lib/main_prod.dart` — Production

## Running a Flavor

```bash
# Development
flutter run --flavor dev -t lib/main_dev.dart

# Staging
flutter run --flavor staging -t lib/main_staging.dart

# Production
flutter run --flavor prod -t lib/main_prod.dart

# Using Makefile shortcuts
make run-dev
make run-staging
make run-prod
```

## Mock Data

In dev flavor, mock data is enabled by default via:

```dart
static bool get useMock =>
    flavor == Flavor.dev &&
    const String.fromEnvironment('USE_MOCK', defaultValue: 'true') == 'true';
```

To disable mock data in dev (use real API):

```bash
flutter run --flavor dev -t lib/main_dev.dart --dart-define=USE_MOCK=false
```

## Adding a New Flavor

1. Add the flavor to `lib/core/config/app_config.dart`:
   ```dart
   enum Flavor { dev, staging, prod, yourFlavor }
   ```

2. Add the API URL and app name in `AppConfig`:
   ```dart
   static String get apiBaseUrl => switch (flavor) {
     Flavor.yourFlavor => 'https://api.yourflavor.example.com',
     // ...
   };
   ```

3. Create `lib/main_yourflavor.dart` following the same pattern as `main_dev.dart`.

4. Configure Android in `android/app/build.gradle` — add a new `productFlavor` block.

5. Configure iOS in Xcode — duplicate a scheme and set `FLAVOR=yourFlavor`.
