import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class LocalCacheService {
  static const String _alertsBoxName = 'alerts_box';
  static const String _alertsKey = 'alerts_list';
  static const String _userPreferencesBoxName = 'user_preferences_box';
  static const String _calmSettingsKey = 'calm_settings';

  static final LocalCacheService _instance = LocalCacheService._internal();
  factory LocalCacheService() => _instance;
  LocalCacheService._internal();

  bool _isInitialized = false;
  late Box _alertsBox;
  late Box _userPreferencesBox;

  Future<void> init() async {
    if (_isInitialized) return;

    if (!kIsWeb) {
      final appDocDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocDir.path);
    } else {
      Hive.initFlutter();
    }

    _alertsBox = await Hive.openBox(_alertsBoxName);
    _userPreferencesBox = await Hive.openBox(_userPreferencesBoxName);

    _isInitialized = true;
  }

  // Alerts Storage
  Future<void> saveAlerts(List<dynamic> alerts) async {
    await _ensureInitialized();
    await _alertsBox.put(_alertsKey, alerts);
  }

  Future<List<dynamic>> getAlerts() async {
    await _ensureInitialized();
    final alerts = _alertsBox.get(_alertsKey);
    return alerts != null ? List<dynamic>.from(alerts) : [];
  }

  Future<void> clearAlerts() async {
    await _ensureInitialized();
    await _alertsBox.delete(_alertsKey);
  }

  // User Preferences Storage
  Future<void> saveCalmSettings(Map<String, dynamic> settings) async {
    await _ensureInitialized();
    await _userPreferencesBox.put(_calmSettingsKey, settings);
  }

  Future<Map<String, dynamic>?> getCalmSettings() async {
    await _ensureInitialized();
    final settings = _userPreferencesBox.get(_calmSettingsKey);
    return settings != null ? Map<String, dynamic>.from(settings) : null;
  }

  // Generic Key-Value Storage
  Future<void> setString(String key, String value) async {
    await _ensureInitialized();
    await _userPreferencesBox.put(key, value);
  }

  Future<String?> getString(String key) async {
    await _ensureInitialized();
    return _userPreferencesBox.get(key);
  }

  Future<void> setInt(String key, int value) async {
    await _ensureInitialized();
    await _userPreferencesBox.put(key, value);
  }

  Future<int?> getInt(String key) async {
    await _ensureInitialized();
    return _userPreferencesBox.get(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _ensureInitialized();
    await _userPreferencesBox.put(key, value);
  }

  Future<bool?> getBool(String key) async {
    await _ensureInitialized();
    return _userPreferencesBox.get(key);
  }

  Future<void> remove(String key) async {
    await _ensureInitialized();
    await _userPreferencesBox.delete(key);
  }

  Future<void> clearAll() async {
    await _ensureInitialized();
    await _alertsBox.clear();
    await _userPreferencesBox.clear();
  }

  Future<void> close() async {
    await _alertsBox.close();
    await _userPreferencesBox.close();
    _isInitialized = false;
  }

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await init();
    }
  }
}
