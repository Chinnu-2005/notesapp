import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/data_provider.dart';

class TodosTab extends StatefulWidget {
  const TodosTab({super.key});

  @override
  State<TodosTab> createState() => _TodosTabState();
}

class _TodosTabState extends State<TodosTab> {
  final _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DataProvider>(context, listen: false).fetchTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Consumer<DataProvider>(
            builder: (context, dataProvider, child) {
              if (dataProvider.todos.isEmpty) {
                return const Center(
                  child: Text('No todos yet. Add your first task!'),
                );
              }
              
              return ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: dataProvider.todos.length,
                itemBuilder: (context, index) {
                  final todo = dataProvider.todos[index];
                  return Card(
                    color: const Color(0xFFFFF59D),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: Checkbox(
                        value: todo.isDone,
                        onChanged: (value) {
                          dataProvider.updateTodo(todo.id, value ?? false);
                        },
                      ),
                      title: Text(
                        todo.task,
                        style: TextStyle(
                          decoration: todo.isDone 
                              ? TextDecoration.lineThrough 
                              : TextDecoration.none,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          dataProvider.deleteTodo(todo.id);
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _taskController,
                  decoration: const InputDecoration(
                    hintText: 'Add a new task...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD54F),
                ),
                onPressed: _addTodo,
                child: const Text('Add', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _addTodo() async {
    if (_taskController.text.trim().isEmpty) return;
    
    final dataProvider = Provider.of<DataProvider>(context, listen: false);
    try {
      await dataProvider.addTodo(_taskController.text.trim());
      _taskController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding todo: $e')),
      );
    }
  }
}