import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/palindrome_cubit.dart';

/// Fila con botones de "Evaluar" y "Limpiar".
class ActionRow extends StatelessWidget {
  const ActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              context.read<PalindromeCubit>().evaluate();
            },
            icon: const Icon(Icons.check),
            label: const Text('Evaluar'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              context.read<PalindromeCubit>().reset();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Limpiar'),
          ),
        ),
      ],
    );
  }
}
