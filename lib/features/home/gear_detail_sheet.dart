import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/expedition_image.dart';
import '../../data/models/gear_item.dart';
import '../../core/state/app_state.dart';

/// Shared bottom sheet for viewing gear details, adding to a kit, or booking.
void showGearDetailSheet(BuildContext context, GearItem gear) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) {
      final state = AppScope.of(context);
      final isBooked = state.isBooked(gear.id);

      return Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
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
            Stack(
              children: [
                ExpeditionImage(
                  assetPath: gear.imageAsset,
                  width: double.infinity,
                  height: 190,
                  borderRadius: BorderRadius.circular(20),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.obsidian.withOpacity(0.75),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      gear.availabilityBadge,
                      style: AppTextStyles.label(
                        10,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    gear.name,
                    style: AppTextStyles.display(22, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: AppColors.starAmber,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${gear.rating}',
                      style: AppTextStyles.body(14, weight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${gear.outpostName} · ${gear.weightLabel} · ${gear.specLabel}',
              style: AppTextStyles.body(13, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            Text(
              gear.description,
              style: AppTextStyles.body(
                13.5,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  gear.formattedRentPrice,
                  style: AppTextStyles.display(
                    20,
                    color: AppColors.primaryOrange,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '· ${gear.buyPriceLabel}',
                  style: AppTextStyles.body(
                    13.5,
                    weight: FontWeight.w500,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      state.addItemToKit(gear.id);
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Added ${gear.shortName} to ${state.selectedKit.name}',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.backpack_outlined, size: 18),
                    label: Text(
                      'Add to Kit',
                      style: AppTextStyles.body(
                        14,
                        weight: FontWeight.w600,
                        color: AppColors.obsidian,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      foregroundColor: AppColors.obsidian,
                      side: const BorderSide(color: AppColors.borderStrong),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CiboPrimaryButton(
                    height: 52,
                    backgroundColor:
                        isBooked ? AppColors.forestOlive : AppColors.primaryOrange,
                    label: isBooked ? 'Booked' : 'Book Rental',
                    onPressed: () {
                      state.toggleBookItem(gear.id);
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isBooked
                                ? 'Removed booking for ${gear.shortName}'
                                : '${gear.shortName} reserved for pickup!',
                          ),
                        ),
                      );
                    },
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
