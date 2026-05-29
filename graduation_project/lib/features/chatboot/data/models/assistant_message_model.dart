import 'package:MARN/features/chatboot/domain/entities/assistant_message_entity.dart';

class AssistantMessageModel extends AssistantMessageEntity {
  const AssistantMessageModel({
    super.messageId,
    super.sessionId,
    required super.role,
    required super.content,
    required super.createdAt,
  });

  factory AssistantMessageModel.fromJson(Map<String, dynamic> json) {
    return AssistantMessageModel(
      messageId: json['messageId'],
      sessionId: json['sessionId'],
      role: json['role'] ?? 'assistant',
      content: json['content'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}
