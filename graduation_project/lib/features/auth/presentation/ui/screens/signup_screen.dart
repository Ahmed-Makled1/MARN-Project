import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/auth/data/data_sources/api_auth_service.dart';
import 'package:MARN/features/auth/data/repositories/auth_repo_imple.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sign_up_form.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
                title: 'Join MARN',
                subtitle: 'Start managing your properties today',
              ),
              BlocProvider(
                create: (_) => AuthCubit(
                  authRepo: AuthRepoImpl(authService: ApiAuthService()),
                ),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) async {
                    if (state is AuthLoading) {
                      isLoading = true;
                    } else if (state is RegisterSuccess) {
                      await buildSnackBar(
                        context,
                        message: state.response.toString(),
                      );
                      isLoading = false;
                      Navigator.pop(context);
                    } else if (state is AuthError) {
                      isLoading = false;
                      await buildSnackBar(
                        context,
                        message: state.errorMessage,
                        isError: true,
                      );
                      if (state.errors.isNotEmpty) {
                        await buildSnackBar(
                          context,
                          message: state.errors[0].toString(),
                          isError: true,
                        );
                      }
                    }
                  },
                  builder: (BuildContext context, AuthState state) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        const SignUpForm(),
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
