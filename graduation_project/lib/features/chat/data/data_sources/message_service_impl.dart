import 'dart:async';

import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/core/utilities/api_keys.dart';
import 'package:MARN/features/chat/data/data_sources/message_service.dart';
import 'package:MARN/features/chat/data/models/chat_message_model.dart';
import 'package:MARN/features/chat/presentation/state_management/cubit/message_cubit.dart';
import 'package:signalr_netcore/signalr_client.dart';

class MessageServiceImpl implements MessageService {
  final ApiService apiService;
  MessageServiceImpl({required this.apiService});
  late HubConnection _connection;

  final _controller = StreamController<ChatMessageModel>.broadcast();
  @override
  Stream<ChatMessageModel> get stream => _controller.stream;

  // ================= CONNECT =================
  @override
  Future<void> connect() async {
    try {
      _connection = HubConnectionBuilder()
          .withUrl(
            ApiKeys.signalrUrl,
            options: HttpConnectionOptions(
              accessTokenFactory: () async {
                final token = await SharedPreferencesHelper.getString(
                  LocalStorageVariables.token,
                );
                if (token == null || token.isEmpty) {
                  throw Failure(errorMessage: "Unauthorized user");
                }
                return token;
              },
            ),
          )
          .withAutomaticReconnect()
          .build();

      if (_connection.state != HubConnectionState.Connected) {
        await _connection.start();
      }
    } on Failure {
      rethrow;
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  // ================= API CALLS =================
  @override
  Future<List<ChatMessageModel>> getChatHistory(String otherUserId) {
    return handleRequest(() async {
      var response = await apiService.get(
        endPoint: "${ApiEndPoints.chatHistory}/$otherUserId",
      );
      if (response.statusCode == 200) {
        List<ChatMessageModel> messages =
            (response.data["data"] as List<dynamic>)
                .map(
                  (e) => ChatMessageModel.fromJson(
                    e,
                    status: MessageSentSuccess(),
                  ),
                )
                .toList();
        return messages.reversed.toList();
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  // ================= SEND =================
  @override
  Future<void> sendMessage({
    required String receiverId,
    required String content,
  }) async {
    try {
      await _connection.invoke("SendMessage", args: [receiverId, content]);
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<void> markChatAsRead({required String otherUserId}) async {
    try {
      await _connection.invoke("MarkChatAsRead", args: [otherUserId]);
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<void> inActiveChatWith({required String otherUserId}) async {
    try {
      await _connection.invoke("InActiveChatWith", args: [otherUserId]);
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  @override
  Future<void> leaveActiveChat({required String otherUserId}) async {
    try {
      await _connection.invoke("LeaveActiveChat", args: [otherUserId]);
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  // // ================= LISTENERS =================

  @override
  void onReceiveMessage() {
    try {
      _connection.on("ReceiveMessage", (data) {
        if (data != null && data.isNotEmpty) {
          final message = ChatMessageModel.fromJson(
            data[0] as Map<String, dynamic>,
            status: MessageSentSuccess(),
          );
          _controller.add(message);
        }
      });
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  @override
  void onSendMessage() {
    try {
      _connection.on("SendMessage", (data) {
        if (data != null && data.isNotEmpty) {
          final message = ChatMessageModel.fromJson(
            data[0] as Map<String, dynamic>,
            status: MessageSentSuccess(),
          );
          _controller.add(message);
        }
      });
    } catch (e) {
      throw Failure(errorMessage: e.toString());
    }
  }

  @override
  void onUserOnline(void Function(String userId) callback) {
    _connection.on("UserOnline", (data) {
      if (data != null && data.isNotEmpty) {
        callback(data[0].toString());
      }
    });
  }

  @override
  void onUserOffline(void Function(String userId) callback) {
    _connection.on("UserOffline", (data) {
      if (data != null && data.isNotEmpty) {
        callback(data[0].toString());
      }
    });
  }
}
