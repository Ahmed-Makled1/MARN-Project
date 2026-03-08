import 'package:flutter/material.dart';
import 'package:MARN/features/auth/representation/ui/screens/login_screen.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 5));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo "M"
            Container(
              padding: EdgeInsets.all(size.width * 0.05),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFAD8B73), Color(0xFFCEAB93)],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x3F000000),
                    blurRadius: 50,
                    offset: Offset(0, 25),
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: const Text(
                'M',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontFamily: 'Segoe UI Emoji',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            SizedBox(height: size.height * 0.05),

            // Text "MARN"
            const Text(
              'MARN',
              style: TextStyle(
                color: Color(0xFF3D3128),
                fontSize: 48,
                fontFamily: 'Segoe UI Emoji',
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),

            SizedBox(height: size.height * 0.02),

            // Subtitle
            const Text(
              'Find Your Perfect Home',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF8B7355),
                fontSize: 16,
                fontFamily: 'Segoe UI Emoji',
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: size.height * 0.05),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(Colors.white),
                SizedBox(width: 8),
                _buildDot(Colors.white70),
                SizedBox(width: 8),
                _buildDot(Colors.white38),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
