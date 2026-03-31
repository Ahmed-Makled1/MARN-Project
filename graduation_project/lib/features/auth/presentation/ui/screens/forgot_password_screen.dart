import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/auth/data/data_sources/api_auth_service.dart';
import 'package:MARN/features/auth/data/repositories/auth_repo_imple.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/forgot_password_form.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLoading = false;
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildAppBar(context),
              const BuildHeader(
                title: 'Forgot Your Password?',
                subtitle: 'No worries! We\'ll send you reset instructions',
              ),
              BlocProvider(
                create: (_) => AuthCubit(
                  authRepo: AuthRepoImpl(authService: ApiAuthService()),
                ),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthLoading) {
                      isLoading = true;
                    } else if (state is StopLoading) {
                      isLoading = false;
                    } else if (state is ForgotPasswordSuccess) {
                      isLoading = false;
                      buildSnackBar(
                        context,
                        message: state.response,
                        icon: Icons.check_circle_outline,
                        bgColor: AppColors.primary,
                      );
                    } else if (state is AuthError) {
                      isLoading = false;
                      buildSnackBar(
                        context,
                        message: state.errorMessage,
                        icon: Icons.error_outline,
                        isError: true,
                      );
                    }
                  },
                  builder: (context, state) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        const ForgotPasswordForm(),
                        Center(
                          child: isLoading
                              ? buildLoading()
                              : const SizedBox.shrink(),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
