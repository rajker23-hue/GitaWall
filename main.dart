import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Preferences are helpful but must never prevent the app from opening.
  SharedPreferences? prefs;
  try {
    prefs = await SharedPreferences.getInstance();
  } catch (error, stack) {
    debugPrint('GitaWall: preferences unavailable: $error');
    debugPrintStack(stackTrace: stack);
  }

  runApp(GitaWallApp(prefs: prefs));
}
