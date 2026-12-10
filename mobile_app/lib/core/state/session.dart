import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

/// Holds everything a demo session needs: who is logged in (and whether
/// they are), plus the couple of user-facing settings (theme, language)
/// the spec calls out. A real app would split auth/session/settings into
/// separate providers — kept as one here since the whole app is a UI/UX
/// demo over mock data.
class SessionController extends ChangeNotifier {
  bool _authenticated = false;
  AppUser _user = MockData.currentUser;
  ThemeMode _themeMode = ThemeMode.light;
  String _language = 'English';
  bool _rememberDevice = true;

  bool get isAuthenticated => _authenticated;
  AppUser get user => _user;
  AppRole get role => _user.role;
  ThemeMode get themeMode => _themeMode;
  String get language => _language;
  bool get rememberDevice => _rememberDevice;

  void loginAs(AppUser user) {
    _user = user;
    _authenticated = true;
    notifyListeners();
  }

  void logout() {
    _authenticated = false;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void setLanguage(String language) {
    _language = language;
    notifyListeners();
  }

  void setRememberDevice(bool value) {
    _rememberDevice = value;
    notifyListeners();
  }
}
