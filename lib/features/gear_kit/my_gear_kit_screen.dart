import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/cibo_text_field.dart';
import '../../core/widgets/expedition_image.dart';
import '../../data/models/gear_item.dart';
import '../home/gear_detail_sheet.dart';

class MyGearKitScreen extends StatelessWidget {
  const MyGearKitScreen({super.key});

  void _showNewKitDialog(BuildContext context) {
    final controller = TextEditingController();
    var useOrange = true;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                24,
                22,
                24,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create New Gear Kit', style: AppTextStyles.display(22)),
                  const SizedBox(height: 16),
                  CiboTextField(
                    label: 'Kit Name',
                    controller: controller,
                    hintText: 'e.g. Mt. Prau Sunrise Camp',
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      ChoiceChip(
                        label: const Text('Expedition Orange'),
                        selected: useOrange,
                        onSelected: (_) => setModalState(() => useOrange = true),
                        selectedColor: AppColors.primaryOrangeSoft,
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Forest Olive'),
                        selected: !useOrange,
                        onSelected: (_) =>
                            setModalState(() => useOrange = false),
                        selectedColor: AppColors.forestOliveSoft,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  CiboPrimaryButton(
                    label: 'Create Kit',
                    onPressed: () {
                      final name = controller.text.trim();
                      if (name.isEmpty) return;
                      AppScope.of(context).createKit(name, useOrange: useOrange);
                      Navigator.of(ctx).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final selectedKit = state.selectedKit;
    final totalPrice = state.totalDailyPriceForKit(selectedKit);
    final kitItems = selectedKit.itemIds
        .map(state.findGearById)
        .whereType<GearItem>()
        .toList();

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 108),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My Gear Kit',
                        style: AppTextStyles.display(26, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${state.kits.length} expedition folders · ${state.totalSavedItems} saved items',
                        style: AppTextStyles.body(
                          13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _showNewKitDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.obsidian,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    '+ New Kit',
                    style: AppTextStyles.body(
                      12.5,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 194,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: state.kits.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final kit = state.kits[index];
                  final isSelected = kit.id == selectedKit.id;
                  return GestureDetector(
                    onTap: () => state.selectKit(kit.id),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 164,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? kit.accentColor
                              : AppColors.border,
                          width: isSelected ? 1.6 : 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 44,
                            height: 4,
                            decoration: BoxDecoration(
                              color: kit.accentColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 8),
                          ExpeditionImage(
                            assetPath: kit.coverAsset,
                            width: double.infinity,
                            height: 78,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            kit.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.display(
                              14.5,
                              weight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${kit.savedItemsCount} items · ${kit.totalWeightKg} kg',
                            style: AppTextStyles.body(
                              11.5,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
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
                Expanded(
                  child: Text(
                    selectedKit.name.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.label(
                      11,
                      weight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    state.bookAllInSelectedKit();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Booked all items in ${selectedKit.name} (Rp ${totalPrice}K/d). Added to Trips!',
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Book All · Rp ${totalPrice}K/d',
                    style: AppTextStyles.body(
                      13,
                      weight: FontWeight.w700,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...kitItems.map(
              (gear) {
                final booked = state.isBooked(gear.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: () => showGearDetailSheet(context, gear),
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
                              assetPath: gear.imageAsset,
                              width: 58,
                              height: 58,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    gear.shortName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.display(
                                      15,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.surfaceMuted,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          gear.weightLabel,
                                          style: AppTextStyles.body(
                                            11,
                                            weight: FontWeight.w600,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        gear.formattedRentShort,
                                        style: AppTextStyles.body(
                                          13,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                state.toggleBookItem(gear.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      booked
                                          ? 'Cancelled ${gear.shortName} booking.'
                                          : '${gear.shortName} booked for pickup.',
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: booked
                                    ? AppColors.forestOlive
                                    : AppColors.primaryOrange,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                booked ? 'Booked' : 'Book',
                                style: AppTextStyles.body(
                                  12.5,
                                  weight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
