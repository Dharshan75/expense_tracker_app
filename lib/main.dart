import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'utils/theme.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UXIFY',

      home: const LoginScreen(),
      theme: AppTheme.lightTheme,
    );
  }
}