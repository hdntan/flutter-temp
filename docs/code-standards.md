# Code Standards

## Architecture

This project follows Clean Architecture with three layers per feature:

- **Domain**: entities, repository interfaces, use cases — pure Dart, no Flutter deps
- **Data**: DTOs, datasources (remote/mock), repository implementations
- **Presentation**: Riverpod notifiers/providers, pages, widgets

## File Naming

- Use **kebab-case**: `auth_repository_impl.dart`, `login_form_widget_test.dart`
- Keep files **under 200 lines** — extract into smaller focused files when exceeded
- Name tests `*_test.dart`, placed in `test/` mirroring `lib/` structure

## Models

Always use **freezed** for immutable data classes:

```dart
@freezed
abstract class User with _$User {
  const factory User({required String id, required String email}) = _User;
}
```

Use `@JsonKey` for snake_case JSON field mapping:

```dart
@JsonKey(name: 'display_name') String? displayName,
```

## State Management (Riverpod 3.x)

Provider naming convention from code generation:
- Function `fooService(Ref ref)` → `fooServiceProvider`
- Class `FooNotifier extends _$FooNotifier` → `fooProvider` (not `fooNotifierProvider`)

Use `keepAlive: true` only for singleton services and core infrastructure. Feature notifiers should auto-dispose by default.

```dart
// Core service — keep alive
@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier { ... }

// Feature-scoped — auto-dispose
@riverpod
class SearchNotifier extends _$SearchNotifier { ... }
```

## Error Handling

Use the `Result<T>` sealed class for explicit error propagation:

```dart
sealed class Result<T> { ... }
class Ok<T> extends Result<T> { final T value; ... }
class Err<T> extends Result<T> { final Failure failure; ... }
```

Map errors at the data layer boundary. Domain layer and above should work with `Result<T>`.

## Network Layer

- All HTTP calls go through **Retrofit** + **Dio**
- `AuthInterceptor` handles 401 refresh with a queue-lock pattern
- Timeout: 30s connect, 60s receive (configured in `DioClient`)

## Security

- Access/refresh tokens: **flutter_secure_storage** only (never SharedPreferences)
- Non-sensitive user preferences: SharedPreferences via `PrefsService`
- Never log token values, user credentials, or PII

## Testing

- **Unit tests**: mock repository interfaces with **mocktail**
- **Widget tests**: use `ProviderScope(overrides: [...])` or `UncontrolledProviderScope`
- **Integration tests**: live `MockAuthDataSource` + `_InMemorySecureStorage` subclass
- No mocking of `AppConfig` — call `AppConfig.init(Flavor.dev)` in `setUp()`
- Target ≥70% coverage for `core/` and `features/*/domain/` layers
- Run `make test` for coverage; use `flutter test --coverage` directly if needed

## Media Player

- **Background audio** (podcasts, music): Initialize `AudioHandler` via `audio_service` + `just_audio` in `core/services/media_service.dart`
- **Video playback** (inline or fullscreen): Wrap `VideoPlayerController` with `ChewieController` for controls + fullscreen support
- Media state (current track, position, play/pause) managed via `Riverpod` providers in `features/player/`

## Comments

Only add comments for non-obvious WHY, not WHAT. Never write multi-line doc comments for simple getters or obvious patterns.
