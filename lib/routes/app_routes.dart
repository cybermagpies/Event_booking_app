import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../models/event.dart';
import '../screens/event_detail_screen.dart';
import '../screens/home_screen.dart';
import '../screens/my_bookings_screen.dart';

class EventDetailArguments {
  final Event event;
  final Function(Booking) onBookEvent;

  EventDetailArguments({required this.event, required this.onBookEvent});
}

class AppRoutes {
  static const String home = '/';
  static const String eventDetail = '/event-detail';
  static const String myBookings = '/my-bookings';

  static Map<String, WidgetBuilder> getRoutes(
    List<Booking> userBookings,
    Function(Booking) onBookEvent,
    Function(String) onCancelBooking,
  ) {
    return {
      home: (context) => HomeScreen(
        userBookings: userBookings,
        onBookEvent: onBookEvent,
        onCancelBooking: onCancelBooking,
      ),
      myBookings: (context) => MyBookingsScreen(
        bookings: userBookings,
        onCancelBooking: onCancelBooking,
      ),
    };
  }

  static Route<dynamic>? onGenerateRoute(
    RouteSettings settings,
    Function(Booking) onBookEvent,
  ) {
    if (settings.name == eventDetail) {
      final args = settings.arguments as EventDetailArguments;
      return MaterialPageRoute(
        builder: (context) =>
            EventDetailScreen(event: args.event, onBookEvent: args.onBookEvent),
      );
    }
    return null;
  }
}
