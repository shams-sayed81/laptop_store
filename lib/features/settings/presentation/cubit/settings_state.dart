import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final Locale locale;
  final bool notificationsEnabled;
  final bool privacyEnabled;

  const SettingsState({
    required this.themeMode,
    required this.locale,
    required this.notificationsEnabled,
    required this.privacyEnabled,
  });

  factory SettingsState.initial() {
    return const SettingsState(
      themeMode: ThemeMode.dark, // Defaulting to premium Dark Theme
      locale: Locale('en'),
      notificationsEnabled: true,
      privacyEnabled: true,
    );
  }

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    bool? notificationsEnabled,
    bool? privacyEnabled,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      privacyEnabled: privacyEnabled ?? this.privacyEnabled,
    );
  }

  @override
  List<Object?> get props => [themeMode, locale, notificationsEnabled, privacyEnabled];
}
