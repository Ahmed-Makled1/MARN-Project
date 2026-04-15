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
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 8),
      leading: const CircleAvatar(
        radius: 25,
        backgroundColor: AppColors.primarySoft,
        child: Icon(Icons.person, color: AppColors.primary),
      ),
      title: Text(user.userName, style: AppTextStyles.chatUserName),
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
          Text("10:00 AM", style: AppTextStyles.chatMessageTime),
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
          extra: ChatUserArguments(userName: user.userName),
        );
      },
    );
  }
}
