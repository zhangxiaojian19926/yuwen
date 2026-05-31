part of 'ai_tasks_bloc.dart';

abstract class AiTasksState extends Equatable {
  const AiTasksState();
  @override
  List<Object?> get props => [];
}

class AiTasksInitial extends AiTasksState {}

class AiTaskCreating extends AiTasksState {
  final String poemId;
  final ImageStyle style;
  final int imageCount;

  const AiTaskCreating({
    required this.poemId,
    required this.style,
    required this.imageCount,
  });

  @override
  List<Object?> get props => [poemId, style, imageCount];
}

class AiTaskCreated extends AiTasksState {
  final String taskId;
  const AiTaskCreated({required this.taskId});
  @override
  List<Object?> get props => [taskId];
}

class AiTaskInProgress extends AiTasksState {
  final String taskId;
  final TaskStatus status;
  final List<String> imageUrls;
  final double progress;

  const AiTaskInProgress({
    required this.taskId,
    required this.status,
    required this.imageUrls,
    required this.progress,
  });

  @override
  List<Object?> get props => [taskId, status, imageUrls, progress];
}

class AiTaskDone extends AiTasksState {
  final String taskId;
  final List<String> imageUrls;
  final String audioUrl;
  final List<Interpretation> interpretations;

  const AiTaskDone({
    required this.taskId,
    required this.imageUrls,
    required this.audioUrl,
    required this.interpretations,
  });

  @override
  List<Object?> get props => [taskId, imageUrls, audioUrl, interpretations];
}

class AiTaskError extends AiTasksState {
  final String message;
  const AiTaskError(this.message);
  @override
  List<Object?> get props => [message];
}

class Interpretation extends Equatable {
  final String line;
  final String text;
  const Interpretation({required this.line, required this.text});
  @override
  List<Object?> get props => [line, text];
}
