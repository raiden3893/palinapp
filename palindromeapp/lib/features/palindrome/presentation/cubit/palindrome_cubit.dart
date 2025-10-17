import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_palindrome.dart';
import 'palindrome_state.dart';

/// Cubit que gestiona el estado de la app y maneja el cálculo del palíndromo.
/// ------------------------------------------------------
/// Responsabilidades:
/// - Actualizar el texto ingresado.
/// - Validar si la palabra es un palíndromo.
/// - Mantener el estado actualizado con el resultado o el error.
class PalindromeCubit extends Cubit<PalindromeState> {
  final CheckPalindrome _checkPalindrome;

  PalindromeCubit({required CheckPalindrome checkPalindrome})
    : _checkPalindrome = checkPalindrome,
      super(PalindromeState.initial());

  /// Actualiza el texto ingresado por el usuario.
  void updateInputText(String value) {
    emit(state.copyWith(inputText: value, isPalindrome: null, error: null));
  }

  /// Evalúa si el texto ingresado es un palíndromo.
  void evaluate() {
    final input = state.inputText.trim();
    if (input.isEmpty) {
      emit(state.copyWith(error: 'Por favor ingresa una palabra.'));
      return;
    }

    final result = _checkPalindrome(input);
    emit(state.copyWith(isPalindrome: result, error: null));
  }

  /// Limpia el campo de texto y el estado.
  void reset() {
    emit(PalindromeState.initial());
  }
}
