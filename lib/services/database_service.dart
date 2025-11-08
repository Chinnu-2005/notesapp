import 'package:appwrite/appwrite.dart';
import '../models/note_model.dart';
import '../models/todo_model.dart';
import '../providers/auth_provider.dart';
import 'appwrite_client.dart';

class DatabaseService {
  final Databases _databases = AppwriteClient.instance.databases;
  final AuthProvider _authProvider;
  
  static const String databaseId = '690f50ac002f8c127152';
  static const String notesCollectionId = 'notes';
  static const String todosCollectionId = 'todos';

  DatabaseService(this._authProvider);

  String get _userId => _authProvider.currentUser!.$id;

  Future<void> createNote(String title, String content) async {
    try {
      print('Creating note with userId: $_userId');
      print('Title: $title, Content: $content');
      
      final noteData = Note(
        id: '',
        title: title,
        content: content,
        userId: _userId,
      ).toMap();
      
      print('Note data: $noteData');
      
      await _databases.createDocument(
        databaseId: databaseId,
        collectionId: notesCollectionId,
        documentId: ID.unique(),
        data: noteData,
      );
      
      print('Note created successfully');
    } catch (e) {
      print('Error creating note: $e');
      rethrow;
    }
  }

  Future<List<Note>> getNotes() async {
    final response = await _databases.listDocuments(
      databaseId: databaseId,
      collectionId: notesCollectionId,
      queries: [Query.equal('userId', [_userId])],
    );
    return response.documents.map((doc) => Note.fromMap(doc.data)).toList();
  }

  Future<void> updateNote(String noteId, String newTitle, String newContent) async {
    await _databases.updateDocument(
      databaseId: databaseId,
      collectionId: notesCollectionId,
      documentId: noteId,
      data: {
        'title': newTitle,
        'content': newContent,
      },
    );
  }

  Future<void> deleteNote(String noteId) async {
    await _databases.deleteDocument(
      databaseId: databaseId,
      collectionId: notesCollectionId,
      documentId: noteId,
    );
  }

  Future<void> createTodo(String task) async {
    await _databases.createDocument(
      databaseId: databaseId,
      collectionId: todosCollectionId,
      documentId: ID.unique(),
      data: Todo(
        id: '',
        task: task,
        isDone: false,
        userId: _userId,
      ).toMap(),
    );
  }

  Future<List<Todo>> getTodos() async {
    final response = await _databases.listDocuments(
      databaseId: databaseId,
      collectionId: todosCollectionId,
      queries: [Query.equal('userId', [_userId])],
    );
    return response.documents.map((doc) => Todo.fromMap(doc.data)).toList();
  }

  Future<void> updateTodo(String todoId, bool isDone) async {
    await _databases.updateDocument(
      databaseId: databaseId,
      collectionId: todosCollectionId,
      documentId: todoId,
      data: {'isDone': isDone},
    );
  }

  Future<void> deleteTodo(String todoId) async {
    await _databases.deleteDocument(
      databaseId: databaseId,
      collectionId: todosCollectionId,
      documentId: todoId,
    );
  }
}