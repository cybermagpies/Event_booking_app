import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../widgets/booking_card.dart';

class MyBookingsScreen extends StatelessWidget {
  final List<Booking> bookings;
  final Function(String) onCancelBooking;

  const MyBookingsScreen({
    super.key,
    required this.bookings,
    required this.onCancelBooking,
  });

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 12),
            Text(
              'No bookings yet.',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Explore events to get started!',
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        final booking = bookings[index];
        return BookingCard(
          booking: booking,
          onCancel: () {
            onCancelBooking(booking.bookingId);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Booking canceled successfully')),
            );
          },
        );
      },
    );
  }
}
