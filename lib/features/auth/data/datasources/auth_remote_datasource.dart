import 'package:yuwen/core/network/dio_client.dart';
import 'package:yuwen/features/auth/domain/repositories/auth_repository.dart';

abstract class AuthRemoteDataSource {
  Future<void> sendSmsCode(String phone);
  Future<AuthUser> loginWithCode(String phone, String code);
  Future<AuthUser> getCurrentUser();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _client;

  AuthRemoteDataSourceImpl(this._client);

  @override
  Future<void> sendSmsCode(String phone) async {
    await _client.dio.post('/auth/send_code', data: {'phone': phone});
  }

  @override
  Future<AuthUser> loginWithCode(String phone, String code) async {
    final res = await _client.dio.post('/auth/login', data: {
      'phone': phone,
      'code': code,
    });
    return AuthUser(
      userId: res['data']['user_id'],
      phone: res['data']['phone'],
      isVip: res['data']['is_vip'],
      vipExpireAt: res['data']['vip_expire_at'] != null
          ? DateTime.parse(res['data']['vip_expire_at'])
          : null,
    );
  }

  @override
  Future<AuthUser> getCurrentUser() async {
    final res = await _client.dio.get('/auth/me');
    return AuthUser(
      userId: res['data']['user_id'],
      phone: res['data']['phone'],
      isVip: res['data']['is_vip'],
      vipExpireAt: res['data']['vip_expire_at'] != null
          ? DateTime.parse(res['data']['vip_expire_at'])
          : null,
    );
  }

  @override
  Future<void> logout() async {
    await _client.dio.post('/auth/logout');
  }
}
