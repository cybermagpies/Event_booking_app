import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../models/event.dart';
import '../widgets/ticket_stepper.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;
  final Function(Booking) onBookEvent;

  const EventDetailScreen({
    super.key,
    required this.event,
    required this.onBookEvent,
  });

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  int _ticketQuantity = 1;

  double get _totalPrice => widget.event.price * _ticketQuantity;

  void _confirmBooking() {
    final booking = Booking(
      bookingId:
          'BK-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      eventId: widget.event.id,
      eventTitle: widget.event.title,
      eventImageUrl: widget.event.imageUrl,
      eventDate: widget.event.date,
      eventLocation: widget.event.location,
      ticketCount: _ticketQuantity,
      totalPrice: _totalPrice,
      bookingTimestamp: DateTime.now(),
    );

    widget.onBookEvent(booking);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Successfully booked $_ticketQuantity ticket(s)!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.event.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.event.imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(widget.event.category),
                    backgroundColor: Colors.deepPurple.shade100,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.event.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        color: Colors.deepPurple,
                      ),
                      const SizedBox(width: 8),
                      Text('${widget.event.date} at ${widget.event.time}'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      Expanded(child: Text(widget.event.location)),
                    ],
                  ),
                  const Divider(height: 32),
                  const Text(
                    'About Event',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.event.description,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Tickets:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TicketStepper(
                        quantity: _ticketQuantity,
                        onChanged: (newQty) {
                          setState(() {
                            _ticketQuantity = newQty;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Price:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '\$${_totalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _confirmBooking,
                      child: const Text(
                        'Book Now',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
