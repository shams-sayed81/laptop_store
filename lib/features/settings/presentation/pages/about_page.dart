import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../l10n/app_localizations.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.aboutVoltLuxe),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logo Icon
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: isDark ? DesignSystem.darkPrimary.withOpacity(0.08) : DesignSystem.lightAccent.withOpacity(0.05),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: isDark ? DesignSystem.darkPrimary.withOpacity(0.2) : DesignSystem.lightAccent.withOpacity(0.1),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Icon(
                Icons.bolt_rounded,
                size: 50,
                color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppLocalizations.of(context)!.voltLuxeMarketplace,
              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              AppLocalizations.of(context)!.appVersion,
              style: TextStyle(
                color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 32),

            // Details card
            Container(
              decoration: BoxDecoration(
                color: isDark ? DesignSystem.darkSurface : Colors.white,
                borderRadius: DesignSystem.borderL,
                border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
              ),
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.aboutAppDescription,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.6,
                      color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.copyrightNotice,
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
