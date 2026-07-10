import 'package:flutter/foundation.dart';

import '../../../core/network/api_exception.dart';
import '../data/auth_repository.dart';
import '../models/auth_user.dart';

enum AuthStatus { initial, checking, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repository);

  final AuthRepository _repository;
  AuthStatus status = AuthStatus.initial;
  AuthUser? user;
  String? message;

  Future<void> checkAuth() async {
    status = AuthStatus.checking;
    notifyListeners();
    try {
      user = await _repository.restoreSession();
      status = user == null
          ? AuthStatus.unauthenticated
          : AuthStatus.authenticated;
    } catch (error) {
      message = _message(error);
      status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) =>
      _run(() => _repository.login(email: email, password: password));

  Future<bool> register(Map<String, dynamic> fields) =>
      _run(() => _repository.register(fields));

  Future<bool> _run(Future<AuthUser> Function() action) async {
    message = null;
    notifyListeners();
    try {
      user = await action();
      status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    } catch (error) {
      message = _message(error);
      status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    message = null;
    try {
      await _repository.logout();
    } catch (error) {
      message = _message(error);
    } finally {
      user = null;
      status = AuthStatus.unauthenticated;
      notifyListeners();
    }
  }

  void clearMessage() {
    message = null;
    notifyListeners();
  }

  String _message(Object error) => error is ApiException
      ? error.readableMessage
      : 'Something went wrong. Please try again.';
}
