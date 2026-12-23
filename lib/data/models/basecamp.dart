class Basecamp {
  const Basecamp({
    required this.id,
    required this.name,
    required this.location,
    required this.elevationMeters,
    required this.distanceKm,
    required this.pricePerNightK,
    required this.statusBadge,
    required this.imageAsset,
    required this.temperatureC,
    required this.condition,
    required this.description,
    required this.amenities,
  });

  final String id;
  final String name;
  final String location;
  final int elevationMeters;
  final int distanceKm;
  final int pricePerNightK;
  final String statusBadge;
  final String imageAsset;
  final int temperatureC;
  final String condition;
  final String description;
  final List<String> amenities;

  String get formattedPrice => 'Rp ${pricePerNightK}K/night';
  String get subtitle => '$location · ${_formatElevation(elevationMeters)}m ASL · $distanceKm km';

  static String _formatElevation(int meters) {
    final s = meters.toString();
    if (s.length <= 3) return s;
    return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
  }
}

class OutpostPin {
  const OutpostPin({
    required this.id,
    required this.name,
    required this.area,
    required this.gearCount,
    required this.xFraction,
    required this.yFraction,
    required this.isPrimary,
  });

  final String id;
  final String name;
  final String area;
  final int gearCount;
  final double xFraction;
  final double yFraction;
  final bool isPrimary;
}
