import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  PrefsService._();

  static const _kOnboarding = 'onboarding_done';
  static const _kUsername = 'username';
  static const _kLoginAt = 'login_at';
  static const _kDarkMode = 'dark_mode';

  static late SharedPreferencesWithCache _prefs;
  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier(
    ThemeMode.light,
  );

  static Future<void> init() async {
    _prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_kOnboarding, _kUsername, _kLoginAt, _kDarkMode},
      ),
    );
    themeMode.value = isDarkMode() ? ThemeMode.dark : ThemeMode.light;
  }

  static bool isOnboardingDone() => _prefs.getBool(_kOnboarding) ?? false;

  static Future<void> setOnboardingDone() => _prefs.setBool(_kOnboarding, true);

  static String? getUsername() => _prefs.getString(_kUsername);

  static bool isLoggedIn() => getUsername() != null;

  static DateTime? getLoginAt() {
    final raw = _prefs.getString(_kLoginAt);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  static Future<void> saveLoginSession(String username) async {
    await _prefs.setString(_kUsername, username);
    await _prefs.setString(_kLoginAt, DateTime.now().toIso8601String());
  }

  static Future<void> clearSession() async {
    await _prefs.remove(_kUsername);
    await _prefs.remove(_kLoginAt);
  }

  static bool isDarkMode() => _prefs.getBool(_kDarkMode) ?? false;

  static Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_kDarkMode, value);
    themeMode.value = value ? ThemeMode.dark : ThemeMode.light;
  }

  static Future<void> resetAll() async {
    await _prefs.clear();
    themeMode.value = ThemeMode.light;
  }
}
