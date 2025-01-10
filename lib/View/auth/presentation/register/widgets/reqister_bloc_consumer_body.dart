import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../../../widget/failure_snack_bar.dart';
import '../../../../../widget/success_snack_bar.dart';
import '../cubit/register_cubit.dart';
import 'register_body.dart';

class ReqisterBlocConsumerBody extends StatelessWidget {
  const ReqisterBlocConsumerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            FailureSnackBar(
              context: context,
              title: "Failure",
              message: state.message,
            ),
          );
        }
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SuccessSnackBar(
              context: context,
              title: "Success",
              message: "Register Successfully",
            ),
          );
          context.push('/login');
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is RegisterLoading ? true : false,
          child: RegisterViewBody(),
        );
      },
    );
  }
}
