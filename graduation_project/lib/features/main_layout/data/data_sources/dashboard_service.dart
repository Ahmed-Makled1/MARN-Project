import 'package:MARN/features/main_layout/data/models/owner_dashboard_model.dart';
import 'package:MARN/features/main_layout/data/models/renter_dashboard_model.dart';

abstract class DashboardService {
  Future<OwnerDashboardModel> getOwnerDashboardStats();
  Future<RenterDashboardModel> getRenterDashboardStats();
}