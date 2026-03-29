import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/features/chat/presentation/ui/screens/users_list_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/app_drawer.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class MainLayoutScreen extends StatefulWidget {
  final String token;
  const MainLayoutScreen({super.key, required this.token});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 1;
  late List<Widget> pages;
  @override
  void initState() {
    super.initState();
    pages = [
      Center(child: Text("Search Page")),
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Home Page"), Text("Token:"), Text(widget.token)],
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
