import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/expedition_image.dart';
import '../../core/widgets/topo_background.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/basecamp.dart';
import '../../data/models/gear_item.dart';
import '../home/gear_detail_sheet.dart';

class ExploreMapScreen extends StatefulWidget {
  const ExploreMapScreen({
    super.key,
    required this.onBackToHome,
  });

  final VoidCallback onBackToHome;

  @override
  State<ExploreMapScreen> createState() => _ExploreMapScreenState();
}

class _ExploreMapScreenState extends State<ExploreMapScreen> {
  final TextEditingController _searchController = TextEditingController();
  OutpostPin _selectedPin = MockData.outpostPins.first;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  static const _quickTagIcons = {
    'Ultralight': Icons.change_history_rounded,
    'Family Camp': Icons.landscape_outlined,
    'Trail Run': Icons.explore_outlined,
    'Survival': Icons.local_fire_department_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.exploreFilteredGear;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 108),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 52,
              padding: const EdgeInsets.only(left: 6, right: 6),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: widget.onBackToHome,
                    icon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textPrimary,
                      size: 21,
                    ),
                    tooltip: 'Back to Home Discovery',
                  ),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: state.setSearchQuery,
                      style: AppTextStyles.body(14),
                      decoration: InputDecoration(
                        hintText: 'Search gear, trails, outposts...',
                        hintStyle: AppTextStyles.body(
                          14,
                          color: AppColors.textMuted,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (state.selectedExploreTag != null ||
                          state.searchQuery.isNotEmpty) {
                        _searchController.clear();
                        state.setSearchQuery('');
                        if (state.selectedExploreTag != null) {
                          state.toggleExploreTag(state.selectedExploreTag!);
                        }
                      } else {
                        widget.onBackToHome();
                      }
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.obsidian,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Dark topographic basin map card
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 148,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const DecoratedBox(
                      decoration: BoxDecoration(color: AppColors.obsidianSurface),
                    ),
                    const CustomPaint(
                      painter: TopoBackgroundPainter(
                        lineColor: AppColors.topoLineGreen,
                        showGrid: true,
                        showRings: false,
                      ),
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
                          color: AppColors.obsidian.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.obsidianBorder),
                        ),
                        child: Text(
                          '18 OUTPOSTS · BANDUNG BASIN',
                          style: AppTextStyles.label(
                            9.5,
                            weight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          children: MockData.outpostPins.map((pin) {
                            final isSelected = pin.id == _selectedPin.id;
                            return Positioned(
                              left: constraints.maxWidth * pin.xFraction - 22,
                              top: constraints.maxHeight * pin.yFraction - 22,
                              child: GestureDetector(
                                onTap: () => setState(() => _selectedPin = pin),
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: pin.isPrimary
                                        ? AppColors.primaryOrange.withOpacity(
                                            isSelected ? 0.25 : 0.14,
                                          )
                                        : Colors.transparent,
                                    border: pin.isPrimary
                                        ? Border.all(
                                            color: AppColors.primaryOrange
                                                .withOpacity(
                                              isSelected ? 0.8 : 0.45,
                                            ),
                                          )
                                        : null,
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: pin.isPrimary ? 14 : 11,
                                      height: pin.isPrimary ? 14 : 11,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: pin.isPrimary
                                            ? AppColors.primaryOrange
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                    Positioned(
                      bottom: 10,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.obsidian.withOpacity(0.84),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${_selectedPin.name} · ${_selectedPin.gearCount} items',
                          style: AppTextStyles.body(
                            10.5,
                            weight: FontWeight.w600,
                            color: AppColors.textOnDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: MockData.exploreQuickTags.map((tag) {
                final active = state.selectedExploreTag == tag;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: tag == MockData.exploreQuickTags.last ? 0 : 8,
                    ),
                    child: GestureDetector(
                      onTap: () => state.toggleExploreTag(tag),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 4,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.primaryOrangeSoft
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: active
                                ? AppColors.primaryOrange
                                : AppColors.border,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _quickTagIcons[tag] ?? Icons.terrain_rounded,
                              size: 20,
                              color: active
                                  ? AppColors.primaryOrange
                                  : AppColors.textPrimary,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              tag,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.body(
                                10.5,
                                weight: FontWeight.w600,
                                color: active
                                    ? AppColors.primaryOrangeDark
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Center(
                  child: Text(
                    'No gear matches your current filter.',
                    style: AppTextStyles.body(14, color: AppColors.textMuted),
                  ),
                ),
              )
            else
              ...items.map(
                (gear) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _ExploreGearCard(
                    gear: gear,
                    onTap: () => showGearDetailSheet(context, gear),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ExploreGearCard extends StatelessWidget {
  const _ExploreGearCard({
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
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ExpeditionImage(
                  assetPath: gear.imageAsset,
                  width: double.infinity,
                  height: 120,
                  borderRadius: BorderRadius.circular(14),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.forestOlive.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      gear.availabilityBadge,
                      style: AppTextStyles.label(
                        9.5,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.obsidian.withOpacity(0.75),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${gear.distanceKm} km',
                      style: AppTextStyles.body(
                        10.5,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    gear.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.display(16, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.star_rounded,
                  size: 16,
                  color: AppColors.starAmber,
                ),
                const SizedBox(width: 3),
                Text(
                  '${gear.rating} (${gear.reviewCount})',
                  style: AppTextStyles.body(12.5, weight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${gear.outpostName} · ${gear.specLabel}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body(
                      12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Text(
                  gear.formattedRentPrice,
                  style: AppTextStyles.body(
                    13.5,
                    weight: FontWeight.w700,
                    color: AppColors.primaryOrange,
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
