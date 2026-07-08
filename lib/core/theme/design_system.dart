import 'package:flutter/material.dart';

class DesignSystem {
  // Spacing System (8px Grid)
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;

  // Border Radius System (Large rounded corners 20-28px as requested)
  static const double radiusXS = 8.0;
  static const double radiusS = 12.0;
  static const double radiusM = 16.0;
  static const double radiusL = 20.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 28.0;

  static BorderRadius get borderXS => BorderRadius.circular(radiusXS);
  static BorderRadius get borderS => BorderRadius.circular(radiusS);
  static BorderRadius get borderM => BorderRadius.circular(radiusM);
  static BorderRadius get borderL => BorderRadius.circular(radiusL);
  static BorderRadius get borderXL => BorderRadius.circular(radiusXL);
  static BorderRadius get borderXXL => BorderRadius.circular(radiusXXL);

  // Premium Color Palettes
  // Dark Theme Colors
  static const Color darkBg = Color(0xFF080B10);
  static const Color darkSurface = Color(0xFF111723);
  static const Color darkSurfaceGlass = Color(0x99111723);
  static const Color darkCard = Color(0xFF1A2232);
  static const Color darkCardGlass = Color(0x661A2232);
  static const Color darkBorder = Color(0xFF26334D);
  static const Color darkBorderGlass = Color(0x33FFFFFF);
  
  static const Color darkPrimary = Color(0xFF00F2FE); // Glowing Cyan
  static const Color darkSecondary = Color(0xFF7F00FF); // Deep Glowing Purple
  static const Color darkAccent = Color(0xFF4FACFE); // Electric Blue
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFF90A4AE);
  static const Color darkTextMuted = Color(0xFF607D8B);

  // Light Theme Colors
  static const Color lightBg = Color(0xFFF4F7FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceGlass = Color(0xBBFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardGlass = Color(0x99FFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightBorderGlass = Color(0x66CBD5E1);

  static const Color lightPrimary = Color(0xFF1E293B); // Deep Charcoal / Midnight Blue
  static const Color lightSecondary = Color(0xFF0F172A); // Darker Slate
  static const Color lightAccent = Color(0xFF2563EB); // Royal Premium Blue
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextMuted = Color(0xFF94A3B8);

  // Global Colors (Shared)
  static const Color gold = Color(0xFFFFD700);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Linear Gradients
  static const LinearGradient darkPrimaryGradient = LinearGradient(
    colors: [darkPrimary, darkAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkPurpleGradient = LinearGradient(
    colors: [darkSecondary, Color(0xFFE100FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient lightPrimaryGradient = LinearGradient(
    colors: [lightAccent, Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassBorderGradient = LinearGradient(
    colors: [Color(0x33FFFFFF), Color(0x05FFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Soft Shadows & Glow Effects (Neumorphism & Soft Glow)
  static List<BoxShadow> get darkGlowCyan => [
    BoxShadow(
      color: darkPrimary.withOpacity(0.35),
      blurRadius: 16.0,
      spreadRadius: 1.0,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get darkGlowPurple => [
    BoxShadow(
      color: darkSecondary.withOpacity(0.35),
      blurRadius: 16.0,
      spreadRadius: 1.0,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get darkCardShadow => [
    const BoxShadow(
      color: Color(0x1F000000),
      blurRadius: 24.0,
      offset: Offset(0, 10),
    ),
    BoxShadow(
      color: Colors.white.withOpacity(0.02),
      blurRadius: 1.0,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> get lightCardShadow => [
    const BoxShadow(
      color: Color(0x0F0F172A),
      blurRadius: 24.0,
      spreadRadius: -4.0,
      offset: Offset(0, 12),
    ),
    const BoxShadow(
      color: Color(0x050F172A),
      blurRadius: 8.0,
      spreadRadius: -2.0,
      offset: Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get neomorphicLight => [
    const BoxShadow(
      color: Colors.white,
      offset: Offset(-8, -8),
      blurRadius: 16,
      spreadRadius: 1,
    ),
    BoxShadow(
      color: const Color(0xFFD1D9E6),
      offset: const Offset(8, 8),
      blurRadius: 16,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> get neomorphicDark => [
    BoxShadow(
      color: const Color(0xFF0F172A).withOpacity(0.5),
      offset: const Offset(8, 8),
      blurRadius: 16,
    ),
    BoxShadow(
      color: Colors.white.withOpacity(0.05),
      offset: const Offset(-8, -8),
      blurRadius: 16,
    ),
  ];
}
