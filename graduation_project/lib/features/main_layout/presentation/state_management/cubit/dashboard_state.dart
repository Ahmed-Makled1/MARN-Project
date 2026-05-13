part of 'dashboard_cubit.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {}

final class DashboardLoading extends DashboardState {}

final class DashboardFailure extends DashboardState {
  final String errorMessage;
  DashboardFailure({required this.errorMessage});
}

final class RenterDashboardLoading extends DashboardState {}

final class RenterDashboardSuccess extends DashboardState {
  final DashboardEntity dashboardStats;
  RenterDashboardSuccess({required this.dashboardStats});
}

final class OwnerDashboardLoading extends DashboardState {}

final class OwnerDashboardSuccess extends DashboardState {
  final DashboardEntity dashboardStats;
  OwnerDashboardSuccess({required this.dashboardStats});
}
