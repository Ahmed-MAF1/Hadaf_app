import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tasbeeh_model.dart';
import '../models/azkar_model.dart';

class StorageService {
  StorageService._internal();
  static final StorageService _instance = StorageService._internal();
  static StorageService get instance => _instance;

  factory StorageService() => _instance;

  late SharedPreferences _prefs;
  late Box<TasbeehModel> _tasbeehBox;
  late Box<AzkarModel> _azkarBox;

  static const String _khatmaGoalKey = 'khatma_goal';
  static const String _currentPageKey = 'current_page';
  static const String _khatmaCountKey = 'khatma_count';
  static const String _languageKey = 'app_language';
  static const String _darkModeKey = 'is_dark_mode';
  static const String _notificationsKey = 'notifications_enabled';
  static const String _sadaqahKey = 'sadaqah_reminder';
  static const String _preMinutesKey =
      'pre_notification_minutes'; 

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _tasbeehBox = await Hive.openBox<TasbeehModel>('tasbeehBox');
    _azkarBox = await Hive.openBox<AzkarModel>('azkarBox');
    await _initializeDefaultData();
  }

  bool getDarkMode() => _prefs.getBool(_darkModeKey) ?? true;
  Future<void> setDarkMode(bool isDark) => _prefs.setBool(_darkModeKey, isDark);

  bool getNotificationsEnabled() => _prefs.getBool(_notificationsKey) ?? true;
  Future<void> setNotificationsEnabled(bool enabled) =>
      _prefs.setBool(_notificationsKey, enabled);

  bool getSadaqahReminder() => _prefs.getBool(_sadaqahKey) ?? true;
  Future<void> setSadaqahReminder(bool enabled) =>
      _prefs.setBool(_sadaqahKey, enabled);

  int getPreNotificationMinutes() => _prefs.getInt(_preMinutesKey) ?? 10;
  Future<void> setPreNotificationMinutes(int minutes) =>
      _prefs.setInt(_preMinutesKey, minutes);

  Future<void> resetAllData() async {
    await _prefs.clear();
    await _tasbeehBox.clear();
    await _azkarBox.clear();
    await _initializeDefaultData();
  }

  Future<void> setKhatmaGoal(int goal) async =>
      await _prefs.setInt(_khatmaGoalKey, goal);
  int getKhatmaGoal() => _prefs.getInt(_khatmaGoalKey) ?? 1;
  int getCurrentPage() => _prefs.getInt(_currentPageKey) ?? 1;
  Future<void> setCurrentPage(int page) => _prefs.setInt(_currentPageKey, page);
  int getKhatmaCount() => _prefs.getInt(_khatmaCountKey) ?? 0;
  Future<void> setKhatmaCount(int count) =>
      _prefs.setInt(_khatmaCountKey, count);

  List<TasbeehModel> getAllTasbeeh() => _tasbeehBox.values.toList();
  List<AzkarModel> getAllAzkar() => _azkarBox.values.toList();

  Future<void> updateTasbeehCount(String id, int count) async {
    final item = _tasbeehBox.get(id);
    if (item != null) {
      item.currentCount = count;
      await item.save();
    }
  }

  Future<void> resetTasbeeh(String id) async {
    final item = _tasbeehBox.get(id);
    if (item != null) {
      item.currentCount = 0;
      await item.save();
    }
  }

  // --- Language ---
  String getLanguage() => _prefs.getString(_languageKey) ?? 'ar';
  Future<void> setLanguage(String lang) => _prefs.setString(_languageKey, lang);

  Future<void> _initializeDefaultData() async {
    if (_tasbeehBox.isEmpty) {
      final defaults = [
        TasbeehModel(
          id: '1',
          name: 'سبحان الله',
          arabicText: 'سُبْحَانَ اللَّهِ',
          targetCount: 33,
        ),
        TasbeehModel(
          id: '2',
          name: 'الحمد لله',
          arabicText: 'الْحَمْدُ لِلَّهِ',
          targetCount: 33,
        ),
        TasbeehModel(
          id: '3',
          name: 'الله أكبر',
          arabicText: 'اللَّهُ أَكْبَرُ',
          targetCount: 34,
        ),
        TasbeehModel(
          id: '4',
          name: 'لا إله إلا الله',
          arabicText: 'لَا إِلَهَ إِلَّا اللَّهُ',
          targetCount: 100,
        ),
      ];
      for (var item in defaults) await _tasbeehBox.put(item.id, item);
    }
  }
}
