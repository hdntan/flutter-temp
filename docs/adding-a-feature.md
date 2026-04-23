# Adding a New Feature

Follow these steps to add a new feature to this template using Clean Architecture.

## 1. Create the Feature Directory

```
lib/features/my_feature/
  domain/
    entities/
    repositories/
    usecases/
  data/
    datasources/
    models/
    repositories/
  presentation/
    pages/
    providers/
    widgets/
```

## 2. Domain Layer

### Entity (`domain/entities/my_entity.dart`)

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'my_entity.freezed.dart';

@freezed
abstract class MyEntity with _$MyEntity {
  const factory MyEntity({
    required String id,
    required String name,
  }) = _MyEntity;
}
```

### Repository Interface (`domain/repositories/my_repository.dart`)

```dart
import '../entities/my_entity.dart';
import '../../../../core/utils/result.dart';

abstract class MyRepository {
  Future<Result<MyEntity>> getById(String id);
  Future<Result<List<MyEntity>>> getAll();
}
```

### Use Case (`domain/usecases/get_my_entity_usecase.dart`)

```dart
import '../repositories/my_repository.dart';
import '../entities/my_entity.dart';
import '../../../../core/utils/result.dart';

class GetMyEntityUseCase {
  final MyRepository _repo;
  GetMyEntityUseCase(this._repo);

  Future<Result<MyEntity>> call(String id) => _repo.getById(id);
}
```

## 3. Data Layer

### DTO (`data/models/my_entity_dto.dart`)

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/my_entity.dart';
part 'my_entity_dto.freezed.dart';
part 'my_entity_dto.g.dart';

@freezed
abstract class MyEntityDto with _$MyEntityDto {
  const MyEntityDto._();
  const factory MyEntityDto({
    required String id,
    required String name,
  }) = _MyEntityDto;
  factory MyEntityDto.fromJson(Map<String, dynamic> json) => _$MyEntityDtoFromJson(json);
  MyEntity toEntity() => MyEntity(id: id, name: name);
}
```

### Remote Data Source (`data/datasources/my_remote_datasource.dart`)

```dart
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/my_entity_dto.dart';
part 'my_remote_datasource.g.dart';

@RestApi()
abstract class MyRemoteDataSource {
  factory MyRemoteDataSource(Dio dio) = _MyRemoteDataSource;

  @GET('/my-entities/{id}')
  Future<MyEntityDto> getById(@Path('id') String id);

  @GET('/my-entities')
  Future<List<MyEntityDto>> getAll();
}
```

### Repository Implementation (`data/repositories/my_repository_impl.dart`)

```dart
import 'package:dio/dio.dart';
import '../../domain/entities/my_entity.dart';
import '../../domain/repositories/my_repository.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/utils/result.dart';
import '../datasources/my_remote_datasource.dart';

class MyRepositoryImpl implements MyRepository {
  final MyRemoteDataSource _remote;
  MyRepositoryImpl(this._remote);

  @override
  Future<Result<MyEntity>> getById(String id) async {
    try {
      return Ok((await _remote.getById(id)).toEntity());
    } on DioException {
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<List<MyEntity>>> getAll() async {
    try {
      final dtos = await _remote.getAll();
      return Ok(dtos.map((d) => d.toEntity()).toList());
    } on DioException {
      return const Err(NetworkFailure());
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}
```

## 4. Presentation Layer

### Provider (`presentation/providers/my_notifier.dart`)

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/my_entity.dart';
import '../../domain/usecases/get_my_entity_usecase.dart';
import '../../data/datasources/my_remote_datasource.dart';
import '../../data/repositories/my_repository_impl.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/errors/app_exception.dart';
part 'my_notifier.g.dart';

@Riverpod(keepAlive: true)
MyRepositoryImpl myRepository(Ref ref) =>
    MyRepositoryImpl(MyRemoteDataSource(ref.watch(dioClientProvider)));

@Riverpod(keepAlive: true)
GetMyEntityUseCase getMyEntityUseCase(Ref ref) =>
    GetMyEntityUseCase(ref.watch(myRepositoryProvider));

@riverpod
class MyNotifier extends _$MyNotifier {
  @override
  Future<MyEntity> build(String id) async {
    final result = await ref.read(getMyEntityUseCaseProvider).call(id);
    return result.when(ok: (e) => e, err: (f) => throw AppException(f));
  }
}
```

### Page (`presentation/pages/my_feature_page.dart`)

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/my_notifier.dart';

class MyFeaturePage extends ConsumerWidget {
  final String id;
  const MyFeaturePage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myNotifierProvider(id));
    return Scaffold(
      appBar: AppBar(title: const Text('My Feature')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (entity) => Center(child: Text(entity.name)),
      ),
    );
  }
}
```

## 5. Register Route

In `lib/core/router/route_names.dart`, add:

```dart
static const myFeature = '/my-feature';
static String myFeatureDetail(String id) => '/my-feature/$id';
```

In `lib/core/router/app_router.dart`, add the route:

```dart
GoRoute(
  path: RouteNames.myFeature,
  builder: (_, __) => const MyFeatureListPage(),
  routes: [
    GoRoute(
      path: ':id',
      builder: (_, state) => MyFeaturePage(id: state.pathParameters['id']!),
    ),
  ],
),
```

## 6. Run Code Generation

```bash
make gen
# or
dart run build_runner build --delete-conflicting-outputs
```

## 7. Write Tests

Create tests following the pattern in `test/features/auth/`:

- `test/features/my_feature/domain/usecases/get_my_entity_usecase_test.dart`
- `test/features/my_feature/data/repositories/my_repository_impl_test.dart`
- `test/features/my_feature/presentation/providers/my_notifier_test.dart`
