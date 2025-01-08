import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/View/coumminty/domain/repo/comunity_repo.dart';
import 'package:smart_tourism/View/coumminty/presentation/chat/cubit/chats_cubit.dart';
import 'package:smart_tourism/View/coumminty/presentation/widgets/chat_tile.dart';
import 'package:smart_tourism/core/services/firebase_auth_service.dart';
import 'package:smart_tourism/injection_container.dart';

class ChatsView extends StatelessWidget {
  const ChatsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit(
        sl<CommunityRepository>(),
        sl<FirebaseAuthService>(),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Chats"),
        ),
        body: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            if (state is ChatInitial) {
              final cachedUsers = context.read<ChatCubit>().cachedChatUsers;
              if (cachedUsers.isNotEmpty) {
                return ListView.builder(
                  itemCount: cachedUsers.length,
                  itemBuilder: (context, index) {
                    final user = cachedUsers[index];
                    return ChatTile(
                      user: user,
                      onTap: () {
                        context.push('/messagesView', extra: user);
                      },
                    );
                  },
                );
              } else {
                return const Center(child: Text("Start a conversation!"));
              }
            } else if (state is ChatUsersLoaded) {
              final chatUsers = state.users;
              if (chatUsers.isEmpty) {
                return const Center(child: Text("No chats available."));
              }

              return ListView.builder(
                itemCount: chatUsers.length,
                itemBuilder: (context, index) {
                  final user = chatUsers[index];
                  return ChatTile(
                    user: user,
                    onTap: () {
                      context.push('/messagesView', extra: user);
                    },
                  );
                },
              );
            } else if (state is ChatUsersError) {
              return Center(child: Text(state.errorMessage));
            } else {
              return const Center(child: Text("No chats available."));
            }
          },
        ),
      ),
    );
  }
}
