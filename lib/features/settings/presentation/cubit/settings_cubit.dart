import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';
import 'settings_state.dart';

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  final SharedPreferences _prefs;

  SettingsCubit(this._prefs) : super(SettingsState.initial()) {
    _loadSettings();
  }

  void _loadSettings() {
    final themeString = _prefs.getString('theme_mode');
    final langString = _prefs.getString('locale');
    final notifications = _prefs.getBool('notifications_enabled') ?? true;
    final privacy = _prefs.getBool('privacy_enabled') ?? true;

    ThemeMode themeMode = ThemeMode.dark; // Default
    if (themeString == 'light') {
      themeMode = ThemeMode.light;
    } else if (themeString == 'system') {
      themeMode = ThemeMode.system;
    }

    Locale locale = const Locale('en');
    if (langString == 'ar') {
      locale = const Locale('ar');
    }

    emit(SettingsState(
      themeMode: themeMode,
      locale: locale,
      notificationsEnabled: notifications,
      privacyEnabled: privacy,
    ));
  }

  Future<void> toggleTheme(ThemeMode mode) async {
    await _prefs.setString('theme_mode', mode.name);
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> toggleLanguage(Locale locale) async {
    await _prefs.setString('locale', locale.languageCode);
    emit(state.copyWith(locale: locale));
  }

  Future<void> toggleNotifications(bool enabled) async {
    await _prefs.setBool('notifications_enabled', enabled);
    emit(state.copyWith(notificationsEnabled: enabled));
  }

  Future<void> togglePrivacy(bool enabled) async {
    await _prefs.setBool('privacy_enabled', enabled);
    emit(state.copyWith(privacyEnabled: enabled));
  }
}
