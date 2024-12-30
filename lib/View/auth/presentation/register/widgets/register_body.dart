import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../auth_widgets/custom_button_auth.dart';
import '../../auth_widgets/custom_logo_auth.dart';
import '../../auth_widgets/text_form_field.dart';
import '../cubit/register_cubit.dart';
import 'login_redirect.dart';

class RegisterViewBody extends StatefulWidget {
  RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  late String email, password, name;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        autovalidateMode: autovalidateMode,
        child: ListView(
          children: [
            AuthHeader(
              title: "REGISTER",
              subtitle: "Register To Continue Using Smart Tourism",
              greetingMessage: "Welcome To Smart Tourism",
            ),
            SizedBox(height: 20.h),
            Column(children: [
              CustomTextFormField(
                onSaved: (value) {
                  name = value!;
                },
                isPassword: false,
                hintText: "Enter Your Name",
                labelText: "Name",
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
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
                    return "Email is required";
                  } else if (!RegExp(
                          r"^[a-zA-Z0-9.+_-]+@[a-zA-Z0-9._-]+\.[a-zA-Z]+$")
                      .hasMatch(value)) {
                    return "Enter a valid email address";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              CustomTextFormField(
                onSaved: (value) {
                  password = value!;
                },
                keyboardType: TextInputType.visiblePassword,
                hintText: "Enter Your Password",
                labelText: "Password",
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your password";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.h),
              CustomButtonAuth(
                title: "Register",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    context
                        .read<RegisterCubit>()
                        .registerWithEmailAndPassword(email, password, name);
                    print("Register");
                  } else {
                    setState(() {
                      autovalidateMode = AutovalidateMode.always;
                    });
                  }
                },
              ),
              LoginRedirect()
            ]),
          ],
        ),
      ),
    );
  }
}
