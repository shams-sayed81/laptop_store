import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class CustomScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final bool resizeToAvoidBottomInset;
  final bool safeAreaTop;
  final bool safeAreaBottom;
  final Drawer? drawer;

  const CustomScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.resizeToAvoidBottomInset = true,
    this.safeAreaTop = false,
    this.safeAreaBottom = true,
    this.drawer,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Premium background gradient
    final backgroundDecoration = isDark
        ? const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                DesignSystem.darkBg,
                Color(0xFF0C101A),
                Color(0xFF0F172A),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          )
        : const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                DesignSystem.lightBg,
                Color(0xFFEDF2F7),
                Color(0xFFF1F5F9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          );

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: appBar,
      drawer: drawer,
      bottomNavigationBar: bottomNavigationBar != null
          ? _ResponsiveWrapper(child: bottomNavigationBar!)
          : null,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      body: Container(
        decoration: backgroundDecoration,
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          top: safeAreaTop,
          bottom: safeAreaBottom,
          child: Center(
            child: _ResponsiveWrapper(
              child: body,
            ),
          ),
        ),
      ),
    );
  }
}

class _ResponsiveWrapper extends StatelessWidget {
  final Widget child;

  const _ResponsiveWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Check if tablet or desktop screen
    if (screenWidth > 1200) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: child,
        ),
      );
    }
    return child;
  }
}
