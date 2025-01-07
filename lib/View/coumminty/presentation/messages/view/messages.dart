import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';
import 'package:smart_tourism/View/coumminty/presentation/messages/cubit/messages_cubit.dart';
import 'package:smart_tourism/View/coumminty/presentation/widgets/chat_bubble.dart';
import 'package:smart_tourism/core/services/firebase_auth_service.dart';
import 'package:smart_tourism/injection_container.dart';

class MessagesView extends StatelessWidget {
  final AuthUserEntites user;

  const MessagesView({
    Key? key,
    required this.user,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final messageController = TextEditingController();
    final currentUserId = sl<FirebaseAuthService>().getCurrentUser()!.uid;

    return BlocProvider(
      create: (context) => sl<MessagesCubit>(
        param1: user.uId,
      )..loadMessages(),
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage:
                    user.imageUrl != null ? NetworkImage(user.imageUrl!) : null,
                child: user.imageUrl == null
                    ? Text(user.name[0].toUpperCase())
                    : null,
              ),
              const SizedBox(width: 10),
              Text(user.name),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocConsumer<MessagesCubit, MessagesState>(
                listener: (context, state) {
                  if (state is MessagesLoaded) {
                    context.read<MessagesCubit>().markMessagesAsRead();
                  }
                },
                builder: (context, state) {
                  if (state is MessagesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is MessagesLoaded) {
                    final messages = state.messages;
                    if (messages.isEmpty) {
                      return const Center(
                        child: Text("No messages yet."),
                      );
                    }
                    return ListView.builder(
                      reverse: true,
                      controller:
                          context.read<MessagesCubit>().scrollController,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[index];
                        final isMe = message.senderId == currentUserId;
                        return ChatBubble(
                          message: message,
                          isMe: isMe,
                        );
                      },
                    );
                  } else if (state is MessagesError) {
                    return Center(
                      child: Text(
                        "Error: ${state.errorMessage}",
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  } else {
                    return const Center(child: Text("No messages available."));
                  }
                },
              ),
            ),
            const SizedBox(height: 10),
            BlocBuilder<MessagesCubit, MessagesState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: messageController,
                          decoration: InputDecoration(
                            hintText: "Type a message...",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          final messageContent = messageController.text;
                          if (messageContent.isNotEmpty) {
                            context.read<MessagesCubit>().sendMessage(
                                  content: messageContent,
                                  receiverId: user.uId,
                                );
                            messageController.clear();
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
