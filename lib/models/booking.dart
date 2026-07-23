class Booking {
  final String bookingId;
  final String eventId;
  final String eventTitle;
  final String eventImageUrl;
  final String eventDate;
  final String eventLocation;
  final int ticketCount;
  final double totalPrice;
  final DateTime bookingTimestamp;

  Booking({
    required this.bookingId,
    required this.eventId,
    required this.eventTitle,
    required this.eventImageUrl,
    required this.eventDate,
    required this.eventLocation,
    required this.ticketCount,
    required this.totalPrice,
    required this.bookingTimestamp,
  });
}
