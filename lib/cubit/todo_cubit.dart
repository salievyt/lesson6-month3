import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:less6_month3/cubit/todo_state.dart';
import 'package:less6_month3/data/local/app_database.dart';
import 'package:less6_month3/data/source/todo_local_datasource.dart';

class TodoCubit extends Cubit {
  TodoCubit() : super(TodoLoadingState()) {
    appDatabase = AppDatabase();
    appDatabase = TodoLocalDatasource(appDatabase) as AppDatabase;
  }

  late AppDatabase appDatabase = AppDatabase();
  late TodoLocalDatasource datasource;

  void getAll() async {
    emit(TodoLoadingState());
    final todos = await datasource.getAll();
    emit(TodoSuccessState(todos: todos));
  }

  void addTodo(String title, String description) async {
    emit(TodoLoadingState());
    await datasource.addTodo(title, description);
    getAll();
  }
}
