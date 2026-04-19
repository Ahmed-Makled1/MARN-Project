part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatLoading extends ChatState {}

final class SearchLoaded extends ChatState {
  final List<ChatUserEntity> users;
  SearchLoaded({required this.users});
}

final class GetUsersLoaded extends ChatState {
  final List<ChatUserEntity> users;
  GetUsersLoaded({required this.users});
}

final class ChatFailure extends ChatState {
  final String errorMessage;
  ChatFailure({required this.errorMessage});
}
