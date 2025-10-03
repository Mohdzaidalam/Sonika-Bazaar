import 'package:flutter/cupertino.dart';

class ThemeNotifier extends ChangeNotifier {
  bool isDark = false;
  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}