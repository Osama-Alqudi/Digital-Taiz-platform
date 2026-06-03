import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners(); // يقوم بإعادة بناء الواجهات التي تعتمد على الثيم فوراً
  }

  void toggleDark(bool value) {
    setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}

// كائن أحادي ثابت (Singleton) للوصول إلى حالة المظهر والتطبيق من أي مكان
final AppState appState = AppState();