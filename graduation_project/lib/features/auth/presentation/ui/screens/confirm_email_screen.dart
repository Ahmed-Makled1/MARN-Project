import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ConfirmEmailScreen extends StatelessWidget {
  final String userId;
  final String token;

  const ConfirmEmailScreen({
    super.key,
    required this.userId,
    required this.token,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: BlocProvider(
          create: (_) =>
              getIt<AuthCubit>()..confirmEmail(userId: userId, token: token),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is ConfirmEmailSuccess) {
                buildSnackBar(context, message: state.response);
                context.go(AppRoutes.loginScreen);
              }
            },
            builder: (context, state) {
              if (state is AuthError) {
                return CustomGeneralContainer(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cancel_outlined,
                        size: 80,
                        color: AppColors.error,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Something went wrong",
                        style: AppTextStyles.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        state.errorMessage,
                        style: AppTextStyles.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }
              return CustomGeneralContainer(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.hourglass_top,
                      size: 80,
                      color: AppColors.pending,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Please wait...",
                      style: AppTextStyles.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
