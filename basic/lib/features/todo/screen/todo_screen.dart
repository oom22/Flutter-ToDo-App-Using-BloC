import 'package:basic/features/todo/bloc/bloc/todo_bloc_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoBlocBloc(),
      child: Builder(
        builder: (context) {
          final bloc = context.read<TodoBlocBloc>();
          return BlocBuilder<TodoBlocBloc, TodoBlocState>(
            builder: (context, state) {
              return Scaffold(
                appBar: AppBar(
                  title: TextField(controller: bloc.addController),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        bloc.add(AddBlocEvent());
                      },
                      child: Text("add"),
                    ),
                  ],
                ),
                body: SafeArea(
                  child: bloc.tasks.isEmpty
                      ? Center(
                          child: Text(
                            "No tasks available ✨",
                            style: TextStyle(color: Colors.black),
                          ),
                        )
                      : ListView.builder(
                          itemCount: bloc.tasks.length,
                          itemBuilder: (context, index) {
                            if (state is UpdateState) {
                              return ListTile(
                                leading: Icon(Icons.hourglass_full_sharp),
                                title: Text(bloc.tasks[index]),
                                trailing: IconButton(
                                  onPressed: () {
                                    bloc.add(DeleteBlocEvent(index));
                                  },
                                  icon: Icon(Icons.cancel),
                                ),
                              );
                            }
                            return null;
                          },
                        ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
