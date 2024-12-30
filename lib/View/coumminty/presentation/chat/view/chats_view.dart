// lib/View/community/presentation/screens/chats_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/View/coumminty/presentation/chat/cubit/chats_cubit.dart';
import 'package:smart_tourism/injection_container.dart';

import '../widgets/chats_bloc_consumer_body.dart';

class ChatsView extends StatelessWidget {
  const ChatsView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ChatsCubit>(),
      child: ChatsBlocConsumerBody(),
    );
  }
}
