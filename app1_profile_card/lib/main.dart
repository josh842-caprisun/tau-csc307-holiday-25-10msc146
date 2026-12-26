import 'package:flutter/material.dart';
import 'models/student_identity.dart';
import 'screens/profile_screen.dart';
import 'theme/nordic_theme.dart';

void main() {
  runApp(const CampusProfileApp());
}

class CampusProfileApp extends StatefulWidget {
  const CampusProfileApp({super.key, this.initialDarkMode = false});

  final bool initialDarkMode;

  @override
  State<CampusProfileApp> createState() => _CampusProfileAppState();
}

class _CampusProfileAppState extends State<CampusProfileApp> {
  late bool _isDarkMode = widget.initialDarkMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Profile',
      debugShowCheckedModeBanner: false,
      theme: NordicTheme.light(),
      darkTheme: NordicTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: ProfileScreen(
        identity: StudentIdentity.joshua,
        isDarkMode: _isDarkMode,
        onToggleTheme: (val) => setState(() => _isDarkMode = val),
      ),
    );
  }
}
