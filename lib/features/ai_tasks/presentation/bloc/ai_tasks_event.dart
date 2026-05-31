part of 'ai_tasks_bloc.dart';

abstract class AiTasksEvent extends Equatable {
  const AiTasksEvent();
  @override
  List<Object?> get props => [];
}

class AiTaskCreateRequested extends AiTasksEvent {
  final String poemId;
  final ImageStyle style;
  final int imageCount;

  const AiTaskCreateRequested({
    required this.poemId,
    required this.style,
    this.imageCount = 3,
  });

  @override
  List<Object?> get props => [poemId, style, imageCount];
}

class AiTaskStatusPolled extends AiTasksEvent {
  final String taskId;
  const AiTaskStatusPolled(this.taskId);
  @override
  List<Object?> get props => [taskId];
}
