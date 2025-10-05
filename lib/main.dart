import 'package:flutter/material.dart';
import 'core/theme/theme.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/jobs/jobs.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: "/",
      routes: {
        "/": (context) => const SplashScreen(),
        "/jobs": (context) => const JobsScreen(),
      },
    );
  }
}