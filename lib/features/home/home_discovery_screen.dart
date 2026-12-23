import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/expedition_image.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/basecamp.dart';
import '../../data/models/gear_item.dart';
import 'gear_detail_sheet.dart';

class HomeDiscoveryScreen extends StatelessWidget {
  const HomeDiscoveryScreen({
    super.key,
    required this.onOpenExplore,
  });

  final VoidCallback onOpenExplore;

  void _showLocationPicker(BuildContext context) {
    final state = AppScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select Basecamp Region', style: AppTextStyles.display(20)),
              const SizedBox(height: 12),
              ...MockData.locations.map((loc) {
                final selected = loc == state.selectedLocation;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.location_on_rounded,
                    color: selected
                        ? AppColors.primaryOrange
                        : AppColors.textMuted,
                  ),
                  title: Text(
                    loc,
                    style: AppTextStyles.body(
                      14.5,
                      weight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  trailing: selected
                      ? const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primaryOrange,
                        )
                      : null,
                  onTap: () {
                    state.setLocation(loc);
                    Navigator.of(ctx).pop();
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showBasecampSheet(BuildContext context, Basecamp camp) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderStrong,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ExpeditionImage(
                assetPath: camp.imageAsset,
                width: double.infinity,
                height: 160,
                borderRadius: BorderRadius.circular(20),
              ),
              const SizedBox(height: 14),
              Text(camp.name, style: AppTextStyles.display(22)),
              const SizedBox(height: 4),
              Text(
                '${camp.subtitle} · ${camp.temperatureC}°C ${camp.condition}',
                style: AppTextStyles.body(13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 10),
              Text(
                camp.description,
                style: AppTextStyles.body(13.5, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: camp.amenities
                    .map(
                      (a) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.forestOliveSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          a,
                          style: AppTextStyles.body(
                            11.5,
                            weight: FontWeight.w600,
                            color: AppColors.forestOliveText,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    camp.formattedPrice,
                    style: AppTextStyles.display(
                      19,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Pitch pass reserved at ${camp.name}.'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Reserve Spot',
                      style: AppTextStyles.body(
                        13.5,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final gearList = state.homeFilteredGear;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 108),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GOOD MORNING, ${state.firstName}',
                        style: AppTextStyles.label(
                          11,
                          weight: FontWeight.w600,
                          color: AppColors.textMuted,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () => _showLocationPicker(context),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 18,
                              color: AppColors.primaryOrange,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                state.selectedLocation,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.display(
                                  16.5,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Order #CB-409 is ready at Dago Outpost Locker B4.',
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.homeCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = MockData.homeCategories[index];
                  final active = cat == state.selectedHomeCategory;
                  return GestureDetector(
                    onTap: () => state.setHomeCategory(cat),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: active ? AppColors.obsidian : AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: active ? AppColors.obsidian : AppColors.border,
                        ),
                      ),
                      child: Text(
                        cat,
                        style: AppTextStyles.body(
                          13.5,
                          weight: active ? FontWeight.w600 : FontWeight.w500,
                          color: active ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recommended Gear & Kits',
                  style: AppTextStyles.display(18.5, weight: FontWeight.w700),
                ),
                GestureDetector(
                  onTap: onOpenExplore,
                  child: Text(
                    'See All',
                    style: AppTextStyles.body(
                      13.5,
                      weight: FontWeight.w600,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 266,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: gearList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  return _GearDiscoveryCard(
                    gear: gearList[index],
                    onTap: () => showGearDetailSheet(context, gearList[index]),
                  );
                },
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Trending Basecamps',
                  style: AppTextStyles.display(18.5, weight: FontWeight.w700),
                ),
                GestureDetector(
                  onTap: onOpenExplore,
                  child: Text(
                    'Map View',
                    style: AppTextStyles.body(
                      13.5,
                      weight: FontWeight.w600,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ...MockData.basecamps.map(
              (camp) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _BasecampTile(
                  camp: camp,
                  onTap: () => _showBasecampSheet(context, camp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GearDiscoveryCard extends StatelessWidget {
  const _GearDiscoveryCard({
    required this.gear,
    required this.onTap,
  });

  final GearItem gear;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 222,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExpeditionImage(
              assetPath: gear.imageAsset,
              width: double.infinity,
              height: 132,
              borderRadius: BorderRadius.circular(14),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.forestOliveSoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'RENT / BUY',
                    style: AppTextStyles.label(
                      9.5,
                      weight: FontWeight.w700,
                      color: AppColors.forestOliveText,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: AppColors.starAmber,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${gear.rating}',
                      style: AppTextStyles.body(
                        12.5,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              gear.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.display(15.5, weight: FontWeight.w700),
            ),
            const SizedBox(height: 3),
            Text(
              '${gear.weightLabel} · ${gear.specLabel}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body(12, color: AppColors.textSecondary),
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  gear.formattedRentPrice,
                  style: AppTextStyles.body(
                    14,
                    weight: FontWeight.w700,
                    color: AppColors.primaryOrange,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '· ${gear.buyPriceLabel}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body(11.5, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BasecampTile extends StatelessWidget {
  const _BasecampTile({
    required this.camp,
    required this.onTap,
  });

  final Basecamp camp;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              ExpeditionImage(
                assetPath: camp.imageAsset,
                width: 68,
                height: 68,
                borderRadius: BorderRadius.circular(14),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      camp.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.display(15.5, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      camp.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body(
                        12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.forestOliveSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            camp.statusBadge,
                            style: AppTextStyles.label(
                              9.5,
                              weight: FontWeight.w700,
                              color: AppColors.forestOliveText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          camp.formattedPrice,
                          style: AppTextStyles.body(
                            13,
                            weight: FontWeight.w700,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
