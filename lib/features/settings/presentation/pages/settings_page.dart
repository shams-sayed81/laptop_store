import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.appSettings),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          final settingsCubit = context.read<SettingsCubit>();

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // General section
              Text(
                AppLocalizations.of(context)!.personalization,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildSettingsCard(isDark, [
                // Dark mode toggle
                ListTile(
                  leading: Icon(
                    state.themeMode == ThemeMode.dark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  ),
                  title: Text(AppLocalizations.of(context)!.darkMode, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                  trailing: Switch(
                    value: state.themeMode == ThemeMode.dark,
                    activeColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    onChanged: (val) {
                      settingsCubit.toggleTheme(val ? ThemeMode.dark : ThemeMode.light);
                    },
                  ),
                ),
                const Divider(height: 1),
                // Language selection
                ListTile(
                  leading: Icon(
                    Icons.language_rounded,
                    color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  ),
                  title: Text(AppLocalizations.of(context)!.appLanguage, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                  trailing: DropdownButton<String>(
                    value: state.locale.languageCode,
                    underline: const SizedBox.shrink(),
                    onChanged: (val) {
                      if (val != null) {
                        settingsCubit.toggleLanguage(Locale(val));
                      }
                    },
                    items: [
                      DropdownMenuItem(value: 'en', child: Text(AppLocalizations.of(context)!.english, style: const TextStyle(fontSize: 13))),
                      DropdownMenuItem(value: 'ar', child: Text(AppLocalizations.of(context)!.arabic, style: const TextStyle(fontSize: 13))),
                    ],
                  ),
                ),
              ]),
              const SizedBox(height: 24),

              // Permissions section
              Text(
                AppLocalizations.of(context)!.permissionsAndSecurity,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildSettingsCard(isDark, [
                // Notifications switch
                ListTile(
                  leading: Icon(
                    Icons.notifications_active_outlined,
                    color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  ),
                  title: Text(AppLocalizations.of(context)!.pushNotifications, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                  trailing: Switch(
                    value: state.notificationsEnabled,
                    activeColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    onChanged: (val) {
                      settingsCubit.toggleNotifications(val);
                    },
                  ),
                ),
                const Divider(height: 1),
                // Privacy lock switch
                ListTile(
                  leading: Icon(
                    Icons.security_outlined,
                    color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  ),
                  title: Text(AppLocalizations.of(context)!.biometricSecurityLock, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                  trailing: Switch(
                    value: state.privacyEnabled,
                    activeColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    onChanged: (val) {
                      settingsCubit.togglePrivacy(val);
                    },
                  ),
                ),
              ]),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSettingsCard(bool isDark, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}
