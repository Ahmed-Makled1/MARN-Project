import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/booking_contracts_payments/data/data_sources/booking_contract_request_service.dart';
import 'package:MARN/features/booking_contracts_payments/data/models/contract_mode.dart';

class ApiBookingContractRequestService
    implements BookingContractRequestService {
  ApiBookingContractRequestService({required this.apiService});

  final ApiService apiService;

  @override
  Future<String> addBooking({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  }) async {
    return await handleRequest(() async {
      final response = await apiService.post(
        endPoint: ApiEndPoints.bookingRequestAdd,
        body: {
          'propertyId': propertyId,
          'startDate': checkInDate,
          'endDate': checkOutDate,
          'paymentFrequency': paymentFrequency,
        },
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<String> cancelBooking({required int bookingId}) async {
    return await handleRequest(() async {
      final response = await apiService.delete(
        endPoint: '${ApiEndPoints.bookingRequestCancel}/$bookingId',
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<String> startChat({required int bookingId}) async {
    return await handleRequest(() async {
      final response = await apiService.post(
        endPoint:
            '${ApiEndPoints.bookingRequestStartChat}/$bookingId/start-chat',
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<CreateAndSignContractModel> createContract({
    required int bookingRequestId,
  }) async {
    return await handleRequest(() async {
      final response = await apiService.post(
        endPoint: '${ApiEndPoints.contractCreate}/$bookingRequestId',
      );
      if (response.statusCode == 201) {
        return CreateAndSignContractModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<CreateAndSignContractModel> signContract({
    required int contractId,
  }) async {
    return await handleRequest(() async {
      final response = await apiService.post(
        endPoint: '${ApiEndPoints.contractSign}/$contractId/sign',
      );
      if (response.statusCode == 200) {
        return CreateAndSignContractModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<String> cancelContract({required int contractId}) async {
    return await handleRequest(() async {
      final response = await apiService.delete(
        endPoint: '${ApiEndPoints.contractCancel}/$contractId',
      );
      if (response.statusCode == 200) {
        // return response.data['message'];
        return response.data['data'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }
}
