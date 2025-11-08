import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';
import 'appwrite_client.dart';

class AuthService {
  final Account _account = AppwriteClient.instance.account;

  Future<User?> getLoggedInUser() async {
    try {
      return await _account.get();
    } catch (e) {
      return null;
    }
  }

  Future<User> signUp(String email, String password) async {
    await _account.create(userId: ID.unique(), email: email, password: password);
    await _account.createEmailPasswordSession(email: email, password: password);
    return await _account.get();
  }

  Future<Session> login(String email, String password) async {
    return await _account.createEmailPasswordSession(email: email, password: password);
  }

  Future<void> logout() async {
    await _account.deleteSession(sessionId: 'current');
  }
}