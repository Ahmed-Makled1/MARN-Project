import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/booking_contracts_payments/domain/entities/contract_entity.dart';
import 'package:MARN/features/booking_contracts_payments/domain/repositories/booking_contract_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'booking_contract_state.dart';

class BookingContractCubit extends Cubit<BookingContractState> {
  final BookingContractRepo bookingRepo;
  BookingContractCubit({required this.bookingRepo}) : super(BookingInitial());
  Future<void> addBooking({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  }) async {
    emit(CreateBookingLoading());
    Either<Failure, String> response = await bookingRepo.addBooking(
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

  Future<void> cancelBooking({required int bookingId}) async {
    emit(CancelBookingLoading());
    Either<Failure, String> response = await bookingRepo.cancelBooking(
      bookingId: bookingId,
    );
    response.fold(
      (failure) =>
          emit(CancelBookingFailure(errorMessage: failure.errorMessage)),
      (message) => emit(CancelBookingSuccess(message: message)),
    );
  }

  Future<void> startChat({
    required int bookingId,
    required String chatUserId,
  }) async {
    emit(StartChatLoading());
    Either<Failure, String> response = await bookingRepo.startChat(
      bookingId: bookingId,
    );
    response.fold(
      (failure) => emit(StartChatFailure(errorMessage: failure.errorMessage)),
      (message) =>
          emit(StartChatSuccess(message: message, chatUserId: chatUserId)),
    );
  }

  Future<void> createContract({required int bookingRequestId}) async {
    emit(CreateContractLoading());
    Either<Failure, CreateAndSignContractEntity> response = await bookingRepo
        .createContract(bookingRequestId: bookingRequestId);
    response.fold(
      (failure) =>
          emit(CreateContractFailure(errorMessage: failure.errorMessage)),
      (contract) => emit(CreateContractSuccess(contract: contract)),
    );
  }

  Future<void> signContract({required int contractId}) async {
    emit(SignContractLoading());
    Either<Failure, CreateAndSignContractEntity> response = await bookingRepo
        .signContract(contractId: contractId);
    response.fold(
      (failure) =>
          emit(SignContractFailure(errorMessage: failure.errorMessage)),
      (contract) => emit(SignContractSuccess(contract: contract)),
    );
  }

  Future<void> cancelContract({required int contractId}) async {
    emit(CancelContractLoading());
    Either<Failure, String> response = await bookingRepo.cancelContract(
      contractId: contractId,
    );
    response.fold(
      (failure) =>
          emit(CancelContractFailure(errorMessage: failure.errorMessage)),
      (message) => emit(CancelContractSuccess(message: message)),
    );
  }
}
