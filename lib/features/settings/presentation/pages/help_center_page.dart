import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../l10n/app_localizations.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final List<Map<String, String>> faqs = [
      {
        'q': AppLocalizations.of(context)!.faqQuestion1,
        'a': AppLocalizations.of(context)!.faqAnswer1,
      },
      {
        'q': AppLocalizations.of(context)!.faqQuestion2,
        'a': AppLocalizations.of(context)!.faqAnswer2,
      },
      {
        'q': AppLocalizations.of(context)!.faqQuestion3,
        'a': AppLocalizations.of(context)!.faqAnswer3,
      },
      {
        'q': AppLocalizations.of(context)!.faqQuestion4,
        'a': AppLocalizations.of(context)!.faqAnswer4,
      }
    ];

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.helpCenter),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            AppLocalizations.of(context)!.faqTitle,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...faqs.map((faq) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? DesignSystem.darkSurface : Colors.white,
                  borderRadius: DesignSystem.borderL,
                  border: Border.all(
                    color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                  ),
                ),
                child: ExpansionTile(
                  title: Text(
                    faq['q']!,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  expandedAlignment: Alignment.topLeft,
                  children: [
                    Text(
                      faq['a']!,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
