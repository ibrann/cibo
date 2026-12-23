enum TripStatus { ready, scheduled }

class TripEvent {
  const TripEvent({
    required this.id,
    required this.dayOfMonth,
    required this.dateLabel,
    required this.title,
    required this.details,
    required this.location,
    required this.orderCode,
    required this.status,
  });

  final String id;
  final int dayOfMonth;
  final String dateLabel;
  final String title;
  final String details;
  final String location;
  final String orderCode;
  final TripStatus status;
}
