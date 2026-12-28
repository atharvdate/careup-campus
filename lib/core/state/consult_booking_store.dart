import 'package:flutter/foundation.dart';

class ConsultBooking {
  final String childName;
  final String reason;
  final String timeSlot;
  final String doctorName;

  const ConsultBooking({
    required this.childName,
    required this.reason,
    required this.timeSlot,
    this.doctorName = 'Dr. Sara Al-Mutairi · Paediatrics',
  });
}

class ConsultBookingStore {
  static final ValueNotifier<ConsultBooking?> activeBooking =
      ValueNotifier<ConsultBooking?>(null);

  static void setBooking(ConsultBooking booking) {
    activeBooking.value = booking;
  }

  static void clearBooking() {
    activeBooking.value = null;
  }
}
