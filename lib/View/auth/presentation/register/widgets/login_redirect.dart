import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginRedirect extends StatelessWidget {
  const LoginRedirect({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/login');
      },
      child: Center(
        child: Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: "Have An Account? "),
              TextSpan(
                text: "Login",
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
