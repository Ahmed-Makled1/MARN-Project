import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/main_layout/domain/entities/dashboard_entity.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/booking_request_card.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/sub_widgets/dashboard_section_header.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:go_router/go_router.dart';

class BookingRequestsSection extends StatelessWidget {
  final DashboardEntity dashboardStats;
  final bool isOwner;

  const BookingRequestsSection({
    super.key,
    required this.dashboardStats,
    required this.isOwner,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is CancelBookingSuccess) {
          buildSnackBar(context, message: state.message);
        }
        if (state is StartChatSuccess) {
          context.push(
            AppRoutes.chatScreen,
            extra: ChatScreenArguments(userId: state.chatUserId),
          );
        }
        if (state is CancelBookingFailure) {
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
      },
      buildWhen: (previous, current) {
        return current is CancelBookingSuccess;
      },
      builder: (context, state) {
        if (state is CancelBookingSuccess) {
          return SliverMainAxisGroup(slivers: _buildBookingRequestsSlivers());
        }
        return SliverMainAxisGroup(slivers: _buildBookingRequestsSlivers());
      },
    );
  }

  List<Widget> _buildBookingRequestsSlivers() {
    final List<Widget> slivers = [];

    // Owner Pending Requests
    if (isOwner &&
        dashboardStats.ownerPendingBookingRequests != null &&
        dashboardStats.ownerPendingBookingRequests!.isNotEmpty) {
      slivers.add(
        DashboardSectionHeader(
          title:
              'Booking Requests (${dashboardStats.ownerPendingBookingRequests!.length})',
        ),
      );
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final request = dashboardStats.ownerPendingBookingRequests![index];
            return BookingRequestCard(request: request);
          }, childCount: dashboardStats.ownerPendingBookingRequests!.length),
        ),
      );
    }

    // Renter Sent Requests
    if (dashboardStats.renterPendingBookingRequests != null &&
        dashboardStats.renterPendingBookingRequests!.isNotEmpty) {
      slivers.add(
        DashboardSectionHeader(
          title:
              'Sent Booking Requests (${dashboardStats.renterPendingBookingRequests!.length})',
        ),
      );
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final request = dashboardStats.renterPendingBookingRequests![index];
            return BookingRequestCard(request: request);
          }, childCount: dashboardStats.renterPendingBookingRequests!.length),
        ),
      );
    }

    return slivers;
  }
}
