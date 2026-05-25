import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/features/booking_contracts_payments/presentation/ui/screens/contract.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/features/auth/presentation/ui/screens/confirm_email_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/reset_password_screen.dart';
import 'package:MARN/features/chat/presentation/ui/screens/list_chats_screen.dart';
import 'package:MARN/features/chatboot/presentation/ui/screens/chat_boot_screen.dart';
import 'package:MARN/features/dashboard/presentation/ui/screens/owner_dash_board_screen.dart';
import 'package:MARN/features/dashboard/presentation/ui/screens/renter_dash_board_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/screens/roommate_screen.dart';
import 'package:MARN/features/profile/domain/repositories/profile_repo.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:MARN/features/profile/presentation/ui/screens/profile_screen.dart';
import 'package:MARN/features/profile/presentation/ui/screens/change_password_screen.dart';
import 'package:MARN/features/profile/presentation/ui/screens/edit_profile_screen.dart';
import 'package:MARN/features/profile/presentation/ui/screens/edit_roommate_preferences_screen.dart';
import 'package:MARN/features/profile/presentation/ui/screens/identity_verification_screen.dart';
import 'package:MARN/features/profile/presentation/ui/screens/toggle_two_factor_auth_screen.dart';
import 'package:MARN/features/property/presentation/ui/screens/add_property_screen.dart';
import 'package:MARN/features/property/presentation/ui/screens/edit_property_screen.dart';
import 'package:MARN/features/property/presentation/ui/screens/favorites_property_manage.dart';
import 'package:MARN/features/property/presentation/ui/screens/my_properties.dart';
import 'package:MARN/features/property/presentation/ui/screens/view_property_details_manager_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/about_marn_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/contact_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/error404_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/how_it_works_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/privacy_policy_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/terms_of_use_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/faq_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/forgot_password_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/login_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/signup_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/two_factor_auth_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/splash_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/screens/main_page.dart';
import 'package:MARN/features/main_layout/presentation/ui/screens/setting_screen.dart';
import 'package:MARN/features/chat/presentation/ui/screens/chat_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

