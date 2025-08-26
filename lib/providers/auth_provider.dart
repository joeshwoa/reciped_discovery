import 'package:flutter/foundation.dart';

/// AuthProvider manages a simple boolean `isLoggedIn` state.
/// No real backend is used; perfect for live-coding demonstrations.
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> login({String? username, String? password}) async {
    // Mock delay to simulate network call
    await Future.delayed(const Duration(milliseconds: 400));
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _isLoggedIn = false;
    notifyListeners();
  }
}
