import 'package:flutter/material.dart';
import 'screens/notes_home_screen.dart';
import 'theme/nordic_theme.dart';

void main() {
  runApp(const VaultNotesApp());
}

class VaultNotesApp extends StatelessWidget {
  const VaultNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vault Notes',
      debugShowCheckedModeBanner: false,
      theme: NordicTheme.light(),
      home: const NotesHomeScreen(),
    );
  }
}
