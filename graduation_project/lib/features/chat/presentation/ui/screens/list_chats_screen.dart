import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/chat_user_card.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/chat_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListChatsScreen extends StatefulWidget {
  const ListChatsScreen({super.key});
  @override
  State<ListChatsScreen> createState() => _ListChatsScreenState();
}

class _ListChatsScreenState extends State<ListChatsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatCubit>().getUsers();
    context.read<MessageCubit>().connect().then((_) {
      context.read<MessageCubit>().listenToMessages();
    });
  }

  @override
  Widget build(BuildContext context) {
    late List<ChatUserEntity> recentChats;
    late List<ChatUserEntity> otherUsers;
    final TextEditingController searchController = TextEditingController();
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: BlocListener<MessageCubit, MessageState>(
          listener: (context, state) {
            if (state is GlobalMessageReceived ||
                state is GlobalUserStatusChanged) {
              context.read<ChatCubit>().getUsers(silent: true);
            }
          },
          child: BlocConsumer<ChatCubit, ChatState>(
            listener: (context, state) {
              recentChats = [];
              otherUsers = [];
              if (state is ChatFailure) {
                buildSnackBar(
                  context,
                  isError: true,
                  message: state.errorMessage,
                );
              }
              if (state is SearchLoaded) {
                for (var user in state.users) {
                  if (user.lastMessage != null) {
                    recentChats.add(user);
                  } else {
                    otherUsers.add(user);
                  }
                }
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SearchWidget(
                    hintText: "Search Users",
                    controller: searchController,
                    onPressed: (value) {
                      context.read<ChatCubit>().searchUsers(query: value);
                    },
                    onPressedClose: () {
                      context.read<ChatCubit>().getUsers();
                    },
                  ),
                  if (state is ChatLoading) buildLoading(),
                  if (state is GetUsersLoaded) ...[
                    Expanded(
                      child: state.users.isEmpty
                          ? Center(child: Text("No chats yet"))
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.users.length,
                              itemBuilder: (context, index) {
                                return ChatUserCard(user: state.users[index]);
                              },
                            ),
                    ),
                  ],
                  if (state is SearchLoaded) ...[
                    Expanded(
                      child: ListView(
                        children: [
                          CustomDivider(text: "Recent Chats"),
                          if (recentChats.isEmpty)
                            Center(child: Text("No recent chats"))
                          else
                            ...recentChats.map(
                              (user) => ChatUserCard(user: user),
                            ),
                          CustomDivider(text: "Other Users"),
                          if (otherUsers.isEmpty)
                            Center(child: Text("No other users"))
                          else
                            ...otherUsers.map(
                                (user) => ChatUserCard(user: user)),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
