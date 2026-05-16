import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/data/data_sources/booking_contract_request_service.dart';
import 'package:MARN/features/property/domain/entities/contract_entity.dart';
import 'package:MARN/features/property/domain/repositories/booking_contract_repo.dart';
import 'package:dartz/dartz.dart';

class BookingContractRepoImpl implements BookingContractRepo {
  final BookingContractRequestService bookingRequestService;
  BookingContractRepoImpl({required this.bookingRequestService});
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

  @override
  Future<Either<Failure, String>> cancelContract({
    required int contractId,
  }) async {
    try {
      var response = await bookingRequestService.cancelContract(
        contractId: contractId,
      );
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CreateAndSignContractEntity>> createContract({
    required int bookingRequestId,
  }) async {
    try {
      var response = await bookingRequestService.createContract(
        bookingRequestId: bookingRequestId,
      );
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CreateAndSignContractEntity>> signContract({
    required int contractId,
  }) async {
    try {
      var response = await bookingRequestService.signContract(
        contractId: contractId,
      );
      return right(response);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
