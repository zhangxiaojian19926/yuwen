part of 'vip_bloc.dart';

abstract class VipState extends Equatable {
  const VipState();
  @override
  List<Object?> get props => [];
}

class VipInitial extends VipState {}

class VipLoading extends VipState {}

class VipStatusLoaded extends VipState {
  final bool isVip;
  final VipPlan? plan;
  final DateTime? expireAt;

  const VipStatusLoaded({
    required this.isVip,
    required this.plan,
    required this.expireAt,
  });

  @override
  List<Object?> get props => [isVip, plan, expireAt];
}

class VipSubscribing extends VipState {}

class VipOrderCreated extends VipState {
  final String orderId;
  final String payUrl;
  const VipOrderCreated({required this.orderId, required this.payUrl});
  @override
  List<Object?> get props => [orderId, payUrl];
}

class VipError extends VipState {
  final String message;
  const VipError(this.message);
  @override
  List<Object?> get props => [message];
}
