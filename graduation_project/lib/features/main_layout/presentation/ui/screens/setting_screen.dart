import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_setting_drawer_item.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/my_show_dialog.dart';
import 'package:MARN/core/localization/language_manager.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/main_layout/presentation/state_management/cubit/notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _isArabic = false;

  @override
  void initState() {
    super.initState();
    final saved = LanguageManager.getSavedLanguage();
    _isArabic = saved == 'ar';
  }

  Future<void> _onLanguageToggle(bool value) async {
    final newLang = value ? 'ar' : 'en';
    setState(() => _isArabic = value);
    await LanguageManager.changeLanguage(context, newLang);
    if (mounted) {
      buildSnackBar(
        context,
        message: value
            ? 'Language changed to Arabic'
            : 'Language changed to English',
        isError: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 16.0),
          child: ListView(
            children: [
              const CustomDivider(text: "Account"),
              BuildSettingDrawerItem(
                icon: Icons.person,
                title: "Edit Profile",
                route: AppRoutes.editProfileScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.lock,
                title: "Change Password",
                route: AppRoutes.changePasswordScreen,
              ),
              const CustomDivider(text: "Preferences"),
              BuildSettingDrawerItem(
                icon: Icons.person_2,
                title: "Roommate Preferences & Lifestyle",
                route: AppRoutes.editRoommatePreferencesScreen,
              ),
              // const CustomDivider(text: "Appearance"),
              // BuildSettingDrawerItem(
              //   icon: Icons.dark_mode,
              //   title: "Theme",
              //   route: AppRoutes.blankScreen,
              // ),
              const CustomDivider(text: "Security"),
              BuildSettingDrawerItem(
                icon: Icons.security,
                title: "Two-Factor Authentication",
                route: AppRoutes.toggleTwoFactorAuthScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.description,
                title: "Identity Verification",
                route: AppRoutes.identityVerificationScreen,
              ),
              const CustomDivider(text: "Language"),
              SwitchListTile(
                value: _isArabic,
                title: const Text("Arabic Language"),
                subtitle: Text(_isArabic ? 'عربي' : 'English'),
                secondary: const Icon(Icons.language),
                onChanged: _onLanguageToggle,
              ),
              const CustomDivider(text: "Help & Support"),
              BuildSettingDrawerItem(
                icon: Icons.info,
                title: "About MARN",
                route: AppRoutes.aboutMarnScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.help,
                title: "How it Works",
                route: AppRoutes.howItWorksScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.question_answer,
                title: "FAQ",
                route: AppRoutes.faqScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.privacy_tip,
                title: "Privacy Policy",
                route: AppRoutes.privacyPolicyScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.description,
                title: "Terms of Use",
                route: AppRoutes.termsOfUseScreen,
              ),
              BuildSettingDrawerItem(
                icon: Icons.contact_mail,
                title: "Contact",
                route: AppRoutes.contactScreen,
              ),
              const Divider(),
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is LogoutSuccess) {
                    context.go(AppRoutes.loginScreen);
                    buildSnackBar(
                      context,
                      message: state.response,
                      isError: false,
                      bgColor: AppColors.primary,
                    );
                  } else if (state is DeleteAccountSuccess) {
                    context.go(AppRoutes.loginScreen);
                    buildSnackBar(
                      context,
                      message: state.response,
                      isError: false,
                      bgColor: AppColors.primary,
                    );
                  } else if (state is AuthError) {
                    buildSnackBar(
                      context,
                      message: state.errorMessage,
                      isError: true,
                    );
                  }
                },
                builder: (context, state) {
                  return state is AuthLoading
                      ? buildLoading()
                      : Column(
                          children: [
                            ListTile(
                              leading: const Icon(Icons.logout),
                              title: const Text("Logout"),
                              onTap: () {
                                context.read<AuthCubit>().logout();
                                context
                                    .read<NotificationCubit>()
                                    .deleteFCMToken();
                              },
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.delete,
                                color: AppColors.error,
                              ),
                              title: const Text(
                                "Delete Account",
                                style: TextStyle(color: AppColors.error),
                              ),
                              onTap: () {
                                myShowDialog(
                                  context,
                                  title: "Delete Account",
                                  content:
                                      "Are you sure you want to delete your account? This action cannot be undone.",
                                  confirmText: "Delete",
                                  onConfirm: () {
                                    context.read<AuthCubit>().deleteAccount();
                                    context
                                        .read<NotificationCubit>()
                                        .deleteFCMToken();
                                  },
                                );
                              },
                            ),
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
