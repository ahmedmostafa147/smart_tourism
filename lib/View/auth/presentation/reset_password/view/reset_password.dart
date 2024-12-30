// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../AuthWidget/custom_button_auth.dart';
// import '../../AuthWidget/text_form_field.dart';

// class ResetPasswordView extends StatelessWidget {
//   ResetPasswordView({Key? key}) : super(key: key);

//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => AuthCubit(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Reset Password'),
//         ),
//         body: SafeArea(
//           child: BlocListener<AuthCubit, AuthState>(
//             listener: (context, state) {
//               if (state is AuthError) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(state.message)),
//                 );
//               } else if (state is AuthSuccess) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Password reset email sent!")),
//                 );
//               }
//             },
//             child: Form(
//               key: _formKey,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: ListView(
//                   children: [
//                     CustomTextForm(
//                       hintText: "Email",
//                       labelText: "Email",
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Please enter your email";
//                         }
//                         return null;
//                       },
//                       onChanged: (value) =>
//                           context.read<AuthCubit>().emailChanged(value),
//                     ),
//                     SizedBox(height: 20.0.h),
//                     CustomButtonAuth(
//                       title: "Reset Password",
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           context.read<AuthCubit>().resetPassword();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
