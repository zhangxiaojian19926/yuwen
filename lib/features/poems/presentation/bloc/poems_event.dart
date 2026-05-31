part of 'poems_bloc.dart';

abstract class PoemsEvent extends Equatable {
  const PoemsEvent();
  @override
  List<Object?> get props => [];
}

class PoemsLoadRequested extends PoemsEvent {
  final int? gradeLevel;
  final String? theme;
  const PoemsLoadRequested({this.gradeLevel, this.theme});
  @override
  List<Object?> get props => [gradeLevel, theme];
}

class PoemsSearchRequested extends PoemsEvent {
  final String keyword;
  const PoemsSearchRequested(this.keyword);
  @override
  List<Object?> get props => [keyword];
}

class PoemSelected extends PoemsEvent {
  final Poem poem;
  const PoemSelected(this.poem);
  @override
  List<Object?> get props => [poem];
}

class Poem extends Equatable {
  final String id;
  final String title;
  final String author;
  final String content;
  final int gradeLevel;
  final List<String> themes;

  const Poem({
    required this.id,
    required this.title,
    required this.author,
    required this.content,
    required this.gradeLevel,
    required this.themes,
  });

  @override
  List<Object?> get props => [id, title, author, content, gradeLevel, themes];
}
