import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = StorageService.instance.getDarkMode();

  bool get isDarkMode => _isDarkMode;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    StorageService.instance.setDarkMode(value); 
    notifyListeners(); 
  }
}