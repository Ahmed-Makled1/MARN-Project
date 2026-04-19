import 'package:MARN/features/chat/domain/entities/chat_message_entity.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:intl/intl.dart';

class ChatMessageModel extends ChatMessageEntity {
  ChatMessageModel({
    required super.id,
    required super.senderId,
    required super.senderName,
    required super.receiverId,
    required super.receiverName,
    required super.content,
    required super.sentAt,
    required super.isRead,
    required super.status,
  });

  factory ChatMessageModel.fromJson({
    required Map<String, dynamic> json,
    MessageState? status,
  }) {
    return ChatMessageModel(
      id: json['id'],
      senderId: json['senderId'],
      senderName: json['senderName'],
      receiverId: json['receiverId'],
      receiverName: json['receiverName'],
      content: json['content'],
      sentAt: DateFormat(
        'hh:mm a',
      ).format(DateTime.parse(json['sentAt']).toLocal()),
      isRead: json['isRead'],
      status: status ?? MessageLoading(),
    );
  }
}
