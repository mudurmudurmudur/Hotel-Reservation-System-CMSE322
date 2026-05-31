import 'package:flutter/material.dart';

import 'models.dart';

class AppColors {
  static const background = Color(0xFFF1F6FC);
  static const primary = Color(0xFF2F80ED);
  static const primaryDark = Color(0xFF1559B7);
  static const orange = Color(0xFFFF9F1C);
  static const text = Color(0xFF111827);
  static const muted = Color(0xFF6B7280);
  static const card = Colors.white;
  static const line = Color(0xFFE5EAF2);
}

class AppAssets {
  static const landingPisa = 'assets/images/landing_pisa_hq.jpg';
  static const landingVatican = 'assets/images/landing_vatican_hq.jpg';
  static const landingColosseum = 'assets/images/landing_colosseum_hq.jpg';
  static const landingEiffel = 'assets/images/landing_eiffel_hq.jpg';
  static const signinBg = 'assets/images/signin_bg_hq.jpg';
  static const signupBg = 'assets/images/signup_bg_hq.jpg';
  static const onboardingEiffel = 'assets/images/onboarding_eiffel_hq.jpg';
  static const santorini = 'assets/images/santorini_hq.jpg';
  static const hotelRoyal = 'assets/images/hotel_royal_hq.jpg';
  static const imperialHotel = 'assets/images/imperial_hotel_hq.jpg';
  static const paymentSuccess = 'assets/images/payment_success.png';
  static const bookingsIllustration = 'assets/images/bookings_illustration.png';
  static const visa = 'assets/images/visa.png';
  static const mastercard = 'assets/images/mastercard.png';
  static const bank = 'assets/images/bank.png';
}

class HotelData {
  static const santorini = Hotel(
    name: 'Santorini',
    location: 'Greece',
    price: r'$499/night',
    rating: 4.9,
    image: AppAssets.santorini,
    review: '5.4K review',
    description:
        'Santorini offers a peaceful island stay with whitewashed views, blue sea horizons, bright rooms, and easy access to sunset walks, beaches, and local dining.',
  );

  static const hotelRoyal = Hotel(
    name: 'Hotel Royal',
    location: 'Spain',
    price: r'$320/night',
    rating: 4.7,
    image: AppAssets.hotelRoyal,
    review: '4.1K review',
    description:
        'Hotel Royal is a stylish city escape in Spain with comfortable suites, warm service, elegant interiors, and quick routes to restaurants, shopping, and historic streets.',
  );

  static const imperial = Hotel(
    name: 'Imperial Hotel Vung Tau',
    location: 'Indonesia',
    price: r'$580/night',
    rating: 4.7,
    image: AppAssets.imperialHotel,
    review: '6.8K review',
    description:
        'Imperial Hotel Vung Tau is a bright ocean-side stay with elegant rooms, warm service, beautiful views, and quick access to nearby food, beaches, and local attractions.',
  );

  static const all = [santorini, hotelRoyal, imperial];
}

class BookingStore {
  BookingStore._();

  static final ValueNotifier<List<BookingRecord>> bookings =
      ValueNotifier<List<BookingRecord>>([]);

  static void addOrUpdate(BookingDraft draft) {
    final record = BookingRecord.fromDraft(draft);
    final current = List<BookingRecord>.from(bookings.value);
    final index = current.indexWhere((item) => item.id == record.id);

    if (index >= 0) {
      current[index] = record;
    } else {
      current.insert(0, record);
    }

    bookings.value = current;
  }
}
