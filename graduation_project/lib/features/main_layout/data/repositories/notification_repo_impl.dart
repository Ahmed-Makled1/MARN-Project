import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/main_layout/data/data_sources/notifications_service.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';
import 'package:MARN/features/main_layout/domain/repositories/notification_repo.dart';
import 'package:dartz/dartz.dart';

class NotificationRepoImpl implements NotificationRepo {
  final NotificationService notificationService;
  NotificationRepoImpl({required this.notificationService});

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      return Right(await notificationService.getNotifications());
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(errorMessage: e.toString()));
    }
  }
}
