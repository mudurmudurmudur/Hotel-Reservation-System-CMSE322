import 'package:flutter/material.dart';

import 'data.dart';
import 'screens.dart';

void main() {
  runApp(const Hotel23App());
}

class Hotel23App extends StatelessWidget {
  const Hotel23App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel23',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF7FAFE),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
      ),
      initialRoute: LandingScreen.route,
      routes: {
        LandingScreen.route: (_) => const LandingScreen(),
        SignInScreen.route: (_) => const SignInScreen(),
        SignUpScreen.route: (_) => const SignUpScreen(),
        OnboardingScreen.route: (_) => const OnboardingScreen(),
        HomeScreen.route: (_) => const HomeScreen(),
        HotelDetailScreen.route: (_) => const HotelDetailScreen(),
        HotelDetailScreen.santoriniRoute: (_) =>
            const HotelDetailScreen.santorini(),
        HotelDetailScreen.hotelRoyalRoute: (_) =>
            const HotelDetailScreen.hotelRoyal(),
        BookingDateScreen.route: (_) => const BookingDateScreen(),
        PaymentMethodScreen.route: (_) => const PaymentMethodScreen(),
        PaymentStatusScreen.route: (_) => const PaymentStatusScreen(),
        MyBookingsScreen.route: (_) => const MyBookingsScreen(),
      },
    );
  }
}
