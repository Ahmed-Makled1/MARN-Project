import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/chat_user_card.dart';
import 'package:flutter/material.dart';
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
              if (state is ChatSearchFailure) {
                buildSnackBar(
                  context,
                  isError: true,
                  message: state.failure.errMessage,
                );
              }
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
                  if (state is ChatSearchLoading) buildLoading(),
                  if (state is ChatSearchSuccess) ...[
                    Expanded(
                      child: state.users.isEmpty
                          ? const Center(child: Text("No users found"))
                          : ListView.builder(
                              itemCount: state.users.length,
                              itemBuilder: (context, index) {
                                return ChatUserCard(user: state.users[index]);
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
