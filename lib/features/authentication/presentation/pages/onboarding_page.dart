import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/auth_cubit.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<Map<String, String>> _getSlides(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      {
        'title': l10n.onboardingTitle1,
        'description': l10n.onboardingSubtitle1,
        'image': 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
      },
      {
        'title': l10n.onboardingTitle2,
        'description': l10n.onboardingSubtitle2,
        'image': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
      },
      {
        'title': l10n.onboardingTitle3,
        'description': l10n.onboardingSubtitle3,
        'image': 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800',
      },
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    final slidesCount = _getSlides(context).length;
    if (_currentPage < slidesCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      context.read<AuthCubit>().completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final slides = _getSlides(context);

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: true,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => context.read<AuthCubit>().completeOnboarding(),
                child: Text(AppLocalizations.of(context)!.skip),
              ),
            ),
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Glowing illustration card container
                      Container(
                        height: 260,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: DesignSystem.borderXXL,
                          boxShadow: [
                            BoxShadow(
                              color: isDark 
                                  ? DesignSystem.darkPrimary.withOpacity(0.12) 
                                  : DesignSystem.lightAccent.withOpacity(0.08),
                              blurRadius: 24,
                              spreadRadius: 2,
                            )
                          ],
                          image: DecorationImage(
                            image: NetworkImage(slide['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        slide['title']!,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        slide['description']!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),
            // Indicators and buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Indicators
                Row(
                  children: List.generate(slides.length, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 6.0),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                            : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
                // Next/Done button
                ElevatedButton(
                  onPressed: _onNext,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: DesignSystem.borderM,
                    ),
                  ),
                  child: Text(_currentPage == slides.length - 1 
                      ? AppLocalizations.of(context)!.start 
                      : AppLocalizations.of(context)!.next),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
