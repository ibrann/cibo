class GearItem {
  const GearItem({
    required this.id,
    required this.name,
    required this.shortName,
    required this.category,
    required this.tags,
    required this.weightLabel,
    required this.weightGrams,
    required this.specLabel,
    required this.rentPricePerDay,
    required this.buyPriceLabel,
    required this.rating,
    required this.reviewCount,
    required this.outpostName,
    required this.distanceKm,
    required this.availabilityBadge,
    required this.imageAsset,
    required this.description,
    this.isRentAndBuy = true,
  });

  final String id;
  final String name;
  final String shortName;
  final String category;
  final List<String> tags;
  final String weightLabel;
  final int weightGrams;
  final String specLabel;
  final int rentPricePerDay; // in thousands of IDR (e.g. 145 => Rp 145K)
  final String buyPriceLabel;
  final double rating;
  final int reviewCount;
  final String outpostName;
  final double distanceKm;
  final String availabilityBadge;
  final String imageAsset;
  final String description;
  final bool isRentAndBuy;

  String get formattedRentPrice => 'Rp ${rentPricePerDay}K/day';
  String get formattedRentShort => 'Rp ${rentPricePerDay}K/d';
}
