import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/palindrome_cubit.dart';
import '../cubit/palindrome_state.dart';

/// Campo de texto reutilizable para que el usuario ingrese una palabra.
/// - Sin lógica de negocio; delega todo en el Cubit.
class InputField extends StatelessWidget {
  const InputField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PalindromeCubit, PalindromeState>(
      buildWhen: (prev, curr) => prev.inputText != curr.inputText,
      builder: (context, state) {
        return TextField(
          decoration: InputDecoration(
            labelText: 'Ingresa una palabra',
            errorText: state.error,
            border: const OutlineInputBorder(),
          ),
          onChanged: (value) {
            context.read<PalindromeCubit>().updateInputText(value);
          },
        );
      },
    );
  }
}
