import 'package:flutter/material.dart';

class AppButtonStyles {
  static ButtonStyle solid(Color color, {bool darkText = false}) {
    return ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        const Size(double.infinity, 52),
      ),

      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // TEXTO
      foregroundColor: WidgetStatePropertyAll(
        darkText ? Colors.black : Colors.white,
      ),

      // BACKGROUND
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return _darken(color, 0.15);
        }
        if (states.contains(WidgetState.hovered)) {
          return _darken(color, 0.08);
        }
        if (states.contains(WidgetState.disabled)) {
          return color.withOpacity(0.4);
        }
        return color;
      }),

      // BORDE
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return BorderSide(color: _darken(color, 0.2));
        }
        return BorderSide(color: color);
      }),

      // ELEVATION
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) return 1;
        if (states.contains(WidgetState.hovered)) return 4;
        return 2;
      }),
    );
  }

  static Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness(
          (hsl.lightness - amount).clamp(0.0, 1.0),
        )
        .toColor();
  }
}
