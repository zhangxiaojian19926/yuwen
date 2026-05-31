import 'package:dartz/dartz.dart';
import 'package:yuwen/core/errors/failures.dart';
import 'package:yuwen/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:yuwen/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> sendSmsCode(String phone) async {
    try {
      await remoteDataSource.sendSmsCode(phone);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> loginWithCode(String phone, String code) async {
    try {
      final user = await remoteDataSource.loginWithCode(phone, code);
      return Right(user);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      return Right(user);
    } catch (e) {
      return const Left(UnauthenticatedFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
