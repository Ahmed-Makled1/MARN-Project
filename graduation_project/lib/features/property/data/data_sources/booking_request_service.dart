abstract class BookingRequestService {
  Future<String> add({
    required int propertyId,
    required String checkInDate,
    required String checkOutDate,
    required String paymentFrequency,
  });
  Future<String> startChat({required int bookingId});
  Future<String> cancel({required int bookingId});
}
