import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_system.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: DesignSystem.lightAccent,
        secondary: DesignSystem.lightSecondary,
        surface: DesignSystem.lightSurface,
        background: DesignSystem.lightBg,
        error: DesignSystem.error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: DesignSystem.lightTextPrimary,
        onBackground: DesignSystem.lightTextPrimary,
      ),
      scaffoldBackgroundColor: DesignSystem.lightBg,
      textTheme: GoogleFonts.outfitTextTheme(const TextTheme(
        headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: DesignSystem.lightTextPrimary),
        headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: DesignSystem.lightTextPrimary),
        titleLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600, color: DesignSystem.lightTextPrimary),
        titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: DesignSystem.lightTextSecondary),
        bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.normal, color: DesignSystem.lightTextPrimary),
        bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.normal, color: DesignSystem.lightTextSecondary),
        labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: DesignSystem.lightTextPrimary),
      )),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: DesignSystem.lightTextPrimary),
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
          color: DesignSystem.lightTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: DesignSystem.lightCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXL,
          side: const BorderSide(color: DesignSystem.lightBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.lightAccent,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: DesignSystem.borderM,
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignSystem.lightAccent,
          side: const BorderSide(color: DesignSystem.lightAccent, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: DesignSystem.borderM,
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: DesignSystem.lightAccent,
          textStyle: GoogleFonts.outfit(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.lightBorder, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.lightBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.lightAccent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.error, width: 1.5),
        ),
        hintStyle: GoogleFonts.outfit(
          color: DesignSystem.lightTextMuted,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.outfit(
          color: DesignSystem.lightTextSecondary,
          fontSize: 14,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DesignSystem.lightSurface,
        elevation: 8,
        indicatorColor: DesignSystem.lightAccent.withOpacity(0.1),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: DesignSystem.lightAccent);
          }
          return GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.normal, color: DesignSystem.lightTextSecondary);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        disabledColor: Colors.grey.shade200,
        selectedColor: DesignSystem.lightAccent.withOpacity(0.1),
        secondarySelectedColor: DesignSystem.lightAccent,
        checkmarkColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXL,
          side: const BorderSide(color: DesignSystem.lightBorder, width: 1),
        ),
        labelStyle: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: DesignSystem.lightTextSecondary,
        ),
        secondaryLabelStyle: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: DesignSystem.lightSurface,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXXL,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DesignSystem.lightPrimary,
        contentTextStyle: GoogleFonts.outfit(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderM,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DesignSystem.lightSurface,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(DesignSystem.radiusXXL),
            topRight: Radius.circular(DesignSystem.radiusXXL),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: DesignSystem.lightAccent,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderL,
        ),
      ),
      iconTheme: const IconThemeData(
        color: DesignSystem.lightTextPrimary,
        size: 24,
      ),
      dividerTheme: const DividerThemeData(
        color: DesignSystem.lightBorder,
        thickness: 1.0,
        space: 24.0,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: DesignSystem.darkPrimary,
        secondary: DesignSystem.darkSecondary,
        surface: DesignSystem.darkSurface,
        background: DesignSystem.darkBg,
        error: DesignSystem.error,
        onPrimary: Colors.black,
        onSecondary: Colors.white,
        onSurface: DesignSystem.darkTextPrimary,
        onBackground: DesignSystem.darkTextPrimary,
      ),
      scaffoldBackgroundColor: DesignSystem.darkBg,
      textTheme: GoogleFonts.outfitTextTheme(const TextTheme(
        headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: DesignSystem.darkTextPrimary),
        headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: DesignSystem.darkTextPrimary),
        titleLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600, color: DesignSystem.darkTextPrimary),
        titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600, color: DesignSystem.darkTextSecondary),
        bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.normal, color: DesignSystem.darkTextPrimary),
        bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.normal, color: DesignSystem.darkTextSecondary),
        labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: DesignSystem.darkTextPrimary),
      )),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: DesignSystem.darkTextPrimary),
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
          color: DesignSystem.darkTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: DesignSystem.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXL,
          side: const BorderSide(color: DesignSystem.darkBorder, width: 1.2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.darkPrimary,
          foregroundColor: Colors.black,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: DesignSystem.borderM,
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignSystem.darkPrimary,
          side: const BorderSide(color: DesignSystem.darkPrimary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: DesignSystem.borderM,
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: DesignSystem.darkPrimary,
          textStyle: GoogleFonts.outfit(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignSystem.darkSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.darkBorder, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.darkBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: DesignSystem.borderL,
          borderSide: const BorderSide(color: DesignSystem.error, width: 1.5),
        ),
        hintStyle: GoogleFonts.outfit(
          color: DesignSystem.darkTextMuted,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.outfit(
          color: DesignSystem.darkTextSecondary,
          fontSize: 14,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DesignSystem.darkSurface,
        elevation: 8,
        indicatorColor: DesignSystem.darkPrimary.withOpacity(0.15),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: DesignSystem.darkPrimary);
          }
          return GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.normal, color: DesignSystem.darkTextSecondary);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: DesignSystem.darkSurface,
        disabledColor: Colors.grey.shade900,
        selectedColor: DesignSystem.darkPrimary.withOpacity(0.15),
        secondarySelectedColor: DesignSystem.darkPrimary,
        checkmarkColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXL,
          side: const BorderSide(color: DesignSystem.darkBorder, width: 1.2),
        ),
        labelStyle: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: DesignSystem.darkTextSecondary,
        ),
        secondaryLabelStyle: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: DesignSystem.darkSurface,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderXXL,
          side: const BorderSide(color: DesignSystem.darkBorder, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DesignSystem.darkSurface,
        contentTextStyle: GoogleFonts.outfit(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderM,
          side: const BorderSide(color: DesignSystem.darkBorder, width: 1),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DesignSystem.darkSurface,
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(DesignSystem.radiusXXL),
            topRight: Radius.circular(DesignSystem.radiusXXL),
          ),
          side: BorderSide(color: DesignSystem.darkBorder, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: DesignSystem.darkPrimary,
        foregroundColor: Colors.black,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: DesignSystem.borderL,
        ),
      ),
      iconTheme: const IconThemeData(
        color: DesignSystem.darkTextPrimary,
        size: 24,
      ),
      dividerTheme: const DividerThemeData(
        color: DesignSystem.darkBorder,
        thickness: 1.0,
        space: 24.0,
      ),
    );
  }
}
