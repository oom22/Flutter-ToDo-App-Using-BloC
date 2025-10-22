import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'todo_bloc_event.dart';
part 'todo_bloc_state.dart';

class TodoBlocBloc extends Bloc<TodoBlocEvent, TodoBlocState> {
  final TextEditingController addController = TextEditingController();
  List<String> tasks = [];

  TodoBlocBloc() : super(TodoBlocInitial()) {
    on<AddBlocEvent>((event, emit) {
      tasks.add(addController.text);
      addController.clear();
      emit(UpdateState());
    });

    on<DeleteBlocEvent>((event, emit) {
      tasks.remove(tasks[event.indexx]);
      emit(UpdateState());
    });
  }
}
