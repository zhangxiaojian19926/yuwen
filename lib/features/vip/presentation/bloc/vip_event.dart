part of 'vip_bloc.dart';

abstract class VipEvent extends Equatable {
  const VipEvent();
  @override
  List<Object?> get props => [];
}

class VipStatusRequested extends VipEvent {}

class VipSubscribeRequested extends VipEvent {
  final VipPlan plan;
  const VipSubscribeRequested(this.plan);
  @override
  List<Object?> get props => [plan];
}

enum VipPlan { monthly, yearly }
