import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:yuwen/core/errors/failures.dart';

abstract class AuthRepository {
  /// 发送验证码
  Future<Either<Failure, void>> sendSmsCode(String phone);

  /// 手机号登录/注册
  Future<Either<Failure, AuthUser>> loginWithCode(String phone, String code);

  /// 获取当前用户
  Future<Either<Failure, AuthUser>> getCurrentUser();

  /// 登出
  Future<Either<Failure, void>> logout();
}

class AuthUser extends Equatable {
  final String userId;
  final String phone;
  final bool isVip;
  final DateTime? vipExpireAt;

  const AuthUser({
    required this.userId,
    required this.phone,
    required this.isVip,
    this.vipExpireAt,
  });

  @override
  List<Object?> get props => [userId, phone, isVip, vipExpireAt];

  bool get isVipExpired => vipExpireAt != null && vipExpireAt!.isBefore(DateTime.now());
}
