import 'package:flutter/material.dart';
import 'models/booking.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const EventBookingApp());
}

class EventBookingApp extends StatefulWidget {
  const EventBookingApp({super.key});

  @override
  State<EventBookingApp> createState() => _EventBookingAppState();
}

class _EventBookingAppState extends State<EventBookingApp> {
  final List<Booking> _userBookings = [];

  void _addBooking(Booking booking) {
    setState(() {
      _userBookings.add(booking);
    });
  }

  void _removeBooking(String bookingId) {
    setState(() {
      _userBookings.removeWhere((b) => b.bookingId == bookingId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Event Booking App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.getRoutes(_userBookings, _addBooking, _removeBooking),
      onGenerateRoute: (settings) =>
          AppRoutes.onGenerateRoute(settings, _addBooking),
    );
  }
}
