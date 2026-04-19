import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_keys.dart';
import 'package:MARN/features/chat/data/data_sources/signalr_service.dart';
import 'package:signalr_netcore/signalr_client.dart';

class SignalRServiceImpl implements SignalRService {
  late HubConnection _connection;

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

  // @override
  // Future<void> markChatAsRead({required String senderId}) async {
  //   await _connection.invoke("MarkChatAsRead", args: [senderId]);
  // }

  // @override
  // Future<void> inActiveChatWith({required String senderId}) async {
  //   await _connection.invoke("InActiveChatWith", args: [senderId]);
  // }

  // @override
  // Future<void> leaveActiveChat({required String senderId}) async {
  //   await _connection.invoke("LeaveActiveChat", args: [senderId]);
  // }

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
}
