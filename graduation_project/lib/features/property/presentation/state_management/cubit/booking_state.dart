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
