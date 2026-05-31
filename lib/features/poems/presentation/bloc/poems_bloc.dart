import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'poems_event.dart';
part 'poems_state.dart';

class PoemsBloc extends Bloc<PoemsEvent, PoemsState> {
  PoemsBloc() : super(PoemsInitial()) {
    on<PoemsLoadRequested>(_onLoad);
    on<PoemsSearchRequested>(_onSearch);
    on<PoemSelected>(_onSelect);
  }

  Future<void> _onLoad(PoemsLoadRequested event, Emitter<PoemsState> emit) async {
    emit(PoemsLoading());
    // TODO: Load poems from repository
    emit(const PoemsLoaded([]));
  }

  Future<void> _onSearch(PoemsSearchRequested event, Emitter<PoemsState> emit) async {
    emit(PoemsLoading());
    // TODO: Search poems
    emit(const PoemsLoaded([]));
  }

  void _onSelect(PoemSelected event, Emitter<PoemsState> emit) {
    emit(PoemDetail(event.poem));
  }
}
