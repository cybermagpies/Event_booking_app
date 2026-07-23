import 'package:flutter/material.dart';
import '../data/mock_events.dart';
import '../models/booking.dart';
import '../models/event.dart';
import '../routes/app_routes.dart';
import '../widgets/event_card.dart';
import 'my_bookings_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Booking> userBookings;
  final Function(Booking) onBookEvent;
  final Function(String) onCancelBooking;

  const HomeScreen({
    super.key,
    required this.userBookings,
    required this.onBookEvent,
    required this.onCancelBooking,
  });

  void _navigateToDetail(BuildContext context, Event event) {
    Navigator.pushNamed(
      context,
      AppRoutes.eventDetail,
      arguments: EventDetailArguments(event: event, onBookEvent: onBookEvent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Event Ticket Booking'),
          bottom: const TabBar(
            indicatorColor: Colors.amber,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.event), text: 'All Events'),
              Tab(icon: Icon(Icons.star), text: 'Featured'),
              Tab(icon: Icon(Icons.confirmation_number), text: 'My Bookings'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: mockEvents.length,
              itemBuilder: (context, index) {
                final event = mockEvents[index];
                return EventCard(
                  event: event,
                  onTap: () => _navigateToDetail(context, event),
                );
              },
            ),
            ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: mockEvents.where((e) => e.price > 40).length,
              itemBuilder: (context, index) {
                final featured = mockEvents
                    .where((e) => e.price > 40)
                    .toList()[index];
                return EventCard(
                  event: featured,
                  onTap: () => _navigateToDetail(context, featured),
                );
              },
            ),
            MyBookingsScreen(
              bookings: userBookings,
              onCancelBooking: onCancelBooking,
            ),
          ],
        ),
      ),
    );
  }
}
