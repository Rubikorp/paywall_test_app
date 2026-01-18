import 'package:flutter/material.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/paywall/paywall_screen.dart';
import 'features/home/home_screen.dart';
import 'storage/subscription_storage.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionStorage = SubscriptionStorage();

    return MaterialApp(
      title: 'Test Flutter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: FutureBuilder<bool>(
        future: subscriptionStorage.isSubscribed(),
        builder: (context, snapshot) {
          // Root-логика навигации приложения
          // Показываем загрузку во время проверки подписки
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          // Если пользователь подписан - показываем HomeScreen
          // Иначе - OnboardingScreen
          if (snapshot.hasData && snapshot.data == true) {
            return const HomeScreen();
          } else {
            return const OnboardingScreen();
          }
        },
      ),
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/paywall': (context) => const PaywallScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
