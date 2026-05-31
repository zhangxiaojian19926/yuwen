import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'ai_tasks_event.dart';
part 'ai_tasks_state.dart';

enum ImageStyle { ink, cartoon, pictureBook }

enum TaskStatus { pending, processing, partialDone, done, failed }

class AiTasksBloc extends Bloc<AiTasksEvent, AiTasksState> {
  AiTasksBloc() : super(AiTasksInitial()) {
    on<AiTaskCreateRequested>(_onCreate);
    on<AiTaskStatusPolled>(_onPoll);
  }

  Future<void> _onCreate(AiTaskCreateRequested event, Emitter<AiTasksState> emit) async {
    emit(AiTaskCreating(
      poemId: event.poemId,
      style: event.style,
      imageCount: event.imageCount,
    ));
    // TODO: Call repository
    emit(const AiTaskCreated(taskId: 'task_placeholder'));
  }

  Future<void> _onPoll(AiTaskStatusPolled event, Emitter<AiTasksState> emit) async {
    // TODO: Poll task status
  }
}
