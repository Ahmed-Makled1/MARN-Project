import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessageEntity message;
  final String otherUserId;

  const MessageBubble({
    super.key,
    required this.message,
    required this.otherUserId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) => current is ProfileLoaded,
      builder: (context, state) {
        String myId = "";
        if (state is ProfileLoaded) {
          myId = state.profileEntity.id;
        }

        final bool isMe =
            message.senderId.trim().toLowerCase() == myId.trim().toLowerCase() ||
                message.senderId == "me";

        return Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : AppColors.primaryContainer,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: isMe
                      ? const Radius.circular(16)
                      : const Radius.circular(0),
                  bottomRight: isMe
                      ? const Radius.circular(0)
                      : const Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: isMe
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    message.content,
                    style: isMe
                        ? AppTextStyles.chatMessageMe
                        : AppTextStyles.chatMessageOther,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.sentAt.toString(),
                        style: isMe
                            ? AppTextStyles.chatTimeMe
                            : AppTextStyles.chatTimeOther,
                      ),
                      const SizedBox(width: 4),
                      if (isMe) ...[
                        // if (message.status == MessageStatus.success) ...[
                        //   Text("✓", style: AppTextStyles.chatTimeMe),
                        // ] else if (message.status == MessageStatus.failed) ...[
                        //   Text("X", style: AppTextStyles.chatTimeMe),
                        // ] else ...[
                        //   Icon(
                        //     Icons.access_time,
                        //     size: 15,
                        //     color: AppColors.pending,
                        //   ),
                        // ],
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
