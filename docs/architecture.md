# Architecture Overview

## Clean Architecture Pattern

Each feature is organized into three layers:

```
feature/
  domain/        Pure Dart — entities, repository interfaces, use cases
  data/          Framework-dependent — DTOs, datasources, repository impls
  presentation/  UI — Riverpod notifiers, pages, widgets
```

**Key principle**: Domain never imports data or presentation. Data imports domain. Presentation imports both domain and data via dependency injection.

## State Management: Riverpod 3.x

- **Service providers** (auth, storage, network): `@Riverpod(keepAlive: true)` — persist across app lifecycle
- **Feature notifiers** (search, playlist, player state): `@riverpod` (auto-dispose) — cleaned up when no longer watched
- Code generation converts function `fooService(Ref ref)` → `fooServiceProvider` and class `FooNotifier extends _$FooNotifier` → `fooProvider`

## Navigation: GoRouter 14

- `StatefulShellRoute` handles bottom navigation persistence
- Auth guard in `AppRouter.redirect()` redirects unauthenticated users to login
- Route definitions in `core/router/app_router.dart` with named routes in `route_names.dart`

## Network Layer: Retrofit + Dio

- All HTTP calls through `Retrofit` + `Dio` client in `core/network/`
- `AuthInterceptor` manages 401 token refresh with queue-lock pattern (prevents race conditions)
- Errors map to `Failure` sealed class at data layer boundary; never exposed to domain

## Media Player: Hybrid Approach

- **Background audio** (podcasts, music): `audio_service` + `just_audio`
- **Inline/fullscreen video**: `video_player` + `chewie` (ChewieController wraps VideoPlayerController)
- Both initialized in `core/services/media_service.dart`

## Flavors & Configuration

Dev, staging, prod flavors enable environment-specific API URLs and mock data toggles without code changes. See [flavors.md](./flavors.md).

## Error Handling: Result<T> Sealed Class

Operations return `Result<T>` (either `Ok<T>` with value or `Err<T>` with `Failure`). This makes error paths explicit and testable—no thrown exceptions above the data layer.

## Security

- Tokens stored in `flutter_secure_storage` only
- Non-sensitive prefs in `SharedPreferences`
- Never log tokens, passwords, or PII
- Firebase configured per flavor via `flutterfire configure`
