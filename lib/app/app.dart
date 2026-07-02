import 'package:flutter/material.dart';

import '../widget/splash.dart';
import 'theme/app_theme.dart';

class UjaaApp extends StatelessWidget {
  const UjaaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ujaa',
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
