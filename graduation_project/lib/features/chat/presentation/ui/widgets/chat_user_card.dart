import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChatUserCard extends StatelessWidget {
  final ChatUserEntity user;
  const ChatUserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    if (user.lastMessage != null) {
      final time = user.lastMessage!.sentAt;
      return _UserListTile(user: user, time: time);
    } else {
      return _UserListTile(user: user);
    }
  }
}

class _UserListTile extends StatelessWidget {
  const _UserListTile({required this.user, this.time});
  final ChatUserEntity user;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 8),
      leading: Stack(
        children: [
          ProfileImageWidget(
            imagePath: user.profileImage,
            isDeleted: user.isDeleted,
          ),
          if (!user.isDeleted)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: user.isOnline ? AppColors.success : AppColors.gray,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              user.userName,
              style: AppTextStyles.chatUserName,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          if (time != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0, left: 4),
              child: Text(time!, style: AppTextStyles.chatMessageTime),
            ),
        ],
      ),
      subtitle: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (user.lastMessage != null) ...[
            if (user.lastMessage!.isMine) ...[
              Text("You : ", style: AppTextStyles.chatUserSubtitle),
            ],
            Expanded(
              child: Text(
                user.lastMessage!.content,
                style: AppTextStyles.chatUserSubtitle,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ],
          if (user.unreadCount > 0) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              margin: const EdgeInsets.only(right: 8.0),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                user.unreadCount.toString(),
                style: AppTextStyles.chatMessageTime,
              ),
            ),
          ],
        ],
      ),
      horizontalTitleGap: 10,
      onTap: () async {
        context.read<MessageCubit>().inActiveChatWith(otherUserId: user.id);
        context.read<MessageCubit>().markChatAsRead(otherUserId: user.id);
        context
            .push(AppRoutes.chatScreen, extra: ChatScreenArguments(user: user))
            .then((value) {
              context.read<MessageCubit>().leaveActiveChat(
                otherUserId: user.id,
              );
            });
      },
    );
  }
}
