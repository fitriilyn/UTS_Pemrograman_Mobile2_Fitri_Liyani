import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/profil_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color softPinkPrimary = Color(0xFFEC407A);
    const Color softBlueSecondary = Color(0xFF42A5F5);
    final String? poppinsFont = GoogleFonts.poppins().fontFamily;

    final lightTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: poppinsFont,
      scaffoldBackgroundColor: const Color(0xFFFDF8FA),
      colorScheme: ColorScheme.fromSeed(
        seedColor: softPinkPrimary,
        primary: softPinkPrimary,
        secondary: softBlueSecondary,
        surface: const Color(0xFFFDF8FA),
        brightness: Brightness.light,
      ),
    );

    final darkTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: poppinsFont,
      scaffoldBackgroundColor: const Color(0xFF141218),
      colorScheme: ColorScheme.fromSeed(
        seedColor: softPinkPrimary,
        primary: const Color(0xFFF48FB1),
        secondary: const Color(0xFF90CAF9),
        surface: const Color(0xFF1E1B24),
        brightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Pemrograman Mobile 2',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: ProfilPage(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}