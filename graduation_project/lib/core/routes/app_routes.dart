// https://marn-six.vercel.app
abstract class AppRoutes {
  // blank screens
  static const blankScreen = "/blankScreen";
  // static screens
  static const aboutMarnScreen = "/aboutMarnScreen";
  static const contactScreen = "/contactScreen";
  static const error404Screen = "/error404Screen";
  static const faqScreen = '/faqScreen';
  static const howItWorksScreen = "/howItWorksScreen";
  static const privacyPolicyScreen = "/privacyPolicyScreen";
  static const termsOfUseScreen = "/termsOfUseScreen";
  // auth screens
  static const splashScreen = "/";
  static const resetPasswordScreen = "/reset-password";
  static const confirmEmailScreen = "/confirm-email";
  static const signUpScreen = "/signup";
  static const loginScreen = "/login";
  static const forgotPasswordScreen = "/forgot-password";
  static const twoFactorAuthScreen = "/twoFactorAuthScreen";
  // main screens
  static const mainLayoutScreen = "/mainLayoutScreen";
  // setting screens
  static const settingScreen = "/settingScreen";
  // chat screens
  static const listChatsScreen = "/listChatsScreen";
  static const chatScreen = "/chatScreen";
  // profile screens
  static const profileScreen = "/profileScreen";
  static const editProfileScreen = "/profile/editProfile";
  static const changePasswordScreen = "/profile/changePassword";
  static const toggleTwoFactorAuthScreen = "/profile/toggleTwoFactorAuthScreen";
  static const identityVerificationScreen =
      "/profile/identityVerificationScreen";
  static const editRoommatePreferencesScreen =
      "/profile/editRoommatePreferencesScreen";

  // property screens
  static const addPropertyManageScreen = "/addPropertyManageScreen";
  static const myPropertiesScreen = "/myPropertiesScreen";
  static const viewPropertyDetailsScreen = "/viewPropertyDetailsScreen";
  static const favoritesPropertyManageScreen = "/favoritesPropertyManageScreen";
  static const editPropertyManageScreen = "/editPropertyManageScreen";

  // dashboard screens
  static const renterDashboardScreen = "/renterDashboardScreen";
  static const ownerDashboardScreen = "/owner-dashboard";

  // contract screen
  static const contractScreen = "/contractScreen";

  // chatBoot screen
  static const chatBootScreen = "/chatBootScreen";

  // roommate screen
  static const roommateScreen = "/roommateScreen";
}
