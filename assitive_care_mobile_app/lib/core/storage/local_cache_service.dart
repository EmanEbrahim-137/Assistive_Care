import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CachedEntry {
  final Map<String, dynamic> data;
  final DateTime cachedAt;

  const CachedEntry({
    required this.data,
    required this.cachedAt,
  });

  bool isStale(Duration ttl) => DateTime.now().difference(cachedAt) > ttl;

  Map<String, dynamic> toJson() => {
        'data': data,
        'cachedAt': cachedAt.toIso8601String(),
      };

  factory CachedEntry.fromJson(Map<String, dynamic> json) {
    return CachedEntry(
      data: Map<String, dynamic>.from(json['data'] as Map),
      cachedAt: DateTime.parse(json['cachedAt'] as String),
    );
  }
}

abstract class LocalCacheService {
  Future<void> writeJson(String key, Map<String, dynamic> value);
  Future<CachedEntry?> readJson(String key);
  Future<void> remove(String key);
  Future<void> clearAll();
}

/// Persistent device cache backed by [SharedPreferences].
class SharedPrefsLocalCacheService implements LocalCacheService {
  static const _keyPrefix = 'autiguard_cache_';
  final Future<SharedPreferences> Function() _prefsProvider;

  SharedPrefsLocalCacheService({
    Future<SharedPreferences> Function()? prefsProvider,
  }) : _prefsProvider = prefsProvider ?? SharedPreferences.getInstance;

  String _scopedKey(String key) => '$_keyPrefix$key';

  @override
  Future<void> writeJson(String key, Map<String, dynamic> value) async {
    final prefs = await _prefsProvider();
    final entry = CachedEntry(data: value, cachedAt: DateTime.now());
    await prefs.setString(_scopedKey(key), jsonEncode(entry.toJson()));
  }

  @override
  Future<CachedEntry?> readJson(String key) async {
    final prefs = await _prefsProvider();
    final raw = prefs.getString(_scopedKey(key));
    if (raw == null || raw.isEmpty) return null;
    try {
      return CachedEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> remove(String key) async {
    final prefs = await _prefsProvider();
    await prefs.remove(_scopedKey(key));
  }

  @override
  Future<void> clearAll() async {
    final prefs = await _prefsProvider();
    final cacheKeys =
        prefs.getKeys().where((k) => k.startsWith(_keyPrefix)).toList();
    for (final k in cacheKeys) {
      await prefs.remove(k);
    }
  }
}

/// Lightweight in-memory implementation useful for isolated unit tests.
class InMemoryLocalCacheService implements LocalCacheService {
  final Map<String, String> _store = {};

  @override
  Future<void> writeJson(String key, Map<String, dynamic> value) async {
    final entry = CachedEntry(data: value, cachedAt: DateTime.now());
    _store[key] = jsonEncode(entry.toJson());
  }

  @override
  Future<CachedEntry?> readJson(String key) async {
    final raw = _store[key];
    if (raw == null) return null;
    return CachedEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> remove(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> clearAll() async {
    _store.clear();
  }
}
