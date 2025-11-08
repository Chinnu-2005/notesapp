import 'package:flutter/material.dart';
import 'package:appwrite/models.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<void> init() async {
    _currentUser = await _authService.getLoggedInUser();
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await _authService.login(email, password);
    _currentUser = await _authService.getLoggedInUser();
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    await _authService.signUp(email, password);
    _currentUser = await _authService.getLoggedInUser();
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }
}