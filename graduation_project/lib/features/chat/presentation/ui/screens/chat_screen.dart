import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/chat/domain/entities/chat_user_entity.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/message_bubble.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/send_message_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatefulWidget {
  final ChatUserEntity user;
  const ChatScreen({super.key, required this.user});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    context.read<MessageCubit>().getChatHistory(widget.user.id);
    super.initState();
  }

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
              } else if (value == "Report") {
                print("Report");
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "ShowProfile", child: Text("Show Profile")),
              PopupMenuItem(value: "Report", child: Text("Report")),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            BlocBuilder<MessageCubit, MessageState>(
              builder: (context, state) {
                if (state is HistoryLoaded) {
                  return Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      reverse: true,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(8),
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        return MessageBubble(
                          otherUserId: widget.user.id,
                          message: state.messages[index],
                        );
                      },
                    ),
                  );
                } else if (state is MessageFailure) {
                  return Expanded(
                    child: Center(child: Text(state.errorMessage)),
                  );
                } else {
                  return Expanded(
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
            SendMessageWidget(
              scrollController: _scrollController,
              receiverId: widget.user.id,
            ),
          ],
        ),
      ),
    );
  }
}
