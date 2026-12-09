import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  String _username = '';

  bool get isSignedIn => _isSignedIn;
  String get username => _username;

  AuthProvider() {
    _loadAuthStatus();
  }

  Future<void> _loadAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isSignedIn = prefs.getBool('isSignedIn') ?? false;
    _username = prefs.getString('username') ?? '';
    notifyListeners();
  }

  void signIn(String username) {
    _isSignedIn = true;
    _username = username;
    notifyListeners();
  }

  void signOut() {
    _isSignedIn = false;
    _username = '';
    notifyListeners();
  }
}

//1
