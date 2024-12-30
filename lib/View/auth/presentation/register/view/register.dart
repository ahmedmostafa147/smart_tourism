import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../injection_container.dart';
import '../../../domain/repo/auth_repo.dart';
import '../cubit/register_cubit.dart';
import '../widgets/reqister_bloc_consumer_body.dart';

class RegisterView extends StatelessWidget {
  RegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(sl.get<AuthRepo>()),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Register"),
        ),
        body: ReqisterBlocConsumerBody(),
      ),
    );
  }
}
