part of 'dashboard_cubit.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {}

final class DashboardLoading extends DashboardState {}

final class DashboardFailure extends DashboardState {
  final String errorMessage;
  DashboardFailure({required this.errorMessage});
}

final class DashboardLoaded extends DashboardState {
  final DashboardEntity dashboardStats;
  final bool isOwner;
  DashboardLoaded({required this.dashboardStats, required this.isOwner});
}
