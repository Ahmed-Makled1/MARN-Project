import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/chat_user_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListChatsScreen extends StatefulWidget {
  const ListChatsScreen({super.key});
  @override
  State<ListChatsScreen> createState() => _ListChatsScreenState();
}

class _ListChatsScreenState extends State<ListChatsScreen> {
  List<ChatUserEntity> users = [];
  @override
  void initState() {
    super.initState();
    context.read<MessageCubit>().getUsers();
    context.read<MessageCubit>().connect();
    context.read<MessageCubit>().listenToNewMessages();
  }

  @override
  void dispose() {
    context.read<MessageCubit>().close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: BlocConsumer<MessageCubit, MessageState>(
          listener: (context, state) {
            if (state is ChatFailure) {
              buildSnackBar(
                context,
                isError: true,
                message: state.errorMessage,
              );
            }
            if (state is ListenToMessages) {
              final newMessage = state.message;
              final index = users.indexWhere(
                (u) => u.id.toLowerCase() == newMessage.senderId.toLowerCase(),
              );
              if (index != -1) {
                final user = users[index];
                user.lastMessage?.content = newMessage.content;
                user.lastMessage?.sentAt = newMessage.sentAt;
                user.lastMessage?.isMine = newMessage.senderId != user.id;
                user.unreadCount = user.unreadCount + 1;
              }
            }
            if (state is GetUsersLoaded) {
              users = state.users;
            }
          },
          buildWhen: (previous, current) {
            return current is ChatLoading ||
                current is GetUsersLoaded ||
                current is SearchLoaded ||
                current is ListenToMessages;
          },
          builder: (context, state) {
            return Column(
              children: [
                SearchWidget(
                  hintText: "Search Users",
                  controller: searchController,
                  onPressed: (value) {
                    context.read<MessageCubit>().searchUsers(query: value);
                  },
                  onPressedClose: () {
                    context.read<MessageCubit>().getUsers();
                  },
                ),
                if (state is ChatLoading)
                  Expanded(child: Center(child: buildLoading())),
                if (state is GetUsersLoaded)
                  Expanded(
                    child: users.isEmpty
                        ? const Center(child: Text("No chats yet"))
                        : ListView.builder(
                            itemCount: users.length,
                            itemBuilder: (context, index) {
                              return ChatUserCard(user: users[index]);
                            },
                          ),
                  ),
                if (state is SearchLoaded)
                  Expanded(child: _buildSearchResults(state.users)),
                if (state is ListenToMessages)
                  Expanded(
                    child: ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        return ChatUserCard(user: users[index]);
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchResults(List<ChatUserEntity> users) {
    final recentChats = users.where((u) => u.lastMessage != null).toList();
    final otherUsers = users.where((u) => u.lastMessage == null).toList();

    return ListView(
      children: [
        const CustomDivider(text: "Recent Chats"),
        if (recentChats.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("No recent chats"),
            ),
          )
        else
          ...recentChats.map((user) => ChatUserCard(user: user)),
        const CustomDivider(text: "Other Users"),
        if (otherUsers.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("No other users"),
            ),
          )
        else
          ...otherUsers.map((user) => ChatUserCard(user: user)),
      ],
    );
  }
}
