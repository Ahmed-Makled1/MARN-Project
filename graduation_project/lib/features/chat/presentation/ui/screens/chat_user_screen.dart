import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/message_bubble.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/send_message_widget.dart';
import 'package:flutter/material.dart';

class ChatUserScreen extends StatefulWidget {
  final ChatUserEntity user;
  const ChatUserScreen({super.key, required this.user});
  @override
  State<ChatUserScreen> createState() => _ChatUserScreenState();
}

class _ChatUserScreenState extends State<ChatUserScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Row(
          children: [
            ProfileImageWidget(imagePath: widget.user.profileImage, radius: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                widget.user.userName,
                style: AppTextStyles.chatName,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == "ShowProfile") {
                print("Show Profile");
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "ShowProfile", child: Text("Show Profile")),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                reverse: true,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(8),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return MessageBubble(message: "message", isMe: true);
                },
              ),
            ),
            SendMessageWidget(scrollController: _scrollController),
          ],
        ),
      ),
    );
  }
}
