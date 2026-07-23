import 'package:flutter_test/flutter_test.dart';
import 'package:event_booking_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EventBookingApp());
    expect(find.text('Event Ticket Booking'), findsOneWidget);
  });
}
