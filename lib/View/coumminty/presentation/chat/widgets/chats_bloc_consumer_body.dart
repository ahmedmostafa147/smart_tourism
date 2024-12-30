// lib/View/community/presentation/widgets/chats_bloc_consumer_body.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../cubit/chats_cubit.dart';
import 'chats_view_body.dart';

class ChatsBlocConsumerBody extends StatelessWidget {
  const ChatsBlocConsumerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatsCubit, ChatsState>(
      listener: (context, state) {
        if (state is ChatsSuccess) {
          
        }
        if (state is ChatsFailure) {
          log("Chat creation failed: ${state.message}");
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is ChatsLoading ? true : false,
          child: ChatsViewBody(),
        );
      },
    );
  }
}
