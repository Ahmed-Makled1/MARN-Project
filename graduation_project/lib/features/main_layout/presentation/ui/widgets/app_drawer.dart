import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_setting_drawer_item.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  bool isOwner(BuildContext context) =>
      context.read<PropertyCubit>().state is PropertyBecomeOwnerSuccess;

  bool alreadyOwner(BuildContext context) {
    var state = context.read<ProfileCubit>().state;
    return state is ProfileLoaded && state.profileEntity.isOwner;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return buildLoading();
              } else if (state is ProfileLoaded) {
                String status = state.profileEntity.accountStatus;
                Color color = status == "Verified"
                    ? AppColors.success
                    : status == "Pending"
                    ? AppColors.pending
                    : status == "Unverified"
                    ? AppColors.unverified
                    : AppColors.error;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    UserAccountsDrawerHeader(
                      decoration: const BoxDecoration(color: AppColors.primary),
                      accountName: Text(
                        state.profileEntity.fullName.trim(),
                        style: AppTextStyles.headlineSmall,
                      ),
                      accountEmail: Text(
                        state.profileEntity.email.trim(),
                        style: AppTextStyles.bodyMedium,
                      ),
                      currentAccountPicture: ProfileImageWidget(
                        imagePath: state.profileEntity.profileImage,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        status.toUpperCase(),
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return const SizedBox(height: 100);
              }
            },
          ),
          // Items
          BuildSettingDrawerItem(
            icon: Icons.person,
            title: "Profile",
            route: AppRoutes.blankScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.dashboard,
            title: "Dashboard",
            route: AppRoutes.blankScreen,
          ),
          if (isOwner(context) || alreadyOwner(context)) ...[
            BuildSettingDrawerItem(
              icon: Icons.list,
              title: "My Properties",
              route: AppRoutes.myPropertiesScreen,
            ),
          ],
          BuildSettingDrawerItem(
            icon: Icons.favorite,
            title: "Favorites",
            route: AppRoutes.favoritesPropertyManageScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.add,
            title: "Add Property",
            route: AppRoutes.addPropertyManageScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.description,
            title: "Contracts",
            route: AppRoutes.blankScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.settings,
            title: "Settings",
            route: AppRoutes.settingScreen,
          ),
        ],
      ),
    );
  }
}
