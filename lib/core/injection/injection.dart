import 'package:get_it/get_it.dart';
import 'package:yuwen/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:yuwen/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:yuwen/features/auth/domain/repositories/auth_repository.dart';
import 'package:yuwen/features/auth/domain/usecases/send_sms_code.dart';
import 'package:yuwen/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:yuwen/core/network/dio_client.dart';

Future<void> configureDependencies(GetIt sl) async {
  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Auth Feature
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );
  sl.registerLazySingleton(() => SendSmsCode(sl<AuthRepository>()));
  sl.registerLazySingleton(() => AuthBloc(
    sendSmsCode: sl<SendSmsCode>(),
    loginWithCode: sl(),
    getCurrentUser: sl(),
    logout: sl(),
  ));

  // Poems Feature
  // TODO: Register dependencies

  // AI Tasks Feature
  // TODO: Register dependencies

  // VIP Feature
  // TODO: Register dependencies
}
