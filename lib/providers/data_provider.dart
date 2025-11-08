import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../models/todo_model.dart';
import '../services/database_service.dart';
import 'auth_provider.dart';

class DataProvider extends ChangeNotifier {
  final DatabaseService _databaseService;
  List<Note> _notes = [];
  List<Todo> _todos = [];

  DataProvider(AuthProvider authProvider) 
      : _databaseService = DatabaseService(authProvider);

  List<Note> get notes => _notes;
  List<Todo> get todos => _todos;

  Future<void> fetchNotes() async {
    _notes = await _databaseService.getNotes();
    notifyListeners();
  }

  Future<void> addNote(String title, String content) async {
    try {
      await _databaseService.createNote(title, content);
      await fetchNotes();
    } catch (e) {
      print('Error adding note: $e');
      rethrow;
    }
  }

  Future<void> updateNote(String noteId, String title, String content) async {
    await _databaseService.updateNote(noteId, title, content);
    await fetchNotes();
  }

  Future<void> deleteNote(String noteId) async {
    await _databaseService.deleteNote(noteId);
    await fetchNotes();
  }

  Future<void> fetchTodos() async {
    _todos = await _databaseService.getTodos();
    notifyListeners();
  }

  Future<void> addTodo(String task) async {
    await _databaseService.createTodo(task);
    await fetchTodos();
  }

  Future<void> updateTodo(String todoId, bool isDone) async {
    await _databaseService.updateTodo(todoId, isDone);
    await fetchTodos();
  }

  Future<void> deleteTodo(String todoId) async {
    await _databaseService.deleteTodo(todoId);
    await fetchTodos();
  }
}