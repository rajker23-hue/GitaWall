import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/app_shell.dart';

class GitaWallApp extends StatelessWidget {
  const GitaWallApp({super.key, required this.prefs});
  final SharedPreferences? prefs;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'GitaWall',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFF101014),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFC6A15B),
            brightness: Brightness.dark,
          ),
        ),
        home: AppShell(prefs: prefs),
      );
}
