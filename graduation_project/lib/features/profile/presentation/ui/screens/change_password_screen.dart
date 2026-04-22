import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:MARN/features/profile/presentation/ui/widgets/change_password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});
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
              SizedBox(height: MediaQuery.of(context).size.height * 0.1),
              BlocConsumer<ProfileCubit, ProfileState>(
                listener: (context, state) {
                  isLoading = state is ProfileLoading;
                },
                builder: (context, state) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      const ChangePasswordForm(),
                      if (isLoading) Center(child: buildLoading()),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
