import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'decor.dart';
import 'home_page.dart';
import 'login_page.dart';

Future<void> main() async {
  // Obligatoire avant de lire la mémoire dans main.
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final connecte = prefs.getBool('connecte') ?? false;

  runApp(MyApp(connecte: connecte));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.connecte});

  final bool connecte;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      // Permet de tirer la liste avec la souris dans Chrome.
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
        },
      ),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: framboise,
          primary: framboise,
          surface: creme,
          onSurface: prune,
        ),
        scaffoldBackgroundColor: creme,
        appBarTheme: const AppBarTheme(
          backgroundColor: babyPink,
          foregroundColor: prune,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 24,
            color: prune,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(220, 52),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: prune,
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: connecte ? const HomePage() : const LoginPage(),
    );
  }
}