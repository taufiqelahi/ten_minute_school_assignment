import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists the user's read / unread choices so they survive an app restart.
/// Stored as `{ "n_001": true, "n_003": false }` under a single key.
class ReadStateLocalDataSource {
  ReadStateLocalDataSource(this._prefs);

  static const _key = 'notice_read_overrides_v1';

  final SharedPreferences _prefs;

  Map<String, bool> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((id, value) => MapEntry(id, value == true));
    } on Object {
      return {};
    }
  }

  Future<void> setRead(String id, {required bool isRead}) {
    return _save(load()..[id] = isRead);
  }

  Future<void> setMany(Iterable<String> ids, {required bool isRead}) {
    final current = load();
    for (final id in ids) {
      current[id] = isRead;
    }
    return _save(current);
  }

  Future<void> _save(Map<String, bool> overrides) async {
    await _prefs.setString(_key, jsonEncode(overrides));
  }
}
