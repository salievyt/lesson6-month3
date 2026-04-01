import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:less6_month3/cubit/todo_cubit.dart';
import 'package:less6_month3/cubit/todo_state.dart';
import 'package:less6_month3/ui/widget/todo_bottom_shead.dart';
import 'package:less6_month3/ui/widget/todo_card.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todos"), centerTitle: false),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
        elevation: 0.2,
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF5566FF),
        child: Icon(Icons.add),
        
        onPressed: () {
          TodoBottomSheet(context);
        },
      ),
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          if (state is TodoSuccessState) {
            return ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                return TodoCard(todoModel: state.todos[index]);
              },
            );
          } else if (state is TodoLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is TodoErrorState) {
            return Center(child: Text(state.error));
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
