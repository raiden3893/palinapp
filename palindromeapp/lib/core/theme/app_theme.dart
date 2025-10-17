import 'package:flutter/material.dart';

/// =======================================================
/// AppTheme
/// -------------------------------------------------------
/// Punto único para configurar el tema visual de la app.
/// - Usa Material 3 (MD3) y el color primario #EEB011.
/// - Permite una fácil escalabilidad en el futuro.
/// =======================================================
class AppTheme {
  const AppTheme._(); // No se permite instanciar esta clase

  /// Tema claro por defecto de la aplicación.
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,                         // Activamos Material 3
      colorSchemeSeed: const Color(0xFFEEB011),   // Color primario #EEB011
      // Puedes agregar más personalizaciones aquí si lo deseas
      // Ejemplo: textTheme, visualDensity, inputDecorationTheme, etc.
    );
  }

  /// Tema oscuro opcional que puede ser activado más tarde
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFFEEB011),   // Mismo color para coherencia
      brightness: Brightness.dark,                 // Definir modo oscuro
    );
  }
}
