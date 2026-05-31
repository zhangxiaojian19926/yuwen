import 'package:dartz/dartz.dart';
import 'package:yuwen/core/errors/failures.dart';
import 'package:yuwen/core/errors/usecases.dart';
import 'package:yuwen/features/auth/domain/repositories/auth_repository.dart';

class SendSmsCode implements UseCase<void, SendSmsCodeParams> {
  final AuthRepository repository;

  SendSmsCode(this.repository);

  @override
  Future<Either<Failure, void>> call(SendSmsCodeParams params) async {
    // TDD: Input validation happens BEFORE calling repository
    if (!_isValidPhone(params.phone)) {
      return const Left(InvalidPhoneFailure());
    }
    return repository.sendSmsCode(params.phone);
  }

  bool _isValidPhone(String phone) {
    // 中国大陆手机号：1开头，第二位3-9，共11位
    final regex = RegExp(r'^1[3-9]\d{9}$');
    return regex.hasMatch(phone);
  }
}

class SendSmsCodeParams extends Params {
  final String phone;

  const SendSmsCodeParams({required this.phone});

  @override
  List<Object?> get props => [phone];
}
