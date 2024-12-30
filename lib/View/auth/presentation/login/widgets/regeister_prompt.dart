import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterPrompt extends StatelessWidget {
  const RegisterPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don't have an account?"),
        TextButton(
          onPressed: () {
            context.go('/register');
          },
          child: const Text(
            "Register",
          ),
        ),
      ],
    );
  }
}
