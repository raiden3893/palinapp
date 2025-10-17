import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_palindrome.dart';
import '../cubit/palindrome_cubit.dart';
import '../widgets/input_field.dart';
import '../widgets/result_card.dart';
import '../widgets/action_row.dart';

/// Página contenedora para la lógica de la app.
/// - Inyecta el Cubit con el caso de uso `CheckPalindrome`.
/// - Componente de la UI modular con widgets reutilizables.
class PalindromePage extends StatelessWidget {
  const PalindromePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PalindromeCubit(checkPalindrome: const CheckPalindrome()),
      child: const _PalindromeView(),
    );
  }
}

class _PalindromeView extends StatelessWidget {
  const _PalindromeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('¿Es un palíndromo?')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            InputField(),
            SizedBox(height: 16),
            ResultCard(),
            SizedBox(height: 16),
            ActionRow(),
          ],
        ),
      ),
    );
  }
}
