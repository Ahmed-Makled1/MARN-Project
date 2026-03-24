import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/app_drawer.dart';
import 'package:MARN/features/main_layout/presentation/ui/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 0;

  final pages = [
    Center(child: Text("Search Page")),
    Center(child: Text("Home Page")),
    Center(child: Text("Chat Page")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kTransparent,
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: AppColor.kTransparent,
      ),
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }
}
