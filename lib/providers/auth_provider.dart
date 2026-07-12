import 'package:alu_launchlink/models/app_user.dart';
import 'package:alu_launchlink/services/auth_service.dart';
import 'package:flutter/material.dart';

class AppAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AppUser? appUser;
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadCurrentUser() async {
    isLoading = true;
    notifyListeners();

    try {
      appUser = await _authService.getCurrentAppUser();
      errorMessage = null;
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      appUser = await _authService.signUp(
        name: name,
        email: email,
        password: password,
        role: role,
      );

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = cleanFirebaseError(e.toString());
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      appUser = await _authService.login(
        email: email,
        password: password,
      );

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = cleanFirebaseError(e.toString());
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    appUser = null;
    notifyListeners();
  }

  String cleanFirebaseError(String message) {
    return message
        .replaceAll('Exception:', '')
        .replaceAll(RegExp(r'\[.*?\]'), '')
        .trim();
  }
}