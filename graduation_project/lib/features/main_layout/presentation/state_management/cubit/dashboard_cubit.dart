import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/domain/repositories/dashboard_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepo dashboardRepo;
  DashboardCubit({required this.dashboardRepo}) : super(DashboardInitial());
  Future<void> getDashboardStats({required bool isOwner}) async {
    emit(DashboardLoading());
    if (isOwner) {
      final result1 = await dashboardRepo.getRenterDashboardStats();
      final result2 = await dashboardRepo.getOwnerDashboardStats();
      result1.fold(
        (failure) => emit(DashboardFailure(errorMessage: failure.errorMessage)),
        (dashboardStats) {
          emit(
            DashboardLoaded(dashboardStats: dashboardStats, isOwner: isOwner),
          );
        },
      );
      result2.fold(
        (failure) => emit(DashboardFailure(errorMessage: failure.errorMessage)),
        (dashboardStats) {
          emit(
            DashboardLoaded(dashboardStats: dashboardStats, isOwner: isOwner),
          );
        },
      );
    } else {
      final result = await dashboardRepo.getRenterDashboardStats();
      result.fold(
        (failure) => emit(DashboardFailure(errorMessage: failure.errorMessage)),
        (dashboardStats) {
          emit(
            DashboardLoaded(dashboardStats: dashboardStats, isOwner: isOwner),
          );
        },
      );
    }
  }
}
