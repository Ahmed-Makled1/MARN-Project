import 'package:MARN/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class BookingRepo {
  Future<Either<Failure, String>> add({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  });
  Future<Either<Failure, String>> cancel({required int bookingId});
  Future<Either<Failure, String>> startChat({required int bookingId});
}