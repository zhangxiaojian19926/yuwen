import 'package:equatable/equatable.dart';

/// 基础失败类型
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// 服务器错误
class ServerFailure extends Failure {
  const ServerFailure({required String message}) : super(message);
}

/// 网络错误
class NetworkFailure extends Failure {
  const NetworkFailure() : super('网络连接失败，请检查网络设置');
}

/// 手机号格式错误
class InvalidPhoneFailure extends Failure {
  const InvalidPhoneFailure() : super('手机号格式不正确，请输入11位有效手机号');
}

/// 验证码错误
class InvalidCodeFailure extends Failure {
  const InvalidCodeFailure() : super('验证码错误或已过期');
}

/// 未登录
class UnauthenticatedFailure extends Failure {
  const UnauthenticatedFailure() : super('请先登录');
}

/// VIP 已过期
class VipExpiredFailure extends Failure {
  const VipExpiredFailure() : super('VIP 已过期，请续费');
}

/// 超出每日生成次数
class DailyLimitExceededFailure extends Failure {
  final int limit;
  final int used;

  const DailyLimitExceededFailure({required this.limit, required this.used})
      : super('今日生成次数已用完（$used/$limit），开通 VIP 解锁无限次');

  @override
  List<Object> get props => [message, limit, used];
}

/// 诗词不存在
class PoemNotFoundFailure extends Failure {
  const PoemNotFoundFailure() : super('诗词不存在');
}

/// AI 生成失败
class AiGenerationFailure extends Failure {
  const AiGenerationFailure({String? detail})
      : super(detail ?? 'AI 生成失败，请稍后重试');
}
