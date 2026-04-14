import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/chat_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersListScreen extends StatelessWidget {
  const UsersListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: BlocProvider(
          create: (context) => getIt<ChatCubit>(),
          child: BlocConsumer<ChatCubit, ChatState>(
            listener: (context, state) {
              if (state is ChatSearchSuccess) {}
            },
            builder: (context, state) {
              return Column(
                children: [
                  SearchWidget(
                    hintText: "Search Users",
                    controller: searchController,
                    onPressed: () {
                      context.read<ChatCubit>().searchUsers(
                        searchController.text,
                      );
                    },
                  ),
                  if (state is ChatSearchLoading) ...[
                    const Center(child: CircularProgressIndicator()),
                  ] else if (state is ChatSearchFailure) ...[
                    Center(child: Text(state.failure.errMessage)),
                  ] else if (state is ChatSearchSuccess) ...[
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.users.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            contentPadding: const EdgeInsets.only(left: 8),
                            leading: const CircleAvatar(
                              radius: 25,
                              backgroundColor: AppColors.primarySoft,
                              child: Icon(
                                Icons.person,
                                color: AppColors.primary,
                              ),
                            ),
                            title: Text(
                              state.users[index].userName,
                              style: AppTextStyles.chatUserName,
                            ),
                            subtitle: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "Last message here you are welcome in MARN...",
                                    style: AppTextStyles.chatUserSubtitle,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ),
                                Text(
                                  "10:00 AM",
                                  style: AppTextStyles.chatMessageTime,
                                ),
                              ],
                            ),
                            horizontalTitleGap: 10,
                            trailing: IconButton(
                              icon: const Icon(Icons.notifications_active),
                              onPressed: () {},
                            ),
                            onTap: () {
                              context.push(
                                AppRoutes.chatUserScreen,
                                extra: ChatUserArguments(
                                  userName: state.users[index].userName,
                                ),
                              );
                            },
                          );
                        },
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
