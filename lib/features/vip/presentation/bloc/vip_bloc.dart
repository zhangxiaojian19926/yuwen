import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'vip_event.dart';
part 'vip_state.dart';

class VipBloc extends Bloc<VipEvent, VipState> {
  VipBloc() : super(VipInitial()) {
    on<VipStatusRequested>(_onStatusRequested);
    on<VipSubscribeRequested>(_onSubscribe);
  }

  Future<void> _onStatusRequested(VipStatusRequested event, Emitter<VipState> emit) async {
    emit(VipLoading());
    // TODO: Load VIP status from repository
    emit(const VipStatusLoaded(isVip: false, plan: null, expireAt: null));
  }

  Future<void> _onSubscribe(VipSubscribeRequested event, Emitter<VipState> emit) async {
    emit(VipSubscribing());
    // TODO: Create subscription order
    emit(VipOrderCreated(orderId: 'order_placeholder', payUrl: 'https://...'));
  }
}
