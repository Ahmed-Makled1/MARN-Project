import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_setting_cubit.dart';
import 'package:MARN/features/profile/presentation/ui/widgets/toggle_two_factor_auth_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToggleTwoFactorAuthScreen extends StatelessWidget {
  const ToggleTwoFactorAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLoading = false;
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        title: buildAppBar(context),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BlocConsumer<ProfileSettingCubit, ProfileSettingState>(
                listener: (context, state) {
                  if (state is ToggleTwoFactorAuthSuccess) {
                    buildSnackBar(
                      context,
                      message: state.message,
                      bgColor: AppColors.primary,
                    );
                  } else if (state is SettingsError) {
                    buildSnackBar(
                      context,
                      message: state.errorMessage,
                      isError: true,
                    );
                  }
                  isLoading = state is SettingsLoading;
                },
                builder: (context, state) {
                  if (state is ToggleTwoFactorAuthSuccess) {
                    return const ToggleTwoFactorAuthForm();
                  } else {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        const ToggleTwoFactorAuthForm(),
                        if (isLoading) Center(child: buildLoading()),
                      ],
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
