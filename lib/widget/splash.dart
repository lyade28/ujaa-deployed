import 'package:flutter/material.dart';

import '../core/services/jwt.service.dart';
import '../views/OnBoarding screens/begin.dart';
import '../views/OnBoarding screens/pinCode.dart';
import 'colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final JwtService _jwtService = JwtService();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _navigateBasedOnToken();
  }

  void _navigateBasedOnToken() async {
    String? phoneNumber = await _jwtService.getSubject();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (phoneNumber != null) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
              builder: (context) => PinCode(
                    phoneNumber: phoneNumber,
                  )),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const Begin()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondary,
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 200.0,
        ),
      ),
    );
  }
}
