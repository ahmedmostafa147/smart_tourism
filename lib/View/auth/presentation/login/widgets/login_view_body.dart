import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/View/auth/presentation/login/widgets/forget_password_text.dart';

import '../../auth_widgets/custom_button_auth.dart';
import '../../auth_widgets/custom_logo_auth.dart';
import '../../auth_widgets/text_form_field.dart';
import '../cubit/login_cubit.dart';
import 'regeister_prompt.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String email, password;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        autovalidateMode: autovalidateMode,
        child: ListView(
          children: [
            SizedBox(height: 100.h),
            AuthHeader(
              title: "LOGIN",
              subtitle: "Login To Continue Using CITY TALKS",
              greetingMessage: "Welcome To CITY TALKS",
            ),
            SizedBox(height: 30.h),
            Column(children: [
              CustomTextFormField(
                onSaved: (value) {
                  email = value!;
                },
                isPassword: false,
                hintText: "Enter Your Email",
                labelText: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 30.h),
              CustomTextFormField(
                onSaved: (value) {
                  password = value!;
                },
                isPassword: true,
                hintText: "Enter Your Password",
                labelText: "Password",
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your password";
                  }
                  return null;
                },
              ),
              SizedBox(height: 5.h),
              ForgetPasswordText(),
              SizedBox(height: 30.h),
              CustomButtonAuth(
                title: "Login",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    context.read<LoginCubit>().loginWithEmailAndPassword(
                          email,
                          password,
                        );
                  } else {
                    setState(() {
                      autovalidateMode = AutovalidateMode.always;
                    });
                  }
                },
              ),
              SizedBox(height: 20.h),
              const RegisterPrompt(),
            ]),
          ],
        ),
      ),
    );
  }
}
