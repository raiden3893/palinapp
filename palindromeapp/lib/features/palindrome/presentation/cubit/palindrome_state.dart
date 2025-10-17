/// Estado inmutable para la feature "palindrome".
/// ------------------------------------------------
/// Este estado mantiene:
/// - El texto ingresado por el usuario.
/// - El resultado del cálculo (si es un palíndromo o no).
/// - Un posible mensaje de error si el texto no es válido.
///
/// La inmutabilidad facilita la prueba, la actualización y la gestión del estado.
class PalindromeState {
  final String inputText; // Texto que el usuario ingresa.
  final bool? isPalindrome; // Resultado: true si es palíndromo, false si no.
  final String? error; // Error si el texto es vacío o inválido.

  const PalindromeState({this.inputText = '', this.isPalindrome, this.error});

  /// Crea una copia del estado con algunas modificaciones.
  PalindromeState copyWith({
    String? inputText,
    bool? isPalindrome,
    String? error,
  }) {
    return PalindromeState(
      inputText: inputText ?? this.inputText,
      isPalindrome: isPalindrome ?? this.isPalindrome,
      error: error ?? this.error,
    );
  }

  /// Estado inicial (vacío, sin resultado y sin error).
  factory PalindromeState.initial() => const PalindromeState();
}
