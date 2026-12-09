import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const String _keyLastHost = 'settings.last_host';
  static const String _keyLastUsername = 'settings.last_username';
  static const String _keyRememberPassword = 'settings.remember_password';
  static const String _keyLanguage = 'settings.language';
  static const String _keyThemeMode = 'settings.theme_mode';

  Future<void> saveLastHost(String host) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastHost, host);
  }

  Future<void> saveLastUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastUsername, username);
  }

  Future<void> saveRememberPassword(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyRememberPassword, value);
  }

  Future<void> saveLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, languageCode);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyThemeMode, mode.name);
  }

  Future<
    ({
      String host,
      String username,
      bool rememberPassword,
      String language,
      ThemeMode themeMode,
    })
  >
  load() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(_keyThemeMode) ?? ThemeMode.system.name;
    final themeMode = ThemeMode.values.firstWhere(
      (e) {
        return e.name == themeName;
      },
      orElse: () {
        return ThemeMode.system;
      },
    );
    return (
      host: prefs.getString(_keyLastHost) ?? '192.168.70.1',
      username: prefs.getString(_keyLastUsername) ?? 'admin',
      rememberPassword: prefs.getBool(_keyRememberPassword) ?? false,
      language: prefs.getString(_keyLanguage) ?? 'en',
      themeMode: themeMode,
    );
  }
}
