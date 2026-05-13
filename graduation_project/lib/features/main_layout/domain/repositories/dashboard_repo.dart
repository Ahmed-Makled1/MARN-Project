import 'package:dartz/dartz.dart';
import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';

abstract class DashboardRepo {
  Future<Either<Failure, DashboardEntity>> getOwnerDashboardStats();
  Future<Either<Failure, DashboardEntity>> getRenterDashboardStats();
}