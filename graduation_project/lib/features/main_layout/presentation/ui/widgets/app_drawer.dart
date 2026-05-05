import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_setting_drawer_item.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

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
                return UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(color: AppColors.primary),
                  accountName: Text(
                    state.profileEntity.fullName,
                    style: AppTextStyles.headlineSmall,
                  ),
                  accountEmail: Text(
                    state.profileEntity.email,
                    style: AppTextStyles.bodyMedium,
                  ),
                  currentAccountPicture: ProfileImageWidget(
                    imagePath: state.profileEntity.profileImage,
                  ),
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
          BuildSettingDrawerItem(
            icon: Icons.list,
            title: "My Properties",
            route: AppRoutes.blankScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.favorite,
            title: "Favorites",
            route: AppRoutes.blankScreen,
          ),
          BuildSettingDrawerItem(
            icon: Icons.add,
            title: "Add Property",
            route: AppRoutes.addPropertyScreen,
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
