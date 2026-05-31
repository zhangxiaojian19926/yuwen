part of 'poems_bloc.dart';

abstract class PoemsState extends Equatable {
  const PoemsState();
  @override
  List<Object?> get props => [];
}

class PoemsInitial extends PoemsState {}

class PoemsLoading extends PoemsState {}

class PoemsLoaded extends PoemsState {
  final List<Poem> poems;
  final int? gradeLevel;
  final String? theme;

  const PoemsLoaded(this.poems, {this.gradeLevel, this.theme});

  @override
  List<Object?> get props => [poems, gradeLevel, theme];
}

class PoemDetail extends PoemsState {
  final Poem poem;
  const PoemDetail(this.poem);
  @override
  List<Object?> get props => [poem];
}

class PoemsError extends PoemsState {
  final String message;
  const PoemsError(this.message);
  @override
  List<Object?> get props => [message];
}
