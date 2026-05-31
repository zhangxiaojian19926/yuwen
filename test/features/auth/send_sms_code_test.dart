import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:yuwen/core/errors/failures.dart';
import 'package:yuwen/features/auth/domain/repositories/auth_repository.dart';
import 'package:yuwen/features/auth/domain/usecases/send_sms_code.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late SendSmsCode useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = SendSmsCode(mockRepository);
  });

  group('SendSmsCode UseCase', () {
    const tPhone = '13812345678';

    test('should send SMS code successfully when phone number is valid', () async {
      // Arrange
      when(() => mockRepository.sendSmsCode(tPhone))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(const SendSmsCodeParams(phone: tPhone));

      // Assert
      expect(result, const Right(null));
      verify(() => mockRepository.sendSmsCode(tPhone)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return InvalidPhoneFailure when phone number is invalid (too short)', () async {
      // Arrange
      const invalidPhone = '138';

      // Act
      final result = await useCase(const SendSmsCodeParams(phone: invalidPhone));

      // Assert
      expect(result, isA<Left<Failure, void>>());
      expect(result.fold((l) => l, (r) => r), isA<InvalidPhoneFailure>());
      verifyNever(() => mockRepository.sendSmsCode(any()));
    });

    test('should return InvalidPhoneFailure when phone number is invalid (contains letters)', () async {
      // Arrange
      const invalidPhone = '1381234567a';

      // Act
      final result = await useCase(const SendSmsCodeParams(phone: invalidPhone));

      // Assert
      expect(result, isA<Left<Failure, void>>());
      expect(result.fold((l) => l, (r) => r), isA<InvalidPhoneFailure>());
      verifyNever(() => mockRepository.sendSmsCode(any()));
    });

    test('should return ServerFailure when SMS service is unavailable', () async {
      // Arrange
      when(() => mockRepository.sendSmsCode(tPhone))
          .thenAnswer((_) async => const Left(ServerFailure(message: 'SMS service unavailable')));

      // Act
      final result = await useCase(const SendSmsCodeParams(phone: tPhone));

      // Assert
      expect(result, isA<Left<Failure, void>>());
      expect(result.fold((l) => l, (r) => r), isA<ServerFailure>());
      verify(() => mockRepository.sendSmsCode(tPhone)).called(1);
    });

    test('should return NetworkFailure when network is offline', () async {
      // Arrange
      when(() => mockRepository.sendSmsCode(tPhone))
          .thenAnswer((_) async => const Left(NetworkFailure()));

      // Act
      final result = await useCase(const SendSmsCodeParams(phone: tPhone));

      // Assert
      expect(result, isA<Left<Failure, void>>());
      expect(result.fold((l) => l, (r) => r), isA<NetworkFailure>());
    });
  });
}
