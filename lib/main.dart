import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/poll_details_screen.dart';
import 'screens/create_poll_screen.dart';
import 'screens/results_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const PredictApp());
}

class PredictApp extends StatelessWidget {
  const PredictApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Predict',
      theme: buildPredictTheme(),
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      routes: {
        '/login': (c) => const LoginScreen(),
        '/home': (c) => const HomeScreen(),
        '/create': (c) => const CreatePollScreen(),
        '/leaderboard': (c) => const LeaderboardScreen(),
        '/profile': (c) => const ProfileScreen(),
        '/settings': (c) => const SettingsScreen(),
        '/results': (c) => const ResultsScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/poll') {
          final args = settings.arguments as Map<String, dynamic>?;
          return MaterialPageRoute(
            builder: (_) => PollDetailsScreen(pollId: args?['id'] ?? ''),
          );
        }
        return null;
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.hasData ? const HomeScreen() : const LoginScreen();
      },
    );
  }
}
