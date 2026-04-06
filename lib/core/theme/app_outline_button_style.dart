import 'package:flutter/material.dart';

class AppOutlinedButtonStyles {
  static ButtonStyle outline(Color color, {bool darkText = false}) {
    return ButtonStyle(
      // eliminamos width infinito
      minimumSize: WidgetStatePropertyAll(
        const Size(0, 40), // altura mínima solamente
      ),

      // tamaño adaptable al contenido
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,

      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // TEXTO
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return Colors.white;
        }
        if (states.contains(WidgetState.hovered)) {
          return Colors.white;
        }
        return color;
      }),

      // BACKGROUND (solo aparece en hover/pressed)
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return _darken(color, 0.15);
        }
        if (states.contains(WidgetState.hovered)) {
          return color;
        }
        return Colors.transparent;
      }),

      // BORDE
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return BorderSide(color: _darken(color, 0.2), width: 1.5);
        }
        if (states.contains(WidgetState.hovered)) {
          return BorderSide(color: color, width: 1.5);
        }
        return BorderSide(color: color, width: 1);
      }),

      // ELEVATION (normalmente 0 en outline)
      elevation: WidgetStatePropertyAll(0),

      // RIPPLE / OVERLAY
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return color.withOpacity(0.2);
        }
        if (states.contains(WidgetState.hovered)) {
          return color.withOpacity(0.1);
        }
        return null;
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
