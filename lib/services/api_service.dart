import 'dart:async';

import 'package:my_event_app/models/event_model.dart';
import 'package:my_event_app/models/user_model.dart';

class ApiService {
  static final List<EventModel> _mockEventDatabase = [];

  static final List<UserModel> _mockUserDatabase = [
    UserModel(
      id: '1',
      email: 'pp@test.c',
      password: 'test123',
      role: 'user',
      name: 'Pradip Patkal',
    ),
  ];

  static Future<void> addEvent(EventModel event) async {
    await Future.delayed(Duration(milliseconds: 500));
    _mockEventDatabase.add(event);
  }

  static Future<List<EventModel>> getEvents() async {
    await Future.delayed(Duration(milliseconds: 800));
    return [..._mockEventDatabase];
  }

  static Future<UserModel?> register(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    final alreadyExists = _mockUserDatabase.any((user) => user.email == email);

    if (alreadyExists) {
      throw Exception('User already exists with this email');
    }

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      password: password,
      role: 'user',
      name: '',
    );

    _mockUserDatabase.add(newUser);
    return newUser;
  }

  static Future<bool> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    return _mockUserDatabase.any((user) => user.email == email && user.password == password);
  }

  static UserModel? getUserByEmail(String email) {
    try {
      return _mockUserDatabase.firstWhere((user) => user.email == email);
    } catch (_) {
      return null;
    }
  }
}
