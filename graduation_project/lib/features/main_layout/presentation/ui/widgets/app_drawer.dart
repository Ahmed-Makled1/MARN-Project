import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_setting_drawer_item.dart';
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
              } else {
                return UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(color: AppColors.primary),
                  accountName: Text(
                    state is ProfileSuccess
                        ? state.profileEntity.fullName
                        : "your name",
                    style: AppTextStyles.headlineSmall,
                  ),
                  accountEmail: Text(
                    state is ProfileSuccess
                        ? state.profileEntity.email
                        : "your email",
                    style: AppTextStyles.bodyMedium,
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: AppColors.primarySoft,
                    child:
                        state is ProfileSuccess &&
                            state.profileEntity.profileImage != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.network(
                              state.profileEntity.profileImage!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                  size: 40,
                                );
                              },
                            ),
                          )
                        : Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 40,
                          ),
                  ),
                );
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
            route: AppRoutes.blankScreen,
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
