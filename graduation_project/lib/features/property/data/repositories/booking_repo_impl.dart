import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/data/data_sources/booking_contract_request_service.dart';
import 'package:MARN/features/property/domain/repositories/booking_repo.dart';
import 'package:dartz/dartz.dart';

class BookingRepoImpl implements BookingRepo {
  final BookingRequestService bookingRequestService;
  BookingRepoImpl({required this.bookingRequestService});
  @override
  Future<Either<Failure, String>> add({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  }) async {
    try {
      var response = await bookingRequestService.add(
        propertyId: propertyId,
        checkInDate: checkInDate,
        checkOutDate: checkOutDate,
        paymentFrequency: paymentFrequency,
      );
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> cancel({required int bookingId}) async {
    try {
      var response = await bookingRequestService.cancel(bookingId: bookingId);
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> startChat({required int bookingId}) async {
    try {
      var response = await bookingRequestService.startChat(
        bookingId: bookingId,
      );
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
