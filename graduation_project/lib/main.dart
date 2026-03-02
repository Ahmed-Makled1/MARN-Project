import 'package:flutter/material.dart';
import 'package:graduation_project/features/auth/representation/ui/screens/login.dart';

void main() {
  runApp(const MARNApp());
}

class MARNApp extends StatelessWidget {
  const MARNApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MARN', home: Login());
  }
}
