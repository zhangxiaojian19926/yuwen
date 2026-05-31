import 'package:dartz/dartz.dart';
import 'package:yuwen/core/errors/failures.dart';

/// UseCase 基类
/// TDD 规范：每个 UseCase 必须有对应的测试
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// 用于不需要参数的 UseCase
class NoParams extends Params {
  const NoParams();
}

/// UseCase 参数基类
abstract class Params {
  const Params();
}
