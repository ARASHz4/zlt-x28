import 'package:hive_flutter/hive_flutter.dart';

import 'package:zlt_x28/models/session_user.dart';

class SessionStorage {
  static const String boxName = 'app_session';
  static const String _keyUser = 'current_user';

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isBoxOpen(boxName)) {
      await Hive.openBox<dynamic>(boxName);
    }
    final storage = SessionStorage();
    final saved = storage.read();
    if (saved == null) {
      return;
    }
    // Rewriting without the removed password field and compacting purges
    // the legacy password bytes from older box frames.
    await storage.save(saved);
    await Hive.box<dynamic>(boxName).compact();
  }

  Box<dynamic> get _box {
    return Hive.box<dynamic>(boxName);
  }

  Future<void> save(SessionUser user) {
    return _box.put(_keyUser, user.toJson());
  }

  SessionUser? read() {
    final raw = _box.get(_keyUser);
    if (raw is Map<String, dynamic>) {
      return SessionUser.fromJson(raw);
    }
    if (raw is Map) {
      return SessionUser.fromJson(Map<String, dynamic>.from(raw));
    }
    return null;
  }

  Future<void> clear() {
    return _box.delete(_keyUser);
  }
}
