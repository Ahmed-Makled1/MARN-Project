import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/main_layout/presentation/state_management/cubit/dashboard_cubit.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/dash_board_form.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  bool isOwner(BuildContext context) {
    if (context.read<PropertyCubit>().state is PropertyBecomeOwnerSuccess) {
      return true;
    }
    if (context.read<ProfileCubit>().state is ProfileLoaded) {
      final state = context.read<ProfileCubit>().state;
      return state is ProfileLoaded && state.profileEntity.isOwner;
    }
    return false;
  }

  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().getRenterDashboardStats();
    if (isOwner(context)) {
      context.read<DashboardCubit>().getOwnerDashboardStats();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardCubit, DashboardState>(
      listener: (context, state) {
        if (state is DashboardFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
        if (state is RenterDashboardLoading) {
          print('Renter Dashboard Loading');
        }
        if (state is OwnerDashboardLoading) {
          print('Owner Dashboard Loading');
        }
        if (state is RenterDashboardSuccess) {
          print(state.dashboardStats);
        }
        if (state is OwnerDashboardSuccess) {
          print(state.dashboardStats);
        }
      },
      builder: (context, state) {
        return DashBoardForm();
      },
    );
  }
}
