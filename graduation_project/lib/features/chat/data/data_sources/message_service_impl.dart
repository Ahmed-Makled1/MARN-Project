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

  // @override
  // void onReceiveMessage(Function(dynamic message) callback) {
  //   _connection.on("ReceiveMessage", (arguments) {
  //     final data = arguments?[0] as Map<String, dynamic>;
  //     final message = ChatMessageModel.fromJson(data);
  //     callback(message);
  //   });
  // }

  // @override
  // void onSendMessage(Function(dynamic message) callback) {
  //   _connection.on("SendMessage", (arguments) {
  //     final data = arguments?[0] as Map<String, dynamic>;
  //     final message = ChatMessageModel.fromJson(data);
  //     callback(message);
  //   });
  // }

  // @override
  // void onUserOnline(Function(String userId) callback) {
  //   // _connection.on("UserOnline", (arguments) {
  //   //   callback(arguments?[0]);
  //   // });
  // }

  // @override
  // void onUserOffline(Function(String userId) callback) {
  //   // _connection.on("UserOffline", (arguments) {
  //   //   callback(arguments?[0]);
  //   // });
  // }

  // api calls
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
}
