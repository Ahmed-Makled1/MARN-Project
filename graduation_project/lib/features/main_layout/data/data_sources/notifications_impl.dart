import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/main_layout/data/models/notification_model.dart';
import 'package:MARN/features/main_layout/data/data_sources/notifications_service.dart';

class NotificationsServiceImpl implements NotificationService {
  final ApiService apiService;

  NotificationsServiceImpl({required this.apiService});
  @override
  Future<List<NotificationModel>> getNotifications() {
    return handleRequest(() async {
      var response = await apiService.get(
        endPoint: ApiEndPoints.getNotifications,
      );
      if (response.statusCode == 200) {
        return List<NotificationModel>.from(
          response.data["data"].map((x) => NotificationModel.fromJson(x)),
        );
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }
}
