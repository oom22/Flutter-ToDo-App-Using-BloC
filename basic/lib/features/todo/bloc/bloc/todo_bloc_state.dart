part of 'todo_bloc_bloc.dart';

@immutable
sealed class TodoBlocState {}

final class TodoBlocInitial extends TodoBlocState {}

final class UpdateState extends TodoBlocState {}

final class EmptyState extends TodoBlocState {}

final class ErrorState extends TodoBlocState {
  final String msg;

  ErrorState({required this.msg});
}
