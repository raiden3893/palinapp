import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/palindrome/palindrome.dart';

/// Punto de entrada principal de la aplicación.
/// ------------------------------------------------------
void main() {
  runApp(const PalindromeApp());
}

class PalindromeApp extends StatelessWidget {
  const PalindromeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Palindrome App',  // Título de la app
      theme: AppTheme.light(),  // Aplica el tema definido
      debugShowCheckedModeBanner: false,  // Desactiva el banner de depuración
      home: const PalindromePage(),  // Página inicial de la app
    );
  }
}
