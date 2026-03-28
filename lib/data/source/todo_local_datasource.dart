import 'package:drift/drift.dart';
import 'package:less6_month3/data/local/app_database.dart';
import 'package:less6_month3/data/local/todo_model.dart';

class TodoLocalDatasource {
  final AppDatabase database;
  TodoLocalDatasource(this.database);

  Future<List<TodoModelData>> getAll() async {
    final row = await database.select(database.todoModel).get();
    return row.map((row) {
      return TodoModelData(
        id: row.id,
        title: row.title,
        description: row.description,
        done: row.done,
      );
    }).toList();
  }

  Future addTodo(String title, String description) async {
    await database
        .into(database.todoModel)
        .insert(
          TodoModelCompanion(
            title: Value(title),
            description: Value(description),
          ),
        );
  }
}
