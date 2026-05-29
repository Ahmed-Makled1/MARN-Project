import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/chat/presentation/ui/widgets/message_bubble.dart';
import 'package:MARN/features/chatboot/presentation/state_management/cubit/assistant_cubit.dart';
import 'package:MARN/features/chatboot/presentation/ui/widgets/assistant_input_widget.dart';
import 'package:MARN/features/chatboot/presentation/ui/widgets/chat_history_drawer.dart';
import 'package:MARN/features/chatboot/presentation/ui/widgets/typing_indicator.dart';
import 'package:MARN/features/chatboot/presentation/ui/widgets/welcome_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

class ChatBootScreen extends StatefulWidget {
  const ChatBootScreen({super.key});

  @override
  State<ChatBootScreen> createState() => _ChatBootScreenState();
}

class _ChatBootScreenState extends State<ChatBootScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.transparent,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      endDrawer: ChatHistoryDrawer(scaffoldKey: _scaffoldKey),
      body: SafeArea(
        child: BlocConsumer<AssistantCubit, AssistantState>(
          listener: (context, state) {
            if (state is AssistantError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            final messages = context.read<AssistantCubit>().messages;
            final isChatLoading = state is AssistantLoading && messages.isEmpty;

            return Column(
              children: [
                Expanded(
                  child: isChatLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        )
                      : messages.isEmpty
                          ? SingleChildScrollView(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 24,
                              ),
                              child: Column(
                                children: [
                                  WelcomeSection(
                                    onSuggestionSelected: (text) {
                                      context.read<AssistantCubit>().sendMessage(text);
                                    },
                                  ),
                                  const SizedBox(height: 48),
                                  _buildBotMessage(
                                    LocaleKeys.chatbotMessagesWelcomeGreeting.tr(),
                                    DateFormat('hh:mm a').format(DateTime.now()),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              controller: _scrollController,
                              reverse: true,
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 24,
                              ),
                              itemCount: messages.length,
                              itemBuilder: (context, index) {
                                final message = messages[messages.length - 1 - index];

                                if (message.pending) {
                                  return _buildTypingBubble();
                                }

                                return MessageBubble(
                                  message: ChatMessageEntity(
                                    id: message.messageId ?? UniqueKey().toString(),
                                    senderId: message.role == 'user' ? 'user' : 'assistant',
                                    senderName: message.role == 'user' ? 'Me' : 'Assistant',
                                    receiverId: message.role == 'user' ? 'assistant' : 'user',
                                    receiverName: message.role == 'user' ? 'Assistant' : 'Me',
                                    content: message.content,
                                    sentAt: DateFormat('hh:mm a').format(message.createdAt),
                                    isRead: true,
                                  ),
                                  otherUserId: 'assistant',
                                );
                              },
                            ),
                ),
                AssistantInputWidget(
                  scrollController: _scrollController,
                  onSend: (text) {
                    if (text.trim().isNotEmpty) {
                      context.read<AssistantCubit>().sendMessage(text.trim());
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.history_rounded, color: AppColors.textPrimary),
          onPressed: () {
            _scaffoldKey.currentState?.openEndDrawer();
          },
        ),
      ],
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.smart_toy,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.chatbotStatusBotName.tr(),
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                LocaleKeys.chatbotStatusAlwaysHere.tr(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBotMessage(String text, String time) {
    return MessageBubble(
      message: ChatMessageEntity(
        id: '1',
        senderId: 'assistant',
        senderName: LocaleKeys.chatbotStatusBotName.tr(),
        receiverId: 'user',
        receiverName: 'User',
        content: text,
        sentAt: time,
        isRead: true,
      ),
      otherUserId: 'assistant',
    );
  }

  Widget _buildTypingBubble() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: const BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(0),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: const TypingIndicator(),
        ),
      ),
    );
  }
}
