import 'package:flutter/material.dart';

class GearKit {
  const GearKit({
    required this.id,
    required this.name,
    required this.accentColor,
    required this.coverAsset,
    required this.itemIds,
    required this.savedItemsCount,
    required this.totalWeightKg,
  });

  final String id;
  final String name;
  final Color accentColor;
  final String coverAsset;
  final List<String> itemIds;
  final int savedItemsCount;
  final double totalWeightKg;

  GearKit copyWith({
    String? name,
    List<String>? itemIds,
    int? savedItemsCount,
    double? totalWeightKg,
  }) {
    return GearKit(
      id: id,
      name: name ?? this.name,
      accentColor: accentColor,
      coverAsset: coverAsset,
      itemIds: itemIds ?? this.itemIds,
      savedItemsCount: savedItemsCount ?? this.savedItemsCount,
      totalWeightKg: totalWeightKg ?? this.totalWeightKg,
    );
  }
}
