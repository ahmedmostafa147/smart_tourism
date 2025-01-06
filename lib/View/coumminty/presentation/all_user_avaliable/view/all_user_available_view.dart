import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/View/coumminty/presentation/chat/cubit/chats_cubit.dart';
import 'package:smart_tourism/injection_container.dart';
import 'package:smart_tourism/View/auth/domain/entites/auth_user_entites.dart';

class AllUserAvailableView extends StatelessWidget {
  const AllUserAvailableView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ChatCubit>()..loadUsersWithoutChat(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "All Users Available",
          ),
        ),
        body: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            if (state is UsersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UsersError) {
              return Center(
                child: Text(
                  "Error: ${state.errorMessage}",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                  ),
                ),
              );
            } else if (state is UsersLoaded) {
              final users = state.users;
              if (users.isEmpty) {
                return const Center(
                  child: Text(
                    "No users available",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                );
              }
              return ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final AuthUserEntites user = users[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(user.name[0].toUpperCase()),
                    ),
                    title: Text(user.name),
                    subtitle: Text(user.email),
                    onTap: () {
                      context.push('/messagesView', extra: user);
                    },
                  );
                },
              );
            } else {
              return const Center(child: Text("No users found."));
            }
          },
        ),
      ),
    );
  }
}
