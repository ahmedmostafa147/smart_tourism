import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../injection_container.dart';
import '../../../domain/repo/auth_repo.dart';
import '../cubit/login_cubit.dart';
import '../widgets/login_bloc_consumer_body.dart';

class LoginView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(
        sl.get<AuthRepo>(),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Login"),
        ),
        body: LoginBlocConsumerBody(),
      ),
    );
  }
}
