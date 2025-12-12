import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/user.dart';

final authProvider = StateNotifierProvider<AuthNotifier, User?>(
  (ref) => AuthNotifier(),
);

class AuthNotifier extends StateNotifier<User?> {
  static const String _tokenKey = "AUTH_TOKEN";

  AuthNotifier() : super(null) {
    _load();
  }

  // Get users file path
  Future<File> _usersFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/users.json');
  }

  // Load users from file or assets on first run
  Future<List<User>> _loadUsers() async {
    try {
      final file = await _usersFile();
      if (await file.exists()) {
        final jsonStr = await file.readAsString();
        final decoded = json.decode(jsonStr);
        if (decoded is List) {
          return decoded.map((e) => User.fromJson(e)).toList();
        }
      }
      final jsonSeed = await rootBundle.loadString('assets/users.json');
      await file.writeAsString(jsonSeed);
      final decoded = json.decode(jsonSeed);
      return (decoded as List).map((e) => User.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // Save users to file
  Future<void> _saveUsers(List<User> users) async {
    final file = await _usersFile();
    await file
        .writeAsString(json.encode(users.map((e) => e.toJson()).toList()));
  }

  // Save auth token to preferences
  Future<void> _saveToken(String? token) async {
    final prefs = await SharedPreferences.getInstance();
    if (token == null) {
      await prefs.remove(_tokenKey);
      await prefs.remove('user_email');
    } else {
      await prefs.setString(_tokenKey, token);
      await prefs.setString('user_email', state?.email ?? '');
    }
  }

  // Load saved user from token
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString(_tokenKey);

    if (savedToken != null && savedToken.isNotEmpty) {
      final users = await _loadUsers();
      final found = users.firstWhereOrNull((u) => u.token == savedToken);
      if (found != null) {
        state = found;
        return;
      }
    }
    state = null;
  }

  // User registration
  Future<bool> signUp(User user) async {
    final users = await _loadUsers();
    if (users.any((u) => u.email == user.email)) {
      return false;
    }

    final token = const Uuid().v4();
    final newUser = User(
      name: user.name,
      email: user.email,
      password: user.password,
      token: token,
      orders: user.orders,
    );

    users.add(newUser);
    await _saveUsers(users);
    await _saveToken(token);
    state = newUser;
    return true;
  }

  // User login
  Future<bool> login(String email, String password) async {
    final users = await _loadUsers();
    final found = users.firstWhereOrNull(
      (u) => u.email == email && u.password == password,
    );

    if (found == null) return false;

    final newToken = const Uuid().v4();
    final updatedUser = User(
      name: found.name,
      email: found.email,
      password: found.password,
      token: newToken,
      orders: found.orders,
    );

    final index = users.indexWhere((u) => u.email == email);
    users[index] = updatedUser;
    await _saveUsers(users);
    await _saveToken(newToken);
    state = updatedUser;
    return true;
  }

  // User logout
  Future<void> logout() async {
    await _saveToken(null);
    state = null;
  }

  // Update user
  Future<void> updateUser(User updatedUser) async {
    final users = await _loadUsers();
    final index = users.indexWhere((u) => u.email == updatedUser.email);
    if (index != -1) {
      users[index] = updatedUser;
      await _saveUsers(users);
      if (state?.email == updatedUser.email) {
        state = updatedUser;
      }
    }
  }
}

extension on List<User> {
  User? firstWhereOrNull(bool Function(User) test) {
    try {
      return firstWhere(test);
    } catch (_) {
      return null;
    }
  }
}
