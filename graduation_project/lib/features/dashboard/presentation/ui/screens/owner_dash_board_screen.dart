import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/dashboard/presentation/state_management/cubit/dashboard_cubit.dart';
import 'package:MARN/features/dashboard/presentation/ui/widgets/owner_dash_board_form.dart';
import 'package:MARN/features/booking_contracts_payments/presentation/state_management/cubit/booking_contract_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OwnerDashBoardScreen extends StatefulWidget {
  const OwnerDashBoardScreen({super.key});

  @override
  State<OwnerDashBoardScreen> createState() => _OwnerDashBoardScreenState();
}

class _OwnerDashBoardScreenState extends State<OwnerDashBoardScreen> {
  void loadDashboard() {
    context.read<DashboardCubit>().getOwnerDashboardStats();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(context),
      body: MultiBlocListener(
        listeners: [
          BlocListener<DashboardCubit, DashboardState>(
            listener: (context, state) {
              if (state is OwnerDashboardFailure) {
                buildSnackBar(context, message: state.errorMessage, isError: true);
              }
            },
          ),
          BlocListener<BookingContractCubit, BookingContractState>(
            listener: (context, state) {
              if (state is CreateContractSuccess || state is CancelContractSuccess) {
                loadDashboard();
              } else if (state is CreateContractFailure) {
                buildSnackBar(context, message: state.errorMessage, isError: true);
              } else if (state is CancelContractFailure) {
                buildSnackBar(context, message: state.errorMessage, isError: true);
              }
            },
          ),
        ],
        child: BlocBuilder<DashboardCubit, DashboardState>(
          buildWhen: (previous, current) {
            return current is OwnerDashboardLoaded ||
                current is OwnerDashboardLoading ||
                current is OwnerDashboardFailure;
          },
          builder: (context, state) {
            if (state is OwnerDashboardLoaded) {
              return OwnerDashBoardForm(dashboardStats: state.dashboardStats);
            }

            return buildLoading();
          },
        ),
      ),
    );
  }
}
