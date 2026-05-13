import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/domain/repositories/dashboard_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepo dashboardRepo;
  DashboardCubit({required this.dashboardRepo}) : super(DashboardInitial());

  Future<void> getRenterDashboardStats() async {
    emit(RenterDashboardLoading());
    final result = await dashboardRepo.getRenterDashboardStats();
    result.fold((failure) => emit(DashboardFailure(errorMessage: failure.errorMessage)), (
      dashboardStats,
    ) {
      emit(RenterDashboardSuccess(dashboardStats: dashboardStats));
    });
  }

  Future<void> getOwnerDashboardStats() async {
    emit(OwnerDashboardLoading());
    final result = await dashboardRepo.getOwnerDashboardStats();
    result.fold((failure) => emit(DashboardFailure(errorMessage: failure.errorMessage)), (
      dashboardStats,
    ) {
      emit(OwnerDashboardSuccess(dashboardStats: dashboardStats));
    });
  }
}
