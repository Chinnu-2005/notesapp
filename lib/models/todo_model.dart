class Todo {
  final String id;
  final String task;
  final bool isDone;
  final String userId;

  Todo({
    required this.id,
    required this.task,
    required this.isDone,
    required this.userId,
  });

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['\$id'] ?? '',
      task: map['task'] ?? '',
      isDone: map['isDone'] ?? false,
      userId: map['userId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'task': task,
      'isDone': isDone,
      'userId': userId,
    };
  }
}