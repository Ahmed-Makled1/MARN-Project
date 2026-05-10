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
      (l) => emit(CreateBookingFailure(errorMessage: l.errorMessage)),
      (r) => emit(CreateBookingSuccess(message: r)),
    );
  }
}
