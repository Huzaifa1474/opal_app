import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

import 'screens/welcome_screen.dart';
import 'screens/welcome_emblem_screen.dart';
import 'screens/phone_usage_screen.dart';
import 'screens/habit_selection_screen.dart';
import 'screens/plan_usage_screen.dart';
import 'screens/age_selection_screen.dart';
import 'screens/blocks_screen.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/work_time_session_screen.dart';

void main() {
  runApp(const OpalApp());
}

class OpalApp extends StatelessWidget {
  const OpalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Opal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme(),
      home: const WelcomeScreen(),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/welcome':
            return _fade(const WelcomeScreen());
          case '/welcome-emblem':
            return _fade(const WelcomeEmblemScreen());
          case '/phone-usage':
            return _fade(const PhoneUsageScreen());
          case '/habit':
            return _fade(const HabitSelectionScreen());
          case '/plan':
            return _fade(const PlanUsageScreen());
          case '/age':
            return _fade(const AgeSelectionScreen());
          case '/blocks':
            return _fade(const BlocksScreen());
          case '/home':
            return _fade(const HomeDashboardScreen());
          case '/work-time':
            return _fade(const WorkTimeSessionScreen());
          default:
            return _fade(const WelcomeScreen());
        }
      },
    );
  }

  PageRoute _fade(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => screen,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
