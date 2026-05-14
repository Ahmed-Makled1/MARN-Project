import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:flutter/material.dart';

class DashBoardForm extends StatelessWidget {
  final DashboardEntity dashboardStats;
  final bool isOwner;
  const DashBoardForm({
    super.key,
    required this.dashboardStats,
    required this.isOwner,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemBuilder: (context, index) {
        return Container(
          width: 100,
          height: 100,
          color: Colors.amber,
        );
      },
    );
  }
}
