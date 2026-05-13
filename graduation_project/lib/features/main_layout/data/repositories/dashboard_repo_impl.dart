import 'package:dartz/dartz.dart';
import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/main_layout/data/data_sources/dashboard_service.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/domain/repositories/dashboard_repo.dart';

class DashboardRepoImpl implements DashboardRepo {
  final DashboardService dashboardService;
  DashboardRepoImpl({required this.dashboardService});
  DashboardEntity? dashboardStats;
  DashboardEntity? renterStats;
  DashboardEntity? ownerStats;

  @override
  Future<Either<Failure, DashboardEntity>> getRenterDashboardStats() async {
    try {
      renterStats = await dashboardService.getRenterDashboardStats().then((
        value,
      ) {
        if (ownerStats != null) {
          return value.addOwnerStats(ownerStats!);
        } else {
          return value;
        }
      });
      dashboardStats = renterStats;
      return Right(dashboardStats!);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, DashboardEntity>> getOwnerDashboardStats() async {
    try {
      ownerStats = await dashboardService.getOwnerDashboardStats().then((
        value,
      ) {
        if (renterStats != null) {
          return value.addRenterStats(renterStats!);
        } else {
          return value;
        }
      });
      dashboardStats = ownerStats;
      return Right(dashboardStats!);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(errorMessage: e.toString()));
    }
  }
}
