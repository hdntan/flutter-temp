import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app_template/core/errors/failure.dart';
import 'package:flutter_app_template/core/utils/result.dart';
import 'package:flutter_app_template/features/profile/domain/usecases/update_profile_usecase.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/test_data.dart';

void main() {
  late MockProfileRepository mockRepo;
  late UpdateProfileUseCase useCase;

  setUp(() {
    mockRepo = MockProfileRepository();
    useCase = UpdateProfileUseCase(mockRepo);
  });

  group('UpdateProfileUseCase', () {
    test('returns ValidationFailure when displayName is blank', () async {
      final result = await useCase.call(displayName: '   ', bio: 'some bio');
      expect(result, isA<Err<dynamic>>());
      expect((result as Err).failure, isA<ValidationFailure>());
      verifyNever(() => mockRepo.updateProfile(displayName: any(named: 'displayName'), bio: any(named: 'bio')));
    });

    test('delegates to repo when displayName is null', () async {
      when(() => mockRepo.updateProfile(bio: any(named: 'bio'), displayName: any(named: 'displayName')))
          .thenAnswer((_) async => const Ok(kTestProfile));

      final result = await useCase.call(bio: 'updated bio');
      expect(result, isA<Ok<dynamic>>());
      verify(() => mockRepo.updateProfile(displayName: null, bio: 'updated bio')).called(1);
    });

    test('delegates to repo with valid displayName', () async {
      when(() => mockRepo.updateProfile(displayName: any(named: 'displayName'), bio: any(named: 'bio')))
          .thenAnswer((_) async => const Ok(kTestProfile));

      final result = await useCase.call(displayName: 'New Name', bio: 'bio');
      expect(result, isA<Ok<dynamic>>());
    });
  });
}
