import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/cibo_text_field.dart';
import '../../data/models/trip_event.dart';

class TripPlannerScreen extends StatelessWidget {
  const TripPlannerScreen({super.key});

  static const _weekDays = [
    ('MON', 14),
    ('TUE', 15),
    ('WED', 16),
    ('THU', 17),
    ('FRI', 18),
    ('SAT', 19),
    ('SUN', 20),
  ];

  void _showAddTripSheet(BuildContext context) {
    final titleCtrl = TextEditingController();
    final locationCtrl = TextEditingController(text: 'Dago Outpost, Bandung');
    final detailsCtrl = TextEditingController();
    var selectedDay = AppScope.of(context).selectedTripDay;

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
                  Text('Plan New Expedition', style: AppTextStyles.display(22)),
                  const SizedBox(height: 16),
                  CiboTextField(
                    label: 'Expedition Title',
                    controller: titleCtrl,
                    hintText: 'e.g. Puntang Ridge Overnight',
                  ),
                  const SizedBox(height: 12),
                  CiboTextField(
                    label: 'Location / Outpost',
                    controller: locationCtrl,
                    hintText: 'Basecamp or pickup locker',
                  ),
                  const SizedBox(height: 12),
                  CiboTextField(
                    label: 'Gear Notes',
                    controller: detailsCtrl,
                    hintText: 'Tent, stove, briefing time...',
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'SELECT DAY (DEC 2026)',
                    style: AppTextStyles.label(11, letterSpacing: 0.7),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    children: _weekDays.map((d) {
                      final active = d.$2 == selectedDay;
                      return ChoiceChip(
                        label: Text('${d.$1} ${d.$2}'),
                        selected: active,
                        selectedColor: AppColors.primaryOrangeSoft,
                        onSelected: (_) =>
                            setModalState(() => selectedDay = d.$2),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  CiboPrimaryButton(
                    label: 'Save Expedition',
                    onPressed: () {
                      if (titleCtrl.text.trim().isEmpty) return;
                      AppScope.of(context).addTrip(
                        title: titleCtrl.text,
                        location: locationCtrl.text,
                        dayOfMonth: selectedDay,
                        details: detailsCtrl.text,
                      );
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
    final trips = state.trips;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 108),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Trip Planner',
                  style: AppTextStyles.display(26, weight: FontWeight.w700),
                ),
                Text(
                  'DEC 2026',
                  style: AppTextStyles.label(
                    11.5,
                    weight: FontWeight.w700,
                    color: AppColors.primaryOrange,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: _weekDays.map((entry) {
                final dayName = entry.$1;
                final dayNum = entry.$2;
                final active = dayNum == state.selectedTripDay;
                final hasDot = state.hasTripOnDay(dayNum);

                return Expanded(
                  child: GestureDetector(
                    onTap: () => state.selectTripDay(dayNum),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: EdgeInsets.only(right: dayNum == 20 ? 0 : 6),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.primaryOrange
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
                          Text(
                            dayName,
                            style: AppTextStyles.label(
                              9.5,
                              weight: FontWeight.w600,
                              color: active
                                  ? Colors.white.withOpacity(0.88)
                                  : AppColors.textMuted,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '$dayNum',
                            style: AppTextStyles.display(
                              16,
                              weight: FontWeight.w700,
                              color:
                                  active ? Colors.white : AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: hasDot
                                  ? (active
                                      ? Colors.white
                                      : AppColors.primaryOrange)
                                  : Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Text(
              'ACTIVE ITINERARY & PICKUPS',
              style: AppTextStyles.label(
                11,
                weight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 0.7,
              ),
            ),
            const SizedBox(height: 14),
            ...trips.map(
              (trip) => _TripTimelineCard(trip: trip),
            ),
            const SizedBox(height: 8),
            // Dashed-feel expedition planner card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
              decoration: BoxDecoration(
                color: AppColors.surface.withOpacity(0.5),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.borderStrong,
                  width: 1.4,
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.terrain_outlined,
                    size: 26,
                    color: AppColors.textPrimary,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Plan Your Next Expedition',
                    style: AppTextStyles.display(17, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Reserve alpine gear early or pin a new basecamp route.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body(
                      13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 190,
                    child: CiboPrimaryButton(
                      height: 46,
                      label: '+ Add Expedition',
                      onPressed: () => _showAddTripSheet(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TripTimelineCard extends StatelessWidget {
  const _TripTimelineCard({required this.trip});

  final TripEvent trip;

  @override
  Widget build(BuildContext context) {
    final isReady = trip.status == TripStatus.ready;
    final dotColor = isReady ? AppColors.primaryOrange : AppColors.forestOlive;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(
                  width: 11,
                  height: 11,
                  margin: const EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotColor,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: const EdgeInsets.only(top: 6),
                    color: AppColors.border,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            trip.dateLabel,
                            style: AppTextStyles.label(
                              10.5,
                              weight: FontWeight.w700,
                              color: isReady
                                  ? AppColors.primaryOrange
                                  : AppColors.textSecondary,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isReady
                                ? AppColors.statusReadyBg
                                : AppColors.statusScheduledBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            isReady ? 'READY' : 'SCHEDULED',
                            style: AppTextStyles.label(
                              9.5,
                              weight: FontWeight.w700,
                              color: isReady
                                  ? AppColors.statusReadyText
                                  : AppColors.statusScheduledText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      trip.title,
                      style: AppTextStyles.display(16, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      trip.details,
                      style: AppTextStyles.body(
                        12.5,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
