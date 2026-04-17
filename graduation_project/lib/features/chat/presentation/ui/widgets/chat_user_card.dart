import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatUserCard extends StatelessWidget {
  final ChatUserEntity user;
  const ChatUserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    if (user.lastMessage != null) {
      final time = DateTime.parse(user.lastMessage!.sentAt);
      return _UserListTile(user: user, time: time);
    } else {
      return _UserListTile(user: user);
    }
  }
}

class _UserListTile extends StatelessWidget {
  const _UserListTile({required this.user, this.time});
  final ChatUserEntity user;
  final DateTime? time;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 8),
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: AppColors.primarySoft,
        child: user.profileImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(user.profileImage!),
              )
            : const Icon(Icons.person, color: AppColors.primary),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(user.userName, style: AppTextStyles.chatUserName),
          if (time != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0, left: 4),
              child: Text(
                "${time!.hour}:${time!.minute}",
                style: AppTextStyles.chatMessageTime,
              ),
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
            Spacer(),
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
      onTap: () {
        context.push(
          AppRoutes.chatUserScreen,
          extra: ChatUserArguments(user: user),
        );
      },
    );
  }
}
