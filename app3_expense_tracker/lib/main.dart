import 'package:flutter/material.dart';
import 'screens/budget_home_screen.dart';
import 'theme/nordic_theme.dart';

void main() {
  runApp(const SpendFlowApp());
}

class SpendFlowApp extends StatelessWidget {
  const SpendFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spend Flow',
      debugShowCheckedModeBanner: false,
      theme: NordicTheme.light(),
      home: const BudgetHomeScreen(),
    );
  }
}
