// import 'package:flutter/material.dart';
// import '../services/api_service.dart';

// class AuthProvider extends ChangeNotifier {
//   bool _isLoggedIn = false;
//   bool get isLoggedIn => _isLoggedIn;

//   Future<bool> login(String email, String password) async {
//     final result = await ApiService.login(email, password);
//     _isLoggedIn = result;
//     notifyListeners();
//     return result;
//   }

//   Future<void> register(String email, String password) async {
//     try {
//       final newUser = await ApiService().register(email, password);
//       if (newUser != null) {
//         notifyListeners();
//       }
//     } catch (e) {
//       print('Registration failed: $e');
//     }
//   }

//   void logout() {
//     _isLoggedIn = false;
//     notifyListeners();
//   }
// }


import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String email, String password) async {
    final result = await ApiService.login(email, password);
    _isLoggedIn = result;
    notifyListeners();
    return result;
  }

  Future<void> register(String email, String password) async {
    try {
      final newUser = await ApiService.register(email, password);
      if (newUser != null) {
        _isLoggedIn = true;
        notifyListeners();
      }
    } catch (e) {
      print('Registration failed: $e');
      _isLoggedIn = false;
      notifyListeners();
    }
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
