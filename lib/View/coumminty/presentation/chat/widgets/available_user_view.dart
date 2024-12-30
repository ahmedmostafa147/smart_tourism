import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/chats_cubit.dart';
import '../../../../../injection_container.dart';

class AvailableUsersView extends StatelessWidget {
  const AvailableUsersView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // الحصول على ID المستخدم الحالي باستخدام GetIt
    final currentUserId = sl<FirebaseAuth>().currentUser?.uid;
    if (currentUserId == null) {
      return Center(child: Text("User not authenticated"));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Users"),
      ),
      body: BlocProvider(
        create: (context) =>
            sl<ChatsCubit>(), // استخدام GetIt للحصول على ChatsCubit
        child: BlocBuilder<ChatsCubit, ChatsState>(
          builder: (context, state) {
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
