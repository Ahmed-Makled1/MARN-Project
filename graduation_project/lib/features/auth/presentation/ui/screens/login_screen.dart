import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/local_storage_variables.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sign_in_form.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                title: 'Welcome Back!',
                subtitle: 'Access your dashboard and manage properties',
              ),
              BlocProvider(
                create: (_) => getIt<AuthCubit>(),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) async {
                    if (state is AuthLoading) {
                      isLoading = true;
                    } else if (state is LoginSuccess) {
                      await SharedPreferencesHelper.setString(
                        LocalStorageVariables.token,
                        state.token,
                      );
                      await SharedPreferencesHelper.setString(
                        LocalStorageVariables.expiration,
                        state.expiration,
                      );
                      await FirebaseMessaging.instance.getToken().then((token) {
                        SharedPreferencesHelper.setString(
                          LocalStorageVariables.fcmToken,
                          token!,
                        );
                      });
                      context.go(AppRoutes.mainLayoutScreen);
                      isLoading = false;
                    } else if (state is GoogleSignInSuccess) {
                      await SharedPreferencesHelper.setString(
                        LocalStorageVariables.token,
                        state.token,
                      );
                      await SharedPreferencesHelper.setString(
                        LocalStorageVariables.expiration,
                        state.expiration,
                      );
                      await FirebaseMessaging.instance.getToken().then((token) {
                        SharedPreferencesHelper.setString(
                          LocalStorageVariables.fcmToken,
                          token!,
                        );
                      });
                      context.go(AppRoutes.mainLayoutScreen);
                      isLoading = false;
                    } else if (state is AuthError) {
                      isLoading = false;
                      buildSnackBar(
                        context,
                        message: state.errorMessage,
                        isError: true,
                      );
                      if (state.errors.isNotEmpty) {
                        buildSnackBar(
                          context,
                          message: state.errors[0].toString(),
                          isError: true,
                        );
                      }
                    } else if (state is ResendConfirmationEmailSuccess) {
                      isLoading = false;
                      buildSnackBar(
                        context,
                        message: state.response,
                        bgColor: AppColors.primary,
                      );
                    } else if (state is StopLoading) {
                      isLoading = false;
                    }
                  },
                  builder: (BuildContext context, AuthState state) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        const SignInForm(),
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