List<GoRoute> routes = [
  // error screen
  GoRoute(
    path: AppRoutes.error404Screen,
    builder: (context, state) => const Error404Screen(),
  ),

  // static screens
  GoRoute(
    path: AppRoutes.aboutMarnScreen,
    builder: (context, state) => AboutMarnScreen(),
  ),
  GoRoute(
    path: AppRoutes.contactScreen,
    builder: (context, state) => ContactScreen(),
  ),
  GoRoute(path: AppRoutes.faqScreen, builder: (context, state) => FAQScreen()),
  GoRoute(
    path: AppRoutes.howItWorksScreen,
    builder: (context, state) => HowItWorksScreen(),
  ),
  GoRoute(
    path: AppRoutes.privacyPolicyScreen,
    builder: (context, state) => PrivacyPolicyScreen(),
  ),
  GoRoute(
    path: AppRoutes.termsOfUseScreen,
    builder: (context, state) => TermsOfUseScreen(),
  ),

  // splash screen
  GoRoute(
    path: AppRoutes.splashScreen,
    builder: (context, state) => SplashScreen(),
  ),

  // auth screens
  GoRoute(
    path: AppRoutes.loginScreen,
    builder: (context, state) => LoginScreen(),
  ),
  GoRoute(
    path: AppRoutes.signUpScreen,
    builder: (context, state) => SignUpScreen(),
  ),
  GoRoute(
    path: AppRoutes.twoFactorAuthScreen,
    builder: (context, state) {
      if (state.extra is! TwoFactorAuthArguments) {
        return const Error404Screen();
      }
      final args = state.extra as TwoFactorAuthArguments;
      return TwoFactorAuthScreen(
        email: args.email,
        password: args.password,
        rememberMe: args.rememberMe,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.forgotPasswordScreen,
    builder: (context, state) => ForgotPasswordScreen(),
  ),
  GoRoute(
    path: AppRoutes.confirmEmailScreen,
    builder: (context, state) {
      final userId = state.uri.queryParameters['userId'];
      final token = state.uri.queryParameters['token'];
      return ConfirmEmailScreen(userId: userId!, token: token!);
    },
  ),
  GoRoute(
    path: AppRoutes.resetPasswordScreen,
    builder: (context, state) {
      final email = state.uri.queryParameters['email'];
      final token = state.uri.queryParameters['token'];
      return ResetPasswordScreen(email: email!, token: token!);
    },
  ),

  // main screens
  GoRoute(
    path: AppRoutes.mainLayoutScreen,
    builder: (context, state) => MainLayoutScreen(),
  ),

  // setting screens
  GoRoute(
    path: AppRoutes.settingScreen,
    builder: (context, state) => SettingScreen(),
  ),

  // chat screens
  GoRoute(
    path: AppRoutes.listChatsScreen,
    builder: (context, state) => ListChatsScreen(),
  ),
  GoRoute(
    path: AppRoutes.chatScreen,
    builder: (context, state) {
      String? userId;
      if (state.extra is ChatScreenArguments) {
        userId = (state.extra as ChatScreenArguments).userId;
      } else if (state.pathParameters['id'] != null) {
        userId = state.pathParameters['id'];
      }
      if (userId == null || userId == ':id') {
        return const Error404Screen();
      }
      return BlocProvider(
        create: (_) =>
            ProfileCubit(profileRepo: getIt<ProfileRepo>())
              ..getUserProfile(userId: userId!),
        child: ChatScreen(userId: userId),
      );
    },
  ),

  // profile screens
  GoRoute(
    path: AppRoutes.profileScreen,
    builder: (context, state) {
      String? userId;
      if (state.extra is ProfileScreenArguments) {
        userId = (state.extra as ProfileScreenArguments).userId;
      } else if (state.pathParameters['id'] != null) {
        userId = state.pathParameters['id'];
      }
      final resolvedUserId = (userId == ':id' || userId == null)
          ? null
          : userId;
      if (resolvedUserId != null) {
        return BlocProvider(
          create: (_) =>
              ProfileCubit(profileRepo: getIt<ProfileRepo>())
                ..getUserProfile(userId: resolvedUserId),
          child: ProfileScreen(userId: resolvedUserId),
        );
      }
      return const ProfileScreen();
    },
  ),
  GoRoute(
    path: AppRoutes.changePasswordScreen,
    builder: (context, state) => ChangePasswordScreen(),
  ),
  GoRoute(
    path: AppRoutes.toggleTwoFactorAuthScreen,
    builder: (context, state) => const ToggleTwoFactorAuthScreen(),
  ),
  GoRoute(
    path: AppRoutes.editProfileScreen,
    builder: (context, state) => EditProfileScreen(),
  ),
  GoRoute(
    path: AppRoutes.identityVerificationScreen,
    builder: (context, state) => IdentityVerificationScreen(),
  ),
  GoRoute(
    path: AppRoutes.editRoommatePreferencesScreen,
    builder: (context, state) => EditRoommatePreferencesScreen(),
  ),

  // property screens
  GoRoute(
    path: AppRoutes.addPropertyManageScreen,
    builder: (context, state) => AddPropertyScreen(),
  ),
  GoRoute(
    path: AppRoutes.myPropertiesScreen,
    builder: (context, state) => MyPropertiesScreen(),
  ),
  GoRoute(
    path: AppRoutes.viewPropertyDetailsScreen,
    builder: (context, state) {
      int? id;
      if (state.extra is ViewPropertyDetailsScreenArguments) {
        id = (state.extra as ViewPropertyDetailsScreenArguments).id;
      } else if (state.pathParameters['id'] != null) {
        id = int.tryParse(state.pathParameters['id']!);
      }
      if (id == null) {
        return const Error404Screen();
      }
      return ViewPropertyDetailsManagerScreen(id: id);
    },
  ),
  GoRoute(
    path: AppRoutes.favoritesPropertyManageScreen,
    builder: (context, state) => FavoritesPropertyManage(),
  ),
  GoRoute(
    path: AppRoutes.editPropertyManageScreen,
    builder: (context, state) {
      int? id;
      int index = 0;
      if (state.extra is EditPropertyScreenArguments) {
        final args = state.extra as EditPropertyScreenArguments;
        id = args.id;
        index = args.index;
      } else if (state.pathParameters['id'] != null) {
        id = int.tryParse(state.pathParameters['id']!);
      }
      if (id == null) {
        return const Error404Screen();
      }
      return EditPropertyScreen(id: id, index: index);
    },
  ),

  // dashboard screens
  GoRoute(
    path: AppRoutes.renterDashboardScreen,
    builder: (context, state) => RenterDashBoardScreen(),
  ),
  GoRoute(
    path: AppRoutes.ownerDashboardScreen,
    builder: (context, state) => OwnerDashBoardScreen(),
  ),

  // contract screen
  GoRoute(
    path: AppRoutes.contractScreen,
    builder: (context, state) {
      int? contractId;
      if (state.extra is ContractScreenArguments) {
        contractId = (state.extra as ContractScreenArguments).contractId;
      } else if (state.pathParameters['id'] != null) {
        contractId = int.tryParse(state.pathParameters['id']!);
      }
      if (contractId == null) {
        return const Error404Screen();
      }
      return ContractScreen(contractId: contractId);
    },
  ),

  // chatBoot screen
  GoRoute(
    path: AppRoutes.chatBootScreen,
    builder: (context, state) => ChatBootScreen(),
  ),

  // roommate screen
  GoRoute(
    path: AppRoutes.roommateScreen,
    builder: (context, state) => RoommateScreen(),
  ),
];

// arguments classes
class ContractScreenArguments {
  final int contractId;
  ContractScreenArguments({required this.contractId});
}

class TwoFactorAuthArguments {
  final String email;
  final String password;
  final bool rememberMe;
  TwoFactorAuthArguments({
    required this.email,
    required this.password,
    required this.rememberMe,
  });
}

class ChatScreenArguments {
  final String userId;
  ChatScreenArguments({required this.userId});
}

class ViewPropertyDetailsScreenArguments {
  final int id;
  ViewPropertyDetailsScreenArguments({required this.id});
}

class EditPropertyScreenArguments {
  final int id;
  final int index;
  EditPropertyScreenArguments({required this.id, required this.index});
}

class ProfileScreenArguments {
  final String? userId;
  ProfileScreenArguments({this.userId});
}
