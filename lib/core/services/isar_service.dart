import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'isar_service.g.dart';

// Stubbed: isar removed — isar_flutter_libs incompatible with AGP namespace requirements.
// Re-enable when upgrading to isar 4.x+ or switching to drift/objectbox.
class IsarService {}

@Riverpod(keepAlive: true)
Future<IsarService> isarService(Ref ref) async => IsarService();
