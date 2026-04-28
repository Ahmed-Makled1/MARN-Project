import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';
import 'package:dartz/dartz.dart';

abstract class NotificationRepo {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications();
}