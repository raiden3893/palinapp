/// Caso de uso: Verificar si una palabra es un palíndromo.
/// ------------------------------------------------------
/// Un palíndromo es una palabra, frase, número o cualquier otra secuencia de caracteres
/// que se lee igual hacia adelante que hacia atrás (ignorando espacios y puntuación).
/// Ejemplos: "radar", "madam", "level".
///
/// Este caso de uso implementa la lógica pura de negocio sin dependencias de Flutter.
/// Solo valida si una palabra es un palíndromo y devuelve un valor booleano.
///
/// Testeable: fácil de probar por ser completamente independiente de la UI.
class CheckPalindrome {
  const CheckPalindrome();

  /// Verifica si el [input] es un palíndromo.
  /// - Convierte todo a minúsculas y elimina caracteres no alfabéticos.
  /// - Si la palabra se lee igual de izquierda a derecha y de derecha a izquierda,
  ///   devuelve true, de lo contrario, false.
  bool call(String input) {
    // Eliminamos caracteres no alfabéticos y convertimos a minúsculas
    final cleanedInput = input
        .replaceAll(RegExp(r'[^a-zA-Z]'), '')
        .toLowerCase();

    // Verificamos si el texto es igual al reverso de sí mismo
    return cleanedInput == cleanedInput.split('').reversed.join('');
  }
}
