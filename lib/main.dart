import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'splash.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'report_page.dart';
import 'map_page.dart';
import 'my_reports_page.dart';
import 'leaderboard_page.dart';
import 'achievements_page.dart';
import 'feedback_page.dart';
import 'Signup_page.dart';
import 'user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDcIzZGY2yZCGhQNvNGMFWxTNS6OOX9V80",
      appId: "1:632711479829:android:9f2d56ad9ceae395b4441c",
      messagingSenderId: "632711479829",
      projectId: "civic-report-76d69",
      databaseURL: "https://civic-report-76d69-default-rtdb.asia-southeast1.firebasedatabase.app/",
      storageBucket: "civic-report-76d69.appspot.com",
    ),
  );

  runApp(const CivicSynergyApp());
}

class CivicSynergyApp extends StatelessWidget {
  const CivicSynergyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Civic Synergy',
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/home': (context) =>  HomePage(),
          '/login': (context) => const LoginPage(),
          '/signup': (context) => const SignUpPage(),
          '/report': (context) =>  ReportPage(),
          '/map': (context) => const MapScreen(),
          '/myReports': (context) => const MyReportsPage(),
          '/leaderboard': (context) => const LeaderboardPage(),
          '/achievements': (context) =>  AchievementsPage(),
          '/feedback': (context) =>  FeedbackPage(),
        },
      ),
    );
  }
}
