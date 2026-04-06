// CORE – Material 3 App Theme

import 'package:flutter/material.dart';
import '../../ui_config.dart';
import './app_button_style.dart';
import './app_outline_button_style.dart';
import './app_text_button_style.dart';

class AppTheme {
  static const Color _primarySeed = Color(0xFF6750A4);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: UiConfig.background,
      colorScheme: const ColorScheme.light(
        primary: UiConfig.textPrimary,
        secondary: UiConfig.textSecondary,
        surface: UiConfig.widgetsBackground,
        error: UiConfig.textError,
        onPrimary: UiConfig.textWhite,
        onSecondary: UiConfig.textWhite,
        onSurface: UiConfig.textBlack50,
        onError: UiConfig.textWhite,
      ),

      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: UiConfig.textBlack80),
        bodyMedium: TextStyle(color: UiConfig.textBlack50),
        bodySmall: TextStyle(color: UiConfig.textSecondary),
        titleLarge:
            TextStyle(color: UiConfig.textBlack80, fontWeight: FontWeight.bold),
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 1, // sombra base
        shadowColor: UiConfig.actionBarShadow, // suaviza la sombra
        backgroundColor: UiConfig.actionBarBackground,
        foregroundColor: UiConfig.actionBarText,
        iconTheme: IconThemeData(color: UiConfig.actionBarIcon),
        actionsIconTheme: IconThemeData(color: UiConfig.actionBarIconSelected),
        shape: Border(
          bottom: BorderSide(
            color: UiConfig.actionBarBorder, // línea sutil (12% negro)
            width: 1,
          ),
        ),
      ),

      // BottomNavigationBar / NavigationBar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: UiConfig.navBarBackground,
        selectedItemColor: UiConfig.navBarIconSelected,
        unselectedItemColor: UiConfig.navBarIconDisabled,
      ),

      // NavigationBar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: UiConfig.navBarBackground,
        indicatorColor: UiConfig.navBarIconSelected.withOpacity(0.2),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: UiConfig.navBarIconSelected);
          }
          if (states.contains(WidgetState.disabled)) {
            return const IconThemeData(color: UiConfig.navBarIconDisabled);
          }
          return const IconThemeData(color: UiConfig.navBarIcon);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(color: UiConfig.navBarIconSelected);
          }
          if (states.contains(WidgetState.disabled)) {
            return const TextStyle(color: UiConfig.navBarIconDisabled);
          }
          return const TextStyle(color: UiConfig.navBarText);
        }),
      ),

      // Cards
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: UiConfig.cardWidgetsBorder, width: 1),
        ),
        color: UiConfig.cardWidgetsBackground,
      ),

      // InputDecoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: UiConfig.inputDecorationFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: UiConfig.inputDecorationBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: UiConfig.inputDecorationBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
              color: UiConfig.inputDecorationFocusBorder, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: UiConfig.inputDecorationErrorBorder),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: UiConfig.inputDecorationDisabledBorder),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),

      // ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: AppButtonStyles.solid(UiConfig.btnPrimary),
      ),

      // TextButton
      textButtonTheme: TextButtonThemeData(
        style: AppTextButtonStyles.text(UiConfig.btnPrimary),
      ),

      // FilledButton
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),

      dividerTheme: const DividerThemeData(
        color: UiConfig.cardWidgetsODS_divisor,
        thickness: 1,
      ),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _primarySeed,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorScheme.surfaceContainerHighest,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: colorScheme.surfaceContainerLow,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
