import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:smart_tourism/core/theme/app_colors.dart';
import 'package:smart_tourism/widget/loading_widget.dart';

import '../../../../../widget/failure_snack_bar.dart';
import '../../../../../widget/success_snack_bar.dart';
import '../cubit/login_cubit.dart';
import 'login_view_body.dart';

class LoginBlocConsumerBody extends StatelessWidget {
  const LoginBlocConsumerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            FailureSnackBar(
              context: context,
              title: "Failure",
              message: state.message,
            ),
          );
        }
        if (state is LoginSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SuccessSnackBar(
              context: context,
              title: "Success",
              message: "Login Successfully",
            ),
          );
          context.push('/bottomNavBar');
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          opacity: 0,
          progressIndicator: LoadingWidget(
            message: "loading...",
          ),
          inAsyncCall: state is LoginLoading ? true : false,
          child: LoginViewBody(),
        );
      },
    );
  }
}
