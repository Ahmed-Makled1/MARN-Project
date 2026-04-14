import 'dart:async';

import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/utilities/local_storage_variables.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/features/chat/presentation/ui/screens/users_list_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/app_drawer.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 1;
  late List<Widget> pages;
  late StreamSubscription sub;
  late Timer timer;

  void checkToken() async {
    sub = SharedPreferencesHelper.stream.listen((event) {
      if (event.containsKey(LocalStorageVariables.token) &&
          event[LocalStorageVariables.token] == null) {
        _logout();
      }
    });

    timer = Timer.periodic(const Duration(seconds: 30), (_) async {
      final expiration = SharedPreferencesHelper.getString(
        LocalStorageVariables.expiration,
      );

      if (expiration != null &&
          DateTime.parse(expiration).isBefore(DateTime.now())) {
        _logout();
      }
    });
  }

  void _logout() {
    if (!mounted) return;
    Future.delayed(Duration.zero, () {
      if (mounted) {
        context.go(AppRoutes.loginScreen);
      }
    });
  }

  @override
  void dispose() {
    sub.cancel();
    timer.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    checkToken();
    pages = [
      Center(child: Text("Search Page")),
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Home Page")],
        ),
      ),
      UsersListScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.transparent,
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        title: buildAppBar(context),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none)),
        ],
      ),
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }
}
