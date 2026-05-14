part of 'booking_cubit.dart';

@immutable
sealed class BookingState {}

final class BookingInitial extends BookingState {}

final class CreateBookingLoading extends BookingState {}

final class CreateBookingSuccess extends BookingState {
  final String message;
  CreateBookingSuccess({required this.message});
}

final class CreateBookingFailure extends BookingState {
  final String errorMessage;
  CreateBookingFailure({required this.errorMessage});
}

final class CancelBookingLoading extends BookingState {}

final class CancelBookingSuccess extends BookingState {
  final String message;
  CancelBookingSuccess({required this.message});
}

final class CancelBookingFailure extends BookingState {
  final String errorMessage;
  CancelBookingFailure({required this.errorMessage});
}

final class StartChatLoading extends BookingState {}

final class StartChatSuccess extends BookingState {
  final String chatUserId;
  final String message;
  StartChatSuccess({required this.message , required this.chatUserId});
}

final class StartChatFailure extends BookingState {
  final String errorMessage;
  StartChatFailure({required this.errorMessage});
}
