class Hotel {
  const Hotel({
    required this.name,
    required this.location,
    required this.price,
    required this.rating,
    required this.image,
    this.review = '6.8K review',
    this.description = '',
  });

  final String name;
  final String location;
  final String price;
  final double rating;
  final String image;
  final String review;
  final String description;

  int get nightlyRate {
    final digits = RegExp(r'\d+').firstMatch(price)?.group(0);
    return int.tryParse(digits ?? '') ?? 0;
  }

  String totalForNights(int nights) => '\$${nightlyRate * nights}';
}

class BookingDraft {
  const BookingDraft({
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
  });

  final Hotel hotel;
  final DateTime checkIn;
  final DateTime checkOut;

  int get nights {
    final days = checkOut.difference(checkIn).inDays;
    return days <= 0 ? 1 : days;
  }

  int get total => hotel.nightlyRate * nights;
  String get totalPrice => '\$$total';

  String get checkInLabel => _formatDate(checkIn);
  String get checkOutLabel => _formatDate(checkOut);
  String get dateRangeLabel => '$checkInLabel - $checkOutLabel';

  String get id =>
      '${hotel.name}-${checkIn.toIso8601String()}-${checkOut.toIso8601String()}';

  static String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class BookingRecord {
  const BookingRecord({
    required this.id,
    required this.hotelName,
    required this.location,
    required this.image,
    required this.checkIn,
    required this.checkOut,
    required this.totalPrice,
  });

  factory BookingRecord.fromDraft(BookingDraft draft) {
    return BookingRecord(
      id: draft.id,
      hotelName: draft.hotel.name,
      location: draft.hotel.location,
      image: draft.hotel.image,
      checkIn: draft.checkInLabel,
      checkOut: draft.checkOutLabel,
      totalPrice: draft.totalPrice,
    );
  }

  final String id;
  final String hotelName;
  final String location;
  final String image;
  final String checkIn;
  final String checkOut;
  final String totalPrice;
}
