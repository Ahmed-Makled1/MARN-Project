import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/domain/repositories/booking_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final BookingRepo bookingRepo;
  BookingCubit({required this.bookingRepo}) : super(BookingInitial());
  Future<void> add({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  }) async {
    emit(CreateBookingLoading());
    Either<Failure, String> response = await bookingRepo.add(
      propertyId: propertyId,
      checkInDate: checkInDate,
      checkOutDate: checkOutDate,
      paymentFrequency: paymentFrequency,
    );
    response.fold(
      (failure) =>
          emit(CreateBookingFailure(errorMessage: failure.errorMessage)),
      (message) => emit(CreateBookingSuccess(message: message)),
    );
  }

  Future<void> cancel({required int bookingId}) async {
    emit(CancelBookingLoading());
    Either<Failure, String> response = await bookingRepo.cancel(
      bookingId: bookingId,
    );
    response.fold(
      (failure) =>
          emit(CancelBookingFailure(errorMessage: failure.errorMessage)),
      (message) => emit(CancelBookingSuccess(message: message)),
    );
  }

  Future<void> startChat({required int bookingId , required String chatUserId}) async {
    emit(StartChatLoading());
    Either<Failure, String> response = await bookingRepo.startChat(
      bookingId: bookingId,
    );
    response.fold(
      (failure) => emit(StartChatFailure(errorMessage: failure.errorMessage)),
      (message) => emit(StartChatSuccess(message: message , chatUserId: chatUserId)),
    );
  }
}
