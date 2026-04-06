import 'package:flutter/material.dart';

class AppTextButtonStyles {
  static ButtonStyle text(Color color) {
    return ButtonStyle(
      // eliminamos width infinito
      minimumSize: WidgetStatePropertyAll(
        const Size(0, 40), // altura mínima solamente
      ),

      // tamaño adaptable al contenido
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,

      padding: WidgetStatePropertyAll(
        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),

      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      // TEXTO
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return color.withOpacity(0.4);
        }
        return color;
      }),

      // FONDO
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return color.withOpacity(0.20);
        }
        if (states.contains(WidgetState.hovered)) {
          return color.withOpacity(0.10);
        }
        return Colors.transparent;
      }),

      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return color.withOpacity(0.25);
        }
        return null;
      }),

      elevation: WidgetStatePropertyAll(0),
    );
  }
}
