import 'package:MARN/features/property/domain/entities/contract_entity.dart';

abstract class BookingContractRequestService {
  Future<String> add({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  });
  Future<String> startChat({required int bookingId});
  Future<String> cancel({required int bookingId});

  // contracts
  Future<CreateAndSignContractEntity> createContract({required int bookingRequestId});
  Future<CreateAndSignContractEntity> signContract({required int contractId});
  Future<String> cancelContract({required int contractId});
  // Future<String> getContract({required int contractId});
  // Future<String> getContractProof({required int contractId});
  // Future<String> getContractPdf({required int contractId});
  // Future<String> verifyContract({required int contractId});
}
