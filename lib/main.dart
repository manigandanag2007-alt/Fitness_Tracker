import 'package:fitness_app/pages/1getstarted.dart';
import 'package:fitness_app/pages/41_home_page.dart';
import 'package:fitness_app/pages/42_profile_page.dart';
import 'package:fitness_app/pages/43_exercise_page.dart';
import 'package:fitness_app/pages/44_settings_page.dart';
import 'package:fitness_app/pages/45_history_page.dart';
import 'package:fitness_app/pages/46_signOut_page.dart';
import 'package:flutter/material.dart';
import 'package:fitness_app/util/responsive.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatefulWidget {
  const FlutterApp({super.key});

  @override
  State<FlutterApp> createState() => _FlutterAppState();
}

class _FlutterAppState extends State<FlutterApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GetStarted(), // Start with GetStarted page
      routes: {
        '/dashboard': (context) => const HomePage(),
        '/profile': (context) => const Profile(),
        '/exercise': (context) => const Exercise(),
        '/settings': (context) => const Settings(),
        '/history': (context) => const History(),
        '/login': (context) => const SignOut(),
      },
    );
  }
}
