import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/palindrome_cubit.dart';
import '../cubit/palindrome_state.dart';

/// Muestra el resultado: si es palíndromo o no.
class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PalindromeCubit, PalindromeState>(
      builder: (context, state) {
        String resultText = '';
        if (state.error != null) {
          resultText = state.error!;
        } else if (state.isPalindrome == null) {
          resultText = 'Esperando evaluación...';
        } else if (state.isPalindrome == true) {
          resultText = '¡Es un palíndromo!';
        } else {
          resultText = 'No es un palíndromo.';
        }

        return Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              resultText,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        );
      },
    );
  }
}
