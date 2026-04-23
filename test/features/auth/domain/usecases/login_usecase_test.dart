import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app_template/core/errors/failure.dart';
import 'package:flutter_app_template/core/utils/result.dart';
import 'package:flutter_app_template/features/auth/domain/usecases/login_usecase.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockAuthRepository mockRepo;
  late LoginUseCase useCase;

  setUp(() {
    mockRepo = MockAuthRepository();
    useCase = LoginUseCase(mockRepo);
  });

  group('LoginUseCase', () {
    test('returns ValidationFailure for invalid email format', () async {
      final result = await useCase.call('not-an-email', 'password123');
      expect(result, isA<Err<dynamic>>());
      expect((result as Err).failure, isA<ValidationFailure>());
    });

    test('returns ValidationFailure for password shorter than 6 chars', () async {
      final result = await useCase.call('test@example.com', '123');
      expect(result, isA<Err<dynamic>>());
      expect((result as Err).failure, isA<ValidationFailure>());
    });

    test('delegates to repo with valid credentials', () async {
      when(() => mockRepo.login(any(), any()))
          .thenAnswer((_) async => const Ok(kTestUser));

      final result = await useCase.call('test@example.com', 'password123');
      expect(result, isA<Ok<dynamic>>());
      expect((result as Ok).value, equals(kTestUser));
      verify(() => mockRepo.login('test@example.com', 'password123')).called(1);
    });

    test('propagates repo failure', () async {
      when(() => mockRepo.login(any(), any()))
          .thenAnswer((_) async => const Err(AuthFailure()));

      final result = await useCase.call('test@example.com', 'password123');
      expect(result, isA<Err<dynamic>>());
      expect((result as Err).failure, isA<AuthFailure>());
    });
  });
}
