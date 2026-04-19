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
  late MessageCubit _messageCubit;
  late bool _isOnline;

  @override
  void initState() {
    super.initState();
    _isOnline = widget.user.isOnline;
    _messageCubit = context.read<MessageCubit>();
    _messageCubit.getChatHistory(widget.user.id);
    _messageCubit.inActiveChatWith(otherUserId: widget.user.id);
    _messageCubit.markChatAsRead(otherUserId: widget.user.id);
  }

  @override
  void dispose() {
    _messageCubit.leaveActiveChat(otherUserId: widget.user.id);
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
            ProfileImageWidget(
              imagePath: widget.user.profileImage,
              radius: 20,
              isDeleted: widget.user.isDeleted,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.user.userName,
                    style: AppTextStyles.chatName,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Text(
                    _isOnline ? "Online" : "Offline",
                    style: AppTextStyles.chatMessageTime.copyWith(
                      color: _isOnline ? Colors.greenAccent : Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == "ShowProfile") {
              } else if (value == "Report") {}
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
            BlocConsumer<MessageCubit, MessageState>(
              listener: (context, state) {
                if (state is GlobalUserStatusChanged) {
                  if (state.userId == widget.user.id) {
                    setState(() {
                      _isOnline = state.isOnline;
                    });
                  }
                }
                if (state is MessageSentFailed) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Failed to send message"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              buildWhen: (previous, current) =>
                  current is HistoryLoaded ||
                  current is MessageFailure ||
                  current is MessageLoading,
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
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            ),
            if (widget.user.isDeleted)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.error.withOpacity(0.3)),
                ),
                child: Text(
                  "This user has been deleted. You can only view the chat history.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.chatUserSubtitle.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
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
