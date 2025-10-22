part of 'todo_bloc_bloc.dart';

@immutable
sealed class TodoBlocEvent {}

final class AddBlocEvent extends TodoBlocEvent {}

// ignore: must_be_immutable
final class DeleteBlocEvent extends TodoBlocEvent {
  int indexx;
  DeleteBlocEvent(this.indexx);
}

final class EmptyBlocEvent extends TodoBlocEvent {}
