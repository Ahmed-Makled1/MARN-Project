import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/property/data/data_sources/booking_request_service.dart';

class ApiBookingRequestService implements BookingRequestService {
  ApiBookingRequestService({required this.apiService});

  final ApiService apiService;

  @override
  Future<String> add({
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
  Future<String> cancel({required int bookingId}) async {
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
}
